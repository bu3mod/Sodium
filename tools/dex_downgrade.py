import sys,hashlib,zlib,struct
for src,dst in [(sys.argv[1],sys.argv[2]),(sys.argv[3],sys.argv[4])]:
    d=bytearray(open(src,"rb").read())
    print(src,bytes(d[:8]))
    d[4:7]=b"035"
    d[12:32]=hashlib.sha1(d[32:]).digest()
    struct.pack_into("<I",d,8,zlib.adler32(d[12:])&0xffffffff)
    open(dst,"wb").write(d); print(dst,bytes(d[:8]),len(d))
