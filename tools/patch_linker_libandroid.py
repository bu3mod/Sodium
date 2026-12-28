#!/usr/bin/env python3
"""libchromium_android_linker dlsyms ASharedMemory_create/setProt from
libandroid.so (API 26+). On API 23/25 the memfd/RELRO path calls the
null result -> SIGSEGV pc=0 at launch (KYV41 7.1.1, arrows M03 6.0.1).
Redirect dlopen to libshim.so (already DT_NEEDED, provides ashmem impl)."""
import sys
p = sys.argv[1] if len(sys.argv) > 1 else "smali-out/lib/armeabi-v7a/libchromium_android_linker.so"
d = bytearray(open(p, "rb").read())
old = b"libandroid.so\x00"
new = b"libshim.so\x00\x00\x00\x00"
assert len(old) == len(new)
n = d.count(old)
assert n >= 1, "libandroid.so string not found"
d = d.replace(old, new)
open(p, "wb").write(d)
print(f"linker libandroid->libshim patched x{n}")
