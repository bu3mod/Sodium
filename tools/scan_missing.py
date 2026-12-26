
import os,re,zipfile,glob,sys,collections
sys.path.insert(0,"tools/pylib")
from androguard.core.dex import DEX
import logging
logging.disable(logging.CRITICAL)
dev=set()
for jar in glob.glob("device-framework/*.jar"):
    z=zipfile.ZipFile(jar)
    for n in z.namelist():
        if n.endswith(".dex"):
            d=DEX(z.read(n))
            for c in d.get_classes():
                dev.add(c.get_name())
print("device classes",len(dev))
roots=["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]
defined=set()
for root in roots:
    for dirpath,_,names in os.walk(root):
        for n in names:
            if n.endswith(".smali"):
                p=os.path.join(dirpath,n)
                s=open(p,errors="ignore").read(500)
                m=re.search(r"^\.class .* (L[^;]+;)",s,re.M)
                if m: defined.add(m.group(1))
print("defined",len(defined))
# scan references
methods=collections.defaultdict(set)  # type -> set of (kind,name,sig)
fields=collections.defaultdict(set)   # type -> set of (kind,name,type)
refs=set()
type_pat=re.compile(r"L(?:android|java|javax|com/android)/[^;\s\]]+;")
invoke_pat=re.compile(r"invoke-(static|virtual|interface|direct|super)(?:/range)?\s+\{[^}]*\},\s*(L[^;]+;)->([^\s(]+)(\([^)]*\)\S+)")
field_pat=re.compile(r"(sget|sput|iget|iput)(?:-\w+)?\s+\w+,\s*(?:\w+,\s*)?(L[^;]+;)->([^\s:]+):(\S+)")
for root in roots:
    for dirpath,_,names in os.walk(root):
        for n in names:
            if not n.endswith(".smali"): continue
            s=open(os.path.join(dirpath,n),errors="ignore").read()
            for m in type_pat.finditer(s):
                refs.add(m.group(0))
            for m in invoke_pat.finditer(s):
                kind,typ,name,sig=m.groups()
                if typ.startswith(("Landroid/","Ljava/","Ljavax/","Lcom/android/")):
                    methods[typ].add((kind,name,sig))
            for m in field_pat.finditer(s):
                kind,typ,name,ftyp=m.groups()
                if typ.startswith(("Landroid/","Ljava/","Ljavax/","Lcom/android/")):
                    fields[typ].add((kind,name,ftyp))
missing=sorted(t for t in refs if t not in dev and t not in defined)
print("missing referenced types",len(missing))
for t in missing: print(t, len(methods.get(t,[])), len(fields.get(t,[])))
import json
json.dump(missing,open("logs/missing-types2.json","w"))
json.dump({k:[list(x) for x in v] for k,v in methods.items() if k in missing},open("logs/missing-methods2.json","w"))
json.dump({k:[list(x) for x in v] for k,v in fields.items() if k in missing},open("logs/missing-fields2.json","w"))
