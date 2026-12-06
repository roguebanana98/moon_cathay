import json,subprocess,hashlib,sys,shutil
from pathlib import Path
sys.path.insert(0,r'H:\moon_cathay\tools')
from pack_asset_audit_io import index,read
R=Path(r'H:\moon_cathay');O=R/'build/browser-culture-variant-r8-dec06';C=json.loads((R/'config/local.json').read_text(encoding='utf-8-sig'))
name='db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review'
def cli(*a):
    p=subprocess.run([C['rpfm'],'-g','warhammer_3',*map(str,a)],capture_output=True,text=True,encoding='utf8');assert p.returncode==0,p.stdout+p.stderr;return p.stdout
stage=O/'stage.pack'
if stage.exists(): stage.unlink()
cli('pack','create','-p',stage)
cli('pack','add','-p',stage,'-t',C['schema'],'-f',str(O/'authored'/(name+'.tsv'))+';'+name)
h,ix=index(stage);b=read(stage,ix[name]);(O/'payload.bin').write_bytes(b)
rt=O/'roundtrip'
if rt.exists(): shutil.rmtree(rt)
cli('pack','extract','-p',stage,'-t',C['schema'],'-F','db;'+str(rt))
a=(O/'authored'/(name+'.tsv')).read_text(encoding='utf-8').strip().split('\n');r=(rt/(name+'.tsv')).read_text(encoding='utf-8').strip().split('\n')
print('rows authored',len(a)-2,'roundtrip',len(r)-2,'equal',sorted(a[2:])==sorted(r[2:]))
print('payload bytes',len(b),hashlib.sha256(b).hexdigest())
