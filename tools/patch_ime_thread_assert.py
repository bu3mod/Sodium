import pathlib, re
p = pathlib.Path("smali-out/smali_classes2/r4h.smali")
s = p.read_text()
# r4h.a() asserts IME calls arrive on InputConnectionHandlerThread (v4h handler).
# API22 IInputConnectionWrapper ignores InputConnection.getHandler() and
# dispatches on the main thread, so the assert always fires on web-input IME
# use (Wikipedia search box crash, 6x on 2026-12-26). Drop the assert:
# methods then run on main/UI thread, and r4h.d() already returns cached
# state when called on the UI thread.
pat = re.compile(r"(\.method public final a\(\)V\n).*?(\.end method)", re.S)
new = r"\1    .locals 0\n\n    return-void\n\2"
s2, n = pat.subn(new, s, count=1)
assert n == 1, n
p.write_text(s2)
print("r4h.a() thread assert removed")
