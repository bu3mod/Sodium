
import os,re,json
missing=[tuple(x) for x in json.load(open("logs/missing-android-methods.json"))]
# map (typ,name,sig,is_static) -> shim name
shim={}
for i,(typ,name,sig,is_static) in enumerate(sorted(missing)):
    shim[(typ,name,sig,is_static)]=f"m{i}"
def default_return(ret,own,is_static):
    if ret=="V": return "return-void"
    if ret in ("Z","B","C","S","I","F"): return "const/4 v0, 0x0\n    return v0"
    if ret in ("J","D"): return "const-wide/16 v0, 0x0\n    return-wide v0"
    if ret=="Ljava/lang/String;": return "const-string v0, \"\"\n    return-object v0"
    if ret in ("Ljava/util/List;","Ljava/util/Collection;"): return "new-instance v0, Ljava/util/ArrayList;\n    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V\n    return-object v0"
    if ret=="Ljava/util/Map;": return "new-instance v0, Ljava/util/HashMap;\n    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V\n    return-object v0"
    if ret=="Ljava/util/Set;": return "new-instance v0, Ljava/util/HashSet;\n    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V\n    return-object v0"
    if ret==own and not is_static: return "return-object p0"
    if ret.startswith("["):
        return f"const/4 v0, 0x0\n    new-array v0, v0, {ret}\n    return-object v0"
    return "const/4 v0, 0x0\n    return-object v0"
out=[".class public final Lshim/Shim2;\n.super Ljava/lang/Object;\n"]
for (typ,name,sig,is_static),mname in sorted(shim.items(),key=lambda kv: kv[1]):
    ret=sig[sig.index(")")+1:]
    if is_static:
        newsig=sig
    else:
        newsig=f"({typ}{sig[1:]}"
    body=default_return(ret,typ,is_static)
    # special cases
    if typ=="Landroid/os/Process;" and name=="getStartUptimeMillis":
        body="invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J\n    move-result-wide v0\n    return-wide v0"
    if name in ("getMainExecutor",):
        body="const/4 v0, 0x0\n    return-object v0"
    out.append(f".method public static {mname}{newsig}\n    .locals 2\n    {body}\n.end method\n")
os.makedirs("smali-out/smali_classes2/shim",exist_ok=True)
open("smali-out/smali_classes2/shim/Shim2.smali","w").write("\n".join(out))
print("shim2 methods",len(shim))
# rewrite call sites
invoke_pat=re.compile(r"invoke-(static|virtual|interface|direct|super)(/range)?\s+(\{[^}]*\}),\s*(L[^;]+;)->([^\s(]+)(\([^)]*\)\S+)")
total=0
for root in ["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]:
    for dirpath,_,names in os.walk(root):
        if "shim" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n); s=open(p,errors="ignore").read()
            def repl(m):
                global total
                kind,rng,regs,typ,name,sig=m.groups()
                key=(typ,name,sig,kind=="static")
                if key not in shim: return m.group(0)
                total+=1
                mname=shim[key]
                newsig=sig if kind=="static" else f"({typ}{sig[1:]}"
                return f"invoke-static{rng or ''} {regs}, Lshim/Shim2;->{mname}{newsig}"
            s2=invoke_pat.sub(repl,s)
            if s2!=s: open(p,"w").write(s2)
print("rewritten sites",total)
