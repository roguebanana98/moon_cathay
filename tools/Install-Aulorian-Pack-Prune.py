"""Remove a verified list of payloads from the operational PFH5 pack.

Every kept payload is copied byte-for-byte and read back by SHA256; only the
pack index (entry count, index size, dropped entries) changes. Game/launcher
must be closed (never terminated here). A full backup is taken first.

Plan JSON: pack, expected_pack_sha256, revision, status, backup_dir,
backup_prefix, incoming_suffix, verify (path to verify.json with drop_list and
external_references == {}).
"""
import argparse, hashlib, json, os, struct, subprocess
from datetime import datetime
from pathlib import Path
from lupa.lua51 import LuaRuntime
from pack_asset_audit_io import index, read

R = Path(__file__).resolve().parents[1]
ap = argparse.ArgumentParser(); ap.add_argument('--plan', type=Path, required=True); a = ap.parse_args()
plan = json.loads(a.plan.read_text(encoding='utf-8')); P = Path(plan['pack']); O = a.plan.parent
assert P.name == 'mc_agents_of_the_moon_v74_lore_flag.pack'
verify = json.loads(Path(plan['verify']).read_text(encoding='utf-8'))
assert verify['external_references'] == {}, 'drop list still referenced'
assert not verify['native_collisions'], 'drop list overrides native paths'
drop = set(verify['drop_list']); assert drop

head, ix = index(P); flags, dc, deps, stamp, data_start = head
assert flags == 3, flags  # no per-entry timestamps
assert drop <= set(ix), sorted(drop - set(ix))[:5]
keep = [n for n in ix if n not in drop]

vm = LuaRuntime(); compile_ = vm.eval('function(s) local f,e=loadstring(s);return f~=nil,e end')
syntax = 0
for n in keep:
    if n.startswith('script/') and n.endswith('.lua'):
        ok, err = compile_(read(P, ix[n]).decode('utf-8-sig')); assert ok, (n, err); syntax += 1


def closed():
    q = subprocess.run(['powershell', '-NoProfile', '-Command',
                        '@(Get-Process Warhammer3,launcher -ErrorAction SilentlyContinue).Count'],
                       capture_output=True, text=True, check=True)
    assert q.stdout.strip() == '0', 'Game/launcher running; never terminate it'


closed(); st = P.stat()
launcher = Path.home() / 'AppData/Roaming/The Creative Assembly/Launcher/20190104-moddata.dat'
settings = launcher.read_bytes()
B = Path(plan['backup_dir']) / (plan['backup_prefix'] + '-' + datetime.now().strftime('%Y%m%d-%H%M%S')); B.mkdir(parents=True)
backup = B / P.name; h = hashlib.sha256(); print('BACKUP', backup, flush=True)
with P.open('rb') as src, backup.open('xb') as dst:
    while b := src.read(8 * 1024 * 1024):
        h.update(b); dst.write(b)
    dst.flush(); os.fsync(dst.fileno())
assert h.hexdigest() == plan['expected_pack_sha256'], h.hexdigest()
with backup.open('rb') as f:
    assert hashlib.file_digest(f, 'sha256').hexdigest() == h.hexdigest()

# New index: same entry encoding as source (size u32, compressed u8, name, NUL).
with backup.open('rb') as f:
    f.seek(28 + len(deps)); raw = f.read(data_start - 28 - len(deps))
entries = {}; at = 0
for n in ix:
    s = at; at += 4 + 1; end = raw.index(0, at); assert raw[at:end].decode('utf-8').replace('\\', '/') == n
    at = end + 1; entries[n] = raw[s:at]
assert at == len(raw)
newindex = b''.join(entries[n] for n in keep)
with backup.open('rb') as f:
    magic = f.read(4); fields = list(struct.unpack('<6I', f.read(24)))
assert magic == b'PFH5' and fields[3] == len(ix) and fields[4] == len(raw)
fields[3] = len(keep); fields[4] = len(newindex)
header = magic + struct.pack('<6I', *fields) + deps + newindex

candidate = P.with_suffix(plan['incoming_suffix']); assert not candidate.exists()
hashes = {}; whole = hashlib.sha256(); print('STREAM_BUILD', candidate, flush=True)
with backup.open('rb') as src, candidate.open('xb') as dst:
    dst.write(header); whole.update(header)
    for n in keep:
        offset, size, _ = ix[n]; src.seek(offset); remaining = size; d = hashlib.sha256()
        while remaining:
            b = src.read(min(remaining, 8 * 1024 * 1024)); assert b; remaining -= len(b)
            dst.write(b); whole.update(b); d.update(b)
        hashes[n] = d.hexdigest()
    dst.flush(); os.fsync(dst.fileno())

newhead, newix = index(candidate)
assert newhead[:4] == head[:4] and list(newix) == keep
assert all(newix[n][1] == ix[n][1] and newix[n][2] == ix[n][2] for n in keep)
actual = hashlib.sha256(); print('FULL_PAYLOAD_READBACK', flush=True)
with candidate.open('rb') as f:
    prefix = f.read(len(header)); assert prefix == header; actual.update(prefix)
    for n in keep:
        offset, size, _ = newix[n]; assert f.tell() == offset
        d = hashlib.sha256(); remaining = size
        while remaining:
            b = f.read(min(remaining, 8 * 1024 * 1024)); assert b; remaining -= len(b); d.update(b); actual.update(b)
        assert d.hexdigest() == hashes[n], n
assert actual.hexdigest() == whole.hexdigest()

closed(); assert launcher.read_bytes() == settings
assert (P.stat().st_size, P.stat().st_mtime_ns) == (st.st_size, st.st_mtime_ns)
os.replace(candidate, P)
report = dict(pack=str(P), bytes=P.stat().st_size, sha256=actual.hexdigest(), prior_sha256=h.hexdigest(),
              prior_bytes=st.st_size, backup=str(backup), removed_payloads=len(drop),
              removed_bytes=sum(ix[n][1] for n in drop), kept_payloads=len(keep),
              kept_payloads_byte_identical=True, all_payloads_full_readback=True, lua51_syntax=syntax,
              launcher_unchanged=True, postpatch_engine_verified=False)
(O / 'installation.json').write_text(json.dumps(report, indent=2))
for name in ['active-project-pack.json', 'development-base.json', 'latest-built-project-pack.json']:
    q = R / 'src/campaign' / name; m = json.loads(q.read_text(encoding='utf-8-sig'))
    m.update(sha256=report['sha256'], development_base_sha256=report['sha256'], prior_sha256=report['prior_sha256'],
             prior_bytes=st.st_size, bytes=report['bytes'], backup=str(backup), revision=plan['revision'],
             latest_update=plan['revision'], audit=str(O / 'installation.json'),
             observed_mtime_ns=P.stat().st_mtime_ns, runtime_verified=False, postpatch_engine_verified=False,
             game_launched=False, campaign_map_reached=False, status=plan['status'], runtime_test_status=plan['status'])
    if isinstance(m.get('index'), dict) and 'payloads' in m['index']:
        m['index']['payloads'] = len(keep)
    q.write_text(json.dumps(m, indent=2))
print('INSTALLED', json.dumps(report), flush=True)
