import os,re,sys
os.chdir(os.path.expanduser('.'))
# args: class:method ...
targets={}
for a in sys.argv[1:]:
    c,m=a.split(':'); targets[c]=m
def parse_methods(path):
    txt=open(path,errors='ignore').read().splitlines()
    cls=None; methods={}; cur=None
    for l in txt:
        mm=re.match(r'\.class\s+.*?(L\S+;)',l)
        if mm and cls is None: cls=mm.group(1)
        if l.startswith('.method'):
            sig=re.search(r'(\S+\([^)]*\)\S+)$',l.strip()); cur=sig.group(1) if sig else l
            methods.setdefault(cur,[])
        if cur and re.match(r'\s*\.(catch|catchall)\s',l):
            methods[cur].append(l.strip())
        if l.startswith('.end method'): cur=None
    return cls,methods
orig={}
for root in ['tmp-build/orig-apk/smali','tmp-build/orig-apk/smali_classes2']:
    for dirpath,_,fs in os.walk(root):
        for f in fs:
            if f.endswith('.smali'):
                cls,methods=parse_methods(os.path.join(dirpath,f))
                if cls: orig[cls]=(os.path.join(dirpath,f),methods)
for root in ['smali-out/smali','smali-out/smali_classes2','smali-out/smali_classes3']:
    for dirpath,_,fs in os.walk(root):
        for f in fs:
            if not f.endswith('.smali'): continue
            p=os.path.join(dirpath,f); cls,methods=parse_methods(p)
            simple=cls[1:-1].split('/')[-1] if cls else ''
            if simple not in targets: continue
            mname=targets[simple]
            # find orig method sig
            osig=[s for s in orig[cls][1] if re.search(r'\b'+re.escape(mname)+r'\(',s)]
            if not osig: print('no orig sig',cls,mname); continue
            osig=osig[0]; odirs=orig[cls][1][osig]
            lines=open(p,errors='ignore').read().splitlines(True)
            out=[]; cur=None; dir_idx=0; removed_cast=0
            i=0
            while i<len(lines):
                l=lines[i]
                if l.startswith('.method'):
                    sig=re.search(r'(\S+\([^)]*\)\S+)$',l.strip()); cur=sig.group(1) if sig else l
                    dir_idx=0
                if cur==osig and re.match(r'\s*\.(catch|catchall)\s',l):
                    # replace sequential directives: orig may have more directives than ours for same try;
                    # emit all orig directives whose try range matches this line's range, once
                    rng=re.search(r'(\{[^}]+\})',l).group(1)
                    emitted=[d for d in odirs if rng in d]
                    # only emit on first occurrence of this range in ours
                    if not any(rng in x for x in out[-30:]):
                        for d in emitted: out.append('    '+d+'\n')
                    i+=1; continue
                if cur==osig and ('castOrThrow' in l or 'move-result-object' in l and i>0 and 'castOrThrow' in lines[i-1]):
                    # drop castOrThrow invoke + its move-result; keep following check-cast? drop it too if next
                    if 'castOrThrow' in l:
                        removed_cast+=1; i+=1
                        if i<len(lines) and 'move-result-object' in lines[i]: i+=1
                        if i<len(lines) and 'check-cast' in lines[i]: i+=1
                        continue
                out.append(l)
                if l.startswith('.end method'): cur=None
                i+=1
            open(p,'w').write(''.join(out))
            print(p,osig,'orig dirs',len(odirs),'removed castOrThrow',removed_cast)
