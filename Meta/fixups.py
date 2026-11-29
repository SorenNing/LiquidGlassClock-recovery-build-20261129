import struct
from collections import defaultdict

PTR_ARM64E=1; PTR_64=2; PTR_32=3; PTR_64_OFFSET=6; PTR_ARM64E_KERNEL=7; PTR_ARM64E_USERLAND24=12

class Fixups:
    def __init__(self, sl):
        self.sl=sl; self.rebase={}; self.binds={}; self.symbols=[]
        if not sl.chained: return
        d=sl.raw; off=sl.chained['off']
        ver,starts_off,imports_off,syms_off,imp_count,imp_fmt,syms_fmt=struct.unpack('<IIIIIII',d[off:off+28])
        self.imports=[]
        for i in range(imp_count):
            if imp_fmt==1:
                v=struct.unpack('<I',d[off+imports_off+i*4:off+imports_off+i*4+4])[0]
                lib=v&0xff; weak=(v>>8)&1; name_off=v>>9; addend=0
            elif imp_fmt==2:
                a,b=struct.unpack('<Ii',d[off+imports_off+i*8:off+imports_off+i*8+8])
                lib=a&0xff; weak=(a>>8)&1; name_off=a>>9; addend=b
            elif imp_fmt==3:
                a,b=struct.unpack('<QI',d[off+imports_off+i*16:off+imports_off+i*16+12])
                lib=a&0xffff; weak=(a>>16)&1; name_off=a>>32; addend=b
            else: continue
            p=off+syms_off+name_off
            e=d.find(b'\0',p); nm=d[p:e].decode('latin1')
            self.imports.append(dict(lib=lib,weak=weak,name=nm,addend=addend))
        # starts
        seg_count=struct.unpack('<I',d[off+starts_off:off+starts_off+4])[0]
        seg_offs=struct.unpack('<%dI'%seg_count, d[off+starts_off+4:off+starts_off+4+4*seg_count])
        for si,so in enumerate(seg_offs):
            if so==0: continue
            p=off+starts_off+so
            size,page_size,pfmt,maxvalid=struct.unpack('<IHHQ',d[p:p+16])
            seg_off=struct.unpack('<Q',d[p+16:p+24])[0] if False else 0
            # struct: size(4) page_size(2) pointer_format(2) segment_offset(8) max_valid_pointer(4) page_count(2)
            size,page_size,pfmt=struct.unpack('<IHH',d[p:p+8])
            seg_off=struct.unpack('<Q',d[p+8:p+16])[0]
            maxvalid,page_count=struct.unpack('<IH',d[p+16:p+22])
            pstart=p+22
            pages=struct.unpack('<%dH'%page_count, d[pstart:pstart+2*page_count])
            for page_idx,pg in enumerate(pages):
                if pg==0xFFFF: continue
                cur=pg*4  # page_start is in 4-byte units
                base=seg_off+page_idx*page_size
                while True:
                    ptr_off=base+cur
                    if ptr_off+8>len(d): break
                    v=struct.unpack('<Q',d[ptr_off:ptr_off+8])[0]
                    if pfmt in (PTR_ARM64E,PTR_ARM64E_KERNEL,PTR_ARM64E_USERLAND24):
                        bind=(v>>62)&1; auth=(v>>63)&1; nxt=(v>>51)&0x7ff
                        if bind:
                            ordinal=v&0xffff
                            self.binds[ptr_off]=('bind',ordinal)
                        else:
                            if auth:
                                target=v&0xffffffff
                                self.rebase[ptr_off]=('auth',target)
                            else:
                                target=(v&0x7ffffffff)>>0
                                high8=(v>>43)&0xff
                                self.rebase[ptr_off]=('rebase',target,(high8<<56))
                    elif pfmt in (PTR_64,PTR_64_OFFSET):
                        bind=(v>>63)&1; nxt=(v>>51)&0xfff
                        if bind:
                            self.binds[ptr_off]=('bind',v&0xffffff)
                        else:
                            target=v&0xfffffffff  # 36 bits
                            self.rebase[ptr_off]=('rebase64',target,0)
                    else:
                        break
                    if nxt==0: break
                    cur+=nxt*8 if pfmt in (PTR_ARM64E,PTR_ARM64E_KERNEL,PTR_ARM64E_USERLAND24) else nxt*4
    def val(self, va, seen=set()):
        """return ('sym', name) or ('va', target_va) or None (raw pointer in file)"""
        o=self.sl.va2off(va)
        if o is None: return None
        if o in self.binds:
            _,ord_=self.binds[o]
            if ord_<len(self.imports):
                imp=self.imports[ord_]
                return ('sym',imp['name'])
            return ('sym','<?%d>'%ord_)
        if o in self.rebase:
            t=self.rebase[o]
            if t[0]=='auth': return ('va', t[1])
            if t[0]=='rebase': return ('va', t[1]|t[2])
            if t[0]=='rebase64': return ('va', t[1]+self.sl.base)
        return None
