"""Read the pinned MIT Project 11 exports as data. Independent syntactic audit.
Run python3.12 inspect_project11.py in the directory containing the decompressed .ndjson files.
This is no type checker. The inductive edges conservatively include the whole block.
All checks below are active with ordinary Python (no -O).
"""
import collections, hashlib, json
from pathlib import Path
from array import array
assert __debug__
stems = dict([["F01","AbcInequalityFields"],["F02","AbcInequalityRationals"],["F03","AbcInequalityRelative"],["F04","ArtinHolomorphy"],["F05","BogomolovMiyaokaYau"],["F06","BombieriLangConjecture"],["F07","BombieriLangHeights"],["F08","BombieriLangHypersurface"],["F09","ClassGroupsAndFields"],["F10","DedekindConjecture"],["F11","EffectiveFaltings"],["F12","EffectiveFaltingsCosets"],["F13","EffectiveMordell"],["F14","EffectiveMordellSharp"],["F15","EffectiveRidout"],["F16","EffectiveRoth"],["F17","EffectiveShafarevich"],["F18","EffectiveSubspace"],["F19","ErdosSzemeredi"],["F20","ExtendedRiemannHypothesis"],["F21","FourTermEquation"],["F22","FueterPolyaConjecture"],["F23","FueterPolyaExplicit"],["F24","HeightConjecture"],["F25","LangSilvermanConjecture"],["F26","MordellPlaneCurves"],["F27","PolynomialValues"],["F28","SerreUniformityQuestion"],["F29","ShafarevichVarieties"],["F30","SharpMordellConjecture"],["F31","SkolemPositivity"],["F32","SkolemProblem"],["F33","SzpiroConjecture"],["F34","SzpiroConjectureSharp"],["F35","TorsionConjecture"],["F36","UniformBombieriLang"],["F37","UniformMordellCount"],["F38","UniformMordellCountSharp"],["F39","VojtaConjecture"],["F40","ZilberPinkConjecture"],["F41","ZilberPinkHeights"]])
jobs = [["AbcInequalityRationals","ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d","w072955.w765667"],["ClassGroupsAndFields","cecd21ffc2ebc73ba42364bbd2c89823c972f794a545302792743b06c01f0468","w193900.w765667"],["EffectiveRoth","8f6457b4618b5fa0e899dff3e7f6b7525306bca991c72dc5439ab1883a782f82","w310549.w765667"],["EffectiveSubspace","39d9ffb04228249d6854a7ab5012ef4d5548d384713fc163a0f6da5fabe1ad5f","w546447.w765667"],["MordellPlaneCurves","e4859222e619fa6e35a748cd19c390c94eea94b0b4621c43afbd5bc103ea8f75","w363960.w765667"]]
markers = ["w439130.w398142","w439130.w873140.v942309","w439130.w873140.w053171","w403962.w233010.w854193.w014220","w403962.w233010.w854193.w378110","_private.P.M03901.#0.w403962.w233010.w854193.w986210","w439130.w564828.w747859","w403962.w233010.w854193.w483675","w403962.w233010.w854193.w970533","w439130.v285448","w439130.w873140.w586686","w439130.w873140.w070138","w403962.w233010.w854193.w430051","w439130.w319647","w439130.w873140.w794403","w439130.w230949","w072955.w685450","w072955.w118672","w072955.w765667","w193900.w765667","w310549.w765667","w546447.w765667","w363960.w765667"]
def analyze(kind, sha, stem, proof):
    path = Path(stem + 'Proved.' + kind + '.ndjson')
    with path.open('rb') as f: assert hashlib.file_digest(f,'sha256').hexdigest() == sha
    names = ['']
    atoms = {}
    decl = {}
    left = array('i', [0])
    right = array('i', [0])
    more = {}
    seen = collections.Counter()
    types = {}
    def retain(d,k,ds,others=()):
        i=d['name']
        if i in decl: raise ValueError(names[i])
        decl[i]=(k,ds,others)
        types[i]=d['type']+1
    with path.open(encoding='utf-8') as f:
        for line in f:
            rec=json.loads(line)
            if 'ie' in rec:
                idx = rec.pop('ie')+1
                assert idx==len(left)
                (key,d),=rec.items()
                a=b=0
                if key=='app': a,b=d['fn']+1,d['arg']+1
                elif key=='const': a=-d['name']
                elif key=='lam' or key=='forallE': a,b=d['type']+1,d['body']+1
                elif key=='letE':
                    a,b=d['type']+1,d['body']+1
                    more[idx]=d['value']+1
                elif key=='proj': a,b=d['struct']+1,-d['typeName']
                elif key not in ('bvar','sort','natVal','strVal'): raise ValueError(key)
                left.append(a)
                right.append(b)
            elif 'in' in rec:
                assert rec['in']==len(names)
                if 'str' in rec: d=rec['str']; t=d['str'].replace('\\','\\\\').replace('.','\\.')
                else: d=rec['num']; t='#'+str(d['i'])
                pre=names[d['pre']]
                full=pre+'.'+t if pre else t
                if full==proof or full.startswith(stem+'.'): atoms[full]=len(names)
                names.append(full)
            elif 'il' in rec: continue
            else:
                (key,d),=rec.items()
                seen[key]+=1
                if key=='meta':
                    assert d['format']['version']=='3.1.0'
                elif key=='inductive':
                    members=d['types']+d['ctors']+d['recs']
                    ds=[c['type']+1 for c in members]+[r['rhs']+1 for c in d['recs'] for r in c['rules']]
                    others=tuple(c['name'] for c in members)
                    for c in members: retain(c,key,ds,others)
                elif key in ('axiom','quot','def','thm','opaque'):
                    ds=[d['type']+1]
                    if 'value' in d:ds.append(d['value']+1)
                    retain(d,key,ds)
                else: raise ValueError(key)
    root=atoms[proof]
    def direct(i):
        assert left[i]<0 and right[i]==0 and i not in more
        return names[-left[i]]
    assert decl[root][0]=='thm'
    target=direct(types[root])
    assert target==stem+'.Statement'
    chain=[proof]
    v=root
    while decl[v][0]=='thm':
        val=decl[v][1][1]
        if left[val]>=0 or right[val] or val in more: break
        chain.append(direct(val))
        v=-left[val]
    visited=bytearray(len(left))
    used=set()
    todo=[-root]
    while todo:
        i=todo.pop()
        if i<0:
            n=-i
            if n in used: continue
            used.add(n)
            k,ds,extras=decl[n]
            todo.extend(ds)
            if extras:todo.extend(-j for j in extras if j not in used)
        elif i>0 and not visited[i]:
            visited[i]=1
            if left[i]:todo.append(left[i])
            if right[i]:todo.append(right[i])
            if i in more:todo.append(more[i])
    usednames={names[i] for i in used}
    allnames={names[i] for i in decl}
    def hits(s):
        prefixes={n.split('.')[0] for n in s}
        return [k for k,v in stems.items() if v in prefixes]
    assert len(usednames)==len(used)
    result={'file':path.name,'sha256':sha,'kind':kind,'target':target,'target_kind':decl[root][0],
        'alias_chain':chain,'expression_records':len(left)-1,'record_categories':dict(seen),
        'declaration_names':len(decl),'reachable_names':len(used),'reachable_expressions':visited.count(1),
        'axiom_records':sorted(names[i] for i in decl if decl[i][0]=='axiom'),
        'reachable_axioms':sorted(names[i] for i in used if decl[i][0]=='axiom'),
        'reachable_quotients':sorted(names[i] for i in used if decl[i][0]=='quot'),
        'original_prefixes_in_export':hits(allnames),'original_prefixes_reached':hits(usednames),
        'published_namespace_reached':sorted(n for n in usednames if n.startswith(stem+'.')),
        'markers':{t:(t in usednames) for t in markers},'root_theorem':proof,
        'root_type_constant_id':-left[types[root]]}
    print(kind,result['target'],result['alias_chain'],result['reachable_axioms'],result['original_prefixes_reached'],flush=True)
    return result

