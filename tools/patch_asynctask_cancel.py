#!/usr/bin/env python3
"""yj0.done (AsyncTask FutureTask): catchall transform collapsed
catch(CancellationException)/catch(ExecutionException)/catch(InterruptedException)
into one handler that rethrows non-Interrupted via castOrThrow50.
Cancelling an AsyncTask (tab switcher) crashed browser with
CancellationException. Route by instanceof to original handlers."""
import os
for sub in ["smali", "smali_classes2", "smali_classes3"]:
    p = os.path.join("smali-out", sub, "yj0.smali")
    if not os.path.exists(p):
        continue
    s = open(p).read()
    old = """    :catch_2
    move-exception p0
    invoke-static {p0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V
    invoke-static {p0}, Lshim/Shim;->castOrThrow50(Ljava/lang/Object;)Ljava/lang/Object;"""
    new = """    :catch_2
    move-exception p0
    invoke-static {p0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V
    instance-of v1, p0, Ljava/util/concurrent/CancellationException;
    if-nez v1, :catch_0
    instance-of v1, p0, Ljava/util/concurrent/ExecutionException;
    if-nez v1, :catch_1_body
    invoke-static {p0}, Lshim/Shim;->castOrThrow50(Ljava/lang/Object;)Ljava/lang/Object;"""
    if old in s:
        s = s.replace(old, new)
        s = s.replace("    :catch_1\n    move-exception p0\n", "    :catch_1\n    move-exception p0\n    :catch_1_body\n")
        open(p, "w").write(s)
        print("yj0.done cancellation routing patched", p)
    else:
        print("WARN yj0 pattern not found", p)
