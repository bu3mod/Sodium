import sys, collections, zipfile, glob, io
sys.path.insert(0,"tools/pylib")
from loguru import logger; logger.remove()
from androguard.core.dex import DEX
def method_refs(data):
    d=DEX(data)
    out=set()
    for m in d.get_methods():
        try:
            out.add((m.get_class_name(), m.get_name(), m.get_descriptor()))
        except Exception: pass
    return out
def defined_methods(data):
    d=DEX(data); out=set()
    for c in d.get_classes():
        for m in c.get_methods():
            out.add((c.get_name(), m.get_name(), m.get_descriptor()))
    return out
# framework defined
fw=set()
for j in glob.glob("device-framework/*.jar"):
    z=zipfile.ZipFile(j)
    for n in z.namelist():
        if n.endswith(".dex"):
            fw|=defined_methods(z.read(n))
print("framework defined methods",len(fw))
refs=set()
for p in ["chromium-1782418/x/classes.dex","chromium-1782418/x/classes2.dex"]:
    refs|=method_refs(open(p,"rb").read())
print("chromium method refs total",len(refs))
fwrefs={r for r in refs if r[0].startswith(("Landroid/","Ljava/","Ljavax/","Ldalvik/","Lcom/android/"))}
print("framework method refs",len(fwrefs))
missing=sorted(r for r in fwrefs if r not in fw)
print("missing (not defined in fw jars; incl inherited/interface false positives)",len(missing))
open("logs/missing-framework-methods.txt","w").write("\n".join(f"{c}->{n}{d}" for c,n,d in missing))
cnt=collections.Counter(c for c,n,d in missing)
for c,k in cnt.most_common(40): print(k,c)
