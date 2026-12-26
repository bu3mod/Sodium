
import os,json,re,collections
missing=json.load(open("logs/missing-types2.json"))
methods=json.load(open("logs/missing-methods2.json"))
fields=json.load(open("logs/missing-fields2.json"))
def parse_params(sig):
    inside=sig[1:sig.index(")")]
    params=[];i=0
    while i<len(inside):
        if inside[i]=="L":
            j=inside.index(";",i);params.append(inside[i:j+1]);i=j+1
        elif inside[i]=="[":
            j=i
            while inside[j]=="[":j+=1
            if inside[j]=="L":
                k=inside.index(";",j);params.append(inside[i:k+1]);i=k+1
            else:
                params.append(inside[i:j+1]);i=j+1
        else:
            params.append(inside[i]);i+=1
    return params
def default_return(ret,own,is_static):
    if ret=="V": return "return-void"
    if ret in ("Z","B","C","S","I"): return "const/4 v0, 0x0\n    return v0"
    if ret=="J": return "const-wide/16 v0, 0x0\n    return-wide v0"
    if ret=="F": return "const/4 v0, 0x0\n    return v0"
    if ret=="D": return "const-wide/16 v0, 0x0\n    return-wide v0"
    if ret=="Ljava/lang/String;": return "const-string v0, \"\"\n    return-object v0"
    if ret in ("Ljava/util/List;","Ljava/util/Collection;"): return "new-instance v0, Ljava/util/ArrayList;\n    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V\n    return-object v0"
    if ret=="Ljava/util/Map;": return "new-instance v0, Ljava/util/HashMap;\n    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V\n    return-object v0"
    if ret=="Ljava/util/Set;": return "new-instance v0, Ljava/util/HashSet;\n    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V\n    return-object v0"
    if ret==own and not is_static: return "return-object p0"
    if ret.startswith("L") and ret in missing:
        return f"new-instance v0, {ret}\n    invoke-direct {{v0}}, {ret}-><init>()V\n    return-object v0"
    if ret.startswith("["):
        return f"const/4 v0, 0x0\n    new-array v0, v0, {ret}\n    return-object v0"
    return "const/4 v0, 0x0\n    return-object v0"
count=0
for typ in missing:
    if typ.startswith("Ljava/"): continue
    path=typ[1:-1]
    dest=f"smali-out/smali_classes2/{path}.smali"
    if os.path.exists(dest): continue
    os.makedirs(os.path.dirname(dest),exist_ok=True)
    meths=methods.get(typ,[])
    flds=fields.get(typ,[])
    has_ctor=any(name=="<init>" for kind,name,sig in meths)
    iface_use=any(kind=="interface" for kind,name,sig in meths)
    is_iface=iface_use and not has_ctor
    supercls="Ljava/lang/Object;"
    if typ.endswith("Exception;"): supercls="Ljava/lang/Exception;"
    if typ.endswith("Error;"): supercls="Ljava/lang/Error;"
    out=[]
    if is_iface:
        out.append(f".class public interface abstract {typ}\n.super Ljava/lang/Object;\n")
        seen=set()
        for kind,name,sig in meths:
            if name=="<init>" or (name,sig) in seen: continue
            seen.add((name,sig))
            out.append(f".method public abstract {name}{sig}\n.end method\n")
    else:
        out.append(f".class public {typ}\n.super {supercls}\n")
        # fields
        seenf=set()
        static_fields=[]
        for kind,name,ftyp in flds:
            if (name,ftyp) in seenf: continue
            seenf.add((name,ftyp))
            if kind.startswith("s"):
                out.append(f".field public static {name}:{ftyp}\n")
                static_fields.append((name,ftyp))
            else:
                out.append(f".field public {name}:{ftyp}\n")
        if static_fields:
            out.append(".method static constructor <clinit>()V\n    .locals 1\n")
            for name,ftyp in static_fields:
                if ftyp==typ:
                    out.append(f"    new-instance v0, {typ}\n    invoke-direct {{v0}}, {typ}-><init>()V\n    sput-object v0, {typ}->{name}:{ftyp}\n")
                elif ftyp=="Ljava/lang/String;":
                    out.append(f"    const-string v0, \"\"\n    sput-object v0, {typ}->{name}:{ftyp}\n")
                elif ftyp.startswith("L") or ftyp.startswith("["):
                    pass
                elif ftyp in ("J","D"):
                    out.append(f"    const-wide/16 v0, 0x0\n    sput-wide v0, {typ}->{name}:{ftyp}\n")
                else:
                    out.append(f"    const/4 v0, 0x0\n    sput v0, {typ}->{name}:{ftyp}\n")
            out.append("    return-void\n.end method\n")
        # constructors: always no-arg plus used
        ctors=set(sig for kind,name,sig in meths if name=="<init>")
        ctors.add("()V")
        for sig in sorted(ctors):
            out.append(f".method public constructor <init>{sig}\n    .locals 0\n    invoke-direct {{p0}}, {supercls}-><init>()V\n    return-void\n.end method\n")
        seen=set()
        for kind,name,sig in meths:
            if name=="<init>" or (name,sig) in seen: continue
            seen.add((name,sig))
            is_static=(kind=="static")
            ret=sig[sig.index(")")+1:]
            flags="public static" if is_static else "public"
            out.append(f".method {flags} {name}{sig}\n    .locals 2\n    {default_return(ret,typ,is_static)}\n.end method\n")
    open(dest,"w").write("\n".join(out))
    count+=1
print("generated",count)
