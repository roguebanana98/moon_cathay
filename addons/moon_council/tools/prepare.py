import json,sys
from packlib import *
O=ROOT/'build/reference';O.mkdir(parents=True,exist_ok=True)
base=Path(json.loads((ROOT/'config/local.json').read_text())['reference_base_path'])
lock=json.loads((ROOT/'config/reference-base.lock.json').read_text())
assert base.stat().st_size==lock['bytes']
header,entries=index(base)
# Only small decoded reference payloads, never duplicate full original assets.
payloads={n:read(e) for n,e in entries.items() if n.startswith('db/') or n.startswith('script/')}
write(O/'base-reference.pack',payloads)
cli('pack','extract','-p',O/'base-reference.pack','-t',SCHEMA,'-F','db;'+str(O/'base'),'script;'+str(O/'base'))
cli('pack','extract','-p',GAME/'data/data_script.pack','-F','script;'+str(O/'native'))
tables=['effects','effect_bundles','effect_bundles_to_effects_junctions','effect_bonus_value_basic_junction','effect_bonus_value_building_chain_junctions','effect_bonus_value_unit_set_unit_junctions','effect_bonus_value_unit_sets_junctions','effect_bonus_value_building_sets_junctions','building_sets','building_set_to_building_junctions','building_chains','building_levels','building_effects_junction','building_units_allowed','building_culture_variants','region_to_province_junctions','unit_sets','unit_set_to_unit_junctions','campaign_variables']
cli('pack','extract','-p',GAME/'data/db.pack','-t',SCHEMA,'-F',*['db/'+t+'_tables;'+str(O/'native') for t in tables])
print(json.dumps({'base_payloads':len(entries),'reference_payloads':len(payloads),'dependencies':header['deps'],'reference_dir':str(O)}))
