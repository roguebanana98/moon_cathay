"""Refine an authenticated read-only graph for implicit WSM/VFX/map loading.

Uses the existing full payload scan/hash cache; rereads DB text and the pack
index only. No second expensive texture scan, no pack modifications.
"""
import ast,collections,csv,json,re
from pathlib import Path
import pack_asset_audit_io as io
R=Path(__file__).resolve().parents[1];O=R/'build/pack-asset-audit-dec06'
load=lambda p:json.loads(p.read_text(encoding='utf-8-sig'))
report=load(O/'summary.json');cache=load(O/'scan-cache.json');graph=load(O/'asset-graph.json');meta=load(R/'src/campaign/development-base.json')
P=Path(meta['path']);st=P.stat();assert cache['sha256']==meta['sha256'] and cache['bytes']==st.st_size and cache['source_mtime_ns']==st.st_mtime_ns
_,ix=io.index(P);names={n.lower():n for n in ix};assets={n for n in ix if not n.startswith(('db/','text/','script/'))}
stem=collections.defaultdict(set);basename=collections.defaultdict(set)
for n in assets:stem[Path(n).stem.lower()].add(n);basename[Path(n).name.lower()].add(n)
edges=collections.defaultdict(set,{k:set(v) for k,v in graph['edges'].items()});reasons=collections.defaultdict(set,{k:set(v) for k,v in graph['roots'].items()})
# Reuse only this project's pure matching functions/regex assignments. Do not
# import/execute the auditor's I/O workflow or repeat its full pack scan.
tree=ast.parse((R/'tools/Audit-Pack-Asset-Usage-Dec06.py').read_text(encoding='utf-8'))
wanted={'suffix','pathrx','filenamerx','tokenrx'}
nodes=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in {'norm','alias_targets','refer','root'} or isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id in wanted for t in n.targets)]
exec(compile(ast.Module(body=nodes,type_ignores=[]),'<pure reference matchers>','exec'),globals())
compound='variantmeshes/wh_variantmodels/example/body_weighted4.xml.material'
assert pathrx.search(compound).group()==compound
assert filenamerx.search(compound).group()=='body_weighted4.xml.material'
# Material filenames frequently end in .xml.material: do not truncate at .xml.
# Reparse text resources only, reusing the already authenticated binary scan.
for n,e in ix.items():
    if not n.startswith(('db/','text/')) and Path(n).suffix.lower() in {'.xml','.material','.wsmodel','.variantmeshdefinition','.lua','.cco','.csv','.override','.meta','.index'}:
        edges[n]=set();refer(n,io.read(P,e).decode('utf-8',errors='ignore'),n.endswith('.lua'))
for file in (O/'decoded').rglob('*.tsv'):
    owner=file.relative_to(O/'decoded').as_posix()[:-4];edges[owner]=set()
    with file.open(encoding='utf-8-sig',newline='') as f:rows=list(csv.reader(f,delimiter='\t'))
    for row in rows[2:]:
        for value in row:
            refer(owner,value,True)
            for found in alias_targets(norm(value)):edges[owner].add(found)
for n in ix:
    if n.startswith('vfx/'):root(n,'VFX library/event resource retained (implicit registration)')
    if Path(n).suffix in {'.esf','.bmd','.tiles','.compressed_map','.csc'}:root(n,'map resource retained (implicit loading)')
    if n.endswith('.rigid_model_v2'):
        sidecar=n[:-len('.rigid_model_v2')]+'.wsmodel'
        if sidecar in ix:edges[n].add(sidecar)
reachable=set(reasons);todo=list(reachable)
while todo:
    for n in edges.get(todo.pop(),()):
        if n not in reachable:reachable.add(n);todo.append(n)
incoming=collections.defaultdict(set)
for owner,children in edges.items():
    for n in children:incoming[n].add(owner)
candidates=assets-reachable;groups=collections.defaultdict(lambda:{'files':0,'bytes':0,'unreachable_files':0,'unreachable_bytes':0,'no_incoming_files':0,'no_incoming_bytes':0})
for n in assets:
    key='/'.join(n.split('/')[:3]);g=groups[key];g['files']+=1;g['bytes']+=ix[n][1]
    if n in candidates:g['unreachable_files']+=1;g['unreachable_bytes']+=ix[n][1]
    if not incoming[n] and n not in reasons:g['no_incoming_files']+=1;g['no_incoming_bytes']+=ix[n][1]
report.update(sha256=cache['sha256'],full_sha_verified_in_payload_scan=True,reference_graph_refined=True,implicit_wsmodel_edges=True,implicit_vfx_and_maps_retained=True,short_generic_db_tokens_not_asset_roots=True,conservative_roots=len(reasons),reference_edges=sum(map(len,edges.values())),reachable_files=len(reachable & ix.keys()),candidate_unreachable_files=len(candidates),candidate_unreachable_bytes=sum(ix[n][1] for n in candidates),candidate_no_incoming_bytes=sum(ix[n][1] for n in candidates if not incoming[n]),groups=dict(sorted(groups.items(),key=lambda x:-x[1]['unreachable_bytes'])))
io.save(O/'summary.json',report);io.save(O/'asset-graph.json',{'roots':{k:sorted(v) for k,v in reasons.items()},'edges':{k:sorted(v) for k,v in edges.items()},'unreachable':sorted(candidates),'native_collisions':graph['native_collisions']})
with (O/'candidates.csv').open('w',encoding='utf-8-sig',newline='') as f:
    w=csv.writer(f);w.writerow(['path','bytes','direct_incoming_count','direct_incoming_parents','classification'])
    for n in sorted(candidates,key=lambda n:-ix[n][1]):w.writerow([n,ix[n][1],len(incoming[n]),' | '.join(sorted(incoming[n])),'CANDIDATE_NOT_PROVEN_UNUSED'])
assert (P.stat().st_size,P.stat().st_mtime_ns)==(st.st_size,st.st_mtime_ns)
print(json.dumps({'source_sha256':cache['sha256'],'candidate_unreachable_bytes':report['candidate_unreachable_bytes'],'candidate_files':len(candidates),'top_groups':list(report['groups'].items())[:16],'exact_content_duplicate_redundancy':report['duplicate_content_redundant_bytes']},indent=2))
