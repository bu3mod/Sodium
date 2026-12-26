import os,re,sys
# mappings: (class, name, descriptor) -> shim method name (same name default)
MAPS=[
 ("Landroid/content/pm/PackageInfo;","getLongVersionCode","()J"),
 ("Landroid/content/Context;","getDataDir","()Ljava/io/File;"),
 ("Landroid/content/Context;","getNoBackupFilesDir","()Ljava/io/File;"),
 ("Landroid/content/Context;","getCodeCacheDir","()Ljava/io/File;"),
 ("Landroid/content/Context;","createDeviceProtectedStorageContext","()Landroid/content/Context;"),
 ("Landroid/content/Context;","checkSelfPermission","(Ljava/lang/String;)I"),
 ("Landroid/content/Context;","getColor","(I)I"),
 ("Landroid/content/Context;","getColorStateList","(I)Landroid/content/res/ColorStateList;"),
 ("Landroid/content/Context;","getDrawable","(I)Landroid/graphics/drawable/Drawable;"),
]
total=0
for root in ["smali-out/smali","smali-out/smali_classes2"]:
    for dirpath,_,files in os.walk(root):
        if "/shim" in dirpath: continue
        for fn in files:
            if not fn.endswith(".smali"): continue
            p=os.path.join(dirpath,fn)
            s=open(p,errors="ignore").read(); orig=s
            for cls,name,desc in MAPS:
                newdesc="("+cls+desc[1:]
                pat=re.compile(r"invoke-(?:virtual|interface|super|direct)(/range)? (\{[^}]*\}), "+re.escape(cls)+"->"+name+re.escape(desc))
                s,n=pat.subn(lambda m: "invoke-static"+(m.group(1) or "")+" "+m.group(2)+", Lshim/Shim;->"+name+newdesc, s)
                total+=n
            if s!=orig: open(p,"w").write(s)
print("rewritten",total)
