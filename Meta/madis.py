import struct
from capstone import *
from capstone.arm64 import *
import mparse, objc

class Dis:
    def __init__(self, sl):
        self.sl=sl
        self.o=objc.ObjC(sl)
        self.md=Cs(CS_ARCH_ARM64,CS_MODE_ARM); self.md.detail=True
        self.stubs=self._parse_stubs()
        self.funcs=self._func_bounds()
    def _p(self,va): return self.o._p(va)
    def _parse_stubs(self):
        out={}
        for segname in ('__objc_stubs','__auth_stubs'):
            st=self.sl.sec(segname)
            if not st: continue
            off=self.sl.va2off(st['addr'])
            base=st['addr']; size=st['size']
            step=0x20 if segname=='__objc_stubs' else 0x10
            for i in range(0,size,step):
                if segname=='__objc_stubs':
                    ins=list(self.md.disasm(self.sl.raw[off+i:off+i+16], base+i))
                    if len(ins)<2: continue
                    a0,a1=ins[0],ins[1]
                    if a0.mnemonic!='adrp' or a1.mnemonic!='ldr': continue
                    page=a0.operands[1].imm
                    disp=a1.operands[1].mem.disp
                    slot=page+disp
                    pv=self._p(slot)
                    nm=self.sl.cstr(pv) if isinstance(pv,int) else None
                    out[base+i]=nm
                else:
                    ins=list(self.md.disasm(self.sl.raw[off+i:off+i+16], base+i))
                    if not ins: continue
                    a0=ins[0]
                    if a0.mnemonic=='adrp' and len(a0.operands)>1:
                        page=a0.operands[1].imm
                        d=None
                        if len(ins)>2 and ins[1].mnemonic=='add': d=ins[1].operands[2].imm
                        elif len(ins)>1 and ins[1].mnemonic=='ldr': d=ins[1].operands[1].mem.disp
                        if d is not None:
                            tgt=page+d
                            pv=self._p(tgt)
                            while isinstance(pv,tuple): pv=pv[-1]
                            out[base+i]= pv if isinstance(pv,str) else None
        return out
    def _func_bounds(self):
        # entry points: method imps + C symbols
        ents=set()
        for c in self.o.classes.values():
            for m in c['methods']+c['classmethods']:
                if m['imp']: ents.add(m['imp'])
        for va,n in self.syms_all().items(): ents.add(va)
        return ents
    def syms_all(self):
        out={}
        st=self.sl.symtab
        if not st: return out
        for i in range(st['n']):
            o=st['off']+i*16
            strx,typ,sect,desc,value=struct.unpack('<IBBHQ',self.sl.raw[o:o+16])
            p=st['str']+strx; e=self.sl.raw.find(b'\0',p)
            nm=self.sl.raw[p:e].decode('latin1')
            if value and type: out[value]=nm
        return out
    def annotate(self, fn_va):
        """disassemble until ret, annotating string refs / calls"""
        out=[]; off=self.sl.va2off(fn_va)
        if off is None: return out
        n=0
        pend=None
        for ins in self.md.disasm(self.sl.raw[off:off+2000], fn_va):
            note=''
            if ins.mnemonic=='adrp':
                pend=ins.operands[1].imm
            elif ins.mnemonic in ('add','ldr','ldrb','ldrsb') and pend is not None:
                tgt=pend
                if ins.mnemonic=='add' and len(ins.operands)>2:
                    tgt=pend+ins.operands[2].imm
                elif ins.mnemonic=='ldr' and len(ins.operands)>1 and ins.operands[1].type==ARM64_OP_MEM:
                    tgt=pend+ins.operands[1].mem.disp
                ivn=self.ivar_map.get(tgt)
                if not ivn:
                    pv=self._p(tgt)
                    if isinstance(pv,tuple):
                        while isinstance(pv,tuple): pv=pv[-1]
                        if isinstance(pv,str):
                            nm=pv.replace('_OBJC_CLASS_$_','').replace('_OBJC_METACLASS_$_','meta:')
                            if nm.startswith('_OBJC_SELECTOR'):
                                nm=None
                            if nm: note=f'  ; classref {nm}'
                    elif isinstance(pv,int):
                        st2=self.sl.cstr(pv)
                        if st2 and 2<len(st2)<80 and st2[0].isalpha() and '\x00' not in st2:
                            note=f'  ; sel "{st2}"'
                        else:
                            cln=self.class_name_at(pv)
                            if cln: note=f'  ; classref {cln}'
                if ivn: note=f'  ; ivar_off &{ivn}'
                s=self.sl.cstr(tgt) if not note else None
                if s and 2<len(s)<120 and all(32<=ord(ch)<127 or ord(ch)>127 for ch in s[:40]):
                    note=f'  ; "{s}"'
                else:
                    cf=self._cfstr(tgt)
                    if cf: note=f'  ; CFSTR "{cf}"'
                pend=None
            elif ins.mnemonic in ('bl','b'):
                t=ins.operands[0].imm if ins.operands else 0
                if t in self.stubs and self.stubs[t]:
                    note=f'  ; objc: {self.stubs[t]}'
                elif t in self.symnames:
                    note=f'  ; -> {self.symnames[t]}'
            out.append(f'  0x{ins.address:x}: {ins.mnemonic:<8} {ins.op_str}{note}')
            n+=1
            if n>400: break
            if ins.mnemonic in ('ret','retaa','retab') or ins.mnemonic=='br' and 'x30' in ins.op_str: break
        return out
    def class_name_at(self, va):
        try:
            data=self._p(va+32)
            if not isinstance(data,int): return None
            dro=data&~0x7 if (data&0x7) else data
            nm=self._p(dro+24)
            if isinstance(nm,int):
                s=self.sl.cstr(nm)
                if s and 1<len(s)<80: return s
        except Exception: pass
        return None
    def build_ivar_map(self):
        mp={}
        for cn,c in self.o.classes.items():
            for iv in c['ivars']:
                pass
        # walk __objc_ivar section: entries of 32 bytes {offset_ptr, name, type, align, size}
        sec=self.sl.sec('__objc_ivar')
        if not sec: return mp
        n=sec['size']//32
        for i in range(n):
            va=sec['addr']+i*32
            offp=self._p(va); nm=self._p(va+8); tp=self._p(va+16)
            name=self.sl.cstr(nm) if isinstance(nm,int) else None
            if name and isinstance(offp,int):
                mp[offp]=name
        return mp
    @property
    def ivar_map(self):
        if not hasattr(self,'_im'): self._im=self.build_ivar_map()
        return self._im
    @property
    def symnames(self):
        if not hasattr(self,'_sn'): self._sn=self.syms_all()
        return self._sn
    def _cfstr(self,va):
        o=self.sl.va2off(va)
        if o is None: return None
        try:
            isa=struct.unpack('<Q',self.sl.raw[o:o+8])[0]
            flags,unk=struct.unpack('<II',self.sl.raw[o+8:o+16])
            strp=struct.unpack('<Q',self.sl.raw[o+16:o+24])[0]
            length=struct.unpack('<Q',self.sl.raw[o+24:o+32])[0]
            if flags in (0x7c8,0x7d0,0x7c9):
                pv=self._p(strp)
                if not isinstance(pv,int):
                    pv=strp & 0xffffffff
                if 0<length<400:
                    o2=self.sl.va2off(pv)
                    if o2:
                        if flags in (0x7c8,0x7c9):
                            return self.sl.raw[o2:o2+length].decode('utf-8','replace')
                        return self.sl.raw[o2:o2+length*2].decode('utf-16-le','replace')
        except Exception: pass
        return None

