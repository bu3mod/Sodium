import struct,sys
path=sys.argv[1]
d=bytearray(open(path,"rb").read())
GOT_TLS=0x7b148b8
def bl(addr,target):
    off=target-(addr+4)
    assert -0x1000000<=off<0x1000000 and off%2==0,(hex(addr),hex(target))
    imm=off>>1; s=(imm>>23)&1; imm10=(imm>>11)&0x3ff; imm11=imm&0x7ff
    j1=((imm>>22)&1)^s^1; j2=((imm>>21)&1)^s^1
    return struct.pack("<HH",0xf000|(s<<10)|imm10,0xd000|(j1<<13)|(j2<<11)|imm11)
def cave(addr,push,pop,extra):
    # push; ldr r1,[pc,#imm]; ldr r1,[r1]; movs r0,#0; blx r1; [mov r1,r0]; pop; literal
    body_len=2+2+2+2+2+2+(2 if extra else 0)+2
    pad=1 if ((addr+body_len)-(((addr+6)//4)*4))%4 else 0
    body_len+=2*pad
    lit_addr=addr+body_len
    pc_align=((addr+2+4)//4)*4
    imm=lit_addr-pc_align
    assert imm>=0 and imm%4==0 and imm//4<256,(hex(addr),imm)
    code=struct.pack("<H",push)+struct.pack("<H",0x4900|(imm//4))+struct.pack("<H",0x4479)+struct.pack("<H",0x6809)+struct.pack("<H",0x2000)+struct.pack("<H",0x4788)
    if extra: code+=struct.pack("<H",0x4601)
    code+=struct.pack("<H",pop)+(struct.pack("<H",0xbf00) if pad else b"")+struct.pack("<I",(GOT_TLS-(addr+8))&0xffffffff)
    assert d[addr:addr+len(code)]==b"\xfe\xde"*(len(code)//2),hex(addr)
    d[addr:addr+len(code)]=code
    print("cave",hex(addr),len(code))
cave1=0x3bc80f8; cave2=0x3bba6f8
cave(cave1,0xb50e,0xbd0e,False)
cave(cave2,0xb50d,0xbd0d,True)
n=0
for reg in (0,1):
    pat=bytes([0x1d,0xee,0x70,0x0f|(reg<<4)])
    sites=[];i=0
    while True:
        i=bytes(d).find(pat,i)
        if i<0: break
        if i<0x772a068: sites.append(i)
        i+=2
    for a in sites:
        d[a:a+4]=bl(a,cave1 if reg==0 else cave2); n+=1
        if reg==0:
            ins=struct.unpack_from("<H",d,a+4)[0]
            if ins & 0xe800 == 0x6800 or ins & 0xe800 == 0x6000:
                assert (ins>>6)&0x1f==2 and (ins>>3)&7==0
                struct.pack_into("<H",d,a+4,ins & ~(0x1f<<6))
            elif ins==0xf8d0:
                assert d[a+6]==8; d[a+6]=0
            else: raise SystemExit(f"ins {hex(ins)} at {hex(a)}")
print("patched sites",n)
open(path,"wb").write(d)
