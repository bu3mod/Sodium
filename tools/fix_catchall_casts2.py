import os,re
os.chdir(os.path.expanduser('.'))
def parse(path):
    txt=open(path,errors='ignore').read().splitlines()
    cls=None; methods={}; cur=None
    for l in txt:
        m=re.match(r'\.class\s+.*?(L\S+;)',l)
        if m and cls is None: cls=m.group(1)
        if l.startswith('.method'):
            sig=re.search(r'(\S+\([^)]*\)\S+)$',l.strip()); cur=sig.group(1) if sig else l
            methods.setdefault(cur,[])
        if cur:
            m=re.match(r'\s*\.catch\s+(\S+)\s+\{[^}]+\}\s+(:\S+)',l)
            if m: methods[cur].append((m.group(2),m.group(1)))
            m=re.match(r'\s*\.catchall\s+\{[^}]+\}\s+(:\S+)',l)
            if m: methods[cur].append((m.group(1),'catchall'))
        if l.startswith('.end method'): cur=None
    return cls,methods
orig={}
for root in ['tmp-build/orig-apk/smali','tmp-build/orig-apk/smali_classes2']:
    for dirpath,_,fs in os.walk(root):
        for f in fs:
            if f.endswith('.smali'):
                cls,methods=parse(os.path.join(dirpath,f))
                if cls: orig[cls]=methods
helpers={}  # type -> name
def helper_name(t):
    if t not in helpers: helpers[t]=f'castOrThrow{len(helpers)}'
    return helpers[t]
total=0; files=0
for root in ['smali-out/smali','smali-out/smali_classes2','smali-out/smali_classes3']:
    for dirpath,_,fs in os.walk(root):
        for f in fs:
            if not f.endswith('.smali'): continue
            p=os.path.join(dirpath,f); cls,methods=parse(p)
            if cls not in orig: continue
            lines=open(p,errors='ignore').read().splitlines(True)
            out=[]; cur=None; cur_label=None; changed=0; i=0
            while i < len(lines):
                l=lines[i]
                if l.startswith('.method'):
                    sig=re.search(r'(\S+\([^)]*\)\S+)$',l.strip()); cur=sig.group(1) if sig else l
                lm=re.match(r'\s*(:\S+)\s*$',l)
                if lm: cur_label=lm.group(1)
                out.append(l)
                if 'move-exception' in l and cur and cur_label:
                    ours=[t for lab,t in methods.get(cur,[]) if lab==cur_label]
                    origts=[t for lab,t in orig[cls].get(cur,[]) if lab==cur_label and t!='catchall']
                    if 'catchall' in ours and len(set(origts))==1:
                        t=origts[0]
                        if t not in ('Ljava/lang/Throwable;','Ljava/lang/Object;'):
                            reg=l.split()[-1]
                            # consume following logThrowable and our inserted check-cast
                            j=i+1
                            if j<len(lines) and 'logThrowable' in lines[j]:
                                out.append(lines[j]); j+=1
                            if j<len(lines) and lines[j].strip()==f'check-cast {reg}, {t}':
                                j+=1  # drop plain cast
                                hn=helper_name(t)
                                out.append(f'    invoke-static {{{reg}}}, Lshim/Shim;->{hn}(Ljava/lang/Object;)Ljava/lang/Object;\n')
                                out.append(f'    move-result-object {reg}\n')
                                out.append(f'    check-cast {reg}, {t}\n')
                                changed+=1; i=j; continue
                if l.startswith('.end method'): cur=None; cur_label=None
                i+=1
            if changed:
                open(p,'w').write(''.join(out)); total+=changed; files+=1
print('converted',total,'in',files,'files; helper types',len(helpers))
# append helpers to Shim.smali (remove old castOrThrow if rerun)
sp='smali-out/smali_classes2/shim/Shim.smali'
s=open(sp).read()
s=re.sub(r'\n\.method public static castOrThrow\d+\(Ljava/lang/Object;\)Ljava/lang/Object;.*?\.end method\n','\n',s,flags=re.S)
for t,hn in helpers.items():
    s+=f'''
.method public static {hn}(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, {t}
    if-nez v0, :cast_ok_{hn}
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_{hn}
    return-object p0
.end method
'''
open(sp,'w').write(s)
print('helpers appended to Shim')
