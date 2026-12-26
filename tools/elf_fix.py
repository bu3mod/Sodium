import struct,sys
def sysv_hash(name):
    h=0
    for c in name:
        h=(h<<4)+c
        g=h&0xf0000000
        if g: h^=g>>24
        h&=~g
    return h&0xffffffff
def fix(path):
    d=bytearray(open(path,"rb").read())
    assert d[:4]==b"\x7fELF" and d[4]==1
    e_phoff=struct.unpack_from("<I",d,28)[0]
    e_phentsize=struct.unpack_from("<H",d,42)[0]
    e_phnum=struct.unpack_from("<H",d,44)[0]
    phdrs=[]
    for i in range(e_phnum):
        off=e_phoff+i*e_phentsize
        phdrs.append((off,struct.unpack_from("<8I",d,off)))
    dyn=None
    for off,p in phdrs:
        if p[0]==2: dyn=p  # PT_DYNAMIC offset,vaddr
    dyn_off=dyn[1]
    entries=[]
    i=0
    while True:
        tag,val=struct.unpack_from("<iI",d,dyn_off+i*8)
        entries.append((dyn_off+i*8,tag,val))
        if tag==0: break
        i+=1
    tags={tag:(off,val) for off,tag,val in entries}
    if 4 in tags:
        print(path,"already DT_HASH"); return
    # vaddr to offset via LOAD
    loads=[p for off,p in phdrs if p[0]==1]
    def v2o(v):
        for p in loads:
            if p[2]<=v<p[2]+p[4]: return v-p[2]+p[1]
        raise ValueError(hex(v))
    symtab=v2o(tags[6][1]); strtab=v2o(tags[5][1]); strsz=tags[10][1]
    # dynsym count from gnu hash header: nbuckets, symoffset, bloom_size, bloom_shift; then buckets, chain
    gh=v2o(tags[0x6ffffef5-0x100000000 if False else 1879047925][1]) if 1879047925 in tags else None
    # tag stored signed: 0x6ffffef5 as signed
    gh_off=None
    for off,tag,val in entries:
        if tag&0xffffffff==0x6ffffef5: gh_off=v2o(val)
    nbuckets,symoffset,bloom_size,bloom_shift=struct.unpack_from("<4I",d,gh_off)
    buckets_off=gh_off+16+bloom_size*4
    maxsym=0
    for i in range(nbuckets):
        b=struct.unpack_from("<I",d,buckets_off+i*4)[0]
        if b>maxsym: maxsym=b
    chain_off=buckets_off+nbuckets*4
    idx=maxsym
    while True:
        h=struct.unpack_from("<I",d,chain_off+(idx-symoffset)*4)[0]
        idx+=1
        if h&1: break
    nsyms=idx
    print(path,"nsyms",nsyms)
    names=[]
    for i in range(nsyms):
        name_off=struct.unpack_from("<I",d,symtab+i*16)[0]
        end=d.index(b"\0",strtab+name_off)
        names.append(bytes(d[strtab+name_off:end]))
    nbucket=512
    bucket=[0]*nbucket; chain=[0]*nsyms
    for i in range(nsyms-1,0,-1):
        b=sysv_hash(names[i])%nbucket
        chain[i]=bucket[b]; bucket[b]=i
    hash_blob=struct.pack("<2I",nbucket,nsyms)+struct.pack("<%dI"%nbucket,*bucket)+struct.pack("<%dI"%nsyms,*chain)
    # RELR expansion
    rel_entries=[]
    if 17 in tags: pass
    # original REL
    orig_rel=b""
    if 17-0 in tags or True:
        for off,tag,val in entries:
            if tag==17: orig_rel_off=v2o(val)
            if tag==18: orig_rel_sz=val
        try: orig_rel=bytes(d[orig_rel_off:orig_rel_off+orig_rel_sz])
        except: orig_rel=b""
    relr_addrs=[]
    for off,tag,val in entries:
        if tag&0xffffffff==0x6fffe000:
            relr_off=v2o(val)
            relr_sz=[v for o,t,v in entries if t&0xffffffff==0x6fffe001][0]
            addr=0
            for i in range(relr_sz//4):
                v=struct.unpack_from("<I",d,relr_off+i*4)[0]
                if v&1:
                    bits=v>>1
                    for j in range(31):
                        if bits>>j & 1: relr_addrs.append(addr+j*4)
                    addr+=31*4
                else:
                    addr=v; relr_addrs.append(addr); addr+=4
    print("relr",len(relr_addrs),"orig_rel bytes",len(orig_rel))
    # drop R_ARM_TLS_DTPMOD32 (17): old linker rejects; shim __tls_get_addr ignores module
    kept=b""
    for i in range(len(orig_rel)//8):
        r_off,r_info=struct.unpack_from("<2I",orig_rel,i*8)
        if (r_info&0xff)!=17: kept+=orig_rel[i*8:i*8+8]
    print("orig rel kept",len(kept)//8,"of",len(orig_rel)//8)
    rel_blob=kept+b"".join(struct.pack("<2I",a,23) for a in relr_addrs)  # R_ARM_RELATIVE=23
    blob=hash_blob+rel_blob
    # append page aligned
    pad=(0x1000-(len(d)%0x1000))%0x1000
    blob_off=len(d)+pad
    blob_vaddr=0x07d00000
    assert blob_off%0x1000==blob_vaddr%0x1000
    d.extend(b"\0"*pad); d.extend(blob)
    # repurpose GNU_STACK phdr (0x6474e551)
    for off,p in phdrs:
        if p[0]==0x6474e551:
            struct.pack_into("<8I",d,off,1,blob_off,blob_vaddr,blob_vaddr,len(blob),len(blob),4,0x1000)
            print("repurposed GNU_STACK -> LOAD",hex(blob_vaddr),len(blob))
            break
    else:
        raise SystemExit("no GNU_STACK phdr")
    # update dynamic entries
    for off,tag,val in entries:
        if tag&0xffffffff==0x6ffffef5:
            struct.pack_into("<iI",d,off,4,blob_vaddr)  # DT_HASH
        elif tag==17:
            struct.pack_into("<iI",d,off,17,blob_vaddr+len(hash_blob))
        elif tag==18:
            struct.pack_into("<iI",d,off,18,len(rel_blob))
    open(path,"wb").write(d)
    print("fixed",path,"new size",len(d))
for p in sys.argv[1:]: fix(p)
