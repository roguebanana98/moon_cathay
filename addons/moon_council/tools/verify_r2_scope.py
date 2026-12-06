"""Compare the user-reported R1 pack with R2; verify gameplay DB stayed identical."""
import json
from packlib import *
O=ROOT/'build/crash-r2';r1=O/'backup/mc_moon_council_r1_reported_crash.pack';r2=ROOT/'dist/mc_moon_council_dev.pack'
h1,a=index(r1);h2,b=index(r2);assert h1['deps']==h2['deps']
removed=set(a)-set(b);assert removed=={'ui/mc_moon_council/'+n+'.twui.xml' for n in ['button','panel','text']}
assert not any(n.startswith('ui/') for n in b)
for suffix in ['00_data','01_effects','10_model']:
    n='script/campaign/mod/mc_moon_council_'+suffix+'.lua';assert read(a[n])==read(b[n]),n
tables=[n for n in b if n.startswith(('db/','text/'))]
for version,entries in [('r1',a),('r2',b)]:
    p=O/(version+'-records.pack');write(p,{n:read(entries[n]) for n in tables})
    cli('pack','extract','-p',p,'-t',SCHEMA,'-F','db;'+str(O/version),'text;'+str(O/version))
row_count=0
for n in tables:
    before=tsv(O/'r1'/(n+'.tsv'))[1];after=tsv(O/'r2'/(n+'.tsv'))[1]
    assert before==after,n;row_count+=len(after)
report={'r1_sha256':sha(r1),'r2_sha256':sha(r2),'removed_custom_ui':sorted(removed),'unchanged_data_effect_model_lua':True,'db_loc_semantically_identical':True,'rows_compared':row_count,'changed_runtime_scripts':['mc_moon_council_20_campaign.lua','mc_moon_council_30_ui.lua'],'root_cause_confirmed':False,'native_remote_runtime_tested':False}
(O/'scope-verification.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report))
