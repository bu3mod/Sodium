import os,re,shutil
os.chdir(os.path.expanduser('.'))
bak='tmp-build/v113-smali-backup'
os.makedirs(bak,exist_ok=True)
def edit(path,fn):
    s=open(path,errors='ignore').read(); s2=fn(s)
    if s2!=s:
        dst=os.path.join(bak,path.replace('/','_'))
        if not os.path.exists(dst): shutil.copy(path,dst)
        open(path,'w').write(s2); print('edited',path)
    return s2
def walk():
    for root,dirs,fs in os.walk('smali-out'):
        if 'build' in root: continue
        for f in fs:
            if f.endswith('.smali'): yield os.path.join(root,f)

# 1. Shim display signatures -> concrete stub types; call sites invoke-virtual->static
edit('smali-out/smali_classes2/shim/Shim.smali',lambda s:s
  .replace('displayGetMode(Ljava/lang/Object;)Ljava/lang/Object;','displayGetMode(Ljava/lang/Object;)Landroid/view/Display$Mode;')
  .replace('displayGetSupportedModes(Ljava/lang/Object;)Ljava/lang/Object;','displayGetSupportedModes(Ljava/lang/Object;)[Landroid/view/Display$Mode;'))
for p in walk():
    edit(p,lambda s:s
      .replace('Lshim/Shim;->displayGetMode(Ljava/lang/Object;)Ljava/lang/Object;','Lshim/Shim;->displayGetMode(Ljava/lang/Object;)Landroid/view/Display$Mode;')
      .replace('Lshim/Shim;->displayGetSupportedModes(Ljava/lang/Object;)Ljava/lang/Object;','Lshim/Shim;->displayGetSupportedModes(Ljava/lang/Object;)[Landroid/view/Display$Mode;')
      .replace('invoke-virtual {v13}, Lshim/Shim;->display','invoke-static {v13}, Lshim/Shim;->display')
      .replace('invoke-virtual {p1}, Lshim/Shim;->display','invoke-static {p1}, Lshim/Shim;->display'))

# 2. be3: remove shimnet debug block clobbering v0/p0
def fix_be3(s):
    pat=re.compile(r'    move-object p0, v2\n.*?    move-object v2, p0\n',re.S)
    return pat.sub('',s)
edit('smali-out/smali_classes2/be3.smali',fix_be3)

# 3. RecordingCanvas stub extends Canvas
def fix_rc(s):
    s=s.replace('.super Ljava/lang/Object;','.super Landroid/graphics/Canvas;',1)
    s=s.replace('invoke-direct {p0}, Ljava/lang/Object;-><init>()V','invoke-direct {p0}, Landroid/graphics/Canvas;-><init>()V',1)
    return s
edit('smali-out/smali_classes2/android/graphics/RecordingCanvas.smali',fix_rc)

# 4. SigninManager interface -> abstract class; impl extends; invoke-interface->virtual
edit('smali-out/smali_classes2/org/chromium/chrome/browser/signin/services/SigninManager.smali',
     lambda s:s.replace('.class public interface abstract','.class public abstract',1))
def fix_impl(s):
    s=s.replace('.super Ljava/lang/Object;','.super Lorg/chromium/chrome/browser/signin/services/SigninManager;',1)
    s=s.replace('.implements Lorg/chromium/chrome/browser/signin/services/SigninManager;\n','')
    # constructor super call
    s=s.replace('invoke-direct {p0}, Ljava/lang/Object;-><init>()V',
                'invoke-direct {p0}, Lorg/chromium/chrome/browser/signin/services/SigninManager;-><init>()V',1)
    return s
edit('smali-out/smali/org/chromium/chrome/browser/signin/services/SigninManagerImpl.smali',fix_impl)
# SigninManager needs a constructor
def add_ctor(s):
    if '<init>()V' in s: return s
    ctor='\n.method public constructor <init>()V\n    .locals 0\n    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n    return-void\n.end method\n'
    return s.replace('# virtual methods',ctor+'\n# virtual methods',1)
edit('smali-out/smali_classes2/org/chromium/chrome/browser/signin/services/SigninManager.smali',add_ctor)
for p in walk():
    edit(p,lambda s:re.sub(r'invoke-interface(/range)? (\{[^}]+\}), Lorg/chromium/chrome/browser/signin/services/SigninManager;->',
                            r'invoke-virtual\1 \2, Lorg/chromium/chrome/browser/signin/services/SigninManager;->',s))

# 5. Interface stub impls + Shim2/TextClassificationManager fixes
impls={
 'ShimAttachedSurfaceControl':('Landroid/view/AttachedSurfaceControl;','smali-out/smali_classes2/android/view/AttachedSurfaceControl.smali'),
 'ShimOnBackInvokedDispatcher':('Landroid/window/OnBackInvokedDispatcher;','smali-out/smali_classes2/android/window/OnBackInvokedDispatcher.smali'),
 'ShimWindowInsetsController':('Landroid/view/WindowInsetsController;','smali-out/smali_classes2/android/view/WindowInsetsController.smali'),
}
def default_body(ret):
    if ret=='V': return '    return-void\n'
    if ret in ('Z','B','C','S','I','F'): return '    const/4 v0, 0x0\n    return v0\n'
    if ret in ('J','D'): return '    const-wide/16 v0, 0x0\n    return-wide v0\n'
    return '    const/4 v0, 0x0\n    return-object v0\n'
for name,(iface,src) in impls.items():
    txt=open(src).read()
    methods=re.findall(r'^\.method public abstract (\S+)\(([^)]*)\)(\S+)$',txt,re.M)
    out=[f'.class public final Lshim/{name};','.super Ljava/lang/Object;',f'.implements {iface}','',
         '.method public constructor <init>()V','    .locals 0',
         '    invoke-direct {p0}, Ljava/lang/Object;-><init>()V','    return-void','.end method','']
    for mname,args,ret in methods:
        out.append(f'.method public {mname}({args}){ret}')
        out.append('    .locals 2')
        out.append(default_body(ret).rstrip())
        out.append('.end method'); out.append('')
    path=f'smali-out/smali_classes2/shim/{name}.smali'
    open(path,'w').write('\n'.join(out)); print('created',path,methods)

def fix_shim2(s):
    for name,(iface,_) in impls.items():
        s=s.replace(f'new-instance v0, {iface}',f'new-instance v0, Lshim/{name};')
        s=s.replace(f'invoke-direct {{v0}}, {iface}-><init>()V',f'invoke-direct {{v0}}, Lshim/{name};-><init>()V')
    s=s.replace('''    new-instance v0, Landroid/view/textclassifier/TextClassifier;
    invoke-direct {v0}, Landroid/view/textclassifier/TextClassifier;-><init>()V''',
    '    sget-object v0, Landroid/view/textclassifier/TextClassifier;->NO_OP:Landroid/view/textclassifier/TextClassifier;')
    return s
edit('smali-out/smali_classes2/shim/Shim2.smali',fix_shim2)
edit('smali-out/smali_classes2/android/view/textclassifier/TextClassificationManager.smali',fix_shim2)
print('done')
