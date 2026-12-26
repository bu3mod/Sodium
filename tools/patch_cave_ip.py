import struct
path="smali-out/lib/armeabi-v7a/libchrome.so"
d=bytearray(open(path,"rb").read())
GOT_TLS=0x7b148b8
def cave(addr,push_list,pop_list,extra):
    # push.w {list,ip,lr}; ldr r1,[pc,#imm]; add r1,pc; ldr r1,[r1]; movs r0,#0; blx r1; [mov r1,r0]; pop.w {list,ip,pc}; [nop]; literal
    code=struct.pack("<HH",0xe92d,0x5000|push_list)
    ldr_addr=addr+4
    body_len=4+2+2+2+2+2+(2 if extra else 0)+4
    pad=0
    if (addr+body_len)%4: pad=2; body_len+=2
    lit_addr=addr+body_len
    pc_align=((ldr_addr+4)//4)*4
    imm=lit_addr-pc_align
    assert imm>=0 and imm%4==0 and imm//4<256,(hex(addr),imm)
    code+=struct.pack("<H",0x4900|(imm//4))
    code+=struct.pack("<H",0x4479)  # add r1,pc
    code+=struct.pack("<H",0x6809)  # ldr r1,[r1]
    code+=struct.pack("<H",0x2000)  # movs r0,#0
    code+=struct.pack("<H",0x4788)  # blx r1
    if extra: code+=struct.pack("<H",0x4601)  # mov r1,r0
    code+=struct.pack("<HH",0xe8bd,0x9000|pop_list)
    if pad: code+=struct.pack("<H",0xbf00)
    # add r1,pc at addr+6, pc=addr+10
    code+=struct.pack("<I",(GOT_TLS-(addr+10))&0xffffffff)
    print(hex(addr),"new cave len",len(code),code.hex())
    print(" old:",d[addr:addr+len(code)].hex())
    d[addr:addr+len(code)]=code
cave(0x3bc80f8,0x000e,0x000e,False)  # r1,r2,r3
cave(0x3bba6f8,0x000d,0x000d,True)   # r0,r2,r3
open(path,"wb").write(d)
print("done")
