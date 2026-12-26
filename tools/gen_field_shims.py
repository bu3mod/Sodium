
import os,re,json
missing=[tuple(x) for x in json.load(open("logs/missing-android-fields.json"))]
shim={}
for i,(typ,name,ftyp) in enumerate(sorted(missing)):
    shim[(typ,name,ftyp)]=f"f{i}"
def getter_body(typ,name,ftyp,is_static):
    if name=="SDK_INT_FULL": return "const v0, 0x21c3a0\n    return v0"
    if name=="minSdkVersion": return "const/16 v0, 0x16\n    return v0"
    if name=="taskId": return "const/4 v0, -0x1\n    return v0"
    if name in ("baseActivity","topActivity"):
        return "new-instance v0, Landroid/content/ComponentName;\n    const-string v1, \"org.chromium.chrome\"\n    const-string v2, \"org.chromium.chrome.browser.ChromeTabbedActivity\"\n    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V\n    return-object v0"
    if typ.endswith("AccessibilityAction;"):
        return "new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;\n    const/16 v1, 0x1000\n    const/4 v2, 0x0\n    invoke-direct {v0, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V\n    return-object v0"
    if ftyp in ("Z","B","C","S","I","F"): return "const/4 v0, 0x0\n    return v0"
    if ftyp in ("J","D"): return "const-wide/16 v0, 0x0\n    return-wide v0"
    if ftyp=="Ljava/lang/String;": return "const-string v0, \"\"\n    return-object v0"
    if ftyp.startswith("["): return f"const/4 v0, 0x0\n    new-array v0, v0, {ftyp}\n    return-object v0"
    return "const/4 v0, 0x0\n    return-object v0"
out=[]
for (typ,name,ftyp),mname in sorted(shim.items(),key=lambda kv: kv[1]):
    out.append(f".method public static {mname}get({typ}){ftyp}\n    .locals 3\n    {getter_body(typ,name,ftyp,False)}\n.end method\n")
    out.append(f".method public static {mname}set({typ}{ftyp})V\n    .locals 0\n    return-void\n.end method\n")
    out.append(f".method public static {mname}sget(){ftyp}\n    .locals 3\n    {getter_body(typ,name,ftyp,True)}\n.end method\n")
    out.append(f".method public static {mname}sset({ftyp})V\n    .locals 0\n    return-void\n.end method\n")
with open("smali-out/smali_classes2/shim/Shim2.smali","a") as f:
    f.write("\n".join(out))
print("field shims",len(shim))
pat=re.compile(r"(sget|sput|iget|iput)(-\w+)?\s+(\w+)(?:,\s*(\w+))?,\s*(L[^;]+;)->([^\s:]+):(\S+)")
total=0
for root in ["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]:
    for dirpath,_,names in os.walk(root):
        if "shim" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n); s=open(p,errors="ignore").read()
            def repl(m):
                global total
                kind,suffix,r1,r2,typ,name,ftyp=m.groups()
                key=(typ,name,ftyp)
                if key not in shim: return m.group(0)
                total+=1
                mn=shim[key]
                wide=ftyp in ("J","D")
                move="move-result-wide" if wide else ("move-result-object" if ftyp.startswith(("L","[")) else "move-result")
                if kind=="sget":
                    return f"invoke-static {{}}, Lshim/Shim2;->{mn}sget(){ftyp}\n    {move} {r1}"
                if kind=="sput":
                    return f"invoke-static {{{r1}}}, Lshim/Shim2;->{mn}sset({ftyp})V"
                if kind=="iget":
                    return f"invoke-static {{{r2}}}, Lshim/Shim2;->{mn}get({typ}){ftyp}\n    {move} {r1}"
                if kind=="iput":
                    return f"invoke-static {{{r2}, {r1}}}, Lshim/Shim2;->{mn}set({typ}{ftyp})V"
                return m.group(0)
            s2=pat.sub(repl,s)
            if s2!=s: open(p,"w").write(s2)
print("rewritten",total)
