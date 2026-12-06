import sys, hashlib, json
from pathlib import Path
sys.path.insert(0, r'H:\moon_cathay\tools')
from pack_asset_audit_io import index, read

O = Path(r'H:\moon_cathay\build\browser-culture-variant-r8-dec06')
name = 'db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review'
P = Path(r'H:\SteamLibrary\steamapps\common\Total War WARHAMMER III\data\mc_agents_of_the_moon_v74_lore_flag.pack')
h, ix = index(P)
a = read(P, ix[name])
n = (O / 'payload.bin').read_bytes()
m = b'\xfc\xfd\xfe\xff'
ea = a.index(m) + 4
en = n.index(m) + 4
assert ea == en == 82
out = a[:ea] + n[en:]
(O / 'payload-final.bin').write_bytes(out)
print('final', len(out), hashlib.sha256(out).hexdigest(), 'rows', int.from_bytes(out[ea+5:ea+9], 'little'))
plan = {
    "revision": "browser-culture-variant-r8-dec06",
    "pack": P.as_posix(),
    "expected_pack_sha256": "cea1bb1cb00268a10ceae7843c45b14df731e6f8b3898b8375b24e1a71f3b943",
    "backup_prefix": "browser-culture-r8",
    "incoming_suffix": ".pack.r8-incoming",
    "status": ("BROWSER-CARD-001 OPEN / R8_INSTALLED_RUNTIME_PENDING. R8 adds wh3_main_cth_cathay "
               "building_culture_variants rows (copy of the mc_aulorians row) for 55 private unit-granting "
               "buildings, mirroring the Long Vi chain that does show cards. R7 probe and CAM guard unchanged. "
               "Static/roundtrip only; engine test pending on machine 2."),
    "payloads": [{"target": name, "file": (O / 'payload-final.bin').as_posix(),
                  "prior_sha256": hashlib.sha256(a).hexdigest()}],
}
(O / 'plan.json').write_text(json.dumps(plan, indent=2))
print(json.dumps(plan['payloads'], indent=1))

