"""Build an addon only. Never writes game data or the reference base."""
import json,subprocess,sys,shutil,datetime,xml.etree.ElementTree as ET
from packlib import *
O=ROOT/'build/release';O.mkdir(parents=True,exist_ok=True)
for tool in ['generate_data.py','generate_db.py','generate_ui.py','test.py']:
    subprocess.run([sys.executable,'-X','utf8',str(ROOT/'tools'/tool)],check=True)
base=Path(json.loads((ROOT/'config/local.json').read_text())['reference_base_path'])
before=base.stat();header,base_entries=index(base)
assert before.st_size==json.loads((ROOT/'config/reference-base.lock.json').read_text())['bytes']
payloads={p.relative_to(ROOT/'src').as_posix():p.read_bytes() for p in (ROOT/'src').rglob('*.lua') if p.is_file()}
assert not any(n.startswith('ui/') for n in payloads),'R2 must not package custom UI templates'
assert payloads and all('mc_moon_council' in n for n in payloads)
for n,b in payloads.items():
    if n.endswith('.xml'):
        tree=ET.fromstring(b);assert tree.find('hierarchy/root') is not None;assert tree.find('components') is not None
assert not set(payloads)&set(base_entries),'Addon must not overwrite original payload paths'
candidate=O/'mc_moon_council_dev.pack'
write(candidate,payloads,['mc_agents_of_the_moon_v74_lore_flag.pack'])
dbfiles=sorted((ROOT/'src/db').rglob('*.tsv'))+sorted((ROOT/'src/text').rglob('*.tsv'))
paths=[p.relative_to(ROOT/'src').as_posix()[:-4] for p in dbfiles]
assert not set(paths)&set(base_entries)
cli('pack','add','-p',candidate,'-t',SCHEMA,'-f',*[str(p)+';'+n for p,n in zip(dbfiles,paths)])
roundtrip=O/'roundtrip'
cli('pack','extract','-p',candidate,'-t',SCHEMA,'-F','db;'+str(roundtrip),'text;'+str(roundtrip))
row_count=0
for source,n in zip(dbfiles,paths):
    original=tsv(source)[1];decoded=tsv(roundtrip/(n+'.tsv'))[1]
    assert original==decoded,source;row_count+=len(original)
h,entries=index(candidate)
reserved={n for n in entries if n.endswith('.rpfm_reserved')}
if reserved:
    clean={n:read(e) for n,e in entries.items() if n not in reserved}
    write(candidate,clean,h['deps']);h,entries=index(candidate)
assert h['flags']==3 and h['deps']==['mc_agents_of_the_moon_v74_lore_flag.pack']
assert set(entries)==set(payloads)|set(paths)
for n,b in payloads.items():assert read(entries[n])==b,n
assert (base.stat().st_size,base.stat().st_mtime_ns)==(before.st_size,before.st_mtime_ns)
dest=ROOT/'dist/mc_moon_council_dev.pack'
if dest.exists():
    backup=O/('previous-'+sha(dest)[:12]+'.pack')
    if not backup.exists():shutil.copy2(dest,backup)
shutil.copy2(candidate,dest);assert sha(dest)==sha(candidate)
report={'status':'r2_crash_mitigation_ready_for_remote_test','revision':'r2-native-ui-lazy-panel','pack':str(dest),'bytes':dest.stat().st_size,'sha256':sha(dest),'payloads':len(entries),'custom_ui_payloads':0,'db_loc_rows_roundtripped':row_count,'db_tables':len(list((ROOT/'src/db').iterdir())),'dependency':h['deps'],'reference_metadata_unchanged':True,'reference_full_sha_this_build':False,'runtime_tested':False,'installed':False,'original_mod_modified':False,'tests':json.loads((ROOT/'build/test-results.json').read_text())}
(ROOT/'build/build-report.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
(ROOT/'dist/CHECKSUMS.sha256').write_text(report['sha256']+'  '+dest.name+'\n')
(ROOT/'BUILD_STATUS.json').write_text(json.dumps(dict(report,date='2026-12-06',gameplay_implemented=True,pack_built=True,gdd_version='1.3',limitations='Offline Lua/API-interface fixtures and DB/pack checks only; native UI/effects/new/old-save/MP testing pending.'),ensure_ascii=False,indent=2),encoding='utf-8')
config=json.loads((ROOT/'config/addon.json').read_text(encoding='utf-8'));config['pack_built']=True;config['proposed_save_key']='mc_moon_council_v1';(ROOT/'config/addon.json').write_text(json.dumps(config,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(report,ensure_ascii=False))
