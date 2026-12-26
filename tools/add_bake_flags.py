import pathlib, sys, re
flags = sys.argv[1:]
p = pathlib.Path("smali-out/smali_classes2/shim/Shim.smali")
s = p.read_text()
# path1: const/4 v0, 0xN new-array ... last aput index N-1 before return-object v0
m = re.search(r"const/4 v0, 0x([0-9a-f]+)\n    new-array v0, v0, \[Ljava/lang/String;", s)
n = int(m.group(1),16)
s = s[:m.start()] + f"const/16 v0, 0x{n+len(flags):x}\n    new-array v0, v0, [Ljava/lang/String;" + s[m.end():]
ins = ""
for i,f in enumerate(flags):
    ins += f"    const/16 v1, 0x{n+i:x}\n    const-string v2, \"{f}\"\n    aput-object v2, v0, v1\n"
s = s.replace("    return-object v0\n    :has_args", ins + "    return-object v0\n    :has_args", 1)
# path2: add-int/lit8 v1, v0, 0xN new-array v1
m2 = re.search(r"add-int/lit8 v1, v0, 0x([0-9a-f]+)\n    new-array v1, v1, \[Ljava/lang/String;", s)
n2 = int(m2.group(1),16)
s = s[:m2.start()] + f"add-int/lit8 v1, v0, 0x{n2+len(flags):x}\n    new-array v1, v1, [Ljava/lang/String;" + s[m2.end():]
ins2 = ""
for i,f in enumerate(flags):
    ins2 += f"    add-int/lit8 v3, v0, 0x{n2+i:x}\n    const-string v2, \"{f}\"\n    aput-object v2, v1, v3\n"
s = s.replace("    return-object v1\n.end method", ins2 + "    return-object v1\n.end method", 1)
p.write_text(s)
print("baked", flags)
