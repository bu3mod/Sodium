
import os,re,zipfile,glob,sys,logging,json,collections
logging.disable(logging.CRITICAL)
sys.path.insert(0,"tools/pylib")
from androguard.core.dex import DEX
dev={}
for jar in glob.glob("device-framework/*.jar"):
    z=zipfile.ZipFile(jar)
    for n in z.namelist():
        if n.endswith(".dex"):
            d=DEX(z.read(n))
            for c in d.get_classes():
                methods=set(m.get_name()+m.get_descriptor().replace(" ","") for m in c.get_methods())
                fields=set(f.get_name()+":"+f.get_descriptor().replace(" ","") for f in c.get_fields())
                dev[c.get_name()]=dict(super=c.get_superclassname(),methods=methods,fields=fields,ifaces=c.get_interfaces() or [])
def exists(typ,key,kind,seen=None):
    if seen is None: seen=set()
    if typ in seen: return False
    seen.add(typ)
    c=dev.get(typ)
    if not c: return False
    if key in c[kind]: return True
    if c["super"] and exists(c["super"],key,kind,seen): return True
    for i in c["ifaces"]:
        if exists(i,key,kind,seen): return True
    return False
invoke_pat=re.compile(r"invoke-(static|virtual|interface|direct|super)(/range)?\s+(\{[^}]*\}),\s*(L[^;]+;)->([^\s(]+)(\([^)]*\)\S+)")
field_pat=re.compile(r"(sget|sput|iget|iput)(-\w+)?\s+(\w+)(?:,\s*(\w+))?,\s*(L[^;]+;)->([^\s:]+):(\S+)")
missing_m={}; missing_f={}
for root in ["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]:
    for dirpath,_,names in os.walk(root):
        if "shim" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            s=open(os.path.join(dirpath,n),errors="ignore").read()
            for m in invoke_pat.finditer(s):
                kind,rng,regs,typ,name,sig=m.groups()
                if not typ.startswith("Ljava/"): continue
                if typ not in dev: continue
                if name=="<init>": continue
                if not exists(typ,name+sig,"methods"):
                    missing_m[(typ,name,sig,kind=="static")]=True
            for m in field_pat.finditer(s):
                kind,suffix,r1,r2,typ,name,ftyp=m.groups()
                if not typ.startswith("Ljava/"): continue
                if typ not in dev: continue
                if not exists(typ,name+":"+ftyp,"fields"):
                    missing_f[(typ,name,ftyp)]=True
print("missing java methods",len(missing_m))
for k in sorted(missing_m): print(k)
print("missing java fields",len(missing_f))
for k in sorted(missing_f): print(k)
json.dump([list(k) for k in missing_m],open("logs/missing-java-methods.json","w"))
json.dump([list(k) for k in missing_f],open("logs/missing-java-fields.json","w"))
