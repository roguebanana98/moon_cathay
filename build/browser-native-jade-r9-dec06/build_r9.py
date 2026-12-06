"""R9 BROWSER-CARD-001 A/B: let ONLY Moon build the native Cathay Jade Barracks chain.

Two existing payloads change, rows appended only:
  1. building_culture_variants .../zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review
     +3 Moon faction-specific rows for wh3_main_cth_jade_barracks_1..3, disables=false
     (copies of the existing mc_aulorians culture rows, which stay disables=true for every other Aulorian faction).
  2. building_chain_availability_sets .../zzzzzzzzzzzzzzzzzzz_mc_v74_campaign_repair
     +1 row wh3_main_cth_jade_barracks -> mc_v74_complete_buildings.
Each new payload keeps the old table GUID header (bytes 0..82) so only the row data differs.
"""
import json, subprocess, hashlib, sys, shutil
from pathlib import Path
sys.path.insert(0, r'H:\moon_cathay\tools')
from pack_asset_audit_io import index, read

R = Path(r'H:\moon_cathay')
O = R / 'build/browser-native-jade-r9-dec06'
C = json.loads((R / 'config/local.json').read_text(encoding='utf-8-sig'))
P = Path(r'H:\SteamLibrary\steamapps\common\Total War WARHAMMER III\data\mc_agents_of_the_moon_v74_lore_flag.pack')
MOON = 'cr_cth_agents_of_the_moon'
CV = 'db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review'
AS = 'db/building_chain_availability_sets_tables/zzzzzzzzzzzzzzzzzzz_mc_v74_campaign_repair'
CV_SRC = 'db/building_culture_variants_tables/zzzzzzzz_mc_aulorians'
MARK = b'\xfc\xfd\xfe\xff'


def cli(*a):
    p = subprocess.run([C['rpfm'], '-g', 'warhammer_3', *map(str, a)], capture_output=True, text=True, encoding='utf8')
    assert p.returncode == 0, p.stdout + p.stderr
    return p.stdout


def lines(p):
    return Path(p).read_text(encoding='utf-8').rstrip('\n').split('\n')


cur = O / 'current'
if cur.exists():
    shutil.rmtree(cur)
cur.mkdir(parents=True)
for n in (CV, AS, CV_SRC):
    cli('pack', 'extract', '-p', P, '-t', C['schema'], '-f', f'{n};{cur}')

h, ix = index(P)
plan_payloads = []

# 1. culture variants: copy the three mc_aulorians jade rows as Moon-specific, enabled
src_rows = [l for l in lines(cur / (CV_SRC + '.tsv'))[2:] if l.split('\t')[0] in
            ('wh3_main_cth_jade_barracks_1', 'wh3_main_cth_jade_barracks_2', 'wh3_main_cth_jade_barracks_3')
            and l.split('\t')[1] == 'mc_aulorians']
assert len(src_rows) == 3, src_rows
cv_add = []
for l in src_rows:
    f = l.split('\t')
    assert f[3] == '' and f[6] == 'true', f
    f[3] = MOON
    f[6] = 'false'
    cv_add.append('\t'.join(f))
# 2. availability set row
as_add = ['wh3_main_cth_jade_barracks\tmc_v74_complete_buildings']

for name, add in ((CV, cv_add), (AS, as_add)):
    old = lines(cur / (name + '.tsv'))
    keys = {tuple(l.split('\t')[:4]) for l in old[2:]}
    for a in add:
        assert tuple(a.split('\t')[:4]) not in keys, ('duplicate', a)
    new = old + add
    auth = O / 'authored' / (name + '.tsv')
    auth.parent.mkdir(parents=True, exist_ok=True)
    auth.write_text('\n'.join(new) + '\n', encoding='utf-8')

    # fidelity: re-encode the unchanged current table, must equal live bytes after the GUID header
    live = read(P, ix[name])
    for tag, tsv in (('fid', cur / (name + '.tsv')), ('new', auth)):
        st = O / f'{tag}-{Path(name).name}.pack'
        if st.exists():
            st.unlink()
        cli('pack', 'create', '-p', st)
        cli('pack', 'add', '-p', st, '-t', C['schema'], '-f', f'{tsv};{name}')
        h2, ix2 = index(st)
        b = read(st, ix2[name])
        def guid_end(x):
            assert x[:4] == bytes.fromhex('fdfefcff'), x[:8].hex()
            return 6 + 2 * int.from_bytes(x[4:6], 'little')
        ea, eb = guid_end(live), guid_end(b)
        assert ea == eb == 78, (ea, eb)
        if tag == 'fid':
            assert b[eb:] == live[ea:], 'fidelity mismatch ' + name
            print('fidelity OK', name)
        else:
            out = live[:ea] + b[eb:]
            rows = len(new) - 2
            fn = O / (Path(name).name + '.bin')
            fn.write_bytes(out)
            # roundtrip new table
            rt = O / 'roundtrip'
            if rt.exists():
                shutil.rmtree(rt)
            cli('pack', 'extract', '-p', st, '-t', C['schema'], '-F', f'db;{rt}')
            r = lines(rt / (name + '.tsv'))
            assert sorted(r[2:]) == sorted(new[2:]), 'roundtrip mismatch ' + name
            print('new', name, 'rows', rows, 'bytes', len(out), hashlib.sha256(out).hexdigest())
            plan_payloads.append({'target': name, 'file': fn.as_posix(),
                                  'prior_sha256': hashlib.sha256(live).hexdigest()})

plan = {
    'revision': 'browser-native-jade-r9-dec06',
    'pack': P.as_posix(),
    'expected_pack_sha256': '9d8e431443f0654f2126c4fcc81b8a6048de8eeb9c975170f9cc25b0750976f7',
    'backup_prefix': 'browser-native-jade-r9',
    'incoming_suffix': '.pack.r9-incoming',
    'status': ('BROWSER-CARD-001 OPEN / R9_AB_TEST_INSTALLED_RUNTIME_PENDING. R9 is a TEST ONLY: Moon (only) may build '
               'the native Cathay Jade Barracks chain, to separate faction-side from private-building-side causes. '
               'R8 culture variants, R7 probe and CAM guard unchanged. Remove after the test.'),
    'payloads': plan_payloads,
}
print('added culture rows:')
for a in cv_add:
    print(' ', a)
(O / 'plan.json').write_text(json.dumps(plan, indent=2))
