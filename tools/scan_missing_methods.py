
import os,re,zipfile,glob,sys,collections,json,logging
logging.disable(logging.CRITICAL)
sys.path.insert(0,"tools/pylib")
from androguard.core.dex import DEX
dev_classes={}
for jar in glob.glob("device-framework/*.jar"):
    z=zipfile.ZipFile(jar)
    for n in z.namelist():
        if n.endswith(".dex"):
            d=DEX(z.read(n))
            for c in d.get_classes():
                name=c.get_name()
                methods=set()
                for m in c.get_methods():
                    methods.add(m.get_name()+m.get_descriptor().replace(chr(32),chr(0)[:0]))
                dev_classes[name]=dict(super=c.get_superclassname(),methods=methods,
                                       ifaces=c.get_interfaces() or [])
print("device",len(dev_classes))
def method_exists(typ,name_sig,seen=None):
    if seen is None: seen=set()
    if typ in seen: return False
    seen.add(typ)
    c=dev_classes.get(typ)
    if not c: return False
    if name_sig in c["methods"]: return True
    if c["super"] and method_exists(c["super"],name_sig,seen): return True
    for i in c["ifaces"]:
        if method_exists(i,name_sig,seen): return True
    return False
roots=["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]
invoke_pat=re.compile(r"invoke-(static|virtual|interface|direct|super)(/range)?\s+(\{[^}]*\}),\s*(L[^;]+;)->([^\s(]+)(\([^)]*\)\S+)")
# collect missing
missing={}
for root in roots:
    for dirpath,_,names in os.walk(root):
        if "shim" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            s=open(os.path.join(dirpath,n),errors="ignore").read()
            for m in invoke_pat.finditer(s):
                kind,rng,regs,typ,name,sig=m.groups()
                if not typ.startswith("Landroid/"): continue
                if typ not in dev_classes: continue  # stub generated
                if name=="<init>": continue
                if not method_exists(typ,name+sig):
                    missing[(typ,name,sig,kind=="static")]=True
print("missing android methods",len(missing))
for k in sorted(missing)[:50]: print(k)
json.dump([list(k) for k in missing],open("logs/missing-android-methods.json","w"))
