# Aulorian lore expansion and Compact flag — handoff

User stopped this work on 2026-11-30 and requested a goal update and Git handoff
for another person to finish. Continue the original task when assigned; nothing
below means that the pending expansion has already shipped.

## Scope and baseline

Update lore wherever needed for **both** Agents of the Moon and The Ancestral
Compact using the canon at the beginning of PROJECT_GOALS.txt. Design/integrate
a red lunar military banner for Compact. Preserve shared faith in Moon Mother,
Water God and Fire God, the political rivalry, Long Vi's port/religious/cultural/
economic role, Dai Loa's military role and Compact ownership of Preenn. Barrier
origin/purpose/maker and the cause of its fall remain unknown. No new physical
barrier, civil-war script, god biography, dated catastrophe or geopolitical
event was approved.

Installed base is the same v73 filename in configured game data. Expected SHA:
`7a3a763afe53fcba96b7b19a2427e5f2d5db86f95f8ced5f72348ed7b4f076b4`.
Verify before mutation. Latest prior report is local
`build/thieu-uy-integration/integration-report.json`. Thieu Uy (Thiệu Uy, two
words) now replaces Heinrich's displayed identity/appearance, while retaining
`edh_heinrich_cb`, leader515, skills/gear/stats/startpos/refuge. Sariwa remains.
All earlier hotfixes and72 unique Aulorian CB forms are retained. Earlier
references to Heinrich/cb-duplicates as newest are historical. Runtime was
not verified: game launch was stopped by the user's physical Escape before
main-menu or battle confirmation.

## What exists and what is pending

The prior83 canon/lore entries and19 Thieu Uy name updates are in the baseline.
For this new expansion, only reconnaissance and banner design were done.
No expanded-lore DB/loc file, runtime flag set, candidate pack or deployment
has been made. Most current authored source/builders remain uncommitted local
work from earlier tasks. This handoff commit does not publish that whole tree
or the game pack. A worker on a different machine needs the matching workspace/
pack; local paths in the goal are not evidence those files exist on Git.

New reference extraction: `reference/local/aulorian-lore-flag/current/{db,text}`.
Source canon local: `src/campaign/aulorian-lore.json`. Its implementation metadata
still has an old 'retain Heinrich' phrase; update to current Thieu Uy status.

### Lore findings

- Many private Aulorian land units still point to native Cathay long/short
  descriptions. Huyen Ve still points to Yuan Bo/Jade Dragon descriptions.
  Enumerate the72 Aulorian forms and both factions' character/roster families.
  Author private description keys, corresponding historical/short DB records
  and loc; change only the text-reference fields. Do not overwrite native
  Cathay descriptions globally or change combat/recruitment.
- The pack contains224 building_culture_variants rows, including shared and
  faction-specific Aulorian variants and ships. Audit description and
  short_description bindings, add appropriate private loc aliases for culture/
  faction context, preserve other factions. Cover Long Vi, generic settlements,
  religious/economic/military buildings and shipboard institutions. Keep numeric
  gameplay text/effect tooltips accurate rather than replacing them with flavour.
- Compact's frontend_faction_leaders row currently retains Karl Franz composite
  scene/video and Empire loading art. Replace/remove that mismatched presentation
  using checked assets/static Thieu Uy portrait fallback; do not guess paths or
  substitute another character's cinematic. Check Moon's IEE frontend keys too:
  `cr_political_party_combi_cth_agents_of_the_moon` is used in existing loc.
- Audit private character/skill/ability/item/event prose mentioning Sigmar,
  the Lady, Empire, Dragon Emperor or old WWD identities. Private display aliases
  must not mutate shared native localization/gameplay. Shared functional
  descriptions are not a reason to globally rename Cathay/Empire content.
- Complete faction/race introductions, loading text, unit/character historical
  descriptions, relevant buildings, private skill flavour, trade/refuge notices
  and mechanics descriptions consistently. Preserve Thieu Uy and the mystery of
  the barrier; do not invent newly approved canon.

### Banner findings/assets

Generated masters are committed under `assets/authored/ancestral-compact/`:
`red-moon-spears-flag-v1.png` and `red-moon-spears-emblem-v1.png`, both1254-square
RGBA. The flag uses dark red cloth, red crescent, antique-gold frame and crossed
spears. The emblem is the separate moon/spears, without cloth/frame. It is an AI
design, not an extracted native texture. README records generation prompts.
Alpha still has small detached coloured speckles; inspect/clean at runtime sizes.
An earlier emblem with large red blotches was rejected and is not committed.

Current Moon flags come from IEE under `ui/flags/cr_cth_agents_of_the_moon/`.
Compact still uses shared `ui\\flags\\wh_main_emp_nordland`. Create a private
`ui/flags/mc_ancestral_compact/` and update only Compact's flags_path. Never
overwrite Nordland or Moon assets. Optional red banner/strategy colours should
not silently recolour all unit uniforms.

Observed Moon template:

| File | Size / use |
|---|---|
| mon_24.png |24x24 RGBA flag icon|
| mon_64.png |64x64 RGBA flag icon|
| mon_256.png |256x256 RGBA framed banner|
| mon_icon.png |256x256 RGBA standalone emblem|
| mon_rotated.png |112x90 RGBA angled flag|
| mon_banner.dds |256x256 standalone emblem,9mips,BC3_UNORM_SRGB/DXGI78|

Templates are local reference only at
`reference/local/aulorian-lore-flag/ui/flags/cr_cth_agents_of_the_moon/`.
`reference/local/aulorian-lore-flag/mon_banner.png` is a decoded DDS preview.
The two generated masters are not the final six runtime assets. Preserve correct
alpha, dimensions, texture compression/mips, icon readability and UV orientation.

## Completion checks

Build on the installed7a3... combined base after hash verification; preserve
non-task payloads, name/model integration and all prior hotfixes. DB/loc roundtrip,
private reference closure, flag alpha/size/mips,72-form CB uniqueness in normal
and extended modes, both35troop/6hero building-card checks, and outside-scope
payload hashes should pass. RPFM baseline is420metadata/cache warnings and
13dependency override key reports,0other categories, not 'zero diagnostics'.
Deploy only with game closed, preserve filename/load order and a backup. Do not
edit saves/native/Workshop or publish extracted assets. Confirm actual faction
select/loading/building/army-banner/character text in game; static tests are not
runtime proof. Original Compact race/territory conversion still needs a new IEE
campaign, distinct from this lore/banner update.
