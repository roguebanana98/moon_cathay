"""R11 BROWSER-CARD-001 fix: remove the remaining native->private upgrade links of SECONDARY unit-granting chains,
and undo the R9 test (Moon access to the native Jade Barracks).

Cause (confirmed by R10): the Building Browser lists only the units a level adds over every level that upgrades into
it. Native->private links made each private level add nothing, so no cards were shown.

Kept on purpose: links whose native source is a PRIMARY settlement chain or a ruin (settlement_major/minor,
bastion_primary, wei_jin special settlement, *_ruin). A main building cannot be demolished, and the native chains are
disabled for Aulorians, so removing those links could leave a Moon city unable to upgrade or rebuild a ruin.
Also kept: links into private levels that grant no units (defence, walls, gems, allied outpost) - no card benefit.

Payloads (rows removed only):
  building_upgrades_junction .../zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review   (12 links)
  building_upgrades_junction .../zzzzzzzzzzzzzzzzzzz_mc_v74_migration          (3 magic tower links)
  building_culture_variants   .../zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review  (3 R9 Moon jade barracks rows)
  building_chain_availability_sets .../zzzzzzzzzzzzzzzzzzz_mc_v74_campaign_repair (1 R9 row)
"""
import json, subprocess, hashlib, sys, shutil
from pathlib import Path
sys.path.insert(0, r'H:\moon_cathay\tools')
from pack_asset_audit_io import index, read

R = Path(r'H:\moon_cathay')
O = R / 'build/browser-upgrade-edge-r11-dec07'
C = json.loads((R / 'config/local.json').read_text(encoding='utf-8-sig'))
P = Path(r'H:\SteamLibrary\steamapps\common\Total War WARHAMMER III\data\mc_agents_of_the_moon_v74_lore_flag.pack')
EXPECTED_PACK = json.loads((R / 'handoff/RELEASE.json').read_text(encoding='utf-8-sig'))['sha256']
MOON = 'cr_cth_agents_of_the_moon'
UP = 'db/building_upgrades_junction_tables/'
EDITS = {
    UP + 'zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review': [
        ('wh3_cp1_cth_special_terracotta_road', 'mc_arb_c80aee4e98b769a983'),
        ('wh3_main_cth_artillery_1', 'mc_arb_8a07e7b7e1f40cfc8d'),
        ('wh3_main_cth_artillery_2', 'mc_arb_5d7bf173f8300e1f38'),
        ('wh3_main_cth_artillery_3', 'mc_arb_5d7bf173f8300e1f38'),
        ('wh3_main_cth_celestial_1', 'mc_arb_f3f0318e30efbd7243'),
        ('wh3_main_cth_celestial_2', 'mc_arb_22599a9afebfd4bc19'),
        ('wh3_main_cth_gunners_1', 'mc_arb_ad3b912d8221fa8cf8'),
        ('wh3_main_cth_gunners_2', 'mc_arb_121d5868683f573f31'),
        ('wh3_main_cth_gunners_3', 'mc_arb_249802c6f851ac66ed'),
        ('wh3_main_cth_jade_barracks_1', 'mc_arb_054a83c301fb8f9f61'),
        ('wh3_main_cth_jade_barracks_2', 'mc_arb_5dbd6a8ee12f0910ee'),
        ('wh3_main_cth_jade_barracks_3', 'mc_arb_5b8953ec1186a7ee7e'),
    ],
    UP + 'zzzzzzzzzzzzzzzzzzz_mc_v74_migration': [
        ('wh3_main_cth_magic_tower_1', 'mc_agb_a354db62dfe16502a9'),
        ('wh3_main_cth_magic_tower_2', 'mc_agb_9bf06acebb5a5b3bde'),
        ('wh3_main_cth_magic_tower_3', 'mc_agb_7aa05ed2cc9e232cd4'),
    ],
    'db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review': [
        ('wh3_main_cth_jade_barracks_1', 'mc_aulorians', '', MOON),
        ('wh3_main_cth_jade_barracks_2', 'mc_aulorians', '', MOON),
        ('wh3_main_cth_jade_barracks_3', 'mc_aulorians', '', MOON),
    ],
    'db/building_chain_availability_sets_tables/zzzzzzzzzzzzzzzzzzz_mc_v74_campaign_repair': [
        ('wh3_main_cth_jade_barracks', 'mc_v74_complete_buildings'),
    ],
}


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
for n in EDITS:
    cli('pack', 'extract', '-p', P, '-t', C['schema'], '-f', f'{n};{cur}')

h, ix = index(P)
payloads = []
report = {}
for name, rm in EDITS.items():
    old = lines(cur / (name + '.tsv'))
    body = old[2:]
    rmset = set(rm)
    hit = [l for l in body if tuple(l.split('\t')[:len(rm[0])]) in rmset]
    assert len(hit) == len(rm), (name, len(hit), len(rm), hit)
    new = old[:2] + [l for l in body if tuple(l.split('\t')[:len(rm[0])]) not in rmset]
    auth = O / 'authored' / (name + '.tsv')
    auth.parent.mkdir(parents=True, exist_ok=True)
    auth.write_text('\n'.join(new) + '\n', encoding='utf-8')
    live = read(P, ix[name])
    out = None
    for tag, tsv in (('fid', cur / (name + '.tsv')), ('new', auth)):
        st = O / f'{tag}.pack'
        if st.exists():
            st.unlink()
        cli('pack', 'create', '-p', st)
        cli('pack', 'add', '-p', st, '-t', C['schema'], '-f', f'{tsv};{name}')
        h2, ix2 = index(st)
        b = read(st, ix2[name])
        ea, eb = guid_end(live), guid_end(b)
        assert ea == eb == 78, (ea, eb)
        if tag == 'fid':
            assert b[eb:] == live[ea:], 'fidelity mismatch ' + name
        else:
            out = live[:ea] + b[eb:]
            rt = O / 'roundtrip'
            if rt.exists():
                shutil.rmtree(rt)
            cli('pack', 'extract', '-p', st, '-t', C['schema'], '-F', f'db;{rt}')
            assert sorted(lines(rt / (name + '.tsv'))[2:]) == sorted(new[2:]), 'roundtrip mismatch ' + name
    fn = O / (name.replace('/', '__') + '.bin')
    fn.write_bytes(out)
    report[name] = {'rows_before': len(body), 'rows_after': len(new) - 2, 'removed': hit,
                    'sha256': hashlib.sha256(out).hexdigest()}
    print('OK', name, len(body), '->', len(new) - 2)
    payloads.append({'target': name, 'file': fn.as_posix(), 'prior_sha256': hashlib.sha256(live).hexdigest()})

(O / 'report.json').write_text(json.dumps(report, indent=2))
plan = {
    'revision': 'browser-upgrade-edge-r11-dec07',
    'pack': P.as_posix(),
    'expected_pack_sha256': EXPECTED_PACK,
    'backup_prefix': 'browser-upgrade-edge-r11',
    'incoming_suffix': '.pack.r11-incoming',
    'status': ('BROWSER-CARD-001 R11_FIX_INSTALLED_RUNTIME_PENDING. Cause confirmed by R10. R11 removes the remaining '
               'native->private upgrade links of secondary unit-granting chains (12+3) and undoes the R9 Moon native '
               'Jade Barracks test. Primary settlement/ruin links kept on purpose. R7 probe and CAM guard unchanged.'),
    'payloads': payloads,
}
(O / 'plan.json').write_text(json.dumps(plan, indent=2))
