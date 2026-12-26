import os,re,json
iface_methods=json.load(open("logs/iface-methods.json"))
companion=json.load(open("logs/iface-companion.json"))
roots=["smali-out/smali","smali-out/smali_classes2"]
def find(desc):
    name=desc[1:-1]+".smali"
    for root in roots:
        p=os.path.join(root,name)
        if os.path.exists(p): return root,p
    return None,None
for desc,lst in iface_methods.items():
    root,path=find(desc)
    if not path: print("missing",desc); continue
    s=open(path,errors="ignore").read()
    comp=companion[desc]
    comp_path=os.path.join(root,comp[1:-1]+".smali")
    os.makedirs(os.path.dirname(comp_path),exist_ok=True)
    comp_methods=[]
    for kind,name,sig,meth in lst:
        # extract method block
        pat=re.compile(r"\.method [^\n]*\b"+re.escape(name)+re.escape(sig)+r"\n.*?^\.end method\n",re.M|re.S)
        m=pat.search(s)
        if not m:
            print("method not found",desc,name,sig); continue
        block=m.group(0)
        if kind=="default":
            newsig=f"({desc}{sig[1:]}"
            header=f".method public static {name}{newsig}\n"
            block2=re.sub(r"^\.method [^\n]*\n",header,block,count=1)
            # interface becomes abstract
            s=pat.sub(f".method public abstract {name}{sig}\n.end method\n",s,count=1)
        else:
            header=f".method public static {name}{sig}\n"
            block2=re.sub(r"^\.method [^\n]*\n",header,block,count=1)
            s=pat.sub("",s,count=1)
        comp_methods.append(block2)
    open(path,"w").write(s)
    with open(comp_path,"w") as f:
        f.write(f".class public final {comp}\n.super Ljava/lang/Object;\n\n")
        f.write("\n".join(comp_methods))
print("companions written")
# rewrite invoke-super to interface default, invoke-static to interface static
rewrites=0
for root in roots:
    for dirpath,_,names in os.walk(root):
        if "dummy" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n)
            s=open(p,errors="ignore").read()
            orig=s
            for desc,lst in iface_methods.items():
                if desc not in s: continue
                comp=companion[desc]
                for kind,name,sig,meth in lst:
                    if kind=="default":
                        newsig=f"({desc}{sig[1:]}"
                        s=s.replace(f"invoke-super ",f"invoke-static ").replace(
                            f"{desc}->{name}{sig}",f"{comp}->{name}{newsig}") if False else s
                        # do targeted regex
                        s,k=re.subn(r"invoke-super(/range)?(\s+\{[^}]*\},\s*)"+re.escape(desc)+r"->"+re.escape(name)+re.escape(sig),
                                    r"invoke-static\1\2"+comp+"->"+name+newsig,s)
                        rewrites+=k
                    else:
                        s,k=re.subn(r"invoke-static(/range)?(\s+\{[^}]*\},\s*)"+re.escape(desc)+r"->"+re.escape(name)+re.escape(sig),
                                    r"invoke-static\1\2"+comp+"->"+name+sig,s)
                        rewrites+=k
            if s!=orig:
                open(p,"w").write(s)
print("call rewrites",rewrites)
