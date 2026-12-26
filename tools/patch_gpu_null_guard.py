# Guard null vtable call at libchrome 0x1b0a79a (blx r4, r4=[obj+0x7d4])
# Adreno304: entry is NULL on YouTube video path -> SIGSEGV pc=0 Chrome_InProcGpu.
# Cave at 0x1b4f774 (zero padding): cmp r4,#0; it ne; blxne r4; mov r0,r7; b.w back.
import pathlib
p = pathlib.Path("smali-out/lib/armeabi-v7a/libchrome.so")
d = bytearray(p.read_bytes())
site, cave = 0x1b0a79a, 0x1b4f774
jmp = bytes.fromhex("44f0ebbf")
code = bytes.fromhex("002c18bfa0473846bbf70fb8")
if d[site:site+4] == jmp and d[cave:cave+len(code)] == code:
    print("already patched"); raise SystemExit
assert d[site:site+4].hex() == "a0473846", d[site:site+4].hex()
assert d[cave:cave+len(code)] == b"\x00"*len(code)
d[site:site+4] = jmp
d[cave:cave+len(code)] = code
p.write_bytes(d)
print("gpu null guard patched")
