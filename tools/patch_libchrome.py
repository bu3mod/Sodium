#!/usr/bin/env python3
"""Binary patches to libchrome.so (snapshot rev 1782418, after patchelf).
Offsets are for the patchelf-shifted library as produced by prepare_libs step.
"""
import sys
path = sys.argv[1] if len(sys.argv) > 1 else "smali-out/lib/armeabi-v7a/libchrome.so"
d = bytearray(open(path, "rb").read())
def patch(off, new):
    old = bytes(d[off:off+len(new)])
    if old == new:
        print(hex(off), "already patched"); return
    d[off:off+len(new)] = new
    print(hex(off), old.hex(), "->", new.hex())
patch(0x1b2ec46, bytes.fromhex("02e0"))      # ANGLE ES2 check: bne -> b
patch(0x4b4704e, bytes.fromhex("aff30080"))  # allow_es_fallback: bne.w -> nop.w
patch(0x1a16984, bytes.fromhex("20e0"))      # ANGLE requested-version: bls -> b
# dlopen("libandroid.so") -> libshim.so for ASharedMemory (one specific site)
patch(0xeb67b0, b"libshim.so\x00")
# dynstr interposition: dlsym -> dlsyX, eglGetProcAddress -> eglGetProcAddresX
for old, new in [(b"dlsym\x00", b"dlsyX\x00"),
                 (b"eglGetProcAddress\x00", b"eglGetProcAddresX\x00")]:
    # only the .dynstr occurrence (high offset); rodata name strings must stay
    idx = [i for i in range(len(d)) if d.startswith(old, i) and i > 0x7000000]
    for i in idx:
        d[i:i+len(new)] = new
    print(old, "dynstr replaced", len(idx))
open(path, "wb").write(d)
