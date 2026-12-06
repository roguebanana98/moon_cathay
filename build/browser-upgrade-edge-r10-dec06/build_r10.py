"""R10 BROWSER-CARD-001 A/B: remove the 3 native->private upgrade edges of the cavalry (Corral) chain only.

Hypothesis (R9 analysis): the Building Browser lists only units a level ADDS over the levels that upgrade into it.
Every private level has a native predecessor edge whose generic units_allowed rows already grant the same
mc_aul units, so the private card list is empty. Removing the edges for one chain should make that chain show cards.

One existing payload changes, 3 rows removed, nothing else:
  db/building_upgrades_junction_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review
    wh3_main_cth_cavalry_1 -> mc_arb_609fc7bb79da16a9ac
    wh3_main_cth_cavalry_2 -> mc_arb_5ec5141f9a47ab6ad7
    wh3_main_cth_cavalry_3 -> mc_arb_e3285d3c354a36fb98
The table GUID header (bytes 0..78) of the live payload is kept.
"""
import json, subprocess, hashlib, sys, shutil
from pathlib import Path
sys.path.insert(0, r'H:\moon_cathay\tools')
from pack_asset_audit_io import index, read

R = Path(r'H:\moon_cathay')
O = R / 'build/browser-upgrade-edge-r10-dec06'
C = json.loads((R / 'config/local.json').read_text(encoding='utf-8-sig'))
P = Path(r'H:\SteamLibrary\steamapps\common\Total War WARHAMMER III\data\mc_agents_of_the_moon_v74_lore_flag.pack')
NAME = 'db/building_upgrades_junction_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review'
REMOVE = {
    ('wh3_main_cth_cavalry_1', 'mc_arb_609fc7bb79da16a9ac'),
    ('wh3_main_cth_cavalry_2', 'mc_arb_5ec5141f9a47ab6ad7'),
    ('wh3_main_cth_cavalry_3', 'mc_arb_e3285d3c354a36fb98'),
}
EXPECTED_PACK = json.loads((R / 'handoff/RELEASE.json').read_text(encoding='utf-8-sig'))['sha256']


def cli(*a):
    p = subprocess.run([C['rpfm'], '-g', 'warhammer_3', *map(str, a)], capture_output=True, text=True, encoding='utf8')
    assert p.returncode == 0, p.stdout + p.stderr


def lines(p):
    return Path(p).read_text(encoding='utf-8').rstrip('\n').split('\n')


def guid_end(x):
    assert x[:4] == bytes.fromhex('fdfefcff'), x[:8].hex()
    return 6 + 2 * int.from_bytes(x[4:6], 'little')


cur = O / 'current'
if cur.exists():
    shutil.rmtree(cur)
cur.mkdir(parents=True)
cli('pack', 'extract', '-p', P, '-t', C['schema'], '-f', f'{NAME};{cur}')
old = lines(cur / (NAME + '.tsv'))
body = old[2:]
hit = [l for l in body if tuple(l.split('\t')[:2]) in REMOVE]
assert len(hit) == 3, hit
new = old[:2] + [l for l in body if tuple(l.split('\t')[:2]) not in REMOVE]
auth = O / 'authored' / (NAME + '.tsv')
auth.parent.mkdir(parents=True, exist_ok=True)
auth.write_text('\n'.join(new) + '\n', encoding='utf-8')

h, ix = index(P)
live = read(P, ix[NAME])
out = None
for tag, tsv in (('fid', cur / (NAME + '.tsv')), ('new', auth)):
    st = O / f'{tag}.pack'
    if st.exists():
        st.unlink()
    cli('pack', 'create', '-p', st)
    cli('pack', 'add', '-p', st, '-t', C['schema'], '-f', f'{tsv};{NAME}')
    h2, ix2 = index(st)
    b = read(st, ix2[NAME])
    ea, eb = guid_end(live), guid_end(b)
    assert ea == eb == 78, (ea, eb)
    if tag == 'fid':
        assert b[eb:] == live[ea:], 'fidelity mismatch'
        print('fidelity OK')
    else:
        out = live[:ea] + b[eb:]
        rt = O / 'roundtrip'
        if rt.exists():
            shutil.rmtree(rt)
        cli('pack', 'extract', '-p', st, '-t', C['schema'], '-F', f'db;{rt}')
        r = lines(rt / (NAME + '.tsv'))
        assert sorted(r[2:]) == sorted(new[2:]), 'roundtrip mismatch'
fn = O / (Path(NAME).name + '.bin')
fn.write_bytes(out)
print('rows', len(body), '->', len(new) - 2, 'bytes', len(out), hashlib.sha256(out).hexdigest())
for l in hit:
    print('removed', l)
plan = {
    'revision': 'browser-upgrade-edge-r10-dec06',
    'pack': P.as_posix(),
    'expected_pack_sha256': EXPECTED_PACK,
    'backup_prefix': 'browser-upgrade-edge-r10',
    'incoming_suffix': '.pack.r10-incoming',
    'status': ('BROWSER-CARD-001 OPEN / R10_AB_TEST_INSTALLED_RUNTIME_PENDING. R10 removes only the 3 native->private '
               'upgrade edges of the cavalry (Corral) chain, to test whether those edges hide the private cards. '
               'R9 native Jade Barracks test, R8 culture variants, R7 probe and CAM guard unchanged.'),
    'payloads': [{'target': NAME, 'file': fn.as_posix(), 'prior_sha256': hashlib.sha256(live).hexdigest()}],
}
(O / 'plan.json').write_text(json.dumps(plan, indent=2))
