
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
                fields=set()
                for f in c.get_fields():
                    fields.add(f.get_name()+":"+f.get_descriptor().replace(" ",""))
                dev[c.get_name()]=dict(super=c.get_superclassname(),fields=fields,ifaces=c.get_interfaces() or [])
def field_exists(typ,key,seen=None):
    if seen is None: seen=set()
    if typ in seen: return False
    seen.add(typ)
    c=dev.get(typ)
    if not c: return False
    if key in c["fields"]: return True
    if c["super"] and field_exists(c["super"],key,seen): return True
    for i in c["ifaces"]:
        if field_exists(i,key,seen): return True
    return False
pat=re.compile(r"(sget|sput|iget|iput)(-\w+)?\s+(\w+)(?:,\s*(\w+))?,\s*(L[^;]+;)->([^\s:]+):(\S+)")
missing=collections.Counter(); examples={}
for root in ["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]:
    for dirpath,_,names in os.walk(root):
        if "shim" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            s=open(os.path.join(dirpath,n),errors="ignore").read()
            for m in pat.finditer(s):
                kind,suffix,r1,r2,typ,name,ftyp=m.groups()
                if not typ.startswith("Landroid/"): continue
                if typ not in dev: continue
                if not field_exists(typ,name+":"+ftyp):
                    missing[(typ,name,ftyp)]+=1
                    examples.setdefault((typ,name,ftyp),m.group(0))
print("missing fields",len(missing),"sites",sum(missing.values()))
for k,c in missing.most_common(40): print(c,k,examples[k])
json.dump([list(k) for k in missing],open("logs/missing-android-fields.json","w"))
