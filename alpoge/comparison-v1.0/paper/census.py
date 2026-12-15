"""Census of the pinned arithmetic archive. No source is evaluated.
Place the 14 tarballs, tarballs.sha256 and statements_only.tar.gz alongside this script.
"""
from pathlib import Path
import collections, json, tarfile, hashlib, re
assert __debug__
def sha(b):return hashlib.sha256(b).hexdigest()
original=Path('statements_only.tar.gz')
assert sha(original.read_bytes())=='8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796'
with tarfile.open(original,'r:gz') as f:
    public={Path(x.name).stem:f.extractfile(x).read() for x in f if x.isfile() and x.name.endswith('.lean') and not Path(x.name).name.startswith('.')}
assert len(public)==41
idx={n:'F%02d'%(i+1) for i,n in enumerate(sorted(public))}
h={Path(n.lstrip('*')).name:d for d,n in (ln.split() for ln in Path('tarballs.sha256').read_text().splitlines() if ln.strip())}
assert len(h)==14
modules=collections.defaultdict(dict)
stats=collections.defaultdict(dict)
blocks=collections.defaultdict(dict)
heads=collections.defaultdict(set)
edges=re.compile(r'(?m)^[ \t]*(?:(?:public|private|meta|all)[ \t]+)*import[ \t]+(?:(?:all|meta)[ \t]+)*([a-zA-Z0-9._]+)[ \t]*(?:(?:--[^\n]*)?)$')
raw=re.compile(r'(?m)^[ \t]*(?:(?:public|private|meta|all)[ \t]+)*import[ \t]+.*$')
for part in range(1,15):
    archive=Path('Arithmetic_part%dof14.tar.gz'%part)
    with archive.open('rb') as b: assert hashlib.file_digest(b,'sha256').hexdigest()==h[archive.name]
    with tarfile.open(archive,'r|gz') as f:
        for x in f:
            if not x.isfile() or not x.name.endswith('.lean') or '/src/' not in x.name:continue
            base,path=x.name.split('/src/',1)
            p=Path(base).name
            name=path[:-5].replace('/','.')
            assert name not in modules[p] and x.size<16_000_000
            b=f.extractfile(x).read()
            text=b.decode('utf8')
            deps=edges.findall(text)
            if len(deps)!=len(raw.findall(text)):raise RuntimeError([p,name,[l for l in raw.findall(text) if not edges.fullmatch(l)][:4]])
            modules[p][name]=deps
            stats[p][name]=(len(text.splitlines()),sha(b),part)
            if name.startswith('Statements.'):blocks[p][name]=b
            if re.search(r'\b(?:sorry|axiom|admit)\b',text):heads[p].add(name)
def closure(p,start):
    graph=modules[p]
    seen=set()
    todo=[start]
    while todo:
        n=todo.pop()
        if n in graph and n not in seen:
            seen.add(n)
            todo.extend(graph[n])
    return seen
rows=[]
byproj={}
matches=collections.defaultdict(list)
for p,graph in sorted(modules.items()):
    for mod,b in blocks[p].items():
        n=mod.split('.')[1]
        if n in idx:
            v=public[n]
            short=re.sub(rb'(?m)^theorem statement : Statement := sorry\n\n',b'',v)
            matches[n].append({'project':p,'full':v==b,'same_without_terminal':short==b,'original_bytes':len(v),'definition_bytes':len(b),'public_sha256':sha(v),'definition_sha256':sha(b)})
    starts=sorted(k for k in graph if k.startswith('Statements.') and 'Proved' in k)
    dep=set().union(*(closure(p,k) for k in starts))
    byproj[p]=[len(dep),sum(stats[p][x][0] for x in dep),len(starts)]
    results={u:closure(p,u) for u in starts}
    for target,ds in results.items():
        name=target.split('.')[-1]
        known=[x for x in idx if name.startswith(x+'Proved')]
        row={'project':p,'target':target,'original_codes':[idx[n] for n in known],'modules':len(ds),'lines':sum(stats[p][n][0] for n in ds),
             'other_statements_modules':sorted(n for n in ds if n.startswith('Statements.') and n!=target),
             'missing':sorted(set(q for n in ds for q in graph[n] if q not in graph)),
             'lexical_flags':sorted(ds&heads[p]),'overlap':{b:len(ds&v) for b,v in results.items() if b!=target}}
        rows.append(row)
        if p=='project-11' and name=='AbcInequalityRationalsProved':
            with open('project-11-f02.tsv','x',encoding='utf8') as out:
                print('module','lines','sha256','part','imports',sep='\t',file=out)
                for n in sorted(ds):
                    print(n,*stats[p][n],','.join(graph[n]),sep='\t',file=out)
print('projects',byproj)
print('totals',len(modules),sum(a for a,_,_ in byproj.values()),sum(b for _,b,_ in byproj.values()),len(rows),len(matches),flush=True)
print('not a clean cut',[(k,v['project']) for k,z in matches.items() for v in z if not v['same_without_terminal']][:16],flush=True)
print('not decoded',[r['target'] for r in rows if not r['original_codes']][:15])
print('public files with no simple prefix',sorted(set(idx.values())-{n for r in rows for n in r['original_codes']}))
print('multi',sorted(set(t['original_codes'][0] for t in rows if t['original_codes'] and sum(z['original_codes']==t['original_codes'] for z in rows)>1)))
with open('mit-census.json','x',encoding='utf8') as f:
    json.dump({'archives':h,'codes':idx,'projects':byproj,'matches':matches,'targets':rows},f,ensure_ascii=False,indent=2,sort_keys=True)
    f.write('\n')
