import os,re
pat=re.compile(r"^(\s*)\.catch\s+L[^;]+;\s+(\{.*)$",re.M)
total=0; files=0
for root in ["smali-out/smali","smali-out/smali_classes2"]:
    for dirpath,_,names in os.walk(root):
        if "dummy" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n)
            s=open(p,errors="ignore").read()
            s2,k=pat.subn(r"\1.catchall \2",s)
            if k:
                open(p,"w").write(s2); total+=k; files+=1
print("converted",total,"in",files,"files")
