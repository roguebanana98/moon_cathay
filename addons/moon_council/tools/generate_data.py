"""Compile the approved GDD tables into private Lua data (no game mutation)."""
import json
from packlib import *
D=json.loads((ROOT/'config/design.json').read_text(encoding='utf-8'))
S=json.loads((ROOT/'docs/GDD_V1_3_snapshot.json').read_text(encoding='utf-8'))['sheets']
def lua(v):
    if v is None:return 'nil'
    if isinstance(v,bool):return 'true' if v else 'false'
    if isinstance(v,(int,float)):return str(v)
    if isinstance(v,str):return json.dumps(v,ensure_ascii=False)
    if isinstance(v,list):return '{'+','.join(lua(x) for x in v)+'}'
    return '{'+','.join('['+lua(k)+']='+lua(x) for k,x in sorted(v.items()))+'}'
def rows(t):
    out={}
    for base in [ROOT/'build/db-native',ROOT/'build/reference/base']:
        for p in sorted((base/'db'/(t+'_tables')).glob('*.tsv')):
            for r in tsv(p)[1]:out[tuple(r.values())]=r
    return list(out.values())
params={k:v['value'] for k,v in D['parameters'].items()}
reps=[]
for i,r in enumerate(D['delegates']):
    reps.append({'id':('F%02d'%(i+1) if i<5 else 'C%02d'%(i-4)),'name':r[0],'initial_r':r[4],'redline':(['civilian','defence','defence','civilian','port','port','defence','civilian','civilian','defence','port'][i]),'weights':D['stance_matrix'][i][1:7]})
vectors=S['04_Lap_truong']['values'][16:22]
assert len(vectors)==6 and vectors[0][0]=='Cứu tế địa phương'
policies=[{'id':i+1,'name':r[0],'duration':r[1],'benefit':r[2],'cost':r[3],'condition':r[4],'vector':vectors[i][1:7]} for i,r in enumerate(D['policies'])]
cores={r['name']:r['id'] for r in reps[5:]}
regions={r[2]:{'name':r[0],'core':cores[r[1]],'province':r[3],'x':r[4],'y':r[5]} for r in D['core_bindings']}
levels={r['level_name']:r for r in rows('building_levels')}
chains={r['key']:r for r in rows('building_chains')}
allowed={r['building'] for r in rows('building_units_allowed') if r.get('building')}
farmchains=['wh3_main_cth_growth_yin','wh3_main_cth_growth_yang']
faithchains=['wh3_main_cth_order_yin','wh3_main_cth_order_yang','wh3_main_cth_magic_tower','mc_agc_3ca1f885f8b64cd457']
# Pinned base's three mc_agb Magic Tower levels differ from their native donors
# only in level_name/chain. Do not use superchain "worship": Cathay artillery uses it too.
for level in ['mc_agb_a354db62dfe16502a9','mc_agb_9bf06acebb5a5b3bde','mc_agb_7aa05ed2cc9e232cd4']:
    actual=levels[level]
    donor=levels['wh3_main_cth_magic_tower_'+str(int(actual['level'])+1)]
    assert {k:v for k,v in actual.items() if k not in ['level_name','chain']}=={k:v for k,v in donor.items() if k not in ['level_name','chain']}
buildings={}
for key,r in levels.items():
    c=r['chain'];kind=('farm' if c in farmchains else 'faith' if c in faithchains else 'port' if c=='wh3_main_cth_port' else 'military' if key in allowed else 'other')
    buildings[key]={'kind':kind,'tier':int(r['level'])+1,'chain':c,'primary':chains.get(c,{}).get('building_superchain')=='wh_main_sch_main_settlement'}
professional=sorted({r['unit_record'] for r in rows('unit_set_to_unit_junctions') if r['unit_set']=='mc_identity_compact_professional' and r['exclude']=='false' and r['unit_record']})
land={r['key']:r for r in rows('land_units')}
regular={r['unit']:True for r in rows('main_units') if r['caste'] not in ['lord','hero'] and r['land_unit'] in land and land[r['land_unit']]['category'] not in ['com','command'] and not any(x in r['unit'].lower() for x in ['summon','_qb_','_proxy'])}
assert len(professional)>20 and len(regions)==19
data={'params':params,'reps':reps,'policies':policies,'regions':regions,'buildings':buildings,'professional':professional,'farm_chains':farmchains,'faction':'cr_cth_agents_of_the_moon','culture':'mc_aulorians','save_key':'mc_moon_council_v1','schema':2,'quest_key':'mc_huyen_ve_quest_state_v25','da_lien_subtype':'mc_da_lien','pledges':[{'id':1,'name':'Bảo vệ địa bàn','vote':10,'duration':6},{'id':2,'name':'Xây dựng nông nghiệp','vote':15,'duration':8},{'id':3,'name':'Khôi phục công trình','vote':10,'duration':6},{'id':4,'name':'Miễn đợt huy động','vote':10,'duration':8},{'id':5,'name':'Nhượng thuế tạm thời','vote':15,'duration':6}]}
data['regular']=regular
path=ROOT/'src/script/campaign/mod/mc_moon_council_00_data.lua'
path.write_text('-- Generated from local GDD V1.3; edit source design through generate_data.py.\nmc_moon_council_data = '+lua(data)+'\n',encoding='utf-8')
(ROOT/'build/compiled-data.json').write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf-8')
print('Compiled',len(reps),'seats,',len(policies),'policies,',len(regions),'core regions,',len(buildings),'building bindings')
