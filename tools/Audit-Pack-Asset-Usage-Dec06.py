"""Read-only size, exact-duplicate and conservative asset-reference audit.

No deletion/build/install. Unreachable is an audit candidate, never permission to
delete: implicit engine and dynamically constructed paths require runtime review.
"""
import collections,csv,hashlib,json,re,struct,subprocess,sys
from pathlib import Path
import pack_asset_audit_io as io
R=Path(__file__).resolve().parents[1];O=R/'build/pack-asset-audit-dec06';O.mkdir(parents=True,exist_ok=True)
meta=json.loads((R/'src/campaign/development-base.json').read_text(encoding='utf-8-sig'));P=Path(meta['path']);st=P.stat();head,ix=io.index(P)
reuse='--references-only' in sys.argv
previous=json.loads((O/'scan-cache.json').read_text(encoding='utf-8')) if reuse else None
if reuse:assert previous['sha256']==meta['sha256'] and previous['bytes']==st.st_size and previous['source_mtime_ns']==st.st_mtime_ns
names={n.lower():n for n in ix};assets={n for n in ix if not n.startswith(('db/','text/','script/'))}
ext=lambda n:Path(n).suffix.lower().lstrip('.') or n.split('/')[0]
stem=collections.defaultdict(set);basename=collections.defaultdict(set)
for n in assets:
    stem[Path(n).stem.lower()].add(n);basename[Path(n).name.lower()].add(n)
def norm(x):return x.lower().replace('\\','/').strip().strip('"\' ')
suffix=r'(?:rigid_model_v2|variantmeshdefinition|wsmodel|material|animpack|anim|dds|png|xml|ca_vp8|esf|bmd|meta|bone_inv_trans_mats|bin|tiles|cco|override)'
pathrx=re.compile(r'(?:variantmeshes|ui|animations|campaigns|terrain|vfx|script|audio)[/\\][^<>"\'\r\n\x00;]*?\.'+suffix+r'(?![\w.])',re.I)
filenamerx=re.compile(r'[\w.-]+\.'+suffix+r'(?![\w.])',re.I)
tokenrx=re.compile(r'[a-zA-Z0-9_./\\-]{8,}')
ascii_rx=re.compile(rb'[\x20-\x7e]{5,}')
wide_rx=re.compile(rb'(?:[\x20-\x7e]\x00){5,}')
edges=collections.defaultdict(set);reasons=collections.defaultdict(set)
def alias_targets(key):
    found=stem.get(key,())
    # Variant keys are resolved by the engine to a VMD, not every old RMV2 with
    # the same basename. The selected VMD then supplies the actual mesh path.
    if any(n.endswith('.variantmeshdefinition') for n in found):
        return [n for n in found if n.endswith('.variantmeshdefinition') or n.startswith('ui/')]
    if len(key)<8 and '.' not in key and '/' not in key:return ()
    return found
def refer(owner,text,aliases=False):
    spans=[]
    for match in pathrx.finditer(text):
        spans.append(match.span())
        key=norm(match.group());found=names.get(key)
        if found and found!=owner:edges[owner].add(found)
    # Conservative basename fallback intentionally keeps ambiguous matches.
    for match in filenamerx.finditer(text):
        if any(a<=match.start()<b for a,b in spans):continue
        for found in basename.get(match.group().lower(),()):
            if found!=owner:edges[owner].add(found)
    if aliases:
        for match in tokenrx.finditer(text):
            key=norm(match.group())
            for found in alias_targets(key):
                if found!=owner:edges[owner].add(found)
def root(n,why):reasons[n].add(why)

# Decode all local DB/loc records so model names without extensions are roots.
db={n:io.read(P,e) for n,e in ix.items() if n.startswith(('db/','text/'))}
rawix=b''.join(struct.pack('<IB',len(db[n]),0)+n.replace('/','\\').encode()+b'\0' for n in sorted(db))
with (O/'db-reference.pack').open('wb') as f:
    f.write(b'PFH5'+struct.pack('<6I',3,0,0,len(db),len(rawix),0)+rawix)
    for n in sorted(db):f.write(db[n])
c=json.loads((R/'config/local.json').read_text(encoding='utf-8-sig'))
if not reuse:
    q=subprocess.run([c['rpfm'],'-g','warhammer_3','pack','extract','-p',str(O/'db-reference.pack'),'-t',c['schema'],'-F','db;'+str(O/'decoded'),'text;'+str(O/'decoded')],capture_output=True,text=True,encoding='utf-8');assert q.returncode==0,q.stdout+q.stderr
db_rows=0
for p in (O/'decoded').rglob('*.tsv'):
    owner=p.relative_to(O/'decoded').as_posix()[:-4];root(owner,'all local DB/loc records retained conservatively')
    with p.open(encoding='utf-8-sig',newline='') as f:rows=list(csv.reader(f,delimiter='\t'))
    for row in rows[2:]:
        db_rows+=1
        for value in row:
            refer(owner,value,True)
            for found in alias_targets(norm(value)):edges[owner].add(found)
    if '/variants_tables/' in owner:
        (O/('variants-records-'+p.name)).write_text(p.read_text(encoding='utf-8-sig'),encoding='utf-8')
