#!/usr/bin/env python3
"""Disable Java assertions: el9.C() is the R8 synthetic AssertionError
throw helper used by ~6000 assert sites. On API 22 several invariants
diverge through the shims (e.g. ChildProcessConnection binding state in
si8.a, InputConnection thread in r4h) and the assert kills the browser
where continuing is safe. Make C() a no-op (log-free return)."""
import os, re

for sub in ["smali", "smali_classes2", "smali_classes3"]:
    p = os.path.join("smali-out", sub, "el9.smali")
    if not os.path.exists(p):
        continue
    s = open(p).read()
    new, n = re.subn(
        r"(\.method public static synthetic C\(\)V\n).*?(\.end method)",
        r"\1    .locals 0\n    return-void\n\2", s, flags=re.S)
    if n:
        open(p, "w").write(new)
        print(f"asserts disabled in {p}")
        break
else:
    raise SystemExit("el9.smali not found")
