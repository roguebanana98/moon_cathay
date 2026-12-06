"""Rebuild one operational PFH5 pack, preserving every unrelated payload exactly."""
import argparse,hashlib,json,os,struct,subprocess
from datetime import datetime
from pathlib import Path
from lupa.lua51 import LuaRuntime
from pack_asset_audit_io import index,read
R=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--plan',type=Path,required=True);a=p.parse_args()
plan=json.loads(a.plan.read_text());P=Path(plan['pack']);O=a.plan.parent
assert P.name=='mc_agents_of_the_moon_v74_lore_flag.pack'
head,ix=index(P);assert head[0]==3
changes={}
for row in plan['payloads']:
 old=read(P,ix[row['target']]);assert hashlib.sha256(old).hexdigest()==row['prior_sha256']
 changes[row['target']]=Path(row['file']).read_bytes()
vm=LuaRuntime();compile=vm.eval('function(s) local f,e=loadstring(s);return f~=nil,e end')
syntax=0
for n,e in ix.items():
 if n.startswith('script/') and n.endswith('.lua'):
  ok,err=compile(changes.get(n,read(P,e)).decode('utf-8-sig'));assert ok,(n,err);syntax+=1
def closed():
 q=subprocess.run(['powershell','-NoProfile','-Command','@(Get-Process Warhammer3,launcher -ErrorAction SilentlyContinue).Count'],capture_output=True,text=True,check=True)
 assert q.stdout.strip()=='0','Game/launcher running; never terminate it'
closed();st=P.stat();launcher=Path.home()/'AppData/Roaming/The Creative Assembly/Launcher/20190104-moddata.dat';settings=launcher.read_bytes()
B=Path(os.environ['LOCALAPPDATA'])/'AulorianModBackups'/(plan.get('backup_prefix','diagnostic-v5')+'-'+datetime.now().strftime('%Y%m%d-%H%M%S'));B.mkdir(parents=True)
backup=B/P.name;h=hashlib.sha256();print('BACKUP',str(backup),flush=True)
with P.open('rb') as src,backup.open('xb') as dst:
 while b:=src.read(8*1024*1024):h.update(b);dst.write(b)
 dst.flush();os.fsync(dst.fileno())
assert h.hexdigest()==plan['expected_pack_sha256']
with backup.open('rb') as f:assert hashlib.file_digest(f,'sha256').hexdigest()==h.hexdigest()
header=bytearray(backup.open('rb').read(head[4]));at=28+len(head[2])
for n,(_,size,compressed) in ix.items():
 if n in changes:struct.pack_into('<I',header,at,len(changes[n]))
 at+=5
 end=header.index(0,at);assert header[at:end].decode().replace('\\','/')==n;at=end+1
assert at==head[4]
candidate=P.with_suffix(plan.get('incoming_suffix','.pack.v5-incoming'));assert not candidate.exists()
hashes={};whole=hashlib.sha256();print('STREAM_BUILD',str(candidate),flush=True)
with backup.open('rb') as src,candidate.open('xb') as dst:
 dst.write(header);whole.update(header)
 for n,(offset,size,compressed) in ix.items():
  if n in changes:
   b=changes[n];dst.write(b);whole.update(b);hashes[n]=hashlib.sha256(b).hexdigest()
  else:
   src.seek(offset);remaining=size;digest=hashlib.sha256()
   while remaining:
    b=src.read(min(remaining,8*1024*1024));assert b;remaining-=len(b);dst.write(b);whole.update(b);digest.update(b)
   hashes[n]=digest.hexdigest()
 dst.flush();os.fsync(dst.fileno())
newhead,newix=index(candidate);assert newhead==head and list(newix)==list(ix)
actual=hashlib.sha256();print('FULL_PAYLOAD_READBACK',flush=True)
with candidate.open('rb') as f:
 prefix=f.read(head[4]);assert prefix==header;actual.update(prefix)
 for n,(offset,size,compressed) in newix.items():
  assert f.tell()==offset and compressed==ix[n][2]
  digest=hashlib.sha256();remaining=size
  while remaining:
   b=f.read(min(remaining,8*1024*1024));assert b;remaining-=len(b);digest.update(b);actual.update(b)
  assert digest.hexdigest()==hashes[n],n
assert actual.hexdigest()==whole.hexdigest()
closed();assert launcher.read_bytes()==settings
assert (P.stat().st_size,P.stat().st_mtime_ns)==(st.st_size,st.st_mtime_ns)
os.replace(candidate,P)
report=dict(pack=str(P),bytes=P.stat().st_size,sha256=actual.hexdigest(),prior_sha256=h.hexdigest(),backup=str(backup),changed_payloads=list(changes),unchanged_payloads=len(ix)-len(changes),all_payloads_full_readback=True,lua51_syntax=syntax,launcher_unchanged=True,postpatch_engine_verified=False)
(O/'installation.json').write_text(json.dumps(report,indent=2))
for n,b in changes.items():
 target=R/'src'/n;target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(b)
for name in ['active-project-pack.json','development-base.json','latest-built-project-pack.json']:
 q=R/'src/campaign'/name;m=json.loads(q.read_text(encoding='utf-8-sig'));m.update(sha256=report['sha256'],development_base_sha256=report['sha256'],prior_sha256=report['prior_sha256'],prior_bytes=st.st_size,bytes=report['bytes'],backup=str(backup),revision=plan['revision'],latest_update=plan['revision'],audit=str(O/'installation.json'),observed_mtime_ns=P.stat().st_mtime_ns,runtime_verified=False,postpatch_engine_verified=False,game_launched=False,campaign_map_reached=False,status=plan['status'],runtime_test_status=plan['status']);q.write_text(json.dumps(m,indent=2))
print('INSTALLED',json.dumps(report),flush=True)
