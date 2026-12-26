import os,re
removed=0
for root in ["smali-out/smali","smali-out/smali_classes2"]:
    for dirpath,_,names in os.walk(root):
        if "dummy" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n)
            lines=open(p,errors="ignore").read().splitlines(True)
            out=[]; seen=set(); in_method=False
            for line in lines:
                if line.startswith(".method"): in_method=True; seen=set()
                if line.startswith(".end method"): in_method=False
                m=re.match(r"\s*\.catchall\s+(\{[^}]+\})",line)
                if in_method and m:
                    if m.group(1) in seen:
                        removed+=1; continue
                    seen.add(m.group(1))
                out.append(line)
            open(p,"w").write("".join(out))
print("removed",removed)
