import pathlib
p = pathlib.Path("smali-out/smali_classes2/shim/Shim.smali")
s = p.read_text()
old1 = """    const/4 v0, 0x2
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0x0
    const-string v2, "chrome"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "--disable-features=PartitionAllocAndroidFastTls"
    aput-object v2, v0, v1
    return-object v0"""
new1 = """    const/4 v0, 0x4
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0x0
    const-string v2, "chrome"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "--disable-features=PartitionAllocAndroidFastTls"
    aput-object v2, v0, v1
    const/4 v1, 0x2
    const-string v2, "--renderer-process-limit=3"
    aput-object v2, v0, v1
    const/4 v1, 0x3
    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v0, v1
    return-object v0"""
assert old1 in s
s = s.replace(old1, new1, 1)
old2 = """    :append
    add-int/lit8 v1, v0, 0x1
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    const-string v2, "--disable-features=PartitionAllocAndroidFastTls"
    aput-object v2, v1, v0
    return-object v1"""
new2 = """    :append
    add-int/lit8 v1, v0, 0x3
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    const-string v2, "--disable-features=PartitionAllocAndroidFastTls"
    aput-object v2, v1, v0
    add-int/lit8 v3, v0, 0x1
    const-string v2, "--renderer-process-limit=3"
    aput-object v2, v1, v3
    add-int/lit8 v3, v0, 0x2
    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v1, v3
    return-object v1"""
assert old2 in s
s = s.replace(old2, new2, 1)
p.write_text(s)
print("bakeArgs patched")
