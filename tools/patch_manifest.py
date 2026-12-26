import struct,sys
data=bytearray(open(sys.argv[1],"rb").read())
# parse string pool
def u32(o): return struct.unpack_from("<I",data,o)[0]
def u16(o): return struct.unpack_from("<H",data,o)[0]
assert u16(0)==3
off=8
strings=[]
while off < len(data):
    typ=u16(off); hsize=u16(off+2); size=u32(off+4)
    if size==0: break
    if typ==1: # string pool
        count=u32(off+8); flags=u32(off+16); soff=u32(off+20)
        utf8=flags&0x100
        for i in range(count):
            p=off+soff+u32(off+hsize+i*4)
            if utf8:
                # skip u8 len(s)
                q=p
                for _ in range(2):
                    l=data[q]; q+=1
                    if l&0x80: q+=1
                end=data.index(b"\0",q); strings.append(data[q:end].decode("utf-8","replace"))
            else:
                l=u16(p); q=p+2
                if l&0x8000: l=((l&0x7fff)<<16)|u16(q); q+=2
                strings.append(data[q:q+l*2].decode("utf-16-le","replace"))
    if typ==0x0102: # start element
        name_idx=u32(off+20); attr_start=u16(off+24); attr_size=u16(off+26); attr_count=u16(off+28)
        el=strings[name_idx] if name_idx < len(strings) else "?"
        if el in ("uses-sdk","manifest"):
            print("element",el,"at",off,"attrs",attr_count)
            for i in range(attr_count):
                a=off+16+attr_start+i*attr_size
                ns=u32(a); nm=u32(a+4); raw=u32(a+8); dtype=data[a+15]; val=u32(a+16)
                an=strings[nm] if nm < len(strings) else str(nm)
                print(" ",an,"raw",raw,"dtype",hex(dtype),"val",val,"offset",a)
                if el=="uses-sdk" and an in ("minSdkVersion","targetSdkVersion"):
                    new=int(sys.argv[3]) if an=="minSdkVersion" else int(sys.argv[4])
                    if new>0:
                        struct.pack_into("<I",data,a+16,new)
                        print("  patched",an,val,"->",new)
    off+=size
open(sys.argv[2],"wb").write(data)
