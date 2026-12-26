import os,re,collections,json
roots=["smali-out/smali","smali-out/smali_classes2"]
classes={}  # desc -> dict
for root in roots:
    for dirpath,_,names in os.walk(root):
        if "dummy" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n)
            s=open(p,errors="ignore").read()
            m=re.search(r"^\.class (.*) (L[^;]+;)",s,re.M)
            if not m: continue
            desc=m.group(2); flags=m.group(1)
            sup=re.search(r"^\.super (\S+)",s,re.M)
            ifaces=re.findall(r"^\.implements (\S+)",s,re.M)
            methods=re.findall(r"^\.method (.*)$",s,re.M)
            declared=set()
            for meth in methods:
                mm=re.search(r"([^\s(]+)(\([^)]*\)\S+)$",meth)
                if mm: declared.add(mm.group(1)+mm.group(2))
            classes[desc]=dict(path=p,root=root,flags=flags,super=sup.group(1) if sup else None,
                               ifaces=ifaces,declared=declared,
                               is_iface="interface" in flags,is_abstract="abstract" in flags)
print("classes",len(classes))
# interface default/static methods
iface_methods={}  # desc -> list of (kind,name,sig,flags)
for desc,c in classes.items():
    if not c["is_iface"]: continue
    s=open(c["path"],errors="ignore").read()
    lst=[]
    for meth in re.findall(r"^\.method (.*)$",s,re.M):
        mm=re.search(r"([^\s(]+)(\([^)]*\)\S+)$",meth)
        if not mm: continue
        name,sig=mm.group(1),mm.group(2)
        if "abstract" in meth or name=="<clinit>": continue
        kind="static" if re.search(r"\bstatic\b",meth) else "default"
        lst.append((kind,name,sig,meth))
    if lst: iface_methods[desc]=lst
print("interfaces with concrete methods",len(iface_methods),
      "default",sum(1 for v in iface_methods.values() for x in v if x[0]=="default"),
      "static",sum(1 for v in iface_methods.values() for x in v if x[0]=="static"))
json.dump({k:[list(x) for x in v] for k,v in iface_methods.items()},open("logs/iface-methods.json","w"))
# companion mapping
companion={}
for i,desc in enumerate(sorted(iface_methods)):
    companion[desc]=f"Ldesugar/I{i};"
json.dump(companion,open("logs/iface-companion.json","w"))
# transitive interfaces for a class
def all_ifaces(desc,seen=None):
    if seen is None: seen=set()
    c=classes.get(desc)
    if not c: return seen
    for i in c["ifaces"]:
        if i not in seen:
            seen.add(i); all_ifaces(i,seen)
    if c["super"] and c["super"] in classes:
        all_ifaces(c["super"],seen)
    return seen
def declared_in_hierarchy(desc):
    out=set(); cur=desc
    while cur and cur in classes:
        out|=classes[cur]["declared"]
        cur=classes[cur]["super"]
    return out
def parse_params(sig):
    inside=sig[1:sig.index(")")]
    params=[]; i=0
    while i<len(inside):
        if inside[i]=="L":
            j=inside.index(";",i); params.append(inside[i:j+1]); i=j+1
        elif inside[i]=="[":
            j=i
            while inside[j]=="[": j+=1
            if inside[j]=="L":
                k=inside.index(";",j); params.append(inside[i:k+1]); i=k+1
            else:
                params.append(inside[i:j+1]); i=j+1
        else:
            params.append(inside[i]); i+=1
    return params
def reg_count(params):
    return sum(2 if p in ("J","D") else 1 for p in params)
forward_added=0; classes_touched=0
def depth(desc):
    d=0; cur=desc
    while cur and cur in classes and classes[cur]["super"] in classes:
        d+=1; cur=classes[cur]["super"]
        if d>100: break
    return d
effective={}
for desc,c in sorted(classes.items(),key=lambda kv: depth(kv[0])):
    inherited=set()
    if c["super"] in effective: inherited=set(effective[c["super"]])
    effective[desc]=inherited|c["declared"]
    if c["is_iface"]: continue
    ifaces=all_ifaces(desc)
    needed=[]
    for i in ifaces:
        for kind,name,sig,meth in iface_methods.get(i,[]):
            if kind!="default": continue
            if name+sig in effective[desc]: continue
            needed.append((i,name,sig))
    seen=set(); uniq=[]
    for i,name,sig in needed:
        if name+sig in seen: continue
        seen.add(name+sig); uniq.append((i,name,sig))
    if not uniq: continue
    classes_touched+=1
    additions=[]
    for i,name,sig in uniq:
        effective[desc].add(name+sig)
        params=parse_params(sig); ret=sig[sig.index(")")+1:]
        total=1+reg_count(params)
        comp=companion[i]
        newsig=f"({i}{sig[1:]}"
        if total<=5:
            regs="{"+", ".join(f"p{k}" for k in range(total))+"}"
            invoke=f"invoke-static {regs}, {comp}->{name}{newsig}"
        else:
            invoke=f"invoke-static/range {{p0 .. p{total-1}}}, {comp}->{name}{newsig}"
        if ret=="V":
            body=f"{invoke}\n    return-void"; locals_=0
        elif ret in ("J","D"):
            body=f"{invoke}\n    move-result-wide v0\n    return-wide v0"; locals_=2
        elif ret.startswith("L") or ret.startswith("["):
            body=f"{invoke}\n    move-result-object v0\n    return-object v0"; locals_=1
        else:
            body=f"{invoke}\n    move-result v0\n    return v0"; locals_=1
        additions.append(f"\n.method public {name}{sig}\n    .locals {locals_}\n    {body}\n.end method\n")
        forward_added+=1
    with open(c["path"],"a") as f:
        f.write("".join(additions))
print("forwarding methods",forward_added,"in",classes_touched,"classes")