print('DB_ROOTS_DECODED',len(db),'rows',db_rows,flush=True)

# Scan/hash each pack payload in physical order; large texture data is not kept.
digests=collections.defaultdict(list);sizes=collections.defaultdict(lambda:[0,0]);dds=[];full=hashlib.sha256()
if reuse:
    sizes.update(previous['by_extension']);dds=json.loads((O/'dds-inventory.json').read_text(encoding='utf-8'))
    digests.update(previous['digests'])
text_ext={'xml','material','wsmodel','variantmeshdefinition','lua','cco','csv','override','meta','index'}
with P.open('rb') as f:
    full.update(f.read(head[4]))
    for n,(offset,size,compressed) in ix.items():
        assert not compressed
        typ=ext(n)
        if not reuse:sizes[typ][0]+=1;sizes[typ][1]+=size
        h=hashlib.sha256();left=size;parts=[];first=b''
        scan=typ not in {'dds','png','ca_vp8'} and not n.startswith(('db/','text/'))
        if reuse:
            if not scan:continue
            f.seek(offset)
        assert f.tell()==offset
        while left:
            b=f.read(min(left,8*1024*1024));assert b;left-=len(b)
            if not reuse:h.update(b);full.update(b)
            if not first:first=b[:148]
            if scan:parts.append(b)
        if not reuse:digests[h.hexdigest()].append(n)
        if not reuse and typ=='dds' and first[:4]==b'DDS ':
            height,width=struct.unpack_from('<II',first,12);mips=struct.unpack_from('<I',first,28)[0]
            fourcc=first[84:88].decode('ascii',errors='replace');format_id=struct.unpack_from('<I',first,128)[0] if fourcc=='DX10' and len(first)>=132 else None
            dds.append({'path':n,'bytes':size,'width':width,'height':height,'mipmaps':mips,'fourcc':fourcc,'dxgi_format':format_id})
        if scan:
            data=b''.join(parts)
            if typ in text_ext:
                refer(n,data.decode('utf-8',errors='ignore'),typ=='lua')
            else:
                for run in ascii_rx.finditer(data):
                    text=run.group().decode('ascii')
                    if '/' in text or '\\' in text or '.' in text:refer(n,text,typ in {'esf','animpack'})
                for run in wide_rx.finditer(data):refer(n,run.group().decode('utf-16le'),typ in {'esf','animpack'})
        if n.startswith(('script/','campaigns/','terrain/')):root(n,'autoload script / campaign-map resource retained')
        if typ in {'anim','animpack','meta','bone_inv_trans_mats','bin'}:root(n,'animation resource retained conservatively (implicit engine keys)')
digest=previous['sha256'] if reuse else full.hexdigest()
assert digest==meta['sha256'],'Operational pack differs from declared base'
print('PRIOR_FULL_SHA_REUSED_FOR_REFERENCE_REFINEMENT' if reuse else 'FULL_PACK_AUTHENTICATED_AND_HASHED',digest,flush=True)
io.save(O/'scan-cache.json',{'sha256':digest,'bytes':st.st_size,'source_mtime_ns':st.st_mtime_ns,'by_extension':dict(sizes),'digests':dict(digests)})
io.save(O/'dds-inventory.json',dds)

def native_names(path):
    # Boot packs may carry the PFH5 per-file timestamp flag (0x40).
    with path.open('rb') as f:
        assert f.read(4)==b'PFH5',str(path)
        flags,dc,ds,n,iz,stamp=struct.unpack('<6I',f.read(24));f.read(ds);raw=f.read(iz)
    at=0;result=set()
    for _ in range(n):
        at+=4
        if flags & 0x40:at+=4
        at+=1
        end=raw.index(0,at);result.add(raw[at:end].decode('utf-8').replace('\\','/'));at=end+1
    assert at==len(raw),(path,flags,at,len(raw))
    return result

# Any path overriding native/dependency content is retained, even without a
# local reference. Only read relevant native pack indices, never their payloads.
native_collisions={};native_packs=[]
for p in sorted(P.parent.glob('*.pack')):
    if p==P or not re.match(r'^(?:anim|boot|commontextures|data|db|models|ui|variants|vfx|warmachines)',p.name):continue
    native=native_names(p);native_packs.append(p.name)
    for key in native & ix.keys():
        root(key,'native-path override retained');native_collisions.setdefault(key,[]).append(p.name)
for p in [Path('H:/SteamLibrary/steamapps/workshop/content/1142710/2859968660/!b_mixer.pack'),Path('H:/SteamLibrary/steamapps/workshop/content/1142710/3007996493/!cr_immortal_empires_expanded.pack')]:
    if p.exists():
        _,dep=io.index(p)
        for key in dep.keys()&ix.keys():root(key,'dependency-path override retained')