def joint_prefix():
    n=jobs[0][0]+'Proved.'
    count=size=0
    sha=hashlib.sha256()
    prev=None
    with open(n+'challenge.ndjson','rb') as a,open(n+'solution.ndjson','rb') as b:
        for x,y in zip(a,b):
            if x!=y:break
            sha.update(x)
            size+=len(x)
            count+=1
            prev=x
    assert (count,size)==(1323307,70417026)
    assert json.loads(prev)['def']['name']==94035
    assert json.loads(x)['str']['str']=='sorryAx'
    assert json.loads(y)['str']['str']=='w351061'
    return {'records':count,'bytes':size,'sha256':sha.hexdigest(),'last':json.loads(prev),
           'next_challenge':json.loads(x),'next_solution':json.loads(y)}
results=[analyze('challenge','25afb85a10b83d0eb4f2c9ed532eab0cba31e574928ab69fe2170260e068dd15',jobs[0][0],jobs[0][2])]
for stem,h,name in jobs:
    r=analyze('solution',h,stem,name)
    assert r['reachable_axioms']==['Classical.choice','Quot.sound','propext']
    results.append(r)
assert results[0]['target']==results[1]['target']
assert results[0]['root_type_constant_id']==results[1]['root_type_constant_id']==94035
assert results[1]['original_prefixes_reached']==['F02']
with open('project-11-traces.json','x',encoding='utf-8') as f:
    json.dump({'common_prefix':joint_prefix(),'traces':results},f,ensure_ascii=False,indent=2)
    f.write('\n')
