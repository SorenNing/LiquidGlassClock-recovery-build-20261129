import struct
from fixups import Fixups

class ObjC:
    def __init__(self, sl):
        self.sl=sl; self.fx=Fixups(sl)
        self.ptr=lambda va: self._p(va)
        self.classes={}
        self.parse()
    def _p(self, va):
        o=self.sl.va2off(va)
        if o is None: return None
        v=struct.unpack('<Q',self.sl.raw[o:o+8])[0]
        # direct chained-pointer decode (arm64e / 64-offset)
        bind=(v>>62)&1; auth=(v>>63)&1
        if bind:
            ord_=v&0xffff
            if ord_<len(self.fx.imports):
                return ('sym',self.fx.imports[ord_]['name'])
            return None
        if auth:
            t=v&0xffffffff
            if t==0: return None
            return t if self.sl.va2off(t) is not None else None
        t=v&0x7ffffffff
        if t==0: return None
        if self.sl.va2off(t) is not None: return t
        # fallback: <36-bit image-offset form
        t2=v&0xfffffffff
        if t2 and self.sl.va2off(t2) is not None: return t2
        # plain pointer into image
        if self.sl.va2off(v) is not None: return v
        return None
    def cstr_full(self, va, nargs=-1):
        """The types field of a relative method_t lands inside a neighbouring
        encoding blob in this binary; snap to the nearest complete encoding that
        matches the selector's argument count (checked via self/@0: offsets)."""
        import re as _re
        o=self.sl.va2off(va)
        if o is None: return None
        raw=self.sl.raw
        def enc_at(st):
            if st<1 or st>=len(raw) or raw[st-1]!=0: return None
            e=raw.find(b'\0',st)
            if e<0 or e-st>80: return None
            try: s=raw[st:e].decode('latin1')
            except Exception: return None
            if not s or s[0] not in 'vBcsilqQfd@*^#:{': return None
            if '@0:' not in s and s[0]!='{': return None
            if nargs<0: return s
            m=_re.search(r'(\d+)$',s)
            if not m: return None
            tail=int(m.group(1))
            if nargs==0: return s if tail==8 and '@0:8' in s else None
            return s if tail==16+8*(nargs-1) else None
        for d in range(0,0xA0):
            for st in (o+d, o-d):
                r=enc_at(st)
                if r: return r
        return None
    def cstr_at_ptr(self, va):
        t=self._p(va)
        if isinstance(t,int): return self.sl.cstr(t)
        return t
    def find_sec(self, name):
        for (sg,sn),v in self.sl.sections.items():
            if sn==name: return v
        return None
    def sect_base(self, name):
        s=self.find_sec(name)
        return s['addr'] if s else 0
    def methname_base(self): return self.sect_base('__objc_methname')
    def methtype_base(self): return self.sect_base('__objc_methtype')
    def selrefs(self):
        s=self.find_sec('__objc_selrefs')
        out={}
        if not s: return out
        n=s['size']//8
        for i in range(n):
            va=s['addr']+i*8
            t=self._p(va)
            if isinstance(t,int):
                nm=self.sl.cstr(t)
                if nm: out[va]=nm
        return out
    def parse_methodlist(self, va):
        out=[]
        if not va: return out
        cnt=self.sl.u32(va+4)
        if cnt is None or cnt>20000: return out
        raw=self.sl.u32(va)
        if raw is None: return out
        rel = (raw & 0x80000000)!=0
        entsize = raw & 0x0000fff8 if rel else (raw & 0x0000000c) if raw<0x1000 else raw&0xffff
        if rel:
            es=12
            for i in range(cnt):
                e=va+8+i*es
                no=self.sl.i32(e); to=self.sl.i32(e+4); io=self.sl.i32(e+8)
                # nameOffset is relative to the entry and points into __objc_selrefs
                name=None
                if no is not None:
                    slot=e+no
                    pv=self._p(slot)
                    if isinstance(pv,int):
                        name=self.sl.cstr(pv)
                    else:
                        name=self.sl.cstr(slot)
                types=self.cstr_full(e+to, self.sl.cstr(slot).count(':') if name else -1) if to is not None else None
                imp=e+io if io is not None else None
                out.append(dict(name=name,types=types,imp=imp,rel=True))
        else:
            es=8*3
            for i in range(cnt):
                e=va+8+i*es
                np_=self._p(e); tp=self._p(e+8); ip=self._p(e+16)
                name=self.sl.cstr(np_) if isinstance(np_,int) else np_
                types=self.sl.cstr(tp) if isinstance(tp,int) else tp
                out.append(dict(name=name,types=types,imp=ip,rel=False))
        return out
    def parse(self):
        cl=self.find_sec('__objc_classlist')
        if not cl: return
        n=cl['size']//8
        for i in range(n):
            cptr=cl['addr']+i*8
            cva=self._p(cptr)
            if not isinstance(cva,int): continue
            self._parse_class(cva)
    def _parse_class(self, cva):
        data=self._p(cva+32)
        if not isinstance(data,int): return
        dro = data & ~0x7 if (data & 0x7) else data
        flags=self.sl.u32(dro)
        if flags is None: return
        istart=self.sl.u32(dro+4); isize=self.sl.u32(dro+8)
        name=self.cstr_at_ptr(dro+24)
        mlist=self._p(dro+32)
        plist=self._p(dro+40)
        ilist=self._p(dro+48)
        props=self._p(dro+64)
        sup=self._p(cva+8)
        supname=None
        if isinstance(sup,int):
            sdata=self._p(sup+32)
            if isinstance(sdata,int):
                supname=self.cstr_at_ptr((sdata&~0x7)+24)
        elif isinstance(sup,tuple) and sup[0]=='sym':
            supname=sup[1].replace('_OBJC_CLASS_$_','')
        c=dict(name=name,superclass=supname,va=cva,istart=istart,isize=isize,
               methods=[],classmethods=[],ivars=[],props=[],protocols=[])
        if isinstance(mlist,int):
            c['methods']=self.parse_methodlist(mlist)
        # metaclass
        meta=self._p(cva)
        if isinstance(meta,int):
            mdata=self._p(meta+32)
            if isinstance(mdata,int):
                cm=self._p((mdata&~0x7)+32)
                if isinstance(cm,int): c['classmethods']=self.parse_methodlist(cm)
        # ivars
        if isinstance(ilist,int):
            cnt=self.sl.u32(ilist+4) or 0
            if 0<cnt<2000:
                for j in range(cnt):
                    e=ilist+8+j*32
                    offp=self._p(e); nm=self._p(e+8); tp=self._p(e+16)
                    align=self.sl.u32(e+24); size=self.sl.u32(e+28)
                    offv=None
                    if isinstance(offp,int):
                        offv=self.sl.u32(offp)
                    c['ivars'].append(dict(name=self.sl.cstr(nm) if isinstance(nm,int) else nm,
                                           type=self.sl.cstr(tp) if isinstance(tp,int) else tp,
                                           offset=offv,size=size))
        # props
        if isinstance(props,int):
            cnt=self.sl.u32(props+4) or 0
            if 0<cnt<2000:
                for j in range(cnt):
                    e=props+8+j*16
                    nm=self._p(e); at=self._p(e+8)
                    c['props'].append(dict(name=self.sl.cstr(nm) if isinstance(nm,int) else nm,
                                           attrs=self.sl.cstr(at) if isinstance(at,int) else at))
        # protocols
        if isinstance(plist,int):
            cnt=self._p(plist) or 0
            if isinstance(cnt,int) and 0<cnt<500:
                for j in range(cnt):
                    pv=self._p(plist+8+j*8)
                    if isinstance(pv,int):
                        pn=self.cstr_at_ptr(pv+8)
                        c['protocols'].append(pn)
        if name: self.classes[name]=c