# UI aliases/engine-generated card paths can be assembled without literal refs.
for n in ix:
    if n.startswith('ui/'):root(n,'UI resource retained conservatively (implicit names/localisation)')
    if n.startswith('vfx/'):root(n,'VFX library/event resource retained (implicit registration)')
    if ext(n) in {'esf','bmd','tiles','compressed_map','csc'}:root(n,'map resource retained (implicit loading)')
    if n.endswith('.rigid_model_v2'):
        sidecar=n[:-len('.rigid_model_v2')]+'.wsmodel'
        if sidecar in ix:edges[n].add(sidecar)

reachable=set(reasons);todo=list(reachable)
while todo:
    for n in edges.get(todo.pop(),()):
        if n not in reachable:reachable.add(n);todo.append(n)
incoming=collections.defaultdict(set)
for parent,children in edges.items():
    for n in children:incoming[n].add(parent)
candidates=sorted(assets-reachable)
groups=collections.defaultdict(lambda:{'files':0,'bytes':0,'unreachable_files':0,'unreachable_bytes':0,'no_incoming_files':0,'no_incoming_bytes':0})
for n in assets:
    key='/'.join(n.split('/')[:3]);g=groups[key];g['files']+=1;g['bytes']+=ix[n][1]
    if n in candidates:g['unreachable_files']+=1;g['unreachable_bytes']+=ix[n][1]
    if not incoming[n] and n not in reasons:g['no_incoming_files']+=1;g['no_incoming_bytes']+=ix[n][1]
duplicates=[]
source_sha256=digest
for content_digest,paths in digests.items():
    if len(paths)>1:
        size=ix[paths[0]][1]
        duplicates.append({'sha256':content_digest,'count':len(paths),'bytes_each':size,'redundant_bytes':size*(len(paths)-1),'paths':paths})
duplicates.sort(key=lambda x:-x['redundant_bytes'])
report={'status':'READ_ONLY_AUDIT_NOT_A_DELETION_LIST','pack':str(P),'sha256':source_sha256,'full_sha_rechecked_this_pass':not reuse,'reference_matching':'canonical paths before bare filenames; VMD-first variant aliases','bytes':st.st_size,'files':len(ix),'compressed_payloads':sum(x[2] for x in ix.values()),'by_extension':dict(sorted(sizes.items(),key=lambda x:-x[1][1])),'db_loc_rows_scanned':db_rows,'reference_edges':sum(map(len,edges.values())),'conservative_roots':len(reasons),'reachable_files':len(reachable & ix.keys()),'candidate_unreachable_files':len(candidates),'candidate_unreachable_bytes':sum(ix[n][1] for n in candidates),'candidate_no_incoming_bytes':sum(ix[n][1] for n in candidates if not incoming[n]),'duplicate_groups':len(duplicates),'duplicate_content_redundant_bytes':sum(x['redundant_bytes'] for x in duplicates),'duplicate_content_not_automatically_unused':True,'groups':dict(sorted(groups.items(),key=lambda x:-x[1]['unreachable_bytes'])),'dds_4k_plus_files':sum(max(x['width'],x['height'])>=4096 for x in dds),'dds_4k_plus_bytes':sum(x['bytes'] for x in dds if max(x['width'],x['height'])>=4096),'native_indices_scanned':native_packs,'native_collision_paths':len(native_collisions),'limitations':['DB roots include every local row, including possible dead rows: conservative over-retention.','Binary ASCII/UTF16/path/basename scan is not a complete game loader/parser.','All UI and animation resources are retained as possible implicit engine references.','Dynamic Lua path construction, native implicit links, mounted/campaign variants and external mod references require manual/runtime checks.','Do not sum duplicate redundancy and unreachable bytes: these sets overlap.','No quality/LOD reduction performed; Da Anh always-LOD0 was explicitly requested.'],'modified_pack':False,'installed':False,'runtime_tested':False}
io.save(O/'summary.json',report)
io.save(O/'exact-duplicates.json',duplicates)
io.save(O/'dds-inventory.json',dds)
io.save(O/'asset-graph.json',{'roots':{k:sorted(v) for k,v in reasons.items()},'edges':{k:sorted(v) for k,v in edges.items()},'unreachable':candidates,'native_collisions':native_collisions})
with (O/'candidates.csv').open('w',encoding='utf-8-sig',newline='') as f:
    w=csv.writer(f);w.writerow(['path','bytes','direct_incoming_count','direct_incoming_parents','classification'])
    for n in sorted(candidates,key=lambda n:-ix[n][1]):w.writerow([n,ix[n][1],len(incoming[n]),' | '.join(sorted(incoming[n])),'UNREACHABLE_CANDIDATE_NOT_PROVEN_UNUSED'])
assert (P.stat().st_size,P.stat().st_mtime_ns)==(st.st_size,st.st_mtime_ns)
print(json.dumps({k:v for k,v in report.items() if k not in {'groups','native_indices_scanned','limitations'}},ensure_ascii=False),flush=True)
