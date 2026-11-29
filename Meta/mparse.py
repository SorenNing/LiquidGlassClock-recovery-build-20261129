import struct, sys
from collections import OrderedDict

MH_MAGIC=0xfeedface; MH_CIGAM=0xcefaedfe
MH_MAGIC_64=0xfeedfacf; MH_CIGAM_64=0xcffaedfe
FAT_MAGIC=0xcafebabe

class Slice:
    def __init__(self, data, off, size, name):
        self.raw=data[off:off+size]; self.off=off; self.name=name; self.parse()
    def parse(self):
        d=self.raw
        magic=struct.unpack('<I',d[0:4])[0]
        assert magic==MH_MAGIC_64, hex(magic)
        self.cputype,self.cpusubtype,self.filetype,self.ncmds,self.sizeofcmds,self.flags=struct.unpack('<IIIIII',d[4:28])
        p=32; self.segs=[]; self.sections={}; self.dyld_info=None; self.chained=None
        self.symtab=None; self.dysymtab=None; self.dylibs=[]
        for _ in range(self.ncmds):
            cmd,cmdsz=struct.unpack('<II',d[p:p+8])
            if cmd==0x19:
                segname=d[p+8:p+24].rstrip(b'\0').decode('latin1')
                vmaddr,vmsize,fileoff,filesize=struct.unpack('<QQQQ',d[p+24:p+56])
                maxprot,initprot,nsects,flags=struct.unpack('<IIII',d[p+56:p+72])
                self.segs.append(dict(name=segname,vmaddr=vmaddr,vmsize=vmsize,fileoff=fileoff,filesize=filesize,nsects=nsects))
                for j in range(nsects):
                    q=p+72+j*80
                    sect=d[q:q+16].rstrip(b'\0').decode('latin1')
                    sg=d[q+16:q+32].rstrip(b'\0').decode('latin1')
                    addr,size=struct.unpack('<QQ',d[q+32:q+48])
                    ofs,align,reloff,nreloc,fl=struct.unpack('<IIIII',d[q+48:q+68])
                    self.sections[(sg,sect)]=dict(addr=addr,size=size,off=ofs,flags=fl)
            elif cmd==0x22: # LC_DYLD_INFO_ONLY
                vals=struct.unpack('<IIIIIIIIII',d[p+8:p+48])
                self.dyld_info=dict(zip(['rebase_off','rebase_size','bind_off','bind_size','weak_bind_off','weak_bind_size','lazy_bind_off','lazy_bind_size','export_off','export_size'],vals))
            elif cmd==0x80000034: # LC_DYLD_CHAINED_FIXUPS
                off,sz=struct.unpack('<II',d[p+8:p+16])
                self.chained=dict(off=off,size=sz)
            elif cmd==0x2:
                symoff,nsyms,stroff,strsize=struct.unpack('<IIII',d[p+8:p+24])
                self.symtab=dict(off=symoff,n=nsyms,str=stroff,strsize=strsize)
            elif cmd==0xb:
                vals=struct.unpack('<18I',d[p+8:p+80])
                self.dysymtab=vals
            elif cmd in (0xc,0x8000001f,0xd,0x80000023):
                noff=struct.unpack('<I',d[p+8:p+12])[0]
                nm=d[p+noff:p+cmdsz].split(b'\0')[0].decode('latin1')
                self.dylibs.append(nm)
            p+=cmdsz
        self.base=None
        for s in self.segs:
            if s['name']=='__TEXT': self.base=s['vmaddr']
    def va2off(self, va):
        for s in self.segs:
            if s['vmaddr']<=va<s['vmaddr']+s['vmsize']:
                o=va-s['vmaddr']+s['fileoff']
                if 0<=o<len(self.raw): return o
        return None
    def sec(self,name,seg='__TEXT'):
        return self.sections.get((seg,name))
    def secdata(self,name,seg='__TEXT'):
        s=self.sec(name,seg)
        if not s: return b''
        return self.raw[s['off']:s['off']+s['size']]
    def cstr(self, va):
        o=self.va2off(va)
        if o is None: return None
        e=self.raw.find(b'\0',o)
        return self.raw[o:e].decode('utf8','replace')
    def u32(self,va):
        o=self.va2off(va); return struct.unpack('<I',self.raw[o:o+4])[0] if o is not None else None
    def i32(self,va):
        o=self.va2off(va); return struct.unpack('<i',self.raw[o:o+4])[0] if o is not None else None
    def u64(self,va):
        o=self.va2off(va); return struct.unpack('<Q',self.raw[o:o+8])[0] if o is not None else None
    def u16(self,va):
        o=self.va2off(va); return struct.unpack('<H',self.raw[o:o+2])[0] if o is not None else None

def slices(path):
    d=open(path,'rb').read()
    out=[]
    if len(d)>=8 and struct.unpack('>I',d[0:4])[0]==FAT_MAGIC:
        n=struct.unpack('>I',d[4:8])[0]
        for i in range(n):
            ct,cs,off,sz,al=struct.unpack('>IIIII',d[8+i*20:28+i*20])
            arch='arm64e' if ct==0x0100000c and cs==2 else ('arm64' if ct==0x0100000c else 'arm64')
            out.append(Slice(d,off,sz,arch))
    else:
        out.append(Slice(d,0,len(d),'arm64'))
    return out
