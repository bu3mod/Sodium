import zipfile,sys,os
src=sys.argv[1]; dst=sys.argv[2]
replace={}
for arg in sys.argv[3:]:
    name,path=arg.split("=",1); replace[name]=path
zin=zipfile.ZipFile(src); zout=zipfile.ZipFile(dst,"w")
seen=set()
for item in zin.infolist():
    if item.filename.startswith("META-INF/") and (item.filename.endswith((".SF",".RSA",".DSA",".EC")) or item.filename=="META-INF/MANIFEST.MF"):
        continue
    data=open(replace[item.filename],"rb").read() if item.filename in replace else zin.read(item.filename)
    seen.add(item.filename)
    zi=zipfile.ZipInfo(item.filename,date_time=item.date_time)
    zi.compress_type=item.compress_type
    zi.external_attr=item.external_attr
    zout.writestr(zi,data)
for name,path in replace.items():
    if name not in seen:
        zi=zipfile.ZipInfo(name)
        zi.compress_type=zipfile.ZIP_STORED if name.endswith(".so") else zipfile.ZIP_DEFLATED
        zout.writestr(zi,open(path,"rb").read())
zout.close(); print("wrote",dst,os.path.getsize(dst))
