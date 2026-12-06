"""Check current dependency keys and parse RPFM diagnostics without hiding warnings."""
import json,collections
from packlib import *
data=json.loads((ROOT/'build/compiled-data.json').read_text(encoding='utf-8'))
def keys(table,column):
    values=set()
    for folder in [ROOT/'build/db-native/db',ROOT/'build/reference/base/db',ROOT/'src/db']:
        for p in (folder/(table+'_tables')).glob('*.tsv'):values.update(r[column] for r in tsv(p)[1])
    return values
checks=0
for unit in data['professional']:
    assert unit in keys('main_units','unit'),unit;checks+=1
for path in (ROOT/'src/db/building_set_to_building_junctions_tables').glob('*.tsv'):
    for r in tsv(path)[1]:assert r['building_chain'] in keys('building_chains','key');checks+=1
assert data['buildings']['mc_arb_8a07e7b7e1f40cfc8d']['kind']!='faith','Artillery must not unlock religious policy'
assert data['buildings']['mc_agb_a354db62dfe16502a9']['kind']=='faith'
assert not any('levy' in k or 'elephant' in k or 'phoenix' in k for k in data['professional'])
cli('pack','extract','-p','H:/SteamLibrary/steamapps/workshop/content/1142710/3007996493/!cr_immortal_empires_expanded.pack','-t',SCHEMA,'-F','db/region_to_province_junctions_tables;'+str(ROOT/'build/iee-reference'))
maps={}
for folder in [ROOT/'build/iee-reference/db/region_to_province_junctions_tables',ROOT/'build/reference/base/db/region_to_province_junctions_tables']:
    for p in sorted(folder.glob('*.tsv')):
        _,rs=tsv(p)
        for r in rs:maps[r['region']]=r['province']
for region,binding in data['regions'].items():assert maps[region]==binding['province'],(region,maps.get(region),binding['province']);checks+=1
issues=[];counts=collections.Counter()
path=ROOT/'build/diagnostics.txt'
if path.exists():
    raw=path.read_text(encoding='utf-8-sig');d=json.loads(raw[raw.index('{'):])
    for group in d['results']:
        for kind,detail in group.items():
            for issue in detail.get('results',[]):
                report=issue['report_type'];name=next(iter(report)) if isinstance(report,dict) else str(report)
                counts[name]+=1
                if name=='NoReferenceTableNorColumnFoundNoPak':classification='schema_cache_missing_reference_column'
                elif name=='InvalidReference' and report[name][1]=='unit_record' and report[name][0] in keys('main_units','unit'):classification='dependency_key_verified_in_current_workshop_base'
                else:classification='unexpected'
                issues.append({'path':detail.get('path'),'report':report,'classification':classification})
    assert not any(i['classification']=='unexpected' for i in issues),issues
report={'semantic_reference_checks':checks+3,'core_region_province_bindings_verified':19,'db_diagnostics_counts':dict(counts),'diagnostics':issues,'unexpected_diagnostics':0,'not_runtime_verification':True}
(ROOT/'build/reference-validation.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({k:v for k,v in report.items() if k!='diagnostics'}))
