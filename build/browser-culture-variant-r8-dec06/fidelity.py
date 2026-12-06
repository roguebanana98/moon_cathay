import json,subprocess,hashlib,sys
from pathlib import Path
sys.path.insert(0,r'H:\moon_cathay\tools')
from pack_asset_audit_io import index,read
R=Path(r'H:\moon_cathay');O=R/'build/browser-culture-variant-r8-dec06';C=json.loads((R/'config/local.json').read_text(encoding='utf-8-sig'))
name='db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review'
P=Path(r'H:\SteamLibrary\steamapps\common\Total War WARHAMMER III\data\mc_agents_of_the_moon_v74_lore_flag.pack')
h,ix=index(P);cur=read(P,ix[name])
src=Path(r'C:\Users\Admin\AppData\Local\Temp\claude\s\115532942221\scratchpad\r8-cur')/(name+'.tsv')
st=O/'fidelity.pack'
if st.exists(): st.unlink()
def cli(*a):
    p=subprocess.run([C['rpfm'],'-g','warhammer_3',*map(str,a)],capture_output=True,text=True,encoding='utf8');assert p.returncode==0,p.stdout+p.stderr
cli('pack','create','-p',st);cli('pack','add','-p',st,'-t',C['schema'],'-f',str(src)+';'+name)
h2,ix2=index(st);re=read(st,ix2[name])
print('current payload',len(cur),hashlib.sha256(cur).hexdigest());print('re-encoded     ',len(re),hashlib.sha256(re).hexdigest(),'IDENTICAL' if re==cur else 'DIFFERENT')
new=(O/'payload.bin').read_bytes();print('new payload starts with same header bytes:',new[:40]==cur[:40] if len(cur)>40 else None)
