"""R2 isolation pack: same controller/DB, no UI script or UI assets. Never install."""
import json
from packlib import *
source=ROOT/'dist/mc_moon_council_dev.pack';h,entries=index(source)
omit='script/campaign/mod/mc_moon_council_30_ui.lua'
assert omit in entries and not any(n.startswith('ui/') for n in entries)
contents={n:read(e) for n,e in entries.items() if n!=omit}
out=ROOT/'dist/diagnostics/mc_moon_council_diag_no_ui.pack';out.parent.mkdir(parents=True,exist_ok=True)
write(out,contents,h['deps']);hh,ee=index(out)
assert set(ee)==set(entries)-{omit} and hh['deps']==h['deps']
for n,b in contents.items():assert read(ee[n])==b
report={'status':'diagnostic_only_not_the_playable_ui_release','pack':str(out),'sha256':sha(out),'bytes':out.stat().st_size,'payloads':len(ee),'ui_script_present':False,'ui_assets_present':False,'controller_and_db_identical_to_r2':True,'enable_alone_with_base_never_with_other_council_addon':True,'runtime_tested':False}
(ROOT/'build/crash-r2/diagnostic-pack.json').write_text(json.dumps(report,indent=2))
out.with_suffix('.sha256').write_text(report['sha256']+'  '+out.name+'\n')
print(json.dumps(report))
