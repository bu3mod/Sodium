import os,re,collections
os.chdir(os.path.expanduser('.'))
def parse(path):
    txt=open(path,errors='ignore').read().splitlines()
    cls=None; methods={}; cur=None
    for l in txt:
        m=re.match(r'\.class\s+.*?(L\S+;)',l)
        if m and cls is None: cls=m.group(1)
        if l.startswith('.method'):
            sig=re.search(r'(\S+\([^)]*\)\S+)$',l.strip())
            cur=sig.group(1) if sig else l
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
print('orig classes',len(orig))
total=0; files=0; skipped=0
for root in ['smali-out/smali','smali-out/smali_classes2','smali-out/smali_classes3']:
    for dirpath,_,fs in os.walk(root):
        for f in fs:
            if not f.endswith('.smali'): continue
            p=os.path.join(dirpath,f)
            cls,methods=parse(p)
            if cls not in orig: continue
            # handler label -> orig catch types per method
            lines=open(p,errors='ignore').read().splitlines(True)
            out=[]; cur=None; cur_label=None; changed=0
            # precompute per method label->types
            for idx,l in enumerate(lines):
                out.append(l)
                if l.startswith('.method'):
                    sig=re.search(r'(\S+\([^)]*\)\S+)$',l.strip())
                    cur=sig.group(1) if sig else l
                lm=re.match(r'\s*(:\S+)\s*$',l)
                if lm: cur_label=lm.group(1)
                if 'move-exception' in l and cur and cur_label:
                    # ours catchall for this label?
                    ours=[t for lab,t in methods.get(cur,[]) if lab==cur_label]
                    origts=[t for lab,t in orig[cls].get(cur,[]) if lab==cur_label and t!='catchall']
                    if 'catchall' in ours and origts:
                        types=set(origts)
                        if len(types)==1:
                            t=types.pop()
                            if t not in ('Ljava/lang/Throwable;','Ljava/lang/Object;'):
                                reg=l.split()[-1]
                                # skip if next non-empty already check-cast same
                                nxt=''.join(lines[idx+1:idx+4])
                                if f'check-cast {reg}, {t}' not in nxt:
                                    # insert after logThrowable line if present
                                    if idx+1 < len(lines) and 'logThrowable' in lines[idx+1]:
                                        out.append(lines[idx+1]); lines[idx+1]=''
                                    out.append(f'    check-cast {reg}, {t}\n'); changed+=1
                        else:
                            skipped+=1
                if l.startswith('.end method'): cur=None; cur_label=None
            if changed:
                open(p,'w').write(''.join(out)); total+=changed; files+=1
print('inserted',total,'in',files,'files; skipped multi-type',skipped)
