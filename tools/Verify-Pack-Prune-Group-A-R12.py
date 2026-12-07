"""R12 group A: verify the six retired model folders (+ orphan mc_zhao_v36) are unreferenced
by every OTHER payload of the current pack (byte-substring scan, ascii + utf16, / and backslash, any case)."""
import sys,json,hashlib
from pathlib import Path
sys.path.insert(0,r'H:\moon_cathay\tools')
from pack_asset_audit_io import index,read
R=Path(r'H:\moon_cathay');O=R/'build/pack-prune-r12-dec07'
P=Path(r'H:\SteamLibrary\steamapps\common\Total War WARHAMMER III\data\mc_agents_of_the_moon_v74_lore_flag.pack')
BASE='variantmeshes/wh_variantmodels/'
GROUPS=['mc_da_lien','edh','mc_mooncourt_lord','mc_da_anh_v39','mc_moonshadow_assassin','mc_da_anh','mc_zhao_v36']
_,ix=index(P)
drop={n:e for n,e in ix.items() if any(n.lower().startswith(BASE+g+'/') for g in GROUPS)}
graph=json.loads((R/'build/pack-asset-audit-dec06/asset-graph.json').read_text(encoding='utf-8'))
unr=set(graph['unreachable'])
notunr=[n for n in drop if n not in unr]
coll=graph.get('native_collisions');collset=set(coll if isinstance(coll,list) else (coll or {}).keys())
nat=[n for n in drop if n in collset]
needles=[]
for g in GROUPS:
    for sep in ('/',chr(92)):
        s=('wh_variantmodels'+sep+g+sep).lower()
        needles.append(s.encode());needles.append(s.encode('utf-16-le'))
hits={}
scanned=0
for n,e in ix.items():
    if n in drop or n.lower().endswith(('.dds','.png','.anim','.ca_vp8','.esf')):continue
    b=read(P,e).lower();scanned+=1
    for nd in needles:
        if nd in b:hits.setdefault(n,set()).add(nd.decode('utf-16-le') if b'\x00' in nd else nd.decode())
by={g:[0,0] for g in GROUPS}
for n,e in drop.items():
    g=next(g for g in GROUPS if n.lower().startswith(BASE+g+'/'));by[g][0]+=1;by[g][1]+=e[1]
rep=dict(pack_sha256_expected=json.loads((R/'handoff/RELEASE.json').read_text(encoding='utf-8-sig'))['sha256'],
 groups={g:{'files':v[0],'bytes':v[1]} for g,v in by.items()},drop_files=len(drop),drop_bytes=sum(e[1] for e in drop.values()),
 not_in_audit_unreachable=notunr,native_collisions=nat,payloads_scanned=scanned,
 external_references={k:sorted(v) for k,v in hits.items()},drop_list=sorted(drop))
(O/'verify.json').write_text(json.dumps(rep,indent=2))
print(json.dumps({k:v for k,v in rep.items() if k!='drop_list'},indent=1))