RET_SET={0xD65F03C0,0xD65F0BFF,0xD65F0FFF}
def resolve_entry(sl, imp):
    txt=sl.sec('__text'); start=txt['addr']; end=start+txt['size']
    va=imp-4; boundary=None
    while va>=start and va>imp-0x600:
        off=sl.va2off(va)
        if off is None: break
        w=struct.unpack('<I',sl.raw[off:off+4])[0]
        if w in RET_SET:
            boundary=va; break
        va-=4
    s=(boundary+4) if boundary is not None else max(start, imp-0x600)
    v=s
    while v<=imp:
        off=sl.va2off(v)
        if off is not None and struct.unpack('<I',sl.raw[off:off+4])[0]==0xD503237F:
            return v
        v+=4
    return s

def build_func_starts(sl):
    """union of pacibsp and 'instruction after ret/retab/brk' as candidate entries"""
    txt=sl.sec('__text'); start=txt['addr']; end=start+txt['size']; raw=sl.raw
    starts=set()
    prev_ret=False
    for va in range(start,end,4):
        off=sl.va2off(va)
        if off is None: break
        w=struct.unpack('<I',raw[off:off+4])[0]
        if w==0xD503237F:  # pacibsp
            starts.add(va)
        if prev_ret:
            starts.add(va); prev_ret=False
        if w in (0xD65F03C0,0xD65F0BFF,0xD65F0FFF):  # ret / retaa / retab
            prev_ret=True
    return sorted(starts)
