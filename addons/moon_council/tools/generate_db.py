"""Private effect definitions, using the installed WH3 schema and verified bindings."""
import json,csv,copy
from collections import defaultdict
from packlib import *
from generate_data import lua,rows
prefix='mc_moon_council_';T=defaultdict(list);loc={};bindings={}
N=ROOT/'build/db-native/db';data=json.loads((ROOT/'build/compiled-data.json').read_text(encoding='utf-8'))
native_effects={r['effect']:r for r in rows('effects')}
def effect(key,donor,label):
    full=prefix+key;assert donor in native_effects,donor
    T['effects'].append(dict(native_effects[donor],effect=full));loc['effects_description_'+full]=label
    matches=0
    for folder in sorted(N.glob('effect_bonus*_tables')):
        t=folder.name[:-7]
        for p in folder.glob('*.tsv'):
            for r in tsv(p)[1]:
                if r.get('effect')==donor:T[t].append(dict(r,effect=full));matches+=1
    assert matches,(key,donor)
    bindings[full]={'donor':donor,'native_junctions':matches};return full
control=effect('control','wh_main_effect_public_order_events','Control: %+n')
growth=effect('growth','wh_main_effect_province_growth_events','Growth: %+n')
tax=effect('income','wh_main_effect_economy_gdp_mod_all','Income from buildings in the selected province: %+n%')
replenish=effect('replenishment','wh_main_effect_force_all_campaign_replenishment_rate','Casualty replenishment rate: %+n% (own land armies in the selected province)')
enemy=effect('enemy_hero','wh_main_effect_agent_action_success_chance_enemy','Enemy Hero action success chance: %+n% in owned regions of this province')
capacity=effect('recruit_capacity','wh_main_effect_unit_recruitment_points','Local recruitment capacity: %+n')
untainted=effect('untainted','wh3_main_effect_corruption_reduction_commandment','Untainted influence: +2 (native corruption reduction)')
# Explicit private farm/port sets prevent construction discounts affecting unrelated buildings.
for kind in ['farm','port']:
    sk=prefix+kind
    template=rows('building_sets')[0];T['building_sets'].append(dict(template,key=sk))
    for chain in sorted({v['chain'] for v in data['buildings'].values() if v['kind']==kind}):T['building_set_to_building_junctions'].append(dict(building_chain=chain,building_level='',building_set=sk,exclude='false'))
    for suffix,bid in [('income','mod_gdp')]+([('cost','mod_cost')] if kind=='farm' else []):
        key=prefix+kind+'_'+suffix
        T['effects'].append(dict(native_effects['wh_main_effect_economy_gdp_mod_all'],effect=key,is_positive_value_good='false' if suffix=='cost' else 'true'))
        T['effect_bonus_value_building_set_junctions'].append(dict(bonus_value_id=bid,building_set=sk,effect=key))
        loc['effects_description_'+key]=kind.capitalize()+' building '+('construction cost' if suffix=='cost' else 'income')+': %+n%'
T['unit_sets'].append(dict(rows('unit_sets')[0],key=prefix+'professional',special_category='',use_unit_exp_level_range='false',min_unit_exp_level_inclusive='-1',max_unit_exp_level_inclusive='-1'))
for unit in data['professional']:T['unit_set_to_unit_junctions'].append(dict(unit_caste='',unit_category='',unit_class='',unit_record=unit,unit_set=prefix+'professional',exclude='false'))
rc=prefix+'recruit_cost';T['effects'].append(dict(native_effects['wh_main_effect_economy_gdp_mod_all'],effect=rc,is_positive_value_good='false'))
T['effect_bonus_value_ids_unit_sets'].append(dict(bonus_value_id='cost_mod',effect=rc,unit_set=prefix+'professional'));loc['effects_description_'+rc]='Recruitment cost for regular professional infantry and cavalry: %+n%'
province='province_to_province_own_unseen'
def e(k,v,scope=province):return {'key':k,'value':v,'scope':scope}
E={'1':[e(control,3),e(growth,10),e(tax,-15)],'2':[e(growth,20),e(prefix+'farm_cost',-10),e(prefix+'farm_income',-10)],'3':[e(enemy,-10,'province_to_region_own'),e(prefix+'port_income',-20)],'4':[e(capacity,1),e(rc,-10,'province_to_force_own_provincewide'),e(growth,-20)],'5':[e(tax,-10)],'6':[e(control,1),e(untainted,-2),e(tax,-10)],'tax':[e(tax,-10)]}
template=next(r for r in rows('effect_bundles') if r['key']=='wh_main_bundle_agent_action_all_failure_settlement_target')
for suffix in [*['policy_'+str(i) for i in range(1,7)],'tax','replenishment']:
    key=prefix+suffix;row=dict(template,key=key)
    T['effect_bundles'].append(row)
    name=('Moon Council: '+data['policies'][int(suffix[-1])-1]['name'] if suffix.startswith('policy_') else 'Moon Council: '+suffix)
    loc['effect_bundles_localised_title_'+key]=name;loc['effect_bundles_localised_description_'+key]='Moon Council — applies only to the selected owned province and expires on the recorded Council turn.'
for table,records in T.items():
    source=N/(table+'_tables')/'data__.tsv'
    assert source.exists(),table
    meta,_=tsv(source);header=meta[0];path='db/'+table+'_tables/'+prefix+'addon';meta[1][0]=';'.join(meta[1][0].split(';')[:2]+[path])
    dest=ROOT/'src'/(path+'.tsv');dest.parent.mkdir(parents=True,exist_ok=True)
    assert all(set(r)==set(header) for r in records),(table,header,records[0])
    with dest.open('w',encoding='utf-8',newline='') as f:csv.writer(f,delimiter='\t',quoting=csv.QUOTE_NONE,lineterminator='\n').writerows([header,meta[1]]+[[r[k] for k in header] for r in records])
p='text/db/mc_moon_council.loc';dest=ROOT/'src'/(p+'.tsv');dest.parent.mkdir(parents=True,exist_ok=True)
with dest.open('w',encoding='utf-8',newline='') as f:csv.writer(f,delimiter='\t',quoting=csv.QUOTE_NONE,lineterminator='\n').writerows([['key','text','tooltip'],['#Loc;1;'+p,'','']]+[[k,v,'true'] for k,v in sorted(loc.items())])
(ROOT/'src/script/campaign/mod/mc_moon_council_01_effects.lua').write_text('-- Private effect bindings, generated from native WH3 DB.\nmc_moon_council_data.effects='+lua(E)+'\n',encoding='utf-8')
(ROOT/'build/effect-bindings.json').write_text(json.dumps({'donors':bindings,'policies':E,'tables':{t:len(r) for t,r in T.items()},'economic_binding':'Building-income modifier, native GDP, not a flat treasury transaction.','untainted_binding':'Native commandment reduction: -2 to each supported foreign corruption influence; not a fixed percentage decay.'},ensure_ascii=False,indent=2),encoding='utf-8')
print('Generated',len(T),'private DB tables and',len(loc),'localization keys')
