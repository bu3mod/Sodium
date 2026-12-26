import pathlib
p = pathlib.Path("smali-out/smali_classes2/shim/Shim.smali")
s = p.read_text()
old1 = """    const/4 v0, 0x4
    new-array v0, v0, [Ljava/lang/String;"""
new1 = """    const/4 v0, 0x5
    new-array v0, v0, [Ljava/lang/String;"""
assert old1 in s; s = s.replace(old1, new1, 1)
old2 = """    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v0, v1
    return-object v0"""
new2 = """    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v0, v1
    const/4 v1, 0x4
    const-string v2, "--enable-low-end-device-mode"
    aput-object v2, v0, v1
    return-object v0"""
assert old2 in s; s = s.replace(old2, new2, 1)
old3 = "    add-int/lit8 v1, v0, 0x3\n    new-array v1, v1, [Ljava/lang/String;"
new3 = "    add-int/lit8 v1, v0, 0x4\n    new-array v1, v1, [Ljava/lang/String;"
assert old3 in s; s = s.replace(old3, new3, 1)
old4 = """    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v1, v3
    return-object v1"""
new4 = """    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v1, v3
    add-int/lit8 v3, v0, 0x3
    const-string v2, "--enable-low-end-device-mode"
    aput-object v2, v1, v3
    return-object v1"""
assert old4 in s; s = s.replace(old4, new4, 1)
p.write_text(s)
print("low-end-device-mode baked into bakeArgs (both paths)")
