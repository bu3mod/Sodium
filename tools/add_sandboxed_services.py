#!/usr/bin/env python3
"""Add SandboxedProcessService2..9 service entries to binary AndroidManifest.

Chromium 162 relies on bindService(instanceName) (API29+) to spawn many
isolated renderer processes from 2 manifest slots. On API22 the shim must
multiplex instances onto distinct manifest services, so we need 10 slots.
Binary AXML surgery: extend UTF-16 string pool, clone the
SandboxedProcessService1 <service> element 8 times with new name/process.
"""
import pathlib, struct, sys

path = pathlib.Path("smali-out/AndroidManifest.xml")
data = path.read_bytes()
assert data[:4] == b"\x03\x00\x08\x00"

# --- parse string pool (first chunk) ---
typ, hsize, psize = struct.unpack_from("<HHI", data, 8)
assert typ == 0x0001
scount, stylecount, flags, sstart, ystart = struct.unpack_from("<IIIII", data, 16)
assert flags & 0x100 == 0, "expected UTF-16 pool"
offsets = [struct.unpack_from("<I", data, 8 + hsize + 4 * i)[0] for i in range(scount)]
strings = []
for off in offsets:
    p = 8 + sstart + off
    ln = struct.unpack_from("<H", data, p)[0]
    if ln & 0x8000:
        ln2 = struct.unpack_from("<H", data, p + 2)[0]
        ln = ((ln & 0x7FFF) << 16) | ln2
        p += 4
    else:
        p += 2
    strings.append(data[p:p + 2 * ln].decode("utf-16-le"))

new_strings = []
for n in range(2, 20):
    new_strings.append(f"org.chromium.content.app.SandboxedProcessService{n}")
    new_strings.append(f":sandboxed_process{n}")
for s in new_strings:
    if s not in strings:
        strings.append(s)
idx = {s: i for i, s in enumerate(strings)}

# rebuild pool
enc = []
for s in strings:
    b = s.encode("utf-16-le")
    ln = len(s)
    if ln < 0x8000:
        enc.append(struct.pack("<H", ln) + b + b"\x00\x00")
    else:
        enc.append(struct.pack("<HH", 0x8000 | (ln >> 16), ln & 0xFFFF) + b + b"\x00\x00")
new_offsets = []
pos = 0
for e in enc:
    new_offsets.append(pos)
    pos += len(e)
blob = b"".join(enc)
if len(blob) % 4:
    blob += b"\x00" * (4 - len(blob) % 4)
new_sstart = hsize + 4 * len(strings)
new_psize = new_sstart + len(blob)
pool = struct.pack("<HHIIIIII", 0x0001, hsize, new_psize, len(strings), 0, flags, new_sstart, 0)
# header is 28 bytes: type,hsize,size + 5 ints = 8+20=28 ok but struct above is 2+2+4*6=28
pool += b"".join(struct.pack("<I", o) for o in new_offsets)
assert len(pool) == new_sstart
pool += blob
assert len(pool) == new_psize

rest = data[8 + psize:]

# --- find SandboxedProcessService1 service element in rest ---
# chunks in rest; string indices unchanged for old strings (appended only)
target_name_idx = idx["org.chromium.content.app.SandboxedProcessService1"]
chunks = []
p = 0
while p + 8 <= len(rest):
    t, hs, sz = struct.unpack_from("<HHI", rest, p)
    if sz < 8:
        break
    chunks.append((p, t, hs, sz))
    p += sz
assert p == len(rest), (p, len(rest))

def elem_name(chunk):
    p, t, hs, sz = chunk
    if t != 0x0102:
        return None
    ns, name = struct.unpack_from("<II", rest, p + hs)
    return strings[name]

def elem_attrs(chunk):
    p, t, hs, sz = chunk
    base = p + hs
    ns, name, astart, asize, acount = struct.unpack_from("<IIHHH", rest, base)
    out = []
    for i in range(acount):
        off = base + astart + i * asize
        ans, aname, raw = struct.unpack_from("<III", rest, off)
        vsize, vzero, vtype, vdata = struct.unpack_from("<HBBI", rest, off + 12)
        out.append((off, strings[aname], raw, vtype, vdata))
    return out

svc_start = None
for i, c in enumerate(chunks):
    if elem_name(c) == "service":
        for off, aname, raw, vtype, vdata in elem_attrs(c):
            if aname == "name" and vdata == target_name_idx:
                svc_start = i
                break
    if svc_start is not None:
        break
assert svc_start is not None, "SandboxedProcessService1 not found"
# service element: start chunk + following end chunk (no children expected)
svc_chunks = [chunks[svc_start]]
depth = 1
j = svc_start + 1
while depth > 0:
    t = chunks[j][1]
    if t == 0x0102:
        depth += 1
    elif t == 0x0103:
        depth -= 1
    svc_chunks.append(chunks[j])
    j += 1
insert_at = svc_chunks[-1][0] + svc_chunks[-1][3]
print("service chunks:", [(hex(c[0]), hex(c[1]), c[3]) for c in svc_chunks])

clones = b""
for n in range(2, 20):
    for c in svc_chunks:
        raw = bytearray(rest[c[0]:c[0] + c[3]])
        if c[1] == 0x0102:
            # patch name/process attr values (relative offsets)
            base = c[2]  # hsize within chunk
            ns, name, astart, asize, acount = struct.unpack_from("<IIHHH", raw, base)
            for i in range(acount):
                off = base + astart + i * asize
                ans, aname, rawv = struct.unpack_from("<III", raw, off)
                vsize, vzero, vtype, vdata = struct.unpack_from("<HBBI", raw, off + 12)
                attr = strings[aname]
                if attr == "name":
                    nv = idx[f"org.chromium.content.app.SandboxedProcessService{n}"]
                    struct.pack_into("<I", raw, off + 8, nv)
                    struct.pack_into("<I", raw, off + 16, nv)
                elif attr == "process":
                    nv = idx[f":sandboxed_process{n}"]
                    struct.pack_into("<I", raw, off + 8, nv)
                    struct.pack_into("<I", raw, off + 16, nv)
        clones += bytes(raw)

new_rest = rest[:insert_at] + clones + rest[insert_at:]
out = struct.pack("<HHI", 0x0003, 8, 8 + len(pool) + len(new_rest)) + pool + new_rest
pathlib.Path(str(path) + ".bak").write_bytes(data)
path.write_bytes(out)
print("manifest", len(data), "->", len(out), "strings", scount, "->", len(strings))
