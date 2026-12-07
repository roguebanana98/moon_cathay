- PACK PRUNE R12 GROUP A (2026-12-07): user approved group A only. Removed 380 payloads/628396347 bytes of retired model folders variantmeshes/wh_variantmodels/{mc_da_lien (Neferata), edh, mc_mooncourt_lord, mc_da_anh_v39, mc_moonshadow_assassin, mc_da_anh, mc_zhao_v36}; current VMDs use mc_four_models / mc_da_lien_soboro / mc_da_lien_v40 / mc_compact_thieu_uy. Byte scan of all 2939 other non-texture payloads (ascii+utf16, both slashes) found 0 references; no native path collisions. Index-only rewrite, 5163 kept payloads byte-identical to R11 with full readback, Lua51 57 PASS, RPFM opens. Installed same-name pack 2829783026 bytes SHA256 a9111e3275faf72d06a8f818a833ad95097e9f5e1f60fad5f13c1884b6e285cc; R11 backup H:\AulorianModBackups\pack-prune-r12-20261207-095335 (backup on H, C nearly full). Released as R12 with R11-b checklist merged; engine NOT verified. Groups B (~263MB) and C (duplicates ~437MB) NOT done; still no texture/LOD reduction. Tool tools/Install-Aulorian-Pack-Prune.py (generic drop-list installer); evidence build/pack-prune-r12-dec07.

- TWO-MACHINE LOOP (2026-12-06): user requires machine 1 (this, fixes) / machine 2 (tests on real hardware). Machine 2 pulls Git + gets the pack ONLY from Workshop item 3848934392, verifies its SHA256 against handoff/RELEASE.json (May2-Bat-Dau-Test.cmd), tests with watcher, records PASS/FAIL + evidence and pushes (May2-Ket-Thuc-Test.cmd). Machine 1: tools/Get-Test-Results.ps1 to read results BEFORE fixing; after a fix write handoff/FIXES.md "## R<n>" (what/where/how/limits) + handoff/next-release.json (fixes+checklist), run tools/Publish-Fix-Release.ps1 -UseGhCredential, upload via CA Launcher Update, then tools/Confirm-Workshop-Release.ps1 -UseGhCredential. Release names R7, R8...; R7 = browser probe pack cea1bb1c.... Status/FIXES/AGENTS/GOALS use merge=union. -UseGhCredential: Git Credential Manager here is an account without write access; gh CLI login is the repo owner, used per command only. Tests: tools/tests/two-machine-handoff.tests.ps1 (23) + aulorian-watcher.tests.ps1 (36), offline only. docs/TWO-MACHINE-WORKFLOW.md.

- BROWSER-CARD-001 R7 PROBE (2026-12-06): user cannot run game on this machine; tests on another PC, results must land in AULORIAN_BUG_STATUS.txt. Installed same-name pack 3458210296 bytes SHA256 cea1bb1cb00268a10ceae7843c45b14df731e6f8b3898b8375b24e1a71f3b943; only QA runtime Lua changed: D5/D6 tracing removed, CAM guard rule kept, read-only [MC_BROWSER_PROBE] UnitList probe added. Watcher records each probe run as BROWSER_PROBE AUTO TEST REPORT. Backup C:\Users\Admin\AppData\Local\AulorianModBackups\browser-probe-r7-20261206-174355. Workshop still OLD e9c1a6f2...; not engine-verified. User authorized Git push of handoff files for this; no Workshop upload. docs/BUILDING-BROWSER-UNITLIST-PROBE-DEC06.md; build/browser-unitlist-probe-dec06.

- READ-ONLY TOTAL PACK ASSET AUDIT (2026-12-06): user asks whether unused material bloats >3GB mod. Audited current uploaded pack3458204574bytes/5543payloads SHAebd4661721f7a23b4d5bb14abdc80e6d8e71e60e52e84fbdfeeb5f92d389e917; full source hash/read-only stability PASS. DDS2892242732bytes, RMV2400502132bytes; graphics dominate. Refined conservative graph (full compound .xml.material paths, VMD aliases, RMV→WSModel, native/dependency overrides, implicit UI/animation/VFX/maps retained) identifies716files/891288771bytes as CANDIDATES ONLY, NOTsafe deletion list. Exact hash315groups/500050757redundant bytes; overlaps candidates, do not add or remove without redirecting refs. Large old mc_da_lien/edh/mc_mooncourt_lord/mc_da_anh_v39/mc_da_anh groups need manual/runtime verification. Actual DaLien VMD uses mc_four_models/da_lien, DaAnh uses mc_da_lien_soboro; folder names alone unreliable, mc_da_lien_v40 retains reachable assets. No asset deletion/source gameplay/pack build/install/launcher/save/Steam/Git/LFS mutation authorized/performed. No runtime test. Docs PACK-ASSET-USAGE-AUDIT-DEC06.md; tools/Audit-Pack-Asset-Usage-Dec06.py and Finalize-Pack-Asset-Audit-Dec06.py; build/pack-asset-audit-dec06 reports. Keep current total pack/base/hash unchanged; do not auto-prune or reduce textures/LOD.

- STEAM WORKSHOP TOTAL PACK UPLOADED (2026-12-06): user renewed upload request, superseding earlier pause. Existing item3848934392 Aulorians(v74) updated through official CA Launcher native UPDATE action; observed explicit successful-upload notice. Source current total pack 3458204574bytes SHA256 ebd4661721f7a23b4d5bb14abdc80e6d8e71e60e52e84fbdfeeb5f92d389e917, full source SHA rechecked before upload. Includes Building Browser repair + Compact living attrition immunity + Lord Magistrate Yin/Yang permissions + locked Fleet Admiral UI tab; Council addon EXCLUDED. Public Steam GetPublishedFileDetails API confirms item/app/title, update 2026-12-06T07:23:34+07:00, public visibility0, file_size 3458743630 exactly pack+existingpreview539056bytes. Remote full SHA NOTverified, no claim of game/runtime test. No title/description/visibility edits, no game/save/mod-order changes made; launcher opened successfully without old remote-session disconnect warning. src/campaign current base/hash retained, publication metadata appended; pinned parent manifest remains historical, no new download/pin in this task. Evidence build/workshop-upload-fleet-tab-dec06/upload-request.json and workshop-api-verification.json. All multiplayer participants must finish Steam download and use matching pack/dependencies before test. No Git/LFS push.

- FLEET ADMIRAL LOCKED TAB DIRECT TOTAL PACK (2026-12-06): user explicitly requests tab visible even before recruitment eligibility. Added one private UI-only Lua to current same-name operational pack, 3458204574bytes SHA256 ebd4661721f7a23b4d5bb14abdc80e6d8e71e60e52e84fbdfeeb5f92d389e917; parent86a32060... preserves Compact attrition immunity/Magistrate two-byte permission fix and Building Browser repair. Shows disabled native-template Fleet Admiral placeholder only if real visible native Fleet category absent, Moon+Compact local players, lord panel only; no duplicate when native category exists, explanatory port/candidate tooltip, no click/recruit handler. NO spawn/pool/restriction/port gate/DB/stat/skill edits; all5542oldpayloads byteexact via full reverse-SHA reconstruction. No custom XML/native template override. Cached local faction initialized first tick only; UI readiness checks and epoch cancel on close/destroy, no persistent UIC handles or CharacterSelected listener.31Lua51 fixture assertions PASS incl lifecycle/duplicates/foreign/hero exclusions, NOTengine proof. Full backup C:\Users\Admin\AppData\Local\AulorianModBackups\fleet-locked-tab-20261206-063341\mc_agents_of_the_moon_v74_lore_flag.pack; candidate SSD SHA and incoming full SHA readback PASS, atomic rename + installed new-payload readback; no full post-rename SHA reread claimed. FLEET-UI-001 INSTALLED_UI_RUNTIME_PENDING. Extend current data pack, not older checkpoint. docs/FLEET-LOCKED-RECRUITMENT-TAB-DEC06.md; tools/Install-Fleet-Locked-Tab-Dec06.py. No game/launcher/save/Workshop/Council/Git/LFS changes; Steam upload stays paused.

- COMPACT MULTIPLAYER DIRECT PACK REPAIR (2026-12-06): User reports character-only attrition and missing lord tabs. COMPACT-ATTRITION-001 DATA_PATCH_INSTALLED_RUNTIME_PENDING: native/IEE living-faction immunity non_vampire_territory exists for Moon but absent for Compact; added exactly one faction-immunity row for Compact, no ordinary attrition/HP/undead battle kit changes. Original 5541 payloads verified exact through full output reverse-SHA reconstruction. COMPACT-RECRUITMENT-001 DATA_PATCH_INSTALLED_RUNTIME_PENDING: user clarified intended lord is native Lord Magistrate (same model as Caravan Master, Cathay first tab), NOT actual caravan leader. Moon IEE allows Yin/Yang; Compact had mod_disabled=true. Restored two general permission booleans to false, exactly2bytes; full installed reverse-SHA proves all other bytes unchanged. Bastion/Assault grouping Aulorian General retained. Fleet Admiral permission/category enabled and both factions use identical province-capital-port candidate gate; no runtime save confirms whether gate satisfied, fleet tab remains AUDIT_ONLY, no port rule/pool/script edits. No Caravan recruitability changes. Current same-name data pack 3458200440bytes SHA256 86a32060b9397d9d2474bfe5ce83e0ec2c0b5bf34b10a103502928a9f710b526; backups C:\Users\Admin\AppData\Local\AulorianModBackups\compact-living-20261206-055453\mc_agents_of_the_moon_v74_lore_flag.pack and C:\Users\Admin\AppData\Local\AulorianModBackups\compact-magistrate-20261206-060103\mc_agents_of_the_moon_v74_lore_flag.pack. Native DB roundtrip passed, full backup/output SHA verified; no game/runtime test, do NOT claim multiplayer resolved. See docs/COMPACT-MULTIPLAYER-DEC06.md; tools/Fix-Compact-Attrition-Dec06.py and Fix-Compact-Magistrate-Dec06.py; reports build/compact-multiplayer-dec06. Future base is updated data pack, old browser candidate is checkpoint only. No launcher/save/Workshop/Council/Git/LFS change; Steam upload paused. All multiplayer participants must use identical repaired pack/dependencies.

- MOON COUNCIL CRASH R2 (2026-12-06): COUNCIL-CRASH-001 OPEN / R2_BUILT_REMOTE_TEST_PENDING. User reports crash immediately entering campaign map on another PC, no local logs; UI cause remains a hypothesis. Separate addon H:\moon_council\dist\mc_moon_council_dev.pack rebuilt: 917675 bytes, SHA256 c3c8a2e4b70938d52311871b95c9a508d625f6207ac4baddae2f8e16889bcaec, 19 payloads, zero custom UI XML. Uses native panel_frame/square_medium_text_button; waits for campaign UI plus a 2-second callback, launcher only on startup, panel created on click, stale UI handles/callbacks invalidated on destruction. R1 backup authenticated; 101 DB/loc rows semantically unchanged, data/effects/model Lua byte-identical. Lua51 163 model +792 independent vote +210 UI lifecycle fixture +18 no-UI backend checks PASS; these do not prove native safety or crash resolution. Optional diagnostic dist/diagnostics/mc_moon_council_diag_no_ui.pack removes only UI Lua; never enable alongside playable Council. GDD V1.3 numbers unchanged. No integration/base/data/launcher/save/Steam/Git/LFS changes; Workshop upload stays paused. See H:\moon_council\docs\CRASH_R2.md.
- READ-ONLY TOTAL PACK ASSET AUDIT (2026-12-06): user asks whether unused material bloats >3GB mod. Audited current uploaded pack3458204574bytes/5543payloads SHAebd4661721f7a23b4d5bb14abdc80e6d8e71e60e52e84fbdfeeb5f92d389e917; full source hash/read-only stability PASS. DDS2892242732bytes, RMV2400502132bytes; graphics dominate. Refined conservative graph (full compound .xml.material paths, VMD aliases, RMV→WSModel, native/dependency overrides, implicit UI/animation/VFX/maps retained) identifies716files/891288771bytes as CANDIDATES ONLY, NOTsafe deletion list. Exact hash315groups/500050757redundant bytes; overlaps candidates, do not add or remove without redirecting refs. Large old mc_da_lien/edh/mc_mooncourt_lord/mc_da_anh_v39/mc_da_anh groups need manual/runtime verification. Actual DaLien VMD uses mc_four_models/da_lien, DaAnh uses mc_da_lien_soboro; folder names alone unreliable, mc_da_lien_v40 retains reachable assets. No asset deletion/source gameplay/pack build/install/launcher/save/Steam/Git/LFS mutation authorized/performed. No runtime test. Docs PACK-ASSET-USAGE-AUDIT-DEC06.md; tools/Audit-Pack-Asset-Usage-Dec06.py and Finalize-Pack-Asset-Audit-Dec06.py; build/pack-asset-audit-dec06 reports. Keep current total pack/base/hash unchanged; do not auto-prune or reduce textures/LOD. Subsequent user request authorizes publishing this audit/Goal/docs/tools/evidence to Git; still no asset deletion, pack binaries or LFS.

[STEAM RELEASE + MISSION LORE SYNCHRONIZED — 03/12/2026]
User requested upload to Steam, integrate quest lore into goal and push Git. Published existing Workshop item3848934392, verified FriendsOnly=1, packSHA5be8b43a545d8848f31a22f97386b1b385eead6136e8839d50f79cc4b6d848e5, size3042910679bytes. Required items2859968660/3007996493/2927955021 verified. Includes all current stories, GreatHousesCompactname/ThieuUytitle, latebattleloader/logic repairs and all-mission integrity fixes. QA menu pack stays local/unchanged; not part of uploadedcontent. No game/save/launcher changes. Static/fixture checks passed; full engine progression and latest battle fixes remain player-test pending.
Release metadata src/workshop/v74-all-mission-integrity.json; reports build/workshop-update-5be8b43a/upload-report.json and build/workshop-friends-only/upload-report.json. Workshop https://steamcommunity.com/sharedfiles/filedetails/?id=3848934392 . Older Workshop59100233 notices below are historical and superseded.
Current mission lore docs/AULORIAN-QUEST-LORE-CURRENT.md is reproduced in PROJECT_GOALS.txt: both12chapterstories, all6encounters, preparationchoices and outcomes, commonfaith/council/intelligence boundaries. Quest outcomes are possible campaign events, not simultaneous established history; ancientbarrier cause and a mandatory Moon/Compactcivilwar remain unset. Preserve currentstorycontent over old6chapter/design-only notes. Git scope this request: goal/status/lore and related release/audit documentation only; other existing source/assets/log work remains untouched in workingtree.

[ALL MISSIONS RECHECKED + FIXES INSTALLED LOCAL — 03/12/2026]
User requested another audit of ALL missions, fix missing/broken logic. InstalledSHA 5be8b43a545d8848f31a22f97386b1b385eead6136e8839d50f79cc4b6d848e5, base e32830b9. Scope24storychapters (12Moon+12GreatHousesCompact),12Compactordinary,41missionDBrecordsincludingvariants,12dilemmas. Eight campaignLua/Loc payloads changed,4500unchanged; NO battle/DB/army/map/IDs/rewardbudgetchanges. Prior battle fixes retained, not engine-reverified.
Fixes: reset per-chapter prompt_turn and immediate chapter reevaluation; explicit handoff Moon6->late7 / Compact7->late8. Compact2/7 evidence now requires eligible independentHero entering returnmarker6/7 beside ownedDaiLoa after surveys, not ANYidleHeroanywhereincapitalregion; existing delivered/paid saves preserved. Late military objectives accept installed Jade/gunners/artillery/cavalry/Celestial chains incl Aulorianvariants, wording clarified; ordinary Jade-onlyquest staysspecific. Ordinary rewards add one copy to sharedinventory even if sameitemowned, persist item_awarded and migrate already-paid without regrant, no forcedequip. Compact10 paid supply effect now ownedcapitalPROVINCEregions instead ofonecapitalregion. Unique storyitems/branches/costs unchanged.
PASS Lua syntax,4Compactfull/ordinaryscenarios,7latebranchesincludingnonJadebuilding+provincecoverage+wounded/reload,59Moonchainchecks,10Moonrewardservicecases;41mission+12dilemma Loc/datareferences; nativebuildings/tech and deepconfigpreservation. game_runtime_verified=false. Native shared narrative registers playable faction before missing culture mapping and caller continues common-data setup; no custom Moon12ordinarypool exists, no duplicate CathayCompass/landcaravanquestsadded. Shared/native UI and battlepathing/victory still need user engine test.
Guardeddeployment gameclosed,backupverified,installed8payloads bytecompared. QA c34a3732 kept unchanged ABOVE main;launcher/saves/Steam/Git untouched. Workshopstill59100233. Report/backup build/v74-live-qa/all-mission-integrity;tools Prepare-/Check-/Deploy-/Record-V74-All-Mission-Integrity.py,mission_integrity_config.py;docs/V74-ALL-MISSION-INTEGRITY.md. Canonicalsource+fullbuilders updated; preserve installed Moon diagnosticwrapper, crashguards, GreatHousesname/ThieuUytitle. User retains manualgamecontrol. Older historical status below superseded by this entry.

[ALL QUEST BATTLE LOGIC AUDITED + CORRECTIONS INSTALLED — 03/12/2026]
User requested checking ALL other QB logic and fixing defects. Audited6encounters/11variants (Moonrescue1,Preenn2,late8),installednativeDBlabels/reserves/variantparity andactualcampaignrewardmodules (includinginstalledQAloggingwrapper,notstalesource). InstalledSHA e32830b9dac59f874d93860f46005a81dcd657c2eb38b8c0a6e5da4192f3ebe8,baseb4b11a13.10battle-scriptpayloads changed/4498unchanged. NoDB/army/map/enemybudget/missionkey/reward/campaignscriptchanges;names/rapidselectionguards retained.
Confirmedcorrections: directgenerated_army.attack_force nowreceivesplayer.sunits (theon_messagehelperalreadyconverts);positioncapture/commandchecksincludeonlyunit:is_deployed;partiallydeployedreservescontestpositionsbeforewholecolumnisready;is_routing_or_dead calledfalse,true so rampagingfriendlies/enemiesremainactive;livewavebudgetcountsactualdeployedunitswhilevictorychecksallsurvivors;Gunsfreeinfantryreleaseoneshot;Gunsfreebranchlosescleanlyifallcontrollabletroopsdead/shattered/orroutedofffield beforebothgunpostsopen,removingcapture-lockedoffmapsupport beforeforceddefeat. Recoverablerouting/rampagingNOTautomaticdefeat. Preenn25%nowweightedcombinedHP,notmeanregimentpercent:initialmen*(landbonusHP+entityHP),69Jade/56peasant,installedrosterverified;both4/6escortvariantscovered. LateprogresslogMC_LATE_STATEevery60s aidsrealstallaudit. Inlineentrypointfixretained.
PASSactualCAgeneratedbattle+CAis_routing_or_dead/has_deployed semanticswithfakeengine:8normalvariants,8edges,8negativecontrols(revertdefectsandrequirefailure),5Preennscenarios,Moonrescuealive/exactdeath,58Moonfullchainchecks/10reward-servicecases,4latecampaignrewardbranches. NativeDBproofall11entries,labelbindings,hiddenreserveflags,enemiesidenticalacrosssupportvariants,HPweights verified. Moonrescuenonewdefectfound,source/payloadunchanged. TheseareSTATIC/FIXTUREchecks,NOTin-gamepass. Needuserplaytestnativegeometry/reinforcemententry/victoryphase/campaignretry.
QA c34a3732unchangedandkeptabovebase,launcher/savefiles/Steam/Gitunchanged;gameclosedbyprocessguard;noCUA/gamelaunch. Workshopstill59100233. Reports/backups build/v74-live-qa/quest-battle-logic-audit/;tools Prepare-/Check-/Deploy-V74-Quest-Battle-Logic-Audit.py;docs/V74-QUEST-BATTLE-LOGIC-AUDIT.md. Olderhistoricalfixturevalidationsmaynotpassstrictercurrenttests;usecurrentauditwithitsownpayloadroot. PreservebothStandard/Veteranandallstorychoices.

[LATE QB LOADER REPAIR INSTALLED — 03/12/2026; ENGINE RETEST PENDING]
User reports killing all visible opponents in A Night Without Moonlight without victory; user says continue. Runtime script_log_031226_0308 points to correct mc_moon_night_without_moonlight.lua and reachesDeployed, constructs55units including25mainenemy+8r1, but no generatedbattle/controller/objective startup output. Entry wrapper used bm:load_script(shared), absent from CA's battle_manager library; old fixture inventedthatmethod andhidtheloadproblem. Strongdiagnosis: objective/wavecontrollerneverstarted,leavingoffmapreserveunreleased. Exactenginecause/remedy remains subjecttoretest,notprovenPASS.
InstalledSHA b4b11a136851ff3edcf03b9f7a42a638ab41101cd9838ed90be4f01a12bed7bd,basef026b1c1. All8lateQBentrypoints now load_script_libraries FIRST,assignscenario configAFTER,theninlineactualcontrollercode. No bm:load_script forwarding;mastersharedsourcekept. AddsMC_LATE_BOOT marker forruntimeverification.9scriptpayloads changed/4499otherspreserved;noDB/army/map/enemycount/objective/rewardchanges. KeepsGreatHousesCompactname/ThieuUytitle/rapidselectioncrashguards/allquests. QA c34a3732unchanged. Gameclosedbyprocesscheck beforeguardeddeployment;userretainsmanualtestcontrol.
PASS Lua53syntax,oldentrynegativecontrolwithoutinventedbmloader,8exactinlineentrypoints againstCAgeneratedlibrary withfakeengineunits,configurationafterlibraryinit,unchangedscenario config,objectivecapture/allwaves/resultproof/defeatroutes. These areNOTengineplaythroughs. Nextuserretestmustseeobjectivepanel/pings/reservearrival andMC_LATE_BOOT/MC_LATE_BATTLE innewlog,thencompletebothouterposts+centre+allcolumns. Do notmarkbugruntimefixeduntilverified. NoCUA/gamelaunch/save/Steam/Git changes. Reports/backups build/v74-live-qa/late-battle-loader-fix/;Prepare-/Check-/Deploy-V74-Late-Battle-Loader-Fix.py;docs/V74-LATE-QUEST-BATTLE-LOADER-FIX.md. Fullstorybuilderupdatedtoinline,andfixturebm:load_scriptmockremoved.

[APPROVED FACTION NAME + THIEU UY TITLE INSTALLED LOCAL — 03/12/2026]
User approved and requested in-mod updates: faction "Minh Ước Đại Tộc" / "The Great Houses' Compact" (short "Great Houses' Compact"); lord "Thiệu Uy, Người Giữ Cổ Ước" / "Thieu Uy, Keeper of the Ancient Compact". This supersedes earlier Ancestral Compact naming and pending-name-review notices. Keep "Ancient Compact" in the approved lord title; do not replace it with Ancestral or auto-conform it to the faction name.
InstalledSHA f026b1c13a8bd4bf67d5ccbd3241ba67983f4d48185cbdfacd283c007a01640c,base851c079e.28Locvalues/13files updated: factionnames/frontend/diplomacy/lore/unitcards/name1800412610/agentlabel/frontendleader/missionissuers/refugetext. Technicalfaction mixer_emp_vaults_gigasdongo andsubtype edh_heinrich_cb unchanged;noDBID/model/stat/questedits. Existingcustomname migratesonce via mc_thieu_uy_named_v2_title_<familyCQI>,preservingoldflag/originalfamily/refuge. Newcampaignstartup usesfulltitle. IMPORTANT: installedidentityscript contained crashguard removingCharacterSelected plusMC_QA_CHARACTERwrapper; scopedpatch preservesboth andadoptstheinstalledguardedscriptinsource,insteadofrestoringstalesourcewithSelectedlistener.
15payloads changed/4493unchanged.13Locroundtrips/fullLocoldnameaudit/Lua53syntax/oldrenameflagmigration/reloadidempotency/Moontransfer/duplicateandSariwaexclusion PASS. RealUInotyetverified. QA c34a3732 unchanged/enabledabovebase;launcher/savefiles/Steam/Git unchanged. Workshop remains59100233. Canonicalnames tools/aulorian_identity.py;src/campaign/thieu-uy.json/east-sea-charter.json/aulorian-lore.json updated;activeauthoringissuersuseconstants;oldloreauthoringliteralssafelyupdated. Reports/backups build/v74-live-qa/compact-identity/;docs/V74-COMPACT-NAME-AND-TITLE.md.

[MOON QUEST MENU MERGE INSTALLED LOCAL - 03/12/2026]
User confirmed WH3 closed. Installed menu-only QA SHA c34a37323e2b6c5ce9d92c528ecb70a2b51499a6ebc286035d535ab823cdcfa8. Removed added mc_moon_warden group and moved four Moon variant links to existing mc_moon_warden_human. Combined base+QA definitions now two lord groups: one Huyen Ve and one Thieu Uy. All ten QA links and labels retained; base Moon rescue still in original group. Three DB/Loc roundtrips and installed/candidate payload equality PASS. Actual UI rendering pending user restart. Main gameplay pack unchanged851c079e; launcher/save/Steam/Git untouched. QA remains enabled above Aulorians. Backup/report build/v74-live-qa/moon-menu-merge/. Supersedes prepared/not-deployed notice below.

[MOON QUEST MENU DUPLICATE - FIX PREPARED, GAME STILL RUNNING]
User screenshot shows two Huyen Ve portraits. Root cause: original group mc_moon_warden_human; added QA incorrectly created subtype group mc_moon_warden. Prepared menu-only fix moves four new variant links to original group and removes added group; keeps all ten QA links/labels and all gameplay. Two combined lord groups verified; three DB/Loc roundtrips PASS. Fix-V74-Moon-Quest-Menu.py --deploy requires WH3 closed. Currently Warhammer3 PID24256; NOT DEPLOYED, QA remains046720f4, main851c079e unchanged. Sources corrected to prevent recurrence. Report build/v74-live-qa/moon-menu-merge/report.json. No game control/launcher/save/Steam/Git changes.

[FULL MOON + COMPACT STORY INSTALLED FOR MANUAL TEST — 03/12/2026]
User explicitly asked to integrate ALL remaining designed content to test together. LOCAL main SHA 851c079e0203e016863e4e0f186571ea54150ae9aed3e4e97803f1a0c64adce6; basea41e34be. Added33payloads, preserved4475oldpayloads. Both factions now12storychapters and3narrativequestbattles each. Standard/Veteran preserved asonePreennencounter. Moon7-12/Compact8-12 use separate persistent late-story journals; gate on existingMooncompleted6/Compactcompleted7, preserve olditems/choices/generalpool. LevelsMoon24/25/26/28/30/32;Compact16/20/22/24/28. No newitems; chapter9treasury1500+1200XP+8turnrecovery;final2500(orCompact1500ifstoreslost)+2000XP+uniquepermanenttrait+20turnfactionbenefit.
FourNEWencounters eachtwo preparationvariants, identicalenemybetweenvariants: FalseLanterns20XP3-5(nativecoastalNoctilusmap), NightWithoutMoonlight32XP6-9(nativeAltarDarkness), GunsAbovePass26XP5-7(nativeSkarsnikpass), BeforeWallsDaiLoa36XP7-9(nativeAltdorfoutskirts). Objectivepositions use native deployment/garrison positions andpingmarkers; no new3Dbeacons/cityassets. Scripted occupation=guards routed+friendlypresence+noenemycontest. Ritualouterpositions feedenemyFireSorcererreserve untilcaptured,thenoccupycentre. Passcapture releasesfreeflankinfantry. DaiLoa commandline30s uncontestedenemyoccupation loses; optionalstores20s loss reducesmoney. Wavescap24activescriptunits,spawnonlywhenbudgetallows; no timedvictory. Actualnativegeometry/reinforcementpathing/enginevictoryphase control remain MANUALTESTPENDING.
QAUPDATED 046720f4fd82998c032ac0e8b2a088edafba1e5301cdaf2620966a35aec199d1; KEEP ENABLED aboveAulorians, launcherbyteunchanged. OldtwoPreennentries+8newvariants,2lordgroups; existingMoonrescuestillprovidedbybase. Menuonly3payloads,NOgameplayoverrides. QuestBattle>Aulorians>HuyenVe/ThieuUy. DoNOTauto-removeQA. OldEnable-Compact-Quest-Battle-QA.py is historical and mustnot overwritecurrentQA. Currenthelpers Prepare-/Check-/Deploy-V74-All-Story.py +Prepare-V74-All-Story-QA.py. Canonicalnewdata src/campaign/aulorian-late-story.json,authoringtools/aulorian_late_story.py. LegacybasequestJSONsremainbase6/base7;donotmistakethosealoneforfullstory.
PASS: Lua53syntax,4endtoendmockcampaignscenarios,8battlevariantsusingactualCAgenerated_battlelibrary+commandlinedefeatfixture,nativeunit/map/faction/names/effect/scope/iconreferences,DBLocroundtrips,oldsavegates,herofilters,returnmarkers,funds/ownership,retries,correctcommanderANDnativeMissionSucceededANDscriptobjectiveproof,rewardidempotency,allinstalledpayloadmatches. NOTrealenginepass. Userretainsmanualgamecontrol; noCUA/gamelaunch/savefile/Steam/Git changes. Workshopstill59100233. Reports build/v74-live-qa/all-story/;docs/V74-ALL-STORY-TEST.md.

[COMPACT CHAPTER 7 INSTALLED LOCAL — 03/12/2026]
User approved integrating the explained "The Missing Names" chapter. Scope this turn: Compact chapter7 ONLY, not all proposed chapters7-12 or new quest battles. Requires chapter6 completed and ThieuUy rank14. Independent unembedded/unloaned Heroes visit newsites4/5 near DaiLoa, deliver at ownedcapital, then choose1200treasury immediate rations OR maintain qualifying farm/growth building at ownedDaiLoa (existingcounts). Reward800XP toThieuUy,noitems. Funds/ownership rechecked; invalidchoice retriesnextturn; rewardwaitsiflordwounded. Retains chapter6settlement andStandard/Veteran. Migratesoldchapter7-complete sixchapter saves toactivechapter7; finishesnewchapter at8terminal, no placeholder chapter8 mission. Chapters8-12 andMoon7-12 remain DESIGNONLY.
InstalledSHA a41e34be1010f5170f4c2fb3a0f4f5acf49a26814d9075406535251a1e89763b; base0f92b2f6;9payloads changed/4466unchanged. QA849d11b8 retained unchanged; no launcher/save/gamecontrol/Steam/Git changes. Workshop remains59100233. Lua53 syntax, installedconfigpreservation,6DBLocroundtrips/oldrowpreservation and4fullcontrollerfixtures PASS: rankgate,oldsave migration,surveys/delivery,embeddedagentfilter,insufficientfunds/lostcapital,bothrationsbranches,existing/newstores,reload,idempotentreward,12ordinarymissions. Engine/mapmarkerplaytest pending; notruntimePASS. Source tools/compact_muster_config.py, scoped Prepare-/Check-/Deploy-V74-Compact-Muster.py;report build/v74-live-qa/compact-muster/report.json;docs/V74-COMPACT-MUSTER.md.

[DESIGN REQUEST: THREE QUEST BATTLES PER FACTION — 03/12/2026]
User requests expanding story/missions so Moon and Compact each have3quest battles, later battles having more and stronger enemies. Interpreted as3per faction=6narrative encounters; Standard/Veteran are variants, not separatequests. Authored proposal docs/AULORIAN-THREE-QUEST-BATTLES-DESIGN.md:keep current6chapters,append7-12 withnewQBch9/ch12. Moon enemyregiments8/20/32 XP0-1/3-5/6-9;Compact19/26/36 XP3-5/5-7/7-9. Later increases bothnumber andunitquality;reinforcementwaveslimit simultaneousarmyload. Moon newplotfakeharborbeacons/Chaosritual;Compactmusterobligations/passartillery/defenceoutsideDaiLoa. Specificnewplot/rosters/rewards remain proposal,NOT establishedcanon or implementedcontent.
Keep user-confirmed chapter4freeStandard/paid1000Veteran choice; requesttoStandard-only was withdrawn. Shared3deities/councilchainofcommand/unknownbarrierorigin preserved;no forcedcivilwar/newCompactconstitution. Existingitems/rewards/ordinarymissiontrack stay. User asked to fleshoutstory; this turn DESIGN/DOCUMENTATION ONLY:no DB/Lua/pack/save/launcher/QA/Steam/Git changes. PersistentQA remains enabled. Current installedgameplay still0f92b2f6 withoneactualencounter per faction. Do not describe the6encounters as already in game.

[USER REQUEST: KEEP QUEST BATTLE QA ENABLED — 03/12/2026]
User could not see Thieu Uy because previous temporaryQA was removed; user explicitly requests QA remain for convenient tests. DO NOT AUTO-REMOVE QA after testing or mod updates. Supersedes earlier cleanup instructions. Re-enabled local zzz_mc_compact_quest_battle_qa.pack SHA849d11b822ef46056159c67abf5b2b7a1e153590844225b405cbf84d7cd06de2 at order5 ABOVE Aulorians6. Base0f92b2f6 unchanged. Twofrontendtables+twoLoclabels ONLY; no stale battle/army/character/campaign overrides. Both battles use current redesigned release data. Early-sorting Loc labels Standard Escort/Veteran Escort distinguish variants; visualrender pending.
3DBLocroundtrip/currentreleaseFK checks PASS; gameclosed peruser+processguard, noCUA/gamelaunch/save/Steam/Git. Source src/qa/compact-quest-battle-menu.json;tool Enable-Compact-Quest-Battle-QA.py;report build/v74-live-qa/compact-battle-qa-kept/report.json;docs/COMPACT-QUEST-BATTLE-QA.md. Keep QA local; do not upload it to Workshop without explicit request. User retains manual test control.

[QUEST BATTLE VARIETY + STORY DIFFICULTY INSTALLED LOCAL — 03/12/2026]
User requested different Moon/Compact encounters and later quests with more/higher-tier/higher-XP enemies. Installed0f92b2f63ca0f2d2cf04d5953012fd7c2b8950750b127654be8183ca6ecfd309,base00cf4225.14payloads changed/4461unchanged; guarded atomic deploy with game closed. Payload matches verified. No save/launcher/CUA/game launch/Git/Steam changes. Workshop remains59100233. Manual test control remains with user.
Moon chapter2/minlord8: existing jungle relief map and DaLien-only survival;8lightChaos regiments XP0-1,commander3,no new waves/artillery. Compact chapter5/minlord10: DIFFERENT native rural mapqb_dlc04_altdorf_outskirt,player+escort zone0;12openingregiments+commander10,2EmpireKnightsXP5 at35s/approach270 targetSupplyMaster;3GreatswordsXP5+2HalberdiersXP4 at80s/approach180 targetplayer.19enemyregiments+lord total,XP3-5. Opening mortars+handgunners targetescort. Native message_on_deployed gates attacks until columns are fully on field. Arrival timers never grant victory. Masterdeath/<25%escortHP loses; native combat victory. Reinforcement spawning, pathfinding, engine victory counting and balance still UNVERIFIED.
BothCompactescortvariants identicalenemies;free4/paid6 escort unchanged,paid2rank3halberds retained. Frontend fixedpreview army15privateAulorian regiments+Thieu; actualcampaignarmy unchanged. Mission IDs/gates/rewards/state unchanged; only updatedbriefings anddisplaydata. No addedquest count orQAfrontends; surnamecrashfix preserved. Old successfulenhancedQBtest was OLD map/roster, not evidencefornewsetup.
Source src/battle/quest-battle-profiles.json +tools/quest_battle_profiles.py; sharedCompactfullbuilder hooks updated. Scoped Prepare-/Check-V74-Quest-Battle-Variety.py;3D/nativefilesuntouched. NativeDBmap/unit/faction audit,DBLocroundtrip,progression count/averageXP/averagecostincrease,escortchoice equality/advantage,namefixpreservation andrealCA-libraryfixtures PASS:timers35/80s,noattackbeforedeployment,separatetargets,exact25%boundary/masterdeath,noautomaticvictory. Fakeengineboundaries ONLY. Docs/V74-QUEST-BATTLE-VARIETY.md;report/validation underbuild/v74-live-qa/quest-battle-variety authoritative. Need manualbothescortvariants/failurepaths/campaignreward andMooncheck before runtimePASS.

[COMPACT-QB-001 — NAME CRASH FIX INTEGRATED LOCAL, 03/12/2026]
User confirms selecting Thieu Uy opens two QA entries and upper quest battle is playable/completable. Actual script_log_031226_0021 proves upper entry is ENHANCED escort (1SupplyMaster+6escort; NOT standard as previously assumed). Battle script loads, both objectives added, blockers receive attack order, VictoryCountdown472.2s/Complete482.4s. No ERROR lines. Normal4-regiment escort, supply-master death/25%loss failure triggers, and campaign rewards remain UNVERIFIED.
Installed local SHA00cf42258dc6d3dcace26872c960cf60c1f4ed29692b1e2aaeb06b5f74e9f851,base59100233. Two SupplyMaster surname fields now private1986530101, adds valid zero-frequency family_name and splits English Supply/Master;3payloads changed/4472unchanged. Generator+checker now require valid name records. QA-test evidence supports targeted null-surname crash fix; integrated release not separately launched. Source scope/3DBLoc roundtrip/6names checks PASS; payloads in installed release exactly match successful QA.
After user confirmed game closed: guarded atomic deploy succeeded, temporary QA archived out of data, launcher byte-exact original restored. No duplicate QA frontend quests bundled in release; actual campaign still chooses one escort variant. No save/CUA/game-launch/Git/Steam updates this integration. Workshop remains59100233 until explicitly requested. Authoritative report build/v74-live-qa/compact-qb-name-repair/report.json; doc docs/V74-COMPACT-QB-FRONTEND-NAME-CRASH.md. Earlier activeQA/pending-probe/standard-upper assumptions below are HISTORY. User retains manual game control.

[COMPACT-QB-001 — NULL SURNAME PROBE INSTALLED, 03/12/2026]
Watcher confirmed native crash00:12:33, incident20261203-000850-51f58cff-5040a57ba3aa; no new Lua errors. User confirms Moon/Empire QB work. Map-only QAe03912ae failed. Dump0xc0000005 at0x141597bbb reads0x18 from NULL member+0x20 during character construction/name-formatting path. Both Supply Master characters have surname empty, unlike Moon donor. Strong diagnosis supported by dump+DB, runtime proof still pending.
Current QA7a815aee above Aulorians fixes ONLY two surnames to private1986530101, adds zero-frequency family_name and splits display-name Supply/Master. All6 character names resolve correctly;3DB/Loc roundtrip and exact field-scope checks PASS. Release59100233/Workshop UNCHANGED; no combat/rewards tested. Source generator+checker corrected; prepared release delta in build/v74-live-qa/compact-qb-name-repair/manifest.json, NOT deployed. User must restart/select Thieu Uy, then Standard Escort if menu opens. User controls game; NO CUA or game launch. Active QA intentionally retained for manual retest; cleanup via tools/Compact-Battle-QA-Session.py close once game closed. Session.json SHA updated. Doc docs/V74-COMPACT-QB-FRONTEND-NAME-CRASH.md. No Git/Workshop/save changes.

[COMPACT QUEST QA — USER MANUAL TEST, 03/12/2026]
User reports Moon and Empire quest battles work. User now takes over testing; STOP agent CUA/game inputs until explicitly requested again. Temporary frontend QA e03912ae is ACTIVE above Aulorians at order5/6; only frontend group campaign_map changed old RoC328425926 -> current IE1589270586 versus original QA. Not a proven fix. Release59100233 unchanged. Next user test select Thieu Uy, then Standard Escort, report menu/loading/deployment/battle failure stage. No save opened. Pending-session file build/v74-live-qa/compact-battle-runtime-dec03/session.json. After tests and game closed run tools/Compact-Battle-QA-Session.py close; do not upload temporary QA. Previous QA restored note below applies to Dec02 session only.

[COMPACT-QB-001 — LIVE TEST FAILED AT FRONTEND ENTRY, 02/12/2026]
User requested in-game Compact quest battle test. Stable release 59100233 reaches main menu. A temporary frontend-only QA pack exposes two Road to Preenn variants; selecting Thieu Uy reproducibly crashes before battle loading. Native dumps 20:41:19,20:49:40,20:54:04,20:58:33; no battle script log/execution observed. User requested QA above Aulorians: launcher5/6 and used_mods order verified; identical original QA content still fails above release. Single-variant+player-skillset and separate-allied-faction probes also fail; neither is a proven fix. This does NOT establish that campaign entry or battle Lua is the cause; temporary frontend harness remains suspect. Combat/25%escort loss/master death/victory/campaign reward acceptance remain UNVERIFIED. Do not mark quest passed or publish probe changes.
QA pack archived out of data; temporary launcher entry removed, task order shift restored, unrelated launcher values preserved. Release SHA591002330eecee8d8be7d5f637b531983c4eee60670392ca3ceb945e35f9c159 verified unchanged. No user campaign/save opened, no Workshop/Git update. Report build/v74-live-qa/compact-battle-runtime/runtime-report.json; next investigate frontend army/group rendering with a known-working native control before further battle hypotheses. User authorized CUA for this test only; earlier manual-test preferences otherwise remain.

[STEAM ĐÃ ĐỒNG BỘ CHARACTER REVIEW — 02/12/2026]
User yêu cầu đẩySteam. Đã update đúngitem3848934392, SHA591002330eecee8d8be7d5f637b531983c4eee60670392ca3ceb945e35f9c159,3042659512bytes,FriendsOnly1,3dependenciesxácnhận. Bao gồmQAgearcleanup/6regimentnewstart/Sariwa33Englishskills/LL-LHlabels/Thieu+1000baseHP/refugereturnfix vàgiữstartupscopehotfix+quests+maritime. Report build/workshop-update-59100233/upload-report.json vàbuild/workshop-friends-only/upload-report.json. Changelogphânbiệtcampaignmớichođộihình;characterpatchold-savecompatible,chưaengineverify. Releasefile src/workshop/v74-compact-character-review.json. KhôngGitpush/pack/save/launcherchangestronglượtupload. https://steamcommunity.com/sharedfiles/filedetails/?id=3848934392

[ĐÃ CÀI RÀ NHÂN VẬT/QUÂN COMPACT + DỌN AI TEST GEAR — 02/12/2026]
User xácnhận ThiệuUy giữLegendaryLord/leader, Sariwa LegendaryHero; duyệtđội6regiments1Jade/3spears/2peasantarchers+hai nhânvật. Localinstalled591002330eecee8d8be7d5f637b531983c4eee60670392ca3ceb945e35f9c159,basee747.9payloadđổi/7thêm/4459giữbyte-identical. Report build/v74-live-qa/compact-character-review/report.json. KHÔNGrollbackscopehotfix/Compactquests/HảiThương.
NguyênnhânHuyenVeAIgearfullturn1: mc_huyen_ve_campaign_test_items chưa retired,cờquestenabledchỉMoonhuman nênAIvẫnautogrant5items. Đãbỏhoàntoàngrant; cleanupchỉprivateitems cóQAmarkerchưaearned,giữcompleted/reward_pending/lastreward/untaggedgear,idempotent. Startpos13MBkhôngchứareferencesprivatequestitems,nênkhôngphảigearbaked. KhôngxóaCBloadout. Ảnhuserđãvàocampaignsauhotfixstartup;patchnhânvậtmớivẫnchưaruntimetest.
Sariwa21->33visibleskills:6survival3ranks+6legendary1rank,mở6/8/10/12/16/20. GiữID/skillspurchased/vàpayload6Heavensspells,cấpthêmpoints=0.10namesVIđổiEnglishtrongDB/mọilococcurrence;195reachableheroSkillsCompactkháccóEnglishsẵn. Giữpropernames/portraits/modelXiaonguyên. LL/LHonscreencaptionriêng+scriptunique/immortalchỉoriginalfmởCompact/Moon. ThieuUybonusHP5992->6992(+1000base,displayphụthuộcunitsize/modifiers),cácstatkháckhôngđổi.
Startscript5grants+1nativespear=6troops,frontendtypeskhớp;CHỈcampaignmới,khôngtướcbớtquâncủasavehiệncó. Cơchế2originalssangMoonkhiCompactchết(Mooncònsống)vẫnactive,quayvềnếuCompacthồisinh. Sửaexistinginvalidreplacementsubtypewh3_main_cth_lord_magistrate->mc_assault_generalhợplệchochiềuquayvề,giữjournal/fm/XP/skills/items/hostarmy.
11DB/Locroundtrip+scope/effect/HPsinglefield+33nodesnocollision/oldmembership/EnglishauditPASS;Lua5.3fixturescleanup/retinue/newgameguard/LL-LHidentity+39refugeassertionsPASS. ĐâylàfixturesKHÔNGenginepass. Docs/V74-COMPACT-CHARACTER-REVIEW.md;Prepare-/Check-V74-Compact-Character-Review.py vàtests. Noguicam/CUA/gamelaunch/savefile/launcher/Git/Workshop;Steamvẫne7478eb5chưacópatchnày. Tấtcảtoolsoldbasephảireaudittrướckhibuild,khôngcàiđèoldcandidate.

[HOTFIX SPLASH DB + WORKSHOP ĐÃ CÀI — 02/12/2026]
Logengine19:20 bad_mods_report chỉđíchdanh mc_compact_ordinary_factor +wh_main_effect_economy_trade_tariff_mod trong ancillary_to_effects. Lỗi do mình dùng scope KHÔNGTỒNTẠI character_to_faction_own. Đãđổi đúngscope native character_to_faction. 1trường/1payloadđổi,4467payloadkhácgiữbyte-identical. KHÔNGCÀILẠI cb2b8511 (badstartup). Localhotfixe7478eb5142041f9319f69100c2cfa1497b827eb92e67a7ae58d600c7d25430e đãatomicinstallkhigameđóng;Steamitem3848934392đãcậpnhậtcùnghash/size3042643542,FriendsOnly1/dependenciesđủ. Reports build/v74-live-qa/splash-scope-hotfix vàbuild/workshop-update-e7478eb5.
Rà1702trườngscopePASS;factorialEFS_ONLY_OTHERS phải dùngregistryriêng (Engineer/SWC hợp lệ,giữnguyên). Prepare-/Check-V74-Compact-Missions đãbổsungbắtbuộcscope-registrycheck; trướckiểmtraeffectkey/roundtrip/fixturechưabắtlỗinativeDBscope. Doc docs/V74-SPLASH-FACTOR-SCOPE-HOTFIX.md. Evidencebad_mods/loggiữriêngkhôngxóabảngốc,so timestamp khiuserthửlại. FixedDBrecordtheoengineevidence; MAIN MENU/RUNTIME RETEST VẪN PENDING,khônggáncrash_fix_proven=true. KhôngCUA/game-launch/save/launcher/othermods/Git. TấtcảCompactquests/iconpatch/giá4/7/9/attritiongiữnguyên.

[STEAM WORKSHOP ĐÃ ĐỒNG BỘ BẢN COMPACT QUESTS — 02/12/2026]
Đã update đúng item3848934392 bằng local V74 cb2b8511cbeadfdb7d62556eea902481f5e08f32cc940961602f23bd8aa97c2a (3,042,643,546bytes). Bao gồm6chươngCompact/1encounterQB/12ordinarymissions vàicon/sốliệudilemmaHảiThương; giữgiá600cargo2400/4200/5400. SubmitItemUpdate thànhcông; queryowner/app/size/FriendsOnly=1 đúng,3requireditems2859968660/3007996493/2927955021 đã xácnhận. Đãcậpnhậtchangelog/descriptiongiữnguyêncredits/dependencies. Reports build/workshop-update-cb2b8511/upload-report.json và build/workshop-friends-only/upload-report.json; previousreportgiữriêng. NativegameRuntimevẫnPENDING;uploadkhôngchứngminhbug/questmapđãđượctest. KhôngGitpush/save/launcher/packmutationtronglượtupload. CLIUpdate-Aulorians-Workshop.py naynhận --expected-sha và --release-file; releasefile src/workshop/v74-compact-missions-update.json.
https://steamcommunity.com/sharedfiles/filedetails/?id=3848934392

[ĐÃ CÀI HỆ THỐNG NHIỆM VỤ COMPACT — 02/12/2026]
User xác nhận THEO GOAL: có1quest battle vàitem (thay hướng no-battle/no-item vớiCompact). Installed local V74 SHA cb2b8511cbeadfdb7d62556eea902481f5e08f32cc940961602f23bd8aa97c2a, basec21c0944.28payload mới;4440payload cũ byte-identical.6chương ĐấtGiữLờiThề mở cấp2/4/6/8/10/12;1encounter cứu tiếp tế với2cấu hình hộ tống loại trừ nhau, không2trận;12nhiệm vụ thường độc lập, tối đa2đang làm, mở từturn2.4item/follower truyện GiaAn/LedgerKeeper/KhienHoDan/DaoDinhUoc +2followerthường;đồnativephổthông từpoolall. Không đụng Moon/Short/Long/Domination, giá HảiThương4/7/9, previewicons hayattrition.
Truyện: tớiPreenn->survey2marker/hero vềDaiLoa->quyếtđịnh/côngtrìnhgrowthPreenn->surveyđường/quyếtđịnhescort->QBThiêuUygiữquảnđoànvà25%escortHP->vềDaiLoakết2nhánh.4dilemma córecheckvịtrí/ownership/tiền; phí1200/1000/1000/2000theonhánh. Khôngtựtuyênchiến/chuyểnđất. QuânđịchhiredhumanEmpireQBattle, khôngcampaignwar; mapnativeAmberBow, chưaenginevalidate. Item3Dkhôngđổi.
State mc_compact_missions_v1 chỉscalar/table, oldCompactsave cóthểkhởitạo khi load; chờThiêuUyhồiphục đểkhôngmấtrewardXP; retrykhôngthuphíescortlại;UIQuestSucceededkhôngđủnếukhôngcóThiêuUythắngđúngtrận. Khôngsavefileedit. NativeAPI fixtures:3fullcontroller variants, cả12ordinaryquests, max2, savedload/thiếutiền/replay/wounded/heroXP/battlefails/wrong-commanderUI-success, defender-side; nativegenerated_battle contracts và25%HP threshold PASS;24DB/Locroundtrip vàreferenceaudit PASS. RUNTIME/LOAD/MAP/UI/BALANCE vẫnCHƯATESTENGINE. User tựtest, noCUA/gamelaunch. LỗiScriptghi [MC_COMPACT_MISSIONS] ERROR.
Doc docs/V74-COMPACT-MISSIONS.md;source src/campaign/compact-missions.json,src/script/campaign/mod/mc_compact_* vàsrc/script/battle/quest_battles/mc_compact/preenn. ToolsPrepare-/Check-V74-Compact-Missions.py. Reportinstalled build/v74-live-qa/compact-missions-final/report.json. Candidate285f2842ởcompact-missions/candidate.pack làbảntrướcguardwounded, KHÔNGCÀI. NoGitupload/Workshop;Steamvẫn a3659626 (chưaiconpatch/Compactquests). Cácghi chép thiết kế/chưatriểnkhai bên dưới làLỊCHSỬ.

[LOCAL V74 — ICON/SỐ LIỆU CHO LỰA CHỌN HẢI THƯƠNG, 02/12/2026]
Đã cài local SHA c21c09448ddc219b576346ed9b17e3ea23d9db15d1314628136cf69c0af0dbdb. Base a3659626 qua c92f2d0d (giai đoạn đầu), final bổ sung giới hạn danh tiếng0..20. Dùng native zero-duration DUMMY effect_bundle_to_force:10private effects không bonus mappings,14bundle/14choice descriptions. Preview7dilemmas x2choices; cargo/money/remaining/reputation/delay/risk/patrol movement tính từ thực tế khi dựng sự kiện.600cargo shortage FIRST=-120cargo,+240treasury,480kept. Outcome code choice() trở đi giữ nguyên; không trả thưởng lần2, không đổi sea rates4/7/9, không thêm attrition immunity.4DB/Loc roundtrip và152Lua5.3case PASS inclcargo0/lẻ/840/9000/protected/technology/reputationbounds. UI render/layout chưa engine verify; user manual test. Game đóng khi atomic install; hash verified. Không save/launcher/CUA/Git/Workshop. Workshop hiện vẫn a3659626, chưa có patch preview này. Report build/v74-live-qa/maritime-choice-preview-final/report.json; docs/V74-MARITIME-CHOICE-PREVIEWS.md. Sự kiện đã mở sẵn trước update không tự rebuild; test sự kiện mới.

[STEAM WORKSHOP ĐÃ CẬP NHẬT — 01/12/2026]
User yêu cầu update Steam. Đã update đúng item3848934392 (không tạo item mới), FriendsOnly=1, latest local V74 SHA a3659626d1bfeee3415794a50adf670390b34835a418ef749f9cd9597021f4b7. SubmitItemUpdate success, server filesize3042527247 khớp file local; query xác nhận owner/app/visibility và3dependencies2859968660/3007996493/2927955021. Report build/workshop-friends-only/upload-report.json và build/workshop-update-a3659626/upload-report.json; previous report preserved. Includes campaign QA changes and approved sea rates4/7/9. Engine bugs remain runtime pending; upload success does not prove bug resolution. Không Git push, không sửa save/launcher/game data trong lượt upload. URL https://steamcommunity.com/sharedfiles/filedetails/?id=3848934392

[ĐÃ ÁP DỤNG CÂN BẰNG HẢI THƯƠNG — 01/12/2026]
User yêu cầu update mức nghiên cứu vào mod. Đã cài local V74 SHA a3659626d1bfeee3415794a50adf670390b34835a418ef749f9cd9597021f4b7, base41888d41. Chỉ1payload caravan_contracts đổi3hệ số bán thành4/7/9;4435payload khác byte-identical.600hàng/vốn600 => Haichai2400gross/1800lãi hàng; Lashiek4200/3600; Lothern5400/4800, chưa buff/tổn thất/chi phí khác. Giữ tuyến đi mục tiêu5/9/11 và native return default5; runtime vẫn chưa đo. Các số5/9/12 về giá trong công cụ/báo cáo cũ là lịch sử, không được rebuild/deploy lại đè bản mới. DB roundtrip PASS; guarded atomic install khi game đóng, hash verified. Không thêm immunity, không đổi save/launcher/Git/Workshop. Report build/v74-live-qa/maritime-balance-applied/report.json; tools/Prepare-V74-Maritime-Balance.py. Các bug UI/model/crash trước đó vẫn giữ trạng thái cần user test.

[MỚI NHẤT — BẢN VÁ 10 MỤC QA ĐÃ CÀI LOCAL, 01/12/2026]
- Installed 41888d41f8a5170839e75de3820a65a5ee6aab53ac2474f2aa71968bfca6d6e5, base fb05ade3. Report build/v74-live-qa/roster-trade-repair/report.json. 13 payload changed,18 added,4405 unchanged. Game closed during atomic deployment; saves/launcher/Workshop/Git untouched.
- Haichai target5turns,600cargo=>3000gross/2400baseprofit; new voyage required to check path. Native convoy initial-force wrapper Aulorian-only; existing private convoy upgrades preserve HP%/rank and log MC_CONVOY_UNIT failures.
- Four hero tab names/associated units repaired; private lord tabs Aulorian General and Mooncourt Magister. Admiral pools target3 with distinct Vietnamese name pairs for both factions; existing Tran Hai retained. Six native occupation image aliases supplied.
- Seven private recruitment chains/17levels omit Crowmen/GateMaster grants; native Cathay remains. Valid migration upgrade edges supplied, archived artillery not revived. Previous empty camp scene FAILED screenshot; original camp member now culture-filtered to native Cathay, retaining private Aulorian empty scene. Da Anh campaign-porthole uniform routed to working campaign appearance.
- Check-V74-Review-Repair PASS:21DB/Loc roundtrip, scoped Lua fixtures incl native-call failure restoration, health/rank and3candidate refills. Lua5.3 fixture ONLY, not engine verification. New visual fixes and route time still RUNTIME PENDING. Do not mark island/browser/Details fixed until user confirms.
- Preserve natural attrition; NO immunity. No5second wait requirement; immediate lord selection after Admiral recruitment remains crash acceptance test, CAM-001 still not fully proven. Prior horde browser patch remains pending live confirmation. User manual test only, NO CUA/game launch.
- Details docs/V74-RECRUITMENT-TRADE-DETAIL-REPAIR.md. Tools Prepare-V74-Review-*.py, Encode-V74-Review-Repair.py, Check-V74-Review-Repair.py; final encoding encoded-v3.pack. Do not rebuild over new user updates.

[TRẠNG THÁI MỚI NHẤT — USER TỰ TEST, 01/12/2026 TỐI]
- USER CORRECTION: preserve natural attrition for diagnosis; adding environmental immunity in c6da was wrong. New fb05ade3... attrition-restore-horde-groups removes immunity junction AND clears saved private-convoy bundle on load/pulse/query/spawn; no re-grant. c6da display changes FAILED screenshots55285/c1b749. Real native building_browser.twui.xml:8851 uses HordeContext.BuildingSetList; private9chains had NO building_set memberships. New9junctions to3visible Aislinnsets. Blank camp scene failed; now explicit valid ROOT-only native empty.csc via private scene/group, sharedCathay unchanged.3changed+3added-1immune payload,4412same; roundtrip/scoped cleanup testsPASS, runtimePENDING. Deployment report authoritative. See AULORIAN_BUG_STATUS and docs/V74-HORDE-UI-AND-ATTRITION-RESTORE.md. No CUA/save/Workshop/Git. NEVER reintroduce sea immunity as workaround.
- USER REQUIREMENT: no5second wait workaround. Existing installed c6da2640 has no click lock/wait requirement; old5s was diagnostic scenario only. Acceptance must test IMMEDIATE lord selection after recruitment. New Check-V74-Admiral-Rapid-Selection.py read actual installed2fleetLua:6cases PASS (both factions, switch selection while3lifecycle callbacks pending, expired contexts, deleted/transferred character). No slot reads/stale context/current-selected lookup/duplicate growth. Lua5.3 fixture ONLY; engine fast click unverified, CAM-001 still partial. No new pack mutation, no CUA; user manual test controls persist. See bugstatus latest.
- Installed c6da2640... horde-maritime-ui (base dc8): user partial PASS wait5s/select after Admiral; log2127 growth initialized1439. Remaining screenshots: horde browser empty, caravan camp/island+attrition, dilemma blank choice labels. Patch enables9fleet in_encyclopedia +directnative slot permissions, Aulorian caravan-master-only blank FIXED_CAMP scene, private sea-network environmental-only protection, correct14native choice label keys +14payload descriptions; no event outcomes changed.3existing+9new payload,4404same; DB/Loc roundtrip and scoped Lua fixtures PASS, ENGINE PENDING. Game was closed, installed verified; user manual test only. AULORIAN_BUG_STATUS latest authoritative; CAM-001 partial pass, FLEET-003/SEA-001/DIL-001 OPEN. No save/launcher/Workshop/Git.
- e0ad49 FAILED: log2110/dump21:13:41 stops after MC_FLEET_SLOT list returned at209.6s, no scan end; so active/template removal insufficient, list getter returned, remaining loop crashes. New dc8fbac0... native-horde-initialization removes ALL Lua horde slot inspection/core seeding in both scripts; keeps pool/once-only2growth, native DB owns core (existing QA1439 has Cabin).2 fixtures pass with horde_details/add_building forbidden. report.json deployment authoritative; no runtime PASS. User controls test; no CUA. Update AULORIAN_BUG_STATUS too.
- Log2100/dump21:04:10: plunder changed end193.5s; recruited timer195.2s passes eligible/horde_details, stops after before slot list, never slots scanned. Failure now scoped to list retrieval/loop, NOT plunder/adding Cabin/development points. Candidate e0ad49b3... removes active/template_key settlement-style primary guard in BOTH fleet scripts, uses native horde list/has_building/building pattern.2Lua changed,4405payloadsame;2 regression fixtures pass. Check fleet-slot-repair/report.json for deploy state. RUNTIME/CRASH FIX STILL UNPROVEN; user controls manual test.
- Mốc mới20:53:47: user xác nhận SAU KHI TUYỂN Admiral, chọn BẤT KỲ lord nào cũng crash. Log2050 cho thấy plunder CharacterRecruited context:character và c:military_force đều RETURN thành công; không kết luận getter là thủ phạm. Theo dõi cả plunder refresh và fleet timer1giây. Candidate fb8a9d54... chỉ bổ sung log3Lua,4404payload giữ, syntax pass; report build/v74-live-qa/admiral-timer-probe/report.json ghi trạng thái cài thực tế. Chưa fix/runtime pass. User tiếp tục tự test, không CUA.
- User xác nhận Huyen Ve di chuyển bình thường; chọn Fleet Admiral crash. Log2035/dump20:38:54: Admiral CQI1817 đã được chọn, units_panel mở, marker cuối coastal_plunder:124; chưa chứng minh getter hay bước sau gây lỗi. Huyen Ve dump cũ offset2452e1f khác Admiral2452d27.
- Giữ toàn bộ source mới40a2ed... (6 Lua đổi so với7256, gồm CAM-001). Đã cài85ed5000... chỉ thêm marker event/getter/stages trong plunder,4406payload khác giữ. CHƯA FIX/CHƯA TEST. report build/v74-live-qa/plunder-crash-probe/report.json; original.lua để gỡ probe.
- User đã dừng Computer Use và sẽ tự thao tác test. Không điều khiển/chạy game tiếp; chờ log mới. Xem docs/V74-ADMIRAL-CRASH-DEC01-EVENING.md. Không Workshop/Git.

# Project constraints

- BUILDING BROWSER RECRUITMENT DATA PATCH INSTALLED (2026-12-06): user clarified missing entire recruitable-unit list, not missing card art. Installed same-name data total pack from latest pinned Workshop manifest3015280085252489297 plus normalization of1008positive faction rows to504generic building-unit definitions; preserve explicit denials and original unit/building/XP/conditions. Added4whitelist entries for2new source units, Moon+Compact only;6faction roster-graph equivalence and all references/DB roundtrips pass. 14existingBUApayloads changed +1private whitelist payload; all other5540base payloads except changed14 byteexact. Current 3458200203bytes SHA256 7cfecbd560a74fc2f31ce890511e75f18803e51e20761f1f8636ce3ff6fc241e; prior installed 3042910679bytes 5be8b43a545d8848f31a22f97386b1b385eead6136e8839d50f79cc4b6d848e5; full independent backup C:\Users\Admin\AppData\Local\AulorianModBackups\building-browser-20261206-045759\mc_agents_of_the_moon_v74_lore_flag.pack. Base authenticated during write, full candidate checksum after index-name correction, installed stream checksum+changed-payload readback verified; full installed SHA reread and installer idempotence verified; runtime still unverified. RPFM standalone records:1210missing dependency references all verified against actual native/complete base;0unexpected, not zero diagnostics. Installed newer Workshop content as base; did not reapply old local patches. Launcher/order unchanged, no game/save/Workshop/Git/LFS; Moon Council addon remains separate and untouched. BROWSER-CARD-001 PATCH_INSTALLED_RUNTIME_PENDING, NOTresolved. See docs/BUILDING-BROWSER-RECRUITMENT-DEC06.md and build/building-browser-recruitment-dec06/installation.json. Future development-base.json now points to patched complete candidate.

- MOON COUNCIL ADDON IMPLEMENTED / BUILT FOR TEST (2026-12-06): user authorizes implementation in separate addon ONLY, no integration into original. H:\moon_council\dist\mc_moon_council_dev.pack; 928699 bytes; SHA256 edd4ee3dfefa243484ff9592dcdabaa37ee4944383edf9108c56c887964737db. 22 private payloads / 13 DB tables / 101 DB+loc rows roundtripped. GDD V1.3: 11 seats, 19 core bindings, 6 policies, 5 pledges, 5 Prestige/province, voting/lobby/save/AI/UI. Actual Lua51: 163 model assertions + 792 independent vote checks + 118 adapter/UI fixture assertions; 52 semantic reference checks. RPFM diagnostics: 8 schema/cache reference-column warnings + 2 newer unit references verified in current Workshop base, 0 unexpected; NOT zero diagnostics. Original/base/Workshop/game data/launcher/save untouched; no install/Git/LFS/push. Existing same-name data base 3042910679 bytes differs from pinned Workshop 3458267991 bytes: choose correct base before testing; see H:\moon_council\docs\TEST_GUIDE.md. Native UI/font/effects/new-old-save/MP/campaign testing pending; not a CAM-001 or FLEET-002 fix. Supersedes Council scaffold-only status; integrate later only on request.

- MOON COUNCIL SEPARATE ADDON (2026-12-06): user explicitly limits the separate mod to Moon Council only. Scaffold H:\moon_council, dependency on original Aulorians; GDD V1.3 numerical design preserved, 5 Prestige per province. This narrow scope supersedes direct-total-pack defaults for Council only. No gameplay DB/Lua/UI implementation, no built pack or install; original Workshop/base/data unchanged. Integrate later only when requested; avoid duplicate addon/merged listeners and state. See H:\moon_council\README.md and BUILD_STATUS.json. No Git/LFS/push.

- WORKSHOP BASE PINNED AND REVERIFIED (2026-12-06): user explicitly requires a real base file. Latest and installed Workshop manifest3015280085252489297 match. Independent snapshot H:\moon_cathay\build\workshop-base\3848934392\3015280085252489297\mc_agents_of_the_moon_v74_lore_flag.pack, 3458267991bytes, SHA256 d5b8372be8f3a4973d8052e85917060eaf4a10b1d0d556e42990eeb39dcc9757; full source/snapshot SHA reread PASS; PFH5 5540payloads and distinct file identity PASS. Read src/campaign/development-base.json FIRST; latest-built-project-pack.json points to this actual file, active metadata retains separate game-data reference. Use this base for future development; recheck Steam latest before edits. No rebuild/content modifications/data/launcher/save/Git/LFS changes; do not auto-reapply old local patches. Council GDD and unapproved model previews remain unimplemented. Supersedes prior pending/download and older base instructions. docs/WORKSHOP-DEVELOPMENT-BASE.md.

- HISTORICAL WORKSHOP DOWNLOAD HANDOFF (2026-12-06): initial validation/download pending was superseded by the verified pinned base above; do not treat historical pending notes as current.

- CAM-001 CONTEXT GUARD V2 (2026-12-01): Git ab04769 new F report confirms V1 regression: QA scoped/get_local_faction_name called before game created from MCT UICreated. V1 scope false could fail-open to native character getter. New dump same null read Warhammer3.exe+0x2452d27;new savedpc128instruction uniquely matches lib_campaign_ui:423. V2 removes model API calls from type/guard checks; blocks CharacterSelected before cm.game_is_running for all factions, thereafter reads cached local_faction_name for Aulorian context guard. Canonical userdata UI validation is pure/faction-independent so MCT can bootstrap; no table spoof. V1 archived only for regression. Installed H data samefilename1Lua/2004bytes, SHAdffdb9e276c5b9193e38ad554da8aabad7bbab77ee10a0e09fc6be6faaecc470, 3042032299bytes;4406others/header/index exact;backupC:\Users\Admin\AppData\Local\AulorianModBackups\character-context-v2-20261201-204459\mc_agents_of_the_moon_v74_lore_flag.pack. Two exact-installed-payload Lua51 fixtures +36syntax/full reverse-SHA readback/idempotence PASS. No postpatch game test, CAM001 OPEN; F has V1 per new stack but V2 NOT auto-installed there. Same portable installer now upgrades QA/V1 toV2 on each machine's own pack; requires bothtemplates+bothfixtures, preserve other F repairs. docs/AULORIAN-CHARACTER-CONTEXT-FIX-V2.md. Keep TXT current;no game/save/launcher/Git push in this run. Supersedes V1 for future H base and installation.

- CAM-001 DUMP CONTEXT GUARD (2026-12-01): analyzed Git e96c7af dump, null read Warhammer3.exe+0x2452d27 in native character binding. Exact fault6bytes verified;128Lua instructions uniquely match native lib_campaign_ui.lua:422 callback calling context:character at423. UI-context mismatch is supported inference, full metatable/CallInfo absent; root source not fully proven. Last logged selected HaiTran/FleetAdmiral CQI1817. Installed same-size guard replacing only temporary QA Lua in H dataV74: SHA256 40a2ed409a2582dd4c17abc93013e4932d1e78587a699e88cf055f6c40999859, 3042032299bytes,4406otherpayloads/header/index exact;full backup C:\Users\Admin\AppData\Local\AulorianModBackups\character-context-20261201-201105\mc_agents_of_the_moon_v74_lore_flag.pack. Guard checks nil/UI/PointerComponent before conditions/callbacks, wraps current/future CharacterSelected only for Moon+Compact, scoped native-userdata validator fallback, removes unsafe QA getinfo probe. Lua51 guard +36syntax+full reversed-patch readback/idempotence PASS; no postpatch game test, CAM-001 OPEN. F test machine pack not automatically changed: use portable tools/Fix-Aulorian-Character-Context-Dec01.py --pack its currentV74, never copy H pack over its separate repairs. Watcher native block/stack/UNKNOWN metadata fixed,31PS5tests+GUI PASS;restart watcher. Narrative nil target still OPEN, FLEET002/CBHP unchanged. Keep root TXT current. docs/AULORIAN-CHARACTER-CONTEXT-FIX.md; tools/templates/aulorian-character-context-guard.lua; tools/tests/aulorian-character-context-guard.lua. No game/save/launcher/nativefile/Git push. Extend updated H dataV74.

- AULORIAN AUTOMATIC TEST WATCHER (2026-12-01): user requested tool that records test crashes/errors without AI. Start-Aulorian-Test.cmd launches external Windows PowerShell5.1 GUI/tray watcher, does NOT modify pack/game/save/launcher/Registry or launch/kill game. Main tools/Watch-Aulorian-Test.ps1 + AulorianWatcher.Core.psm1; docs/AULORIAN-TEST-WATCHER.md; tests/aulorian-watcher.tests.ps1. Auto append AUTO-ID records to AULORIAN_BUG_STATUS.txt, evidence under gitignored reports/auto-bugs. Lua/Windows crash/hang/newMDMP/process-exit monitoring; exit alone UNKNOWN, no automatic root-cause/fix/PASS claims; metadata SHA labelled reference only. Single-instance per project, bounded snapshots/Lua spam, persistent queue/retry on locked TXT. 25 synthetic PS5.1 checks + idle headless/duplicate-instance/GUI-timer-tray smoke PASS. No real game crash test; CAM-001 remains OPEN. Must launch before testing; X hides tray, explicit stop ends watcher; no Windows autorun. Machine-local GameRoot config gitignored. Keep TXT updated for handoff.

- AULORIAN CAMPAIGN LORD CRASH / TXT HANDOFF (2026-12-01): user requests all bug/test/fix/progress in root AULORIAN_BUG_STATUS.txt for Git handoff; keep it updated and distinguish static/Lua/file verification from runtime resolution. CAM-001 OPEN. Patched current dataV74 same filename, 5 appearance Lua only: remove CharacterSelected forced model rebind by same-length spaces (Assault/Mooncourt for Moon+Compact, ThieuUy). Full authenticated backup build/campaign-lord-crash-dec01/backup; full installed readback with reversed-patch SHA reconstructs prior7256db7e... exactly; all4402 other payloads/index/header byteexact. Current SHA256 d38982190c74eab86e7fedd8baffddf9b263c03710e3ce9f78c52e3d236c2678, 3042032299bytes. 10Lua51 baseline/patch executions+2fixtures+36syntax passed. No engine crash reproduction or postpatch runtime test; not claimed resolved. Game/launcher closed before patch, launcher/order63 unchanged, no save/game launch/Git/LFS. FLEET-002 static old coastal-plunder force filter versus currentAislinn documented, NOTfixed. Extend this updateddataV74, not older build/dist. docs/AULORIAN-CAMPAIGN-LORD-CRASH.md; tools/*Campaign-Lord-Crash-Dec01.py,Collect-Aulorian-Crash-Evidence.ps1; src/campaign/campaign-lord-crash-dec01.json.

- SACRED WING CAPTAIN DIRECT V74 (2026-11-30): user approved models07/08, crossbowV5 and meleeV6, requested integration. Updated same operational total-pack filename in data; SHA256 e11414749e0ea6ebae039bde8176d448b7551b36127fa50d9695dc5b267d40be, 2941763429bytes. One hero for Moon+Compact, two appearance options, native GateMaster foot/warhorse stats+56node tree+2nativeItems, JadeBarracksIII/nativechampioncap(no duplicate cap). Private assets, original rawgeometry/weights/pivots/all4LODs, nativeprofiles(no montage export); mountedautonomouspersonality explicitlyCaptainvariant. OneCBfamily/faction/sharedroot/blankuniform; existingcategoryrow redirected in originalpayload, no duplicatekey. Originalsourcecards reused. DB/loc/reference/material/fullcandidatepayloadreadback+installstreamchecksum/newpayloadreadback passed; nonzeroDB-onlydiagnostics documented,0newunexpected. AllunrelatedV74payloadsexact inclno-tigers/DaLien/Sariwa/factionbonuses/DaAnhLOD/lore/naval. Backup D:\Test\mod-backups\sacred-wing-captain-20261130\mc_agents_of_the_moon_v74_lore_flag.pack. Runtimeunverified,nogamelaunch/launcher/Git/LFSchanges. docs/SACRED-WING-CAPTAIN-INTEGRATION.md; src/campaign/sacred-wing-captain.json; tools/*Sacred-Wing-Captain*; build/sacred-wing-captain-integration. Extend currentdataV74,not oldbuild/dist.


- MOON / COMPACT FACTION BONUSES DIRECT V74 (2026-11-30): user approved BOTH proposals and requested integration. Updated existing dataV74 samefilename,10privateaddedpayloads(8DB+1loc+1Lua),alloldpayloadsbyteexact. Moon+2Control/+5%farmGDP factionwide;HuyenVe -5%buildingcost localownedprovinceonland(no time/conversion/upkeep). Compact+1recruitrank regularprofessionalinf/cav(31records,noLevy/RoR/summon/monster/artillery/characters);+3LDinf/cav(47records);actualThieuUyleaderarmy+3MDmeleeinf(16records). PrivateexplicitcurrentAulorianrosters+nativecounterpartsforgarrisons/oldarmies(inclnativeJadeLancers);onlyCompactownershipgetsbonuses,unrelatedforeignunits excluded. Fourvisiblecampaignbundles/sixeffects,no skillnodes/freepoints/duplicatebattleability. Exactfaction+culture/namedactualleader+healthycommander guards;wounds/embark/commanderchange/confed/loadrefresh,no stacking;saveoldfirsttick supportedbycode/mock,engineunproven. ExistingHuyenkits unchanged;+2ControlstackswithMoonlitOrder4=6local.59Luatests+275semanticchecks/DBlocroundtrip;DB-onlydiagbefore{'NoReferenceTableNorColumnFoundNoPak': 423, 'FieldWithPathNotFound': 470, 'FileOverwrite': 2},after{'NoReferenceTableNorColumnFoundNoPak': 427, 'FieldWithPathNotFound': 470, 'FileOverwrite': 2},0newunexpected,notzero diagnostics. Fullsourceauth/allpayloadSSDreadback/datastreamchecksum/index+10newpayloadreadback;notfulldataoutputreread. Newhash38fe309156f6b4a52143e7d5148c317f256a2cff93316822cb37b9a85c4dbfe5,backupbuild/faction-bonuses/backup. PreservesDaLien1.00/DaAnhallLOD0/loreflags/allgameplay. No game/save/launcher/Workshop/Git/LFSchange. FuturebaseupdateddataV74;originalbuild/distV74requiresALL3deltas. docs/AULORIAN-FACTION-BONUSES.md;src/campaign/aulorian-faction-bonuses.json;tools/*Aulorian-Faction-Bonuses.py;templates/tests/aulorian-faction-bonuses.lua.


- DA ANH FULL DETAIL DIRECT V74 UPDATE (2026-11-30): user explicitly confirmed always LOD0, including distant camera. Updated existing dataV74 samefilename,3private RMV2(body/handbow/knife) only. All4LOD slots contain byte-identical originalLOD0meshsections; original thresholds/levels/quality preserved. Body99503triangles,handbow1387,knife454 perLOD. LOD0 mesh/material/weights/UV/pivots exact;textures/mips/skeleton/animations/DB/scripts/gameplay/loreflags unchanged. DaLien scale1.00 retained. Authenticatedbase b5faf74c5d98ba0ca5f647705455b2dd7cda17340e6c089a8f07cfa2f720d30e, newhash 5b7f3773ecadca94d051ccabb181d290b0cca10fce257b5172da32d880d5c6b0; allpayloadhashes fullondiskreadback passed, RMV2parser all4LOD checks passed. Recoverablebackup build/da-anh-full-detail/backup. Samevariant battle/campaign;no globalMoonshadowoverride. SourceBlenders untouched. Runtime distance/rendering unverified,nogamelaunch,launcherunchanged;far-distance GPUload increases. Futurebase updated dataV74; oldbuild/distV74 needs BOTH DaLien scale+DaAnhLOD deltas. docs/DA-ANH-FULL-DETAIL.md;src/campaign/da-anh-full-detail.json;tools/*Da-Anh-Full-Detail.py.


- DA LIEN VISUAL SCALE DIRECT V74 UPDATE (2026-11-30): user requested normal human size comparable to Alchemist. Actual game data already contained V74, V73 absent; metadata reconciled to existing V74, patched IN PLACE same filename. Variant mc_da_lien scale1.15->1.00(-13.0435%); shared campaign/battle variant and attached props. Exactly4bytefield changed, full backup authenticated priorhashcee7c0b4aa5c69560cdf175201d13bdd988859075a866d96e9932c9f8b7736b9, allotherbytes verifiedequal, RPFM decodedroundtrip1field. Newhashb5faf74c5d98ba0ca5f647705455b2dd7cda17340e6c089a8f07cfa2f720d30e. Models/weights/Neferataanimations/stats/skills/loreflags/launcher unchanged. Offline measurements do NOT prove exactruntimeAlchemist-size match; freshbattle comparison pending,nogamelaunch. Full backup build/da-lien-scale/backup; original build/distV74 remains old checkpoint, MUST extend updated dataV74 or reapply scale delta. This supersedes old installedV73/noV74data statements by observed file state, not claims of launcherenabled verification. docs/DA-LIEN-VISUAL-SCALE.md;src/campaign/da-lien-visual-scale.json;tools/*Da-Lien-Visual-Scale.py.


- DEFAULT DIRECT DATA-PACK UPDATE (2026-11-30): user explicitly says from now on edit/update the currently used pack directly. Future authorized mod changes must update the existing operational pack in game data, retaining its filename/load order and one complete project pack, with a recoverable backup first; do not default to a separately named addon or a project-only candidate unless specifically requested. Recheck whether the game is running before replacement; never terminate the user's game automatically. For THIS already-built lore/flag V74, user immediately said to leave it as-is: cancellation of the proposed V73 replacement. No install or backup mutation was performed in that interrupted installation step. Current data remains original updated V73 hash7a3a763afe53fcba96b7b19a2427e5f2d5db86f95f8ced5f72348ed7b4f076b4; V74 candidate hashcee7c0b4aa5c69560cdf175201d13bdd988859075a866d96e9932c9f8b7736b9 remains project-only. Future work must reconcile this candidate before changing the live base so its completed lore/flags are not silently lost. This user preference supersedes earlier default no-data-copy rules for FUTURE tasks, not this V74 exception.


- LATEST COMPLETE PROJECT CANDIDATE V74 LORE/COMPACT FLAG (2026-11-30): user resumed Git4baff09 handoff after confirming updated gameV73hash7a3a763afe53fcba96b7b19a2427e5f2d5db86f95f8ced5f72348ed7b4f076b4 atH data. Built ONEcomplete mc_agents_of_the_moon_v74_lore_flag.pack,2732389523bytes,SHA256 cee7c0b4aa5c69560cdf175201d13bdd988859075a866d96e9932c9f8b7736b9;futureprojectbase74,NOTinstalled. Installed-file metadata now73/7a3...,loadorderunverified. DoNOTextend older4d6...project73.77privateunitforms(72CB+5hidden/summoned)+224buildingvariants routedprivate lore;privateSigmar/Lady/Empire/DragonEmperor/WWD prose removed includingresolvedaliases. Shared3deitycanon/politicalrivalry/barriermystery retained,no newbarriermechanic. Compactflagprivate6assets,24/64/256RGBA+rotated112x90+DXGI78BC3DDS256/9mips;v1mastersbyteexact,AIcleanupattemptsnotselected,oneopaquecomponentat256,subpixelfringenotclaimedzero. Compactbanner/strategycrimson,uniformcoloursunchanged,Moon/Nordland untouched. WrongfrontendsCompactFranz/Empire andMoonUngrim/Todbringer/Dwarfvoice removed;existingportraits+2silentheraldicCAMVv0VP8clips/2loadingstills,offlineffmpegdecodepassed;engineUI/runtimeunverified. Allstats/skills/recruitment/cards/72CB/startpos/scripts/models/animation/hotfix/ThieuUy21/515/Sariwa/refuge/tech/trade/upkeep/piracy byte/semanticpreserved outsidealloweddisplayfields. 62624checks+DBlocroundtrip,423cache+5FileOverwrite,0unexpected(cache-specific). Fullbaseauth/writehash/changedreadback,nofulloutputgraphicsreread. NO data/launcher/game/save/native/Workshop/Git/LFS change. Build/coverage complete;deployment/liveUI/banner/texttesting pending;priorCompactraceconversionstillrequiresnewIEEcampaign. Deferrednavalideas unchanged. docs/AULORIAN-LORE-FLAG-V74.md;src/campaign/moon-v74-lore-flag.json;tools/*Aulorian*V74.py,Export-Compact-Flags-V74.py. Preserve originals/scenes.


- LATEST COMPLETE BUILD V73 FLEET UPKEEP (2026-11-30): user approved final reduced-upkeep design then explicitly requested integration. ONE complete project-only mc_agents_of_the_moon_v73_fleet_upkeep.pack,2620385085bytes,SHA256 4d6dc79175d0ab1f79aea05550ed2f34357f7e2a43deb78eb29067255e8f8b6c;extends authenticatedV72,latest futurebase73,installed metadata66 unchanged. CabinI-V reduction3/5/7/10/12%,damagehalf/ruinzero;remove only unique5 upkeep10%,keep postwinmovement10%/armyXP2/node;Deckhands SeaLegs upkeep15% (standalone63.75),allcombat/sea logic inclMD18/24 retained. Nativeblue16%/techs unchanged;raw qualifyingYinYang43%,Deckhandssea58%,Privy33%,before other modifiers. Three20slot estimates1183.66/1934.40/3406.03 (footAdmiral250,CabinV/allskilltech,sea,noSupplyLines/difficulty/items/traits/rounding).7DBrowchanges+1tooltip in4existingpayloads;allotherDBlocandallotherpayloads retained inclV72PrizeHold/coastalpiracy/patrolguards/Maritime/Compass/units/models. 20196semantic+DBlocroundtrip;416cache+5FileOverwrite,0unexpected. No Lua/model edits or redundant Lua test claim. Fullbaseauth/writehash/index/all4changedreadback,notfulloutputgraphicsreread. NO data/launcher/game/save/Workshop/Git/LFS changes. Runtime upkeep/save-load/damage/stacking requiregamecheck. Deferredportrelief/reinforcements/othershiptroops untouched. docs/FLEET-UPKEEP-V73.md;src/campaign/fleet-upkeep-balance.json;src/campaign/moon-v73-fleet-upkeep.json;tools/*Fleet-Upkeep-V73.py. Supersedes V72 upkeep magnitudes, not its preserved coastal bonuses.


- LATEST COMPLETE BUILD V72 COASTAL PLUNDER (2026-11-30): user approved Prize Hold/coastal piracy in ONE total mod, project only. mc_agents_of_the_moon_v72_coastal_plunder.pack,2620385187bytes,SHA256 db4f2aa40db39e33fc0f6ba3688be3e014482cd60e4e4c8fd92b29e7d508f3b1;extends authenticatedV71,latest futurebase72,installed metadata66 unchanged. CargoHold renamedPrizeHoldI-III, prices/shiprequirements unchanged;conditional coastalRaid25/50/75%,portSack10/20/30%,existingloot10/15/20 retained. Admiral Aulorian fleet-horde only;own building,damagehalf/ruinzero,landenemyportregion orseaRaid within20mapunits ofenemyport. Native income modifiers only,no scriptedgold/war/battles/teleport. If nativeSEA_RAID yieldszero,modifier cannotcreateincome;runtimeUNPROVEN. Actualcontestedport snapshot coversSack occupation;inlandtarget suppressesbonus,cleanup ondecision/movement/turn/load/ownership. TopHold loot aura/factionhidden removed;replen/attrition pairedaura normalized toownonly10/-40,no fleetstack. Existing15%lootskill/10%postwinmovement/DeckhandsMD18/24 andallotherV71gameplay/assets intact. BothRaidstances excludedfrommaritime readiness/protection,only2adapterguards+tooltip;no cargo/tech/Compass/state reset. 12883semantic+66Luaassertions+51maritimeregressions/DBlocroundtrip;416cache+5FileOverwrite,0unexpected. Fullbaseauthenticated/writechecksum/index+changedreadback;notfulloutputHDDgraphicsreread. NO data/launcher/game/save/Workshop/Git/LFS changes. Native seaRaidpayout/Sackmenu/eventorder/savepending/runtime needtest. Portrelief/reinforcements/othershiptroops remain deferred. docs/COASTAL-PLUNDER-V72.md;src/campaign/moon-v72-coastal-plunder.json;tools/*Coastal-Plunder-V72.py;templates/tests aulorian-*v72.lua.


- LATEST COMPLETE BUILD V71 FLEET DECKHANDS (2026-11-30): user approved cheap dual-blade sailor with seaMD reduced26->24. Complete project-only mc_agents_of_the_moon_v71_fleet_deckhands.pack, 2620372486bytes SHA256 cb02241465b04cef73f05bc1ce43c9818be4e457c22cf0802b2366e32619fa7d. ExtendsV70, preserve all prior content. Private mc_fleet_deckhands: shipCabinI-V only,tierI,1turn,300/75,120Ultra90High,60HP,armour20,LD45,speed35,MA24/MD18,charge12,20+6AP,+4antiinf,Yang,noStalk/Vanguard/Flanker,splash1,normal small terrain. Unit-set-scoped SeaLegs only atsea:LD55,speed38.5,MA32/MD24,charge20,23+6.9AP,upkeep60; no Admiral subtype gate. Native disembark/pending-battle snapshot and postbattle cleanup;41mock assertions, native event order/runtime NOT verified. Original source body/3heads/weapons/4LODs/sourcecards retained; privateXML, optional broken blood stumps omitted, legacy black texture fallback. 12889semanticchecks,DB/locroundtrip,7RMV2/34shaderchecks;414schema/cache+5FileOverwrite,0unexpected. No game/data/launcher/save/Workshop/Git/LFS changes; installed metadata66 unchanged, future base71. Other8shipcandidates and portrelief/reinforcements deferred,Japanese excluded. docs/FLEET-DECKHANDS-V71.md;src/campaign/moon-v71-fleet-deckhands.json;tools/*Fleet-Deckhands*.


- LATEST COMPLETE BUILD V70 MARITIME TECHNOLOGY/COMPASS (2026-11-30): user authorizes4private technologies and Monsoon Winds in ONE total mod, project only. Built mc_agents_of_the_moon_v70_maritime_technology.pack,2615112869bytes,SHA256 946746324b9c5c9b2180566bd846521f4dd1b52efa8fdcf071c63b466c66cff4. Extend V70 as latest complete base; installed metadata stays V66, NO data copy/launcher changes. Preserve V67monsters/V68no-Ivory/V69name. Four private tech keys replace only4Aulorian nodes, positions/cost/links retained; native Cathay techs untouched. Navigator+3merchant recruit/+20%relative pirate rejection; Charters+1slot/stormloss20->15%; Agreements+10%cargo/+10%sale; Fleet+1slot/+20%cargo. Slot target1+owned2charters, max3/faction, native economic effects only once. Monsoon replaces only Aulorian desert eligibility,20%cargo/20%sale/+1merchant rank; native desert retainsCathay, otherdirections same. Both CompassUI lists filter eligible desert/monsoon before size/order, preserve8positions; detail context/icon wired, native icon reused. Completed legacy research converts via native API with exact oldbonus cancellation, no unreached grants; partialresearch not transferred, oldCompass mayneed manualreselection, no cooldown/save reset.12816semanticchecks+50Lua scenarios+DBlocroundtrip;402cachewarnings+5FileOverwrite,0unexpected. Fullbaseauthenticated/writehash/index/allchangedreadback,NO fullHDDgraphicsreread/game proof. Runtime economy/cargo900target/multi-convoy/UI/migration remain unverified. Port-relief/reinforcement idea and ship-troop selection remain DEFERRED. No Git/LFS/upload. docs/MARITIME-TECHNOLOGY-COMPASS-V70.md;src/campaign/moon-v70-maritime-technology.json;tools/*Maritime-Technology-V70.py;tools/templates/aulorian-maritime-trade-v70.lua.

- DEFERRED MARITIME PORT-RELIEF BATTLES (2026-11-30): user explicitly requests saving the idea ONLY, do not implement or auto-include in later builds. PROJECT_GOALS.txt leading idea section: real caravan force attacks real port besieger; optional own Fleet Admiral reinforcement only within actual engine eligibility/range, no clone/teleport. Explicit declare-war choice if neutral; recheck port siege/owner diplomacy after victory, no automatic delivery. Never apply temporary-pirate cleanup to real besieger armies. Sea-to-land reinforcement, caravan battle return/save-load/casualties/death and exact thresholds remain unproven; fallback proposed Admiral already ashore. Keep wait/abandon when no valid besieger. V69 unchanged, no DB/Lua/assets/build/install/launcher/game/Git/LFS work authorized by this save-only request; ship troop selection remains paused.

- LATEST COMPLETE BUILD V69 MARITIME SILK ROAD NAME (2026-11-30): user approves The Maritime Silk Road as the official English name of Hai Thuong. Built mc_agents_of_the_moon_v69_maritime_silk_road.pack,2614676790bytes,SHA256 ac1d65c2844c3e91ea95a8c9376cb730276091134da0d2dd08b5277f9bf14707. Project build/dist only; NO data copy/launcher change; installed metadata remains V66. Extend V69 as latest complete base, retaining all V67monsters and V68no-land-Ivory-Road. Exactly2existingpayloads/3displayvalues: intro incident title and effect title loc plus matching effect DB localised_title. No duplicate loc keys/globalCathay rename; genericCaravansUI retained. Allotherpayloads byte-identical inclnetworkIDs/LongVi/routes/economy/Lua/savekeys. DB/locroundtrip+fielddiff passed;401schema/cache+2FileOverwrite,0unexpected;fullbaseauthenticated/outputwritedigest/index/2payloadreadback,NO fullHDDgraphicsreread or gameUIproof. Rename itself needs no save reset; V68 old-network initialization limitation still applies. No game/Git/LFS/upload. docs/MARITIME-SILK-ROAD-NAME-V69.md;src/campaign/moon-v69-maritime-silk-road.json;tools/*Maritime-Silk-Road-V69.py;build/moon-v69-maritime-silk-road.

- LATEST COMPLETE BUILD V68 NO AULORIAN IVORY ROAD (2026-11-30): user requests removing land Ivory Road from Aulorians while preserving Maritime. Built mc_agents_of_the_moon_v68_no_ivory_road.pack,2614676750bytes,SHA256 00eb7d0a7645dd501bf7de91331768dbfb77822e94d83351715c11af3a8204e3. Project build/dist only; NO data copy/launcher changes; installed metadata remains V66. Extend V68 as latest complete base, retains ALL V67 including6monsters. Exactly3existingDBpayloads change: remove3mc_aul land network group memberships and their6culture/campaign criteria; nativeCathay/Bhashiva networks/registration unchanged. Allotherpayloads byte-identical including MaritimeLua/LongVi network/CaravansUI. Sixculture/campaign eligibility cases+DBroundtrip passed;401schema/cache+2FileOverwrite,0unexpected;fullbaseauthenticated/outputwritedigest/index/3payloadreadback,NO fullHDDgraphicsreread. Newcampaign for native network initialization; oldsave network maypersist, no forced migration/caravan deletion/save edit or runtimeproof. No game/Git/LFS/upload. docs/AULORIAN-NO-IVORY-ROAD-V68.md;src/campaign/moon-v68-no-ivory-road.json;tools/*Ivory-Road-V68.py;build/moon-v68-no-ivory-road.

- LATEST COMPLETE BUILD V67 MONSTERS (2026-11-30): user explicitly authorizes implementing all six approved replacements in ONE complete mod; NO copy to game data or launcher edits. Built mc_agents_of_the_moon_v67_monsters.pack,2614677236bytes,SHA256 e361e9aa4c196a5c0eed8e42f9ea3c69abef9039c1b9fa0242e127fbce216032. Project build/dist only (hardlink). Extend V67 as latest complete development base; active-project-pack.json remains V66 INSTALLED, latest-built-project-pack.json points V67. Six existing private Aulorian IDs retained; native units/recruitment/CB roster/quests/scripts untouched. Ward-Beasts V1/16Ultra12High8Medium4Small/.5 native models; clean Construct/Harmony+three private abilities; no old breath/mirror/conduit/shield/Wounds. Sky fixed blue/red; two Treeman ordinary donors with distinct leaf palettes+Sentinel corresponding stats/kits; only RoR Redirecting Aura; Phoenix Flamespyre donor with lotus-scroll crimson/gold texture and cool-white/pale-gold emission, geometry retained and no donor rebirth. 700semantic checks,DBlocroundtrip,4LODs,66poses/0importwarnings;401schema-cachewarnings+2FileOverwrite,0unexpected. Fullbaseauthenticated/write-streamdigest/index/allchangedreadback;NO fullHDDoldgraphicsreread or game/runtimeproof. Test aura filters/nonstacking/Silence/High scaling/mountlesscombat/VFX/save compatibility in engine. No Git/LFS/model/pack upload. docs/AULORIAN-MONSTERS-V67.md;build/moon-v67-monsters;tools/*Monsters*V67*,monster67lib.py. Supersedes proposal-only restrictions for these six, not ship-troop deferral.

- ACTIVE COMPLETE V66 SHARED AULORIAN MARITIME (2026-11-29): user explicitly requires ALL Aulorian factions to share Long Vi as their sole departure hub, like native Cathay/Shang-Yang. Supersedes V65 Moon-only and origin-ownership restrictions. Installed/enabled mc_agents_of_the_moon_v66_shared_maritime.pack,2553661687bytes,SHA256 db90e6b093478254ac51a691129ea9626b0329490ce4eff76c34a2d09319cffd,order63;V65retaineddisabled,oneownedpack,deps/unrelatedunchanged. Fourexistingpayloadsonly:factioncriterionzeroed,bundledescription,loc,existingLua;allotherV65payloads byte-identical. Registration culture mc_aulorians+IEEcampaign only;oneexistingnetwork/LongVi entrance,no ownership/diplomacy/siege gate on origin. Per-faction cash/cargo/reputation/journey/prompts/slotcap/patrol ledger;oneactiveEACH,ownAdmiralsonly. Owner context restored on nested calls/captured in async battle callbacks;nativeotherculture/oldland-network rewards forwarded. ExistingMoonSAVEkey mc_maritime_trade_v65 retained withoutreset;otherfactionsnamespaced. Newlyenabledfactions mayneednewcampaign,nosaveedit. Existingrates/events/units/skills/models/recruitment/ships/questsunchanged;shiptroopselectionstillpaused;fullescort/Admiralreinforcementunimplemented. 38Lua scenarios/native listener integration/DBlocroundtrip/effectivediagnostics passed;counts{'NoReferenceTableNorColumnFoundNoPak': 389, 'FileOverwrite': 2},0unexpected. Completeinput authenticated,matchedwrite-stream hashes,bothindices+all4changedpayloadreadback;NO fullHDDgraphicsreread. RuntimeUI/sea/movement/battlereturn/save-load/MPunverified,nogamelaunch/Git/LFS/upload. docs/AULORIAN-SHARED-MARITIME-V66.md;src/campaign/maritime-trade.json;tools/*Maritime*V66*;build/moon-v66-shared-maritime. ExtendSINGLEcompletebase.

- HISTORICAL V66 PRE-INSTALL CHECKPOINT (2026-11-29): latest user requires ALL Aulorian factions share Long Vi, no ownership requirement; do not regress to V65 Moon-only/owned-port design. Source and complete project V66 built, 38 Lua tests + effective DB/loc checks passed. Project pack build/moon-v66-shared-maritime/mc_agents_of_the_moon_v66_shared_maritime.pack SHA256 db90e6b093478254ac51a691129ea9626b0329490ce4eff76c34a2d09319cffd,2553661687bytes, fully written/flushed; game .incoming incomplete after H disk-full. Active pack STILL V65; do not claim V66 installed. User asked for ~1GB additional free H space. Resume ONLY game copy with tools/Resume-Maritime-Trade-V66-Game-Copy.py (bounded memory, authenticated C SSD source) then Install-Maritime-Trade-V66.py; no rebuild/delete project pack. See src/campaign/moon-v66-shared-maritime-pending.json and build/moon-v66-shared-maritime/recovery-status.json. Scope/old-save/owner isolation/native listeners tested; no game launch/Git/LFS/upload.

- ACTIVE COMPLETE V65 MARITIME TRADE (2026-11-29): user explicitly authorizes implementation, superseding the earlier proposal-only restriction. Installed/enabled mc_agents_of_the_moon_v65_maritime_trade.pack,2553659401bytes,SHA256 f481c242e401f89c8173114908bee54bfc9c442c38e60aad084cd358ea117051,order63;v64retaineddisabled,oneownedpack,deps/unrelatedunchanged. ALL v64payloads byte-identical;19DB/loc+oneLua new. NativeCARAVAN network exactMoonfaction+mc_aulorians+cr_combi_expanded;LongVi origin,Haichai/Lashiek/Lothern,44nodes,oneactive/600cargo,6events,boundedreputation,privateevent/rewardhooks forwardingforeigncalls. Admiral local next-waypoint patrol35range/8units/60%strength/50%movement,allremainingmovementcost;nativeconstructionPATROLunchanged,readiness/position/expirychecked,noremoteorstacking. PortreliefrequiresactualunblockedportandnearbyreadyAdmiral;100XPonceonserviceddelivery,nopassivegold/XP,newskills/models/CBcards. Piratecoastalbattleonlymerchantforce,trackedImperialQBforcecleanup,noallarmykill/noAdmiralteleport;fallbacktributeifsafespawnunavailable. Fullescort/actualAdmiralreinforcementNOTimplemented;ship-onlytroopplanandJapaneseexclusionsstillpaused. 336DBrefs/roundtrip/26Lua scenarios/authenticatedsource+matchedwritestreams+bothindices+allnewpayloadreadbackpassed;fullHDDoutputrereadNOTcompleted;compacteffectivediagnostics;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 390, 'FileOverwrite': 2},0unexpected. Sea-regionBBOX/settlementcentreschecked,NOTtilepassabilityorengineproof. Newcampaignrequired;UI/movement/seaembarkation/contracts/battle-return/save-load/MP/balanceruntimeUNVERIFIED,nogamelaunch/saveedit/Git/LFS/upload. docs/AULORIAN-MARITIME-TRADE-V65.md;src/campaign/maritime-trade.json;tools/*Maritime*V65*;build/moon-v65-maritime-trade. ExtendSINGLEcompletebase.

- PROPOSED MARITIME TRADE / FLEET ADMIRAL ROLE (2026-11-29): user requests saving the Hai Thuong design only. See PROJECT_GOALS.txt leading [ĐỀ XUẤT — CHƯA TRIỂN KHAI] section: autonomous merchant convoys separate from existing melee Admiral; sea-route segments; local patrol/trip escort/port relief; real presence and readiness costs; no remote or stacking protection; completion-based rewards, no passive XP/gold farming. Prototype route movement/UI/save-load and actual Admiral battle participation remain unverified. Suggested first scope:3routes/1activeconvoy/1cargo/~6events, patrol+port relief first, full escort/intervention later; no numeric balance finalized. No implementation/build authorization; do not auto-include in later builds. ExistingV64 and postponed ship-troop selection/Japanese exclusions remain unchanged. Documentation-only.

- DEFERRED SHIP-ONLY TROOP SELECTION (2026-11-29): user explicitly postpones choosing/integrating Jade Sea Fleet troops for Aulorians and requests this saved in PROJECT_GOALS.txt. See its [TẠM HOÃN] section for exact9candidate/12excluded lists. Candidates remain unapproved for integration; exclude the listed Japanese-style Samurai/Ashigaru/YariCavalry/Akatsuki/Hatamoto/Oni/Inari/Misaki units. Do not auto-include in later builds; resume only at user request. Existing completeV64 meleeAdmiral/ship/32sharedAulorianrecruits remains unchanged; no source-exclusive troops integrated. Reference gallery build/jade-sea-fleet-unit-cards. Documentation-only update; no gameplay/build/install/launcher/Git/LFS changes.

- ACTIVE COMPLETE V64 AULORIAN MELEE FLEET ADMIRAL (2026-11-29): user authorizes Jade Sea Fleet First Aboard melee Admiral with buildable ship, Aulorian recruitment and land/sea movement inside ONE complete mod. Installed/enabled mc_agents_of_the_moon_v64_fleet_admiral.pack,2553572920bytes,SHA256 8bc557deaf2a26e89a8100506eb0e333d6a3306452cc6069f4db13b68075eea8,order63;V63retaineddisabled,oneownedpack,deps/unrelatedentriesunchanged. ALL existing V63payloads byte-identical. Private subtype mc_aulorian_fleet_admiral,force mc_aulorian_fleet_horde;oneCBroot+3mounts,67totalraceforms(29character/38troop). Source melee stats/56node tree/horse/Jinjing/SeaLongma retained;no caster or additional sourcecharacters. 10ship slots/10chains/32regularAuloriantroops;noOnyx/RoR/summon recruitment,no sharedCathay roster edits. Private core buffs cover Aulorian troops. Native-sourcehero recruitment effects omitted. Pool scoped exactMoonfaction+mc_aulorians,oneFirstAboard candidate when owning province-capitalport,source on-creationImmortality;2developmentpoints oncepernewforce,existing ships never rebuilt/reset. Source sea/land uniforms,non-sea-locked character-bound force,construction/recruitment stances retained;self recruitment only,noMistLanding/Dedication/nearbyarmy recruitment. CB missing four native skill options restored as gated direct options;private gated FleetEndurance preserves campaign unlock;no duplicate native/private aura;SeaLongmaWake onlyitsmount. 232newasset payloads incl7unchangedRMV2/twoexactsourceprofiles;184WSmaterialassignments checked,originalUIaliases/no newrenders. Private XML removes legacy optionalstumps and fixes missing source masks/hullmap/normal with native neutraltextures. 128source profile optionalmetadata/soundtemplate/enginegraph refs absentfromdonor/native retained,required clips resolved;not runtimeproof. 1936DBrefs+DB/locroundtrip+Lua boundary/idempotence+fullcanonical/bothoutputhash checks passed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 387, 'FileOverwrite': 3},zero unexpected. Runtime battle/mountfit/shiplandfall/buildingretention/recruitment/wounding/load unverified;no game launch/save-fileedit/Git/LFS/upload. docs/AULORIAN-FLEET-ADMIRAL-V64.md;src/campaign/fleet-admiral.json;tools/*Fleet*V64*;build/moon-v64-fleet-admiral. Extend this SINGLEcompletebase.

- ACTIVE COMPLETE V63 AULORIAN UNIT NAMES (2026-11-28): user explicitly chooses approved Dai Viet names for RACE Aulorians, NOT global Cathay. 38approved roster entries with latest IroncladVanguard and later private/character names preserved;37private native troop/summon clones, existing MoonLoyalist/Cannon IDs reused. Native Cathay main/land/names/appearance/permissions unchanged. Only current Moon faction belongs to race; private permissions/recruitment scoped to cr_cth_agents_of_the_moon. 63visibleCBforms remain(25character/38troop); oldnativeMooncards hidden; Onyx regular/RoR stillhidden. Clone combat fields exact source;609unitset membership/exclusion links plus relevant ability/attrition/experience/UI junctions preserved. 222recruitment rows preserve sourcelevels/XP/conditions with Moonnative denials;6AulorianRoRpoollinks useprivategroups/samecaps/replenishment/levelgates.5existingprivateMoonspell spawnfields retarget AncestralDefenders only;no new spell/skill IDs orcheckboxes. 111originalUIaliases byte-exact,zero cardrenders;models/weights/LODs/materials/textures/nativeclips unchanged. Protected DLCownership table notshipped;source main.special_edition_mask andexistingroster visibility retained. Campaign adapter uses native upgrade_unit only correctMoonfaction+culture, firsttick/deferredcreation/training/turn/region; no armyrecreation/queuecancel/restock. Reacquires invalidatedunitlists;idempotent; noforcedHPwritewhenstrengthpreserved;restoreslostchevrons. Actual engine HP/partialXP/banner/customname/garrisonregeneration UNVERIFIED. Nativebuilding-tree garrisonpreviews may retain oldlabels. Existing-saveRoRpools notforciblymigrated;newAuloriancampaign recommended. Externalhardcoded scripts/sharedforeign summons notgloballyrewritten. Native oldGrand conversions use alreadyapprovedMoon20s cannon. Cloneparity/CBscope/recruitment/buffs/RoR/summon/locUIhash/roundtrip/Luamocks passed;no projectquestscript references renamednativekeys. Fullcanonicalinput andbothfulloutputchecksums verified. Installed/enabled mc_agents_of_the_moon_v63_aulorian_names.pack,2341112209bytes,SHA256 d9840c655687f99ba3ec24dc842984536853a6a5fa51aca714fa2aacb47f277c,order63;V62retaineddisabled,oneownedpack,deps/unrelatedunchanged. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 347, 'FileOverwrite': 3},zero unexpected. V62elephant repairs/fullEastSea preserved;Git elephant model stillunintegrated. No gamelaunch/save-fileedit/Git/LFS/upload. docs/AULORIAN-UNIT-NAMES-V63.md;src/campaign/aulorian-unit-names.json;tools/*V63*;build/moon-v63-unit-names. Future extend this SINGLEcompletebase.

- ACTIVE COMPLETE V62 ANIMATION INHERITANCE REPAIR (2026-11-28): user reports both elephant types crash while loading battle. Confirmed V61 race split omitted Cathay animation-pack inheritance: mc_sc_aulorians mapped only mc_aulorians although elephant/mahout/bowman and13other project profiles register under wh3_main_cth_cathay. Added culture_packs association wh3_main_cth_cathay -> mc_sc_aulorians, retaining private mc_aulorians association and all race/faction identity. Also explicitly registers original Elephants man profile hu1_tomb_skeleton_dual_swords under mc_aulorians; its former Tomb Kings-only mapping was absent for Moon. TWO existing private animation-registration DB payloads change;24 omitted source animation/metadata payloads added, including backslash-only clips and persistent elephant/mahout metadata. Intake resolver repaired to parse both separators, explicit metadata and brace-token sound paths. All previously shipped clip/profile/model/stat/crew/startpos payloads byte-identical to V61. 312 shipped elephant source assets hash-match;3compiled profile blocks and DB roundtrip checked;747 profile-resource references audited,zero unresolved required resources,2legacy optional sound paths absent from both source/native retained and documented. Full canonical input and BOTH complete output checksums verified. Installed/enabled mc_agents_of_the_moon_v62_animation_fix.pack,2335784396bytes,SHA256 b6d77f7dc099b15965e58c62c1527a303903ffad9e4fadeadd59e1a83884da7e,order63;V61 retained disabled,one owned pack,dependencies/unrelatedentries unchanged. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 339, 'FileOverwrite': 3},zero unexpected. Missing resources/associations fixed, but exact crash exception/ingame resolution NOT proven without user retest; no fresh crash dump available. New Git elephant model remains unintegrated/source unchanged. No game launch/Git/LFS/upload. docs/AULORIANS-ANIMATION-REPAIR-V62.md;src/campaign/moon-v62-animation-inheritance.json;build/moon-v62-animation-inheritance. Extend this single base.

- 2026-11-28 ELEPHANT GIT MODEL REVIEW ONLY: fetched origin/codex/elephant-model-animation-checkpoint commit f5d8e2564d2ee096fc30bed9eaab09985b02e767; exported six asset files into assets/working/cathay-war-elephant, verified Git blobs and portability SHA256. Main/dirty local work preserved, remote AGENTS not overwritten; regular Git objects, no LFS. Both scenes independently opened in background Blender4.5.15 with autoexec disabled; no live user scene changes.12packed images,zero external used images/libraries. Trial elephant66-bone native OvN war tech bind matches names/order/parents/rest matrices EXACT;9551 bare-body vertices preserve native source skin weights exactly. Six crew96-bone rigs match Cathay humanoid01e rest exactly; incompatible with the currently used legacy72-bone Araby bowman animation profile. Their roots coincide with native ap_crewposition0..5 at stand; full firing/sync remains unproven.18sampleposes across6montageclips finite; stomp diagnostic visually confirms breast-apron/front-leg intersections. Working assembly535028triangles,476meshobjects+20curves,69objectswithoutUV; not a finished game export/LOD set. Whole assembly best matches single mc_moon_war_elephant six-crew architecture; ordinary herd mc_moon_elephants can reuse body/armour but adding six gunners changes its current role and needs a separate decision. Requires cloth/rig fit, mesh reduction/LODs, UV/material/RMV2/DDS/VMD preparation, proper gun crew profiles/private weapons/projectiles and game tests. Native game clips retained; never export the stationary328frame montage. ADDITIONAL CONFIRMED V61 DATA FOLLOWUP: new Aulorian subculture currently maps only animation pack mc_aulorians, while existing custom elephant profiles remain registered only for wh3_main_cth_cathay. Explicit inherited association wh3_main_cth_cathay -> mc_sc_aulorians is absent; add/verify it before integration (runtime animation failure not yet observed). This finding is not a model defect and must be considered for the broader race. Current user asks retrieval+assessment only, NOT game integration/build; active complete V61 unchanged. Reports build/elephant-git-model-review and docs/ELEPHANT-GIT-MODEL-REVIEW.md; src/campaign/elephant-model-review.json.

- ACTIVE COMPLETE V61 AULORIANS RACE (2026-11-28): user explicitly separates Agents of the Moon into a NEW RACE named Aulorians. Actual culture mc_aulorians and subculture mc_sc_aulorians, not a global Cathay rename. Only faction cr_cth_agents_of_the_moon reparented; original key/index/startpos faction205/leader/locations/armies/names/quests retained. Native Cathay and East Sea Empire faction rows unchanged. New Custom Battle race uses Moon itself as selectable faction (same flags and faction-scoped reskins):63 visible unit/forms incl25 character forms; native non-character Cathay roster plus approved Moon private replacements, all private Moon heroes/lords. Existing Cathay-MP Moon character grants explicitly hidden with campaign_exclusive=true; Aulorian permissionsfalse, no global unit flags. Zhao one existing family/three forms, mount/uniform/Item profiles preserved. Onyx regular/RoR and native Jade Lancers/Grand Cannon excluded; private Loyalist/Cannon used. Native Cathay LL/heroes and East Sea Heinrich/Sariwa NOT moved. Private full74node/78link technology graph, native tech keys/costs/positions preserved; startpos ONLY Moon FACTION_TECHNOLOGY_MANAGER node-set array cth_mil->mc_aulorians_technology plus new string, all other Moon faction state semantically identical, all other records byte-preserved by scoped ESF rewriter. New campaign REQUIRED for this startpos change; no old-save migration.213 conditional campaign-group members cloned with ALL AND conditions/context/priority; core building availability/154visual variants/agent details/relations/edicts/resources/unit sets inherit Cathay templates, other factions not overwritten. Three existing Moon-only art culture filters updated, art IDs/models unchanged. Native-compatible caravan/trait/Order-victory registry adapters deep-copy only new culture keys; harmony callbacks scoped to new race and skip native-handled human Cathay transitions to avoid multiplayer double reset. MIXER registration uses original frontend ID1104464346 and new culture visibility. Lua mocks/identity/graph/criteria/roster/scope/DBlocroundtrip/compact preflight/full diagnostics passed. Native/third-party hardcoded culture-specific events not universally rewritten; full mechanics/campaign UI/recruitment/combat/save compatibility UNVERIFIED. SourceUI/audio/skin still Cathay fallback; no new race artwork. Installed/enabled mc_agents_of_the_moon_v61_aulorians.pack,2335504165bytes,SHA256 6de4ce95806ad3a1c3abba2fd8d908402c8e9280423686d7cd46b4f99cd425d3,order63;V60/older retained disabled,one ownedpack,dependencies/unrelated entries unchanged. 21 oldpayloads changed (faction/art/CB/startpos only); all other V60 bytes exact incl CranetierII/range150,Ironcladspeed92/WS32,Mooncannon20s,skills/items/models/animations/quest scripts/fullEastSea. Input SHA verified; two independent serial H output write-stream hashes matched,fsynced;bothindexes/all edited+added payloads read back. Full output checksum reread NOT performed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 339, 'FileOverwrite': 3},zero unexpected. Build/dist immutable hardlink;game independent H copy. No game launch/save edit/Git/LFS/upload. docs/AULORIANS-RACE-V61.md;src/campaign/aulorians.json;tools/*Aulorians*;build/moon-v61-aulorians. FUTURE: extend this SINGLE base; Moon CB permissions target cr_cth_agents_of_the_moon with campaign_exclusive=false, NEVER add Moon back to Cathay MP; new culture/subculture links use Aulorian keys. Earlier Moon preview-only CB policy is superseded for this separate race.

- ACTIVE COMPLETE V60 THREE UNIT UPDATES (2026-11-28): user resumes build and authorizes all three pending changes in ONE complete pack. Installed/enabled mc_agents_of_the_moon_v60_crane_ironclad_cannons.pack, 2335388704bytes, SHA256 a751dc4593820a90f18bbb60f6d5964508db311085edfb141e625fc2259f7d36, order63; V59/older retained disabled, exactly one owned mc_/edh_ active, dependencies/unrelated launcher entries unchanged. (1) Moon mc_crane_handgunners/Crane Gunners (Handguns): tierII, gunners1/2/3, range150, source90men/armour30/600+150/1turn/5+17AP/22ammo/13s/Yin+forest retained. Three native Nan Gau bodies/heads and two unchanged source gun props/four LODs, original source UI, native hu1e_blunderbuss_sword retained; source mod not required. (2) Ironclad Vanguard existing key: speed78->92 via new private horse entity run9.2 linked ONLY by private gold mount; WS26->32=22+10AP. Armour100/charge85/60men/HP6060/prices/4.7s/native geometry/animation/mass/charge speed10.8 retained. Shared horse entity and Loyalist unchanged. (3) mc_moon_grand_cannons/Grand Cannons: private Moon-only unit+engine+weapon+projectile, base reload22->20s; native450range/88+352AP/22ammo/all other combat fields/costs/models/UI/14unitsets retained. Recruits at same regular gunners2/3; Moon-scoped native recruitment denials, private allowances; faction-exclusive CB permissions for previews, no shared Cathay CB grant. Other Cathay/native cannon stat records untouched; old native cannon save units/queues/garrisons are NOT converted. Only TWO old payloads changed (Ironclad weapon and gold mount); 61 payloads added; every other V59 payload copied unchanged incl starting Levy/character kits/elephants/full East Sea. Input full SHA verified with bounded16MiB reads; two independent H outputs written SERIAL from cached input, identical full output write-stream hashes, fsynced, both indexes/all edited+added payloads read back; native original cannon icons/infopic/minspec fallback copied byte-exact after diagnostic caught missing private minspec; repair verified EVERY pre-repair payload byte, and final FULL output checksums were read back and matched. DB/loc roundtrip/native source equivalence/private scope/key collisions/50material shader assignments/138XMLrefs passed. Diagnostics {'NoReferenceTableNorColumnFoundNoPak': 328, 'FileOverwrite': 3}, zero unexpected. Build/dist one immutable H hardlink; game independent H copy. No game/save/Git/LFS/upload. Runtime recruitment/firing/appearance/horse synchronization/balance unverified. This supersedes all earlier pending V60 notes; no pending items remain from these three requests. docs/MOON-UNIT-UPDATES-V60.md; src/campaign/moon-v60-unit-updates.json; tools/*V60-Unit-Updates*; build/moon-v60-unit-updates. Extend this single complete base, no addons.

- 2026-11-28 PENDING IRONCLAD SPEED REVISION: user explicitly raises Ironclad Vanguard pending running speed84->92 to match Great Longma ground speed. Prepared private mc_ironclad_vanguard_fast_horse run_speed8.4->9.2 ONLY; canonical active speed78 remains unchanged until a future combined build. All other pending values retained: WS32=22normal+10AP, charge85, armour100,60men,HP/cost/recruitment/animation/mass/charge_speed10.8/attackinterval4.7 unchanged. This supersedes all earlier pending speed84 statements. Moon-only Grand Cannons22->20s and Crane tierII/gunnersI/range150 remain queued unchanged. User explicitly defers build; no pack/install/launcher/game changes. src/campaign/pending-unit-balance.json and build/pending-unit-balance/prepared/db/battle_entities_tables/zz_mc_pending_unit_balance.tsv updated; only two matching speed fields changed in metadata plus TSV run_speed. Active complete V59 retained.

- 2026-11-28 CONFIRMED PENDING GRAND CANNONS SCOPE: user explicitly chooses Moon-only and requests save for a later combined build. Grand Cannons base reload22->20s for cr_cth_agents_of_the_moon only; damage/range/ammo unchanged. Use private Moon unit/engine/weapon/projectile chain (suggested mc_moon_grand_cannons); NEVER override shared native cannon records or affect other Cathay factions. Existing native cannon units in saves are not automatically converted by a private clone. This resolves the earlier awaiting-scope note. Combine with pending Ironclad speed78->84/WS26->32 and Crane tierII/gunnersI/range150 when user resumes building. DATA SAVED ONLY; no build/install/launcher/game changes; active complete V59 unchanged. src/campaign/pending-unit-balance.json.

- 2026-11-28 PENDING UNIT BALANCE, BUILD DEFERRED: user leaves Crane Handgunners prepared for later build; requests faster/harder-hitting Ironclad Vanguard and slightly faster Grand Cannons. Prepared Ironclad speed78->84 (private entity run7.8->8.4), weapon18+8AP=26 ->22+10AP=32; existing private mount points to new private entity, shared native horse entity untouched. Mount reference audit: only mc_ironclad_lancers uses mc_ironclad_gold_horse. Charge85, armour100,60men,HP/cost/recruitment/animation/mass/charge speed10.8/attackinterval4.7 retained. Latest user buff supersedes previous regiment damage parity design. Grand Cannons effective chain audited: land->engine wh3_main_cth_art_grand_cannon->missile weapon/projectile wh3_main_cth_grand_cannon_ball; no project cannon overrides. Intended base reload22->20s (~10% theoretical faster firing), damage88+352AP/range450/ammo22 retained. Scope Moon-only private clone vs all-Cathay native change is awaiting user clarification; DO NOT silently apply global change. Data: src/campaign/pending-unit-balance.json; build/pending-unit-balance/prepared. Prepared row checks passed. No build/install/launcher/game/Git changes; canonical complete V59 remains active. Future complete build must combine Crane request AND these balance edits; current Crane-only V60 writer must be updated before use.

- 2026-11-28 PENDING V60 CRANE HANDGUNNERS: user requests tier II, first gun building and upgrades, range150. Moon-only mc_crane_handgunners prepared with original source models/UI, other effective source stats and unit sets retained. Source/assets/DB authored; no complete build or install. H USB source-pack read stalled; builder termination requested, Windows pending IO not immediately released. Active pack remains complete V59, launcher/game unchanged. Resume build/validate/install/record via tools/*V60* only after H IO recovers. Evidence: build/moon-v60-crane-handgunners/pending-status.json. DO NOT claim V60 integrated or enabled.

- ACTIVE COMPLETE V59 LEVY STARTING RECRUITMENT (2026-11-28): user requestsLevyHandgunners recruitfromstartlikePeasantSpears/Archers. ReplacesONLYv58Levybuilding_units_allowedpayload(3gunnersrows→23Moon-scopedprimarybuildingrows). ExactsharednativePeasantSpear/Archerbuildingintersection:normalCathaymajorI-V/minorI-III,BastionI-V,WeiJinI-V plusACTUALcustomLongVimc_long_vi_cth_settlement_1..5. Includescapital/minor/LongVilevelI;retainsreferenceXP/conditions;factioncr_cth_agents_of_the_moon+enabledtrue. NoRogue/Tigers/otherfactiongrants,nostartingarmy/freeunit/save/Luachanges. ALLotherparentpayloads copiedunchanged inclLevy580/152/1turn/tierI/stats/model/UI/8+20AP,V57Items/skills/mounts/elephants/fullEastSea. Fullcanonicalv58inputSHAverifiedduringonepasscopy;buildandindependentgamestagingreceiveidenticalwritechunksandfsync;bothindexes+changedDBpayloadreadback+roundtrip/referenceproofpassed. SHA256computedoveroutputwritestream,NOTfulloutputchecksumreread;storagebitrotreadbacknotclaimed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 304, 'FileOverwrite': 3},0unexpected. Installed/enabled mc_agents_of_the_moon_v59_levy_start_recruitment.pack,2334668076bytes,SHA256 455b281e3c717b004a214c2313121e2a882c8ae9d53ffa447d7e7e43f57d0a02,order63;v58/olderretaineddisabled,oneownedmc_/edh_,deps/unrelatedunchanged. Entireproject/build/dist/gameonH;build/distoneimmutablehardlink,gameindependent;noCjunction. CampaignUI/recruitmentruntimeUNVERIFIED,nogamelaunch/save/Git/LFS/upload. docs/LEVY-START-RECRUITMENT-V59.md;src/campaign/levy-handgunners.json andmoon-v59-levy-start-recruitment.json;tools/*V59*;build/moon-v59-levy-start-recruitment. ExtendthisSINGLEcompletebase,noaddons.

- V58 build storage returned to H (2026-11-28): build=H:\moon_cathay\build\moon-v58-levy-handgunners\mc_agents_of_the_moon_v58_levy_handgunners.pack; distribution=H:\moon_cathay\dist\moon-v58-levy-handgunners is a real H directory, not a junction. Build/dist share one immutable H artifact; installed game copy unchanged and independent. SHA256 c8c9b71180422b9b7701cca45f105ba387dcf6aea6aebd6355a4aa4fc8f50dc4. This supersedes the earlier temporary C storage statement; complete v58 contents/version and launcher are unchanged.

- ACTIVE COMPLETE V58 LEVY HANDGUNNERS (2026-11-28): user requests Moon-only PeasantHandgunners5.2.6 conversion and explicitly namesLevyHandgunners. Privateunitmc_levy_handgunners,cr_cth_agents_of_the_moon only;regularrepeatable,tierI,120DBmen,54HP/model,armour15,LD45,speed33,MA8/MD12,charge3,melee21+3AP,range145/ammo22,580/152,1turn. EXACTsourceeffectivecurrentnativerifle8+20AP/base13s copiedintoprivaterifle/bullet;unusedsource5+17/16s draftNOTsubstituted;sourceoriginalactuallypointsnativeCSTrifle. Moon-onlygunners1/2/3 recruitment(settlementII/III/IV),onefactionexclusiveCBpermission;nonativeunitreplacement/sharedCathaygrant/roguebuilding/undeadimmunitycopied. SourceYinHarmony/hideforest/expendable+12unitsets preserved. Source7models(3body/3head/rifle),all4LODs/geometry/weights/UVs/pivots/rawbytes unchanged;allXML/sourceDDSnamespaced,94actualmaterial/VFassignments+262XMLrefs checked;nativehumanoid01/hu1_empire_sword_rifle unchanged. 5unavailableoptionallegacybloodstumpslots omittedonlyprivateVMD;intactgeometry/sourcepackuntouched. Sourcecard/infopic+exactartminspecfallbackreused,noUIrender. 66newpayloads(17DB+loc+48graphics),EVERYexistingv57payloadbyteexact inclall28Items/4CBskills/3mountfixes/Moonveil/Zhao/elephants/fullEastSea. Installed/enabled mc_agents_of_the_moon_v58_levy_handgunners.pack,2334666149bytes,SHA256 c8c9b71180422b9b7701cca45f105ba387dcf6aea6aebd6355a4aa4fc8f50dc4,order63;v57/olderretaineddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Runtimeappearance/recruitment/firing/clipping/balanceUNVERIFIED,nogame/save/Git/LFS/upload. Roundtrip/sourceequivalence/assets/fullpayload/hashpassed;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 304, 'FileOverwrite': 3},0unexpected. STORAGE: returnedtoH20261128;build/moon-v58-levy-handgunners/mc_agents_of_the_moon_v58_levy_handgunners.pack anddist/moon-v58-levy-handgunners/mc_agents_of_the_moon_v58_levy_handgunners.pack arelocalHhardlinks;distributionisarealdirectory,nojunctiontoC. TemporaryCstagingissuperseded;installedgamecopyunchangedandindependent;sourceprojectH;futurebaseisinstalledcompletev58. docs/LEVY-HANDGUNNERS-V58.md;src/campaign/levy-handgunners.json andmoon-v58-levy-handgunners.json;tools/*Levy-Handgunners*;build/moon-v58-levy-handgunners. Extendthissinglecompletepack,noaddons.

- ACTIVE COMPLETE V57 CHARACTER COMBAT KITS (2026-11-28): user approved the full14type/27form proposal includingCBItems andmountskills. Adds28privateMP-exclusiveCBitemoptions,35privateabilitydefinitions usingUNCHANGEDnativephases/conditions/costs/limits andnativeitemcombatstatbonuses/icons;no globally renamednativeability/item/stat. 4paidCB-onlycoreupgrades:MoonveilMoonforgedArmaments(baseMetallurgyonly),TidecallerUndertowsGrasp(Tauntonly),DaLienMoonlitSanctuary(AuraLady),OrdnancePreparedEmplacements(Entrenchmentwithimmobilization). Nocampaignenableeffects,newskillnodes,inventorygrants/crafting/drops. 3mountrepairs:ONLYBastionCelestialLion getsMoonlionsRoar/FearsomeRoar+MoonlionsDefiance/WoundedPride(50%HPcondition);ONLYMoonveilSkyLantern getsLunarLookout/EyeDragon. AllLuke34sourceabilitylinks retained;engineerDwarfItems/Entrenchmentareapprovedroleborrowings,notlostLukecontent. Private5supersessionrules replaceFoeSeekerwithselectedMoonlitAdvance(3generals),HeinrichHKBwithselectedAdlerhorstsWrath,andDaLienRenewalwithselectedLunarReserve. These configureengineabilitysupersession,NOTprovencheckboxmutual-exclusion;nativeUI/cost/activation/stackingrequiresusertest. Allnewaurasretainnativephaseidentity/targetfilters;noclaimprivateunitrecipientcoverageorperfectbalance. OneexistingpermissionfieldchangedforgenericMoonshadowAssassintoconnectanewCBprofile,nounit/card/permissionadded;2frequency0nameIDs+loc. Existing13characterrecords/presets/rosterfamilies/Zhaomounts unchanged. Moonveil6Light+1Exorcism/oldomissions retained;noMetallurgyvariants/extraConduit/Trophy/Restock/factionmechanics/Neferatakit/freeBlessing/Woundsedits. Existing28itemsleaveHuyen5/DaLienMoonstoneintact. Models/stats/animations/scripts/quests/recruitmentandALLotheroldpayloadsbyteexact;onlyexistingpermissionpayloadchanged. Stage3editorreservedmetadataexcluded. Installed/enabled mc_agents_of_the_moon_v57_character_kits.pack,2314015614bytes,SHA256 553d5a0047496052396e5fa60e402b4be574150df10a4637c2caee3e873c22d3,order63;v56/olderretaineddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Build/disthardlinkedimmutable,gameindependenthashverified. Roundtrip/fullpayload/nativeequivalence/semanticchecks passed;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 294, 'FileOverwrite': 3},0unexpected. Nogame/save/Git/LFS/upload. docs/CHARACTER-COMBAT-KITS-V57.md;src/campaign/character-combat-kits.json andmoon-v57-character-kits.json;tools/*V57*;build/moon-v57-character-kits. ExtendthisSINGLEcompletebase,noaddons.

- CHANGE IMPACT / ABILITY DUPLICATION RULE (2026-11-28): user explicitly requires checking existing content and downstream effects BEFORE any proposal or implementation. For abilities: inspect the ACTUAL active pack, existing CB direct/lore/skill/item routes AND campaign skill tree, actual phase stats/attributes/targets/duration/CD/uses and contact effects. A different display name does not make a new mechanic. Distinguish same-character redundancy, cross-character stacking, and duplicate UI grant sources. Reuse existing keys where appropriate; never add a second copy/heal use/grant merely to fill a menu. Do not assume new private phases cannot stack; validate or explicitly defer. Preserve approved Moonveil balance and current unit roles (e.g. Ironcladcharge85,elephantsmonsterclass) when designing army buffs. No arbitrary one-new-skill-per-character quota. Withdrawn13skilldraft audited in docs/COMBAT-SKILL-PROPOSAL-OVERLAP-V56.md; no mod changes, activev56 retained.

- ACTIVE COMPLETE V56 MOON ELEPHANTS (2026-11-28): user choosesBOTH OvNArabyvariants,temporaryoriginalnames. mc_moon_elephants/Elephants:multi-elephant/mahout,TierIV,LongmaPaddocks wh3_main_cth_cavalry_3(settlement4). mc_moon_war_elephant/WarElephant:singlemonster/6autonomousbowcrew,TierIV,CelestialBeacon wh3_main_cth_magic_tower_3(settlement5),regularTerracottaSentinelbuilding. Moon-only,repeatable,2turn;source1300/325 and1450/362;sourcecombatHP/MA/MD/armour/charge/weapons/mass/speeds/scale/crewpoints/geometry/weights/4or5LODs/nativeclips retained. SourceOvNpackNOTneeded/enabled;onlyselectedassets/3profiles plusnativeCathayculturebindings/elephant01skeleton;noArabyfactions/scripts/startpos. 31models,274uniqueprofileclipsresolved,24mountposes/0importwarnings,194materialshaderlinks/0mismatches;geometryrendersviewed. PrivateXMLreferences only:strip5unavailableoptionallegacyhumanstump slots;neutralblackmaskfixesforlegacyplaceholders;unusedlegacyembeddedtexturesnotmistakenforactivemodernmaps. OriginalUIicons/infopics+exactartminspecfallbacks,noUIrender. 340newpayloads,EVERYv55payloadbyteexact inclMagistername/CB44links/Moonveil/Ironclad/fullEastSea. Installed/enabled mc_agents_of_the_moon_v56_elephants.pack,2313925380bytes,SHA256 ac0fa353e1bbc5f8a7d91173ba4be253597b29b4422f0178f0266ac9149cc89f,order63;v55/olderpreserveddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Build/distimmutablehardlink,gameindependentcopy. Sourceclosure/DBlocroundtrip/fullpayload/copyhashpass;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 286, 'FileOverwrite': 3},0unexpected(14more schema/cachewarnings thanv55). Nativebattle/recruitment/crewplacement/firing/collision/balanceUNVERIFIED,no game launch/save/Git/LFS/upload. docs/MOON-ELEPHANTS-V56.md;src/campaign/moon-elephants.json andmoon-v56-elephants.json;tools/*Moon*Elephant*/*V56*;reports build/moon-elephant-intake andmoon-v56-elephants. ContinueSINGLEcompletev56base,noaddons.

- ACTIVE COMPLETE V55 MOONCOURT MAGISTER NAME (2026-11-28): user renameslordZhaoYixuan→MooncourtMagister. LocalizationONLY:2existinglocpayloads/17rows;subtypeoverride,foot/horse/Longmaunitlabels,fixedCBnames_name_1986113210 andprivateoldname-bearingtooltips. ALLDB/keys/scripts/namesgroups/personalnamegeneration/models/skills/stats/mounts/CBcatalogsunchanged;everyotherv54payloadbyteexact incl44CBlinks/Moonveilbalance/IroncladVanguard/fullEastSea. Existingcampaignpersonalnamesnotforciblyrenamed,nosaveedit. Installed/enabled mc_agents_of_the_moon_v55_mooncourt_magister.pack,2172416106bytes,SHA256 69f32f3f5b431de44d889301f5b19d35ee69ec23d47724ed2439572279843783,order63;v54/olderretaineddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Build/distshareONEimmutableNTFShardlinkednewartifact(save2.17GB);gamecopyindependent;NOhistoricalpacklinking/deletion. Locroundtrip/fullpayload/gamecopyhashpass;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 272, 'FileOverwrite': 3},0unexpected. NativeUIunverified,no game launch/Git/LFS/upload. docs/MOONCOURT-MAGISTER-NAME-V55.md;src/campaign/moon-v55-mooncourt-magister.json;tools/*V55*;build/moon-v55-mooncourt-magister. ContinueSINGLEcompletev55base,noaddons.

- ACTIVE COMPLETE V54 CB ABILITY CATALOG (2026-11-28): user requests existing combat abilities selectable inCB forALLlords/heroes,keepingMoonveilbalance. Reviewed13characters/26forms;adds44unit→ability links for15forms/6characters:Heinrich6,SariwaEvasion1,HuyenVe4(Rally/SYG/FoeSeeker/HeroicKillingBlow),Assault4×3,Bastion4×4,OrdnanceExtraPowder×5. Each backed byexistingvisibleenabledcampaignskill;nativecanonical effecttargets usedratherthanretired/privatealiases. Onlyis_unit_upgrade=true,is_hidden=false,requires_effect_enabling=true,nonspell/lore abilities admitted. No newskills/globalflags/prices/power;innateMorePowder/Spotter/Frenzy remainnonselectable. MoonveilV52ALLpayloadsbyteexact:6Light+1Exorcism,noextrasrestored. OneNEWDBpayloadonly;EVERYexistingv53payloadbyteexact inclskilltrees/items/CBpermissions/characters/skillsets/scripts/models/DaLienneck/Zhao/IroncladVanguard/fullEastSea. Campaignstillrequiresexistingenableeffects;catalogadditionnotafreecampaignskillgrant. Installed/enabled mc_agents_of_the_moon_v54_cb_abilities.pack,2172415868bytes,SHA256 f44eb0f0d4dbd6b3226a8bc5357ed0f52fdddfcc339df830604336d6c3bd8c60,order63;v53/olderretaineddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Provenance/graph/roundtrip/fullpayload/copyhashpassed;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 272, 'FileOverwrite': 3},0unexpected. Actualcheckboxplacement/pricecalculation/activationinbattleUNVERIFIED;no game launch/save/Git/LFS/upload. ExistingregisteredskillUIreports/shared-effectaliasrisksarenotclaimedruntimefixed. docs/CUSTOM-BATTLE-ABILITIES-V54.md;src/campaign/custom-battle-abilities.json andmoon-v54-cb-abilities.json;tools/*V54*;build/moon-v54-cb-abilities. ContinueSINGLEcompletev54base,noaddons.

- ACTIVE COMPLETE V53 IRONCLAD VANGUARD (2026-11-28): user requests renameIroncladLancers→IroncladVanguard and Longma-levelstrength withhighercharge/slightlylowerarmour. Keeps existingmc_ironclad_lancers key/60riders/goldhorse/Celestialmodel/shield/nativehorsegeometry/weights/animations/speed/mass/buildings/prices1100/275/2turn. ActualnativedbLongma24riders:armour110/charge75/MA36/MD34/LD72/weapon45+20AP/4.7s/HP6072. Userexplicitlyselected60riderregiment-normalizeddesign:armour100/charge85/MA36/MD34/LD72/HPbonus93→6060total/weapon18+8AP/4.7s. Per-riderdamageDECREASES24+12→18+8 tocompensate60vs24;notclaimingmeasuredruntimeparity. Nativehorseattackgeometry/splash1/mass/collision preserved,notLongmamonsterphysics.3payloadsonly(land/weapons/loc),LOYALISTandEVERYotherv52byteexact inclMoonveilfix/DaLienneck/Zhao/fullEastSea/scripts/recruitment/UI/models. Installed/enabled mc_agents_of_the_moon_v53_ironclad_vanguard.pack,2172412578bytes,SHA256 6a0263aa2d68129bc154ab0093dd0cfd41a6ad61191f4679c8fc197dee4a472a,order63;v52/olderretaineddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Nativecomparison/TSVroundtrip/fullpayload/copyhashpassed;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 272, 'FileOverwrite': 3},0unexpected. Regimentnormalizationisdesignapproximation;runtimebalance/actualchargecontactsUNVERIFIED,no game launch/save/Git/LFS/upload. docs/IRONCLAD-VANGUARD-V53.md;src/campaign/ironclad-vanguard.json andmoon-v53-ironclad-vanguard.json;tools/*V53*;build/moon-v53-ironclad-vanguard. ContinueSINGLEcompletev53base,noaddons.

- ACTIVE COMPLETE V52 MOONVEIL BALANCE (2026-11-28): user approved removing excessive free Moonveil abilities and duplicate Light/Exorcism sources. Removed39directgrants from3forms:21lore(6spells+Exorcism each),18extras(Demagoguery/Wayfarer/TacticiansStandYourGround/Strategist/Evasion/ArcaneConduit each). Retains nativeLightgroup for3forms,8uniqueCBskilllinks and existingcampaignskilltree;startingdummyShems1point,otherLight/Exorcism/Evasion/Conduit nodes0creationpoints. No free extras;Evasion/Conduit requirecampaignskillpurchase. No globalnativeability/price/power edits. OnlyONEexistingDBpayloadchanged;EVERYotherv51byteexact inclstats/prices/models/mounts/DaLienneck/Zhao/Jade/Celestial/Privy/fullEastSea/quests/scripts/recruitment. Installed/enabled mc_agents_of_the_moon_v52_moonveil_balance.pack,2172412472bytes,SHA256 fd8aa9d66a88398af98103819b330e7fcac3576abe7a6091044a145ba16cb7d3,order63;v51/olderpacksretaineddisabled,ONEownedmc_/edh_,deps/unrelatedunchanged. Roundtrip/fullpayload/copyhashpassed;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 272, 'FileOverwrite': 3},0unexpected. ActualCBsinglecheckbox/campaignlearnedspellbehavior/runtimebalanceUNVERIFIED;no game launch/save/Git/LFS/upload. docs/MOONVEIL-BALANCE-V52.md;src/campaign/moon-v52-moonveil-balance.json;tools/*V52*;build/moon-v52-moonveil-balance. ContinueSINGLEcompletev52base,noaddons.

- ACTIVE COMPLETE V51 DA LIEN NECK (2026-11-28): user reports stretched/twisted neck IN BATTLE. Actualv50mesh/native01ba clips reproduced neckstrain8.26x;sourcepreview horizontalroot differs from nativeNeferatastand. Selectedcandidate-v5 ROOT FIT,notreweighting:gameΔ[-0.09352914640866761, 0.0, 0.05666697025299072]m,vertical0;bodybindpoints inverse-fit to commonrigidstandtranslation,staff/swordlocaltranslations matchedbe_prop5/0;all4LODs/boundsupdated. EXACToriginalweights/boneindices/topology/UVs/colours/normals/tangents/materials/textures/attachmentSlots/nativeprofiles/animations preserved. Sourceworkingblend preserved SHA5ce7f79fde35e75e8e11e74b9d2e13525f38cdefa3742790649a3e71983e7238;nooverwrite. Rejectedv1-v4weighttrialsNOTshipped;doNOTapplyrootfixtwice toalreadyfixedmodels. 74motionclips+1bindfile,4463frameevaluations;allthroatstrainpeaks improved,run8.26→2.66;actualreimport/stand/run/attack/cast/fullweaponrendersviewed. Rareknockdown/climb/defendstrain andfullcloth/facial/procedural/transitions/nativecontact stillunproven,notperfectclipping. Installed/enabled mc_agents_of_the_moon_v51_da_lien_neck.pack,2172415160bytes,SHA256 e533685fd5c9475a12bff83dee640eba8dfffa9cc65631af4497d809410f90d7,order63;v50/oldpacksretaineddisabled,ONEactiveownedmc_/edh_,deps/unrelatedunchanged. Only3RMV2payloadschanged,EVERYotherv50byteexact inclDB/scripts/UI/stats/skills/casterbuildings/ZhaoCB+campaign/cavalrycleanup/fullEastSea. Fullpayload/copyhashpass;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 272, 'FileOverwrite': 3},0unexpected. RuntimebattleoutcomeUNVERIFIED,no game launch/save/Git/LFS/upload. docs/DA-LIEN-NECK-ROOT-FIT-V51.md;src/campaign/active-project-pack.json andmoon-v51-da-lien-neck.json;tools/*Da-Lien*Neck* and*Native-Root*,*V51*;reports build/da-lien-neck-audit/candidate-v5 andmoon-v51-da-lien-neck. ContinueSINGLEcompletev51base,noaddons.

- ACTIVE COMPLETE V50 CASTER BUILDINGS (2026-11-28): user reports no building-tree recruitment forPyromancer/AstralWeaver/Tidecaller. Extracted CURRENTv49 andnativedb/local_en. Existing9subtypeavailability/buildingrows+portraits/CBgrants present;missing native-style effect→wizard availability bridge. Added3agentavailabilitylinks(NEVERcap),changedONEcontext expression fromRegion.Owner.RecordKey==Moon to nativeOwner.RecordKeyIsOneOf(Moon),nativeIsFactionAislinnpattern;flagsunchanged. IntendedMoon buildings CelestialTower/Observatory/Beacon,settlementtiers3/4/5. All9buildingrows/scopes/nativeunseenflags/values/damagestates/costs/tiers/subtypepermissions/sharedwizardcapacity unchanged. Oneexistingcontextpayloadchanged+one3rowagentpayloadadded;EVERYotherv49byteexact inclCBZhao1family/3forms/v48campaignbinding/cavalrycleanup/fullEastSea. Installed/enabled mc_agents_of_the_moon_v50_caster_buildings.pack,2172415160bytes,SHA256 cce306f3dc1e901b977e117047f683b0f9ac32e8ec94f8cfd06facc84a824e9a,order63;v49/oldpackspreserveddisabled,ONEactiveownedmc_/edh_,deps/unrelated unchanged. Nativecontrols/3graphs/tiers/roundtrip/fullpayload/copyhashpass;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 272, 'FileOverwrite': 3},0unexpected. UIcause remainsinference,nativebuildingbrowser/livehireUNVERIFIED,no game launch/save edit. ExistingcampaignsupportedbyDB,normalsharedcapapplies. No stat/skill/art/script/Git/LFS/upload changes. docs/MOON-CASTER-BUILDINGS-V50.md;src/campaign/active-project-pack.json andmoon-v50-caster-buildings.json;moon-casters.json updated;tools/*V50*;reports build/moon-v50-caster-buildings andmoon-v50-caster-building-audit. ContinueSINGLEcompletev50base,noaddons.

- ACTIVE COMPLETE V49 CB CAVALRY CLEANUP (2026-11-28): user reports extra renamedJadeLancer inCB. Removed2rows fromzz_mc_moon_v41_cavalry CBpermissions:Moon mc_moon_loyalist_lancers and redundantMoon nativeJadeLancer;retainedIroncladrowexact. NativegenericCathay JadeLancerpermission remains. Loyalist campaignclone/recruitment JadeStables+LongmaPaddocks/name/stats/unitsets/appearance/defaultVMDs intact;nativeJadefutureMoonrecruitdenial intact,otherfactions/existingunits untouched. campaign_exclusive is CBfilter,notpreview-only. Installed/enabled mc_agents_of_the_moon_v49_cb_cavalry_cleanup.pack,2172414846bytes,SHA256 88fa9a1f3eb1ccc00bebdac4346e3420bb8b726e31b14205e6decf517c74bba1,order63;v48/oldpacksretaineddisabled,ONEactiveownedmc_/edh_,deps/unrelated unchanged. Exactly1DBpayloadchanged,allotherv48bytesexact inclZhaoCB1family/3forms/v48campaignartbinding/fullEastSea. Sourcehash/roundtrip/fullpayload/copyhashpassed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 271, 'FileOverwrite': 3},0unexpected. RosterUI/buildingpreviewsruntimeUNVERIFIED,no game/save/model/Git/LFS/upload changes. Userfreedspace;hardlinkconsolidationSTOPPEDbeforelinking,allhistoricalbuild/distfilesseparatepreserved. docs/MOON-CB-CAVALRY-CLEANUP-V49.md;src/campaign/active-project-pack.json andmoon-v49-cb-cavalry-cleanup.json;tools/*V49*;reports build/moon-v49-cb-cavalry-cleanup. ContinueSINGLEcompletev49base,noaddons.

- ACTIVE COMPLETE V48 ZHAO CAMPAIGN MODEL (2026-11-28): user reports wrong Zhao model ON CAMPAIGN MAP(option1);exact wronglook/save notprovided,staleartcache solecauseUNPROVEN. Added ONE scoped Lua mc_zhao_campaign_appearance.lua calling nativeadd_character_model_override(character,mc_mooncourt_lord_art) for nonwounded mc_mooncourt_lord in Moon/IEE/main_warhammer. Sessionload(existing saves too)afterv36mountrefresh;create/recruit/recovery/faction/selection events,delayedCQIrevalidation/coalescing. Existing approvedfoot+mountedartancillaryjunctions retained,no character/skill/XP/item/stat changes. Installed/enabled mc_agents_of_the_moon_v48_zhao_campaign_model.pack,2172414977bytes,SHA256 7ed64bc645c865989601f5c376c293a86858dca9bb5f528e69ec7d154a9f4991,order63;v47retaineddisabled,ONEactiveownedmc_/edh_,deps/unrelated unchanged. EVERYv47payloadbyteexact inclCBsinglefamily/3forms/2mountlinks/allmodels/fullEastSea/Heinrich/Sariwa;1newLuaonly. Lifecycle/boundaryLuatestspass,nativeYuriAPIcallsreviewed,fullpayloadandcopyhashpass. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 271, 'FileOverwrite': 3},0unexpected. Nativecampaignmapmodel/mounttransitions/CBUIstillUNVERIFIED,no game launch/save edits. Existing-save script does not require newcampaign;lookfor[mc_zhao_appearance]Bound. No Blender/Git/LFS/upload. docs/ZHAO-CAMPAIGN-MODEL-V48.md;src/campaign/active-project-pack.json andmoon-v48-zhao-campaign-model.json;tools/*V48* andtools/tests/zhao-campaign-appearance.lua;reports build/moon-v48-zhao-campaign-model andzhao-campaign-model-audit. ContinueSINGLEcompletev48base,noaddons.

- V47 FULL ZHAO CB AUDIT (2026-11-28): user explicitly requested all registrations checked,one choice with foot/horse/Longma. Actual INSTALLED v47 hash matches canonical;all4enabled packs decoded(Moon47,MIXER,MCT,IEE),38482DBrows. Exactly3Zhao permissions,ONE genericCathay noncampaign-exclusive family/commonuniform/portrait/setpiece;ONEfootroot,2mountlinks tohorse/Longma. No duplicate Moon grants or alternate ZhaoYixuan named unit aliases in any enabled pack;nativeZhaoMing is separate. OneCBcharacter/subtype/art1986113200/shareduniform resolve;8unique skillsetlinks,7unique base lore links,no duplicate direct private-lore grants. Main/land/variants/cards/VMD/customassetpaths resolve,all3single-model lord forms preserved,foot unmounted/others1mount. Oneactiveownedpack,noautoloadmoviepacks. All packbytes/gameplay/models/launcher/saves unchanged;NO rebuild needed,continuev47. Data graph verified ONLY;native UI cardcount/mountappearance NOT runtimeverified,no game launch;staleused_mods notproof. docs/ZHAO-CUSTOM-BATTLE-COMPLETE-AUDIT-V47.md;build/zhao-cb-complete-audit-v47/report.json;tools/Audit-Zhao-Custom-Battle-Complete.py andCheck-Zhao-CB-References.py. No Git/LFS/upload.

- ACTIVE COMPLETE V47 ZHAO ROSTER (2026-11-28): user clarifies two Zhao cards in generic Cathay are identical,not separate mount groups. IMPORTANT correction: units_custom_battle_permissions.campaign_exclusive is a CB filter(matchmaking/unit-caps),NOT campaign/building-preview-only access. Previous interpretation was wrong. Removed3redundant Moon campaign_exclusive=true Zhao CB rows;retained3generic Cathay false rows(allhuman/warhorse/Longma),matchingnativeYinShugengan permission pattern. Both old sets identical outsidefaction/flag. V46 commonuniform/mountlinks/approvedfoot+mountedVMDs retained. Exactly1existingDBpayloadchanged;EVERYother v46 byte exact,fullEastSea/Heinrich/Sariwa intact. Installed/enabled mc_agents_of_the_moon_v47_zhao_roster.pack,2172412503bytes,SHA256 a4aefeddadbc6c71ddedc9ad1c32a5ad5f98fdc392b5daec817bcbec0350f5d3,order63;v46/oldownedpacks retained disabled,ONE active acrossmc_/edh_,unrelated/deps unchanged. Sourcehash/fullpayloadreadback/DBroundtrippassed;diagnostics{'NoReferenceTableNorColumnFoundNoPak': 271, 'FileOverwrite': 3},0unexpected. Actual duplicate-card resolution/mountvisuals/inheritedcampaignpreview stillUNVERIFIED,no game launch/save changes. User clarification alone does NOT prove v46 was tested/failed. Staleused_mods notcurrentloadoutproof. Do not repurpose campaign_exclusive as hiding or preview-only switch in future builders. No stats/skills/spells/models/animations/campaignrecruitment/factionpermissions/scripts changed,noGit/LFS/upload. docs/ZHAO-ROSTER-REGISTRATION-V47.md;src/campaign/active-project-pack.json andmoon-v47-zhao-roster.json;tools/*V47*;reports build/moon-v47-zhao-roster. Continue thisSINGLEcompletebase,nostandaloneaddons.

- ACTIVE COMPLETE V46 INCLUDING EAST SEA (2026-11-28): user correctly noted earlier all-in-one omitted edh_ packs; user still reports two Zhao choices in generic Cathay CB. Integrated full Moonv45+EastSeaCharterv6+Heinrich/Sariwav4. Installed/enabled mc_agents_of_the_moon_v46_complete_east_sea.pack,2172413019bytes,SHA256 db2babb35ab9c987941e3cb3462e32d381686548bda65a912ea538ce1c593b32,order63;all THREE source packs retained disabled. ExactlyONE active owned project pack across BOTH mc_/edh_ prefixes;MIXER/IEE/MCT/unrelated entries unchanged. EastSea source startpos exact winner;Moon province pair and LongVi building decoded identical,Heinrich515/unit2454/named/immortal/tree verified. All source scripts/models/textures/skills/cards preserved exact;4superseded single-row test DB payloads removed in favor of campaign definitions,1obsolete Heinrich(Test) loc row removed. Zhao all6CB permissions now SAME nonempty mc_mooncourt_lord_uniform,following native IceWitch/Ikit/Shugengan grouping;all3mounts/approved foot+mounted VMDs/stats/spells/campaign unchanged. V37 blank uniform was NOT runtime success. Only2v45payloadschanged(ZhaoCB/startpos),allother v45 exact inclv45 troop defaults. 7730DBrows,zero differing DB/loc conflicts;allpayload hashes/roundtrippassed. Lua22startupcases+39refugeassertions+installedMIXERfrontendcontractpass. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 271, 'FileOverwrite': 3},0unexpected. Runtime Zhao grouping/troop visibility/cards/EastSea startup remainUNVERIFIED,no game launch/save edits. Choose EastSea in newIEE→Empire→Heinrich;existing saves not converted. Preserve all user scenes/old packs. No Git/LFS/model/pack upload. Continue v46 SINGLE COMPLETE BASE,no standalone addons. docs/MOON-COMPLETE-EAST-SEA-ZHAO-V46.md;src/campaign/active-project-pack.json andmoon-v46-east-sea-zhao.json;tools/*V46*;reports build/moon-v46-east-sea-zhao andmoon-v46-integration-audit. Supersedes activev45 and two edh_ sources,not historical checkpoints.

- ACTIVE COMPLETE V45 DEFAULT VARIANTS (2026-11-27): user post-v44 screenshots confirm reported invisible humans persisted and Privy/Ironclad cards show goblin fallback. V44 NOT a successful runtime fix. Added 3 blank-faction default unit_variants for private mc_privy_falcons,mc_ironclad_lancers,mc_moon_loyalist_lancers;existing Moon-specific rows retained. Defaults reference approved model/card assets already present;private keys only,NO native/global Cathay overrides or recruitment/permission changes. Installed/enabled mc_agents_of_the_moon_v45_default_variants.pack,2067021932bytes,SHA256 62aabbee201fe366f3d4484029bd907ef4c0322dae9b436110691f2a2b277c76,order65;v44 preserved disabled,ONE active project pack,unrelated entries/dependencies unchanged. All v44 payloads byte-identical;one new DB payload only. Encode/decode,full payload hashes,paths and static fallback lookup checked. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 243, 'FileOverwrite': 3},0unexpected. Actual battle lookup faction not captured;runtime resolution remains UNVERIFIED,no game launch. Stale used_mods log cannot establish screenshot loadout. Preserve all user scenes. No Git/LFS/model/pack upload. Continue v45 complete base,NO standalone addons. docs/MOON-DEFAULT-VARIANTS-V45.md;src/campaign/active-project-pack.json andmoon-v45-default-variants.json;tools/*V45*;reports build/moon-v45-default-variants. Supersedes activev44,not historical checkpoints.

- ACTIVE COMPLETE V44 MODEL VISIBILITY CANDIDATE (2026-11-27): user reports Privy Falcons/Ironclad humans invisible in Custom Battle, props/horse visible, close camera does not restore humans. Installed/enabled mc_agents_of_the_moon_v44_model_visibility.pack,2067021525bytes,SHA256 d05bfd4a88fb5ea45d6b1e9f0dce26ddb64cd88839b1b590d7363f19071c2f4b,order65;v43 retained disabled,exactlyONE active project pack,unrelated entries/dependencies unchanged. All v43 content retained. 43 RMV2 payloads receive HEADER-ONLY removal of exporter signature 52 62 00 from upper bytes of full-u32 LOD quality fields,low byte preserved. All geometry/vertices/indices/weights/skeletons/materials/textures/animations/DB/stats/scripts/quests/recruitment/UI unchanged byte-for-byte. Native nonzero padding exists and is preserved; sole cause remains hypothesis,NOT runtime proven. Full payload readback/hash and parsed geometry/material equivalence passed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 243, 'FileOverwrite': 3},0unexpected. No game launch; user must retest both units. Other Celestial visibility answer ambiguous. All user scenes/old packs preserved;global exporter not modified. Future builders normalize/reject this known signature before packing. No Git/LFS/model/pack upload. Continue v44 complete base,NO standalone addons. docs/MOON-MODEL-VISIBILITY-V44.md;src/campaign/active-project-pack.json andmoon-v44-model-visibility.json;tools/*V44*;reports build/moon-v44-model-visibility. Supersedes activev43 only,not historical checkpoints.

- ACTIVE COMPLETE V43 UI AUDIT (2026-11-27): user requested all cards reviewed, missing ones made and original model-mod art reused. Installed/enabled mc_agents_of_the_moon_v43_ui_cards.pack,2067021525bytes,SHA256 b98cfaa6fdd4cf1f3b5e2d50dd380bfa67ca6100cc45ec73cfb5c08767d5f4d5,order65;v42 retained disabled,exactlyONE active project pack,unrelated launcher/deps unchanged. Entirev42 retained.62PNG added/replaced:29exact donor copies (three Hakutaku,Zhao,Assault,black Moonveil),7face-visible Moonveil portrait/fallbacks,24private Jade/Celestial images(eight cards+companions),2Loyalistcompanions.12already-correct Xiao/Engineer source paths verified unchanged.9Moon-only unit_card values in3DBpayloads changed;no global native image overrides;native low-spec fallback selection not runtime proven. Original donor colours retained in artwork,including caster source palettes;game garment recolours unchanged. Existing masked Privy render retained because RoR ninja.png depicts another unmasked head. Models/textures/animations/stats/skills/quests/scripts/recruitment and all other v42 payloads byte-identical. Native ranged idle/slot visibility used for crossbow cards only,no animation export. All user scenes preserved. 112explicit UIrefs resolve,DB/loc roundtrip and all payload/copy hashes passed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 243, 'FileOverwrite': 3},0unexpected;not zero diagnostics. No game launch,runtime UI/cache/low-spec/mount/clipping/migration unverified. No Git/LFS/model/pack upload. Continue from v43 complete pack,NO standalone addons. docs/MOON-UI-CARDS-V43.md;src/campaign/active-project-pack.json andmoon-v43-ui-cards.json;tools/*V43*;reports build/moon-v43-ui-cards. Supersedes activev42 only,not historical checkpoints.

- ACTIVE COMPLETE ALL-IN-ONE V42 (2026-11-27): user explicitly demanded all completed project packs/work be integrated into one original mod, no separate addons. Canonical future base is mc_agents_of_the_moon_v42_all_in_one.pack,2067037451bytes,SHA256 cfc66977d88167315b3e6064ec5ec6784ab50afa5061d19122c31b004fb64828,enabledorder65;exactlyONE active mc_ projectpack. Former v41 +HuyenVe r7+r8 retained disabled;MIXER/IEE remain dependencies,unrelatedentriesunchanged. Includes all effective Moonv41+fullHuyenVequests/DaLien+r8LongVicity;latestXiaoVMD+5UIwins12sourcecollisions. No differing DBkey conflicts in6956rows,no script references to oldpacknames. Latest approvedIronclad: private Celestialshield/nativepivot+gold horse full-atlasDDS,unchangedCelestialbody/head/nativehorse/shieldgeometry/weights/pivots/all4LODs;privategoldhorse mount/variant onlyIronclad,othermountsunchanged. Nativehr1_warhorse/riderprofile/tech retained;no custom montage or Blender seat offsets exported. Runtime riderfit/fullclipping/transitions not proven. 4old effectivepayloadschanged(VMD,Ironcladmountfield,2UI),25privatepayloadsadded;allothereffectivepayloadsexact inclallquests/scripts/stats/skills/recruitment/Zhao/DaAnh/DaLien/Jade/Celestial/Privy/Onyx/Loyalist. ActualWS/RMV2/DDSreadback,19poses/all4LODs,14materialpaths,viewedfront/back/run/charge/attack/LOD3;DB/locroundtrip/hashpassed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 243, 'FileOverwrite': 3},0otherissues. No game launch/save/native/Workshop/Git/LFS/model/pack upload. Unbuilt designs/rejected experiments are not claimed integrated. All user checkpoints/oldpacks preserved. docs/MOON-ALL-IN-ONE-V42.md;src/campaign/active-project-pack.json andmoon-v42-all-in-one.json;tools/*Moon-V42*;reports build/moon-v42-all-in-one. From now on extend this single base; NO standalone feature packs unless explicitly requested. Supersedes old active v41/r7/r8 statements below.


- IRONCLAD GAIT TIMELINE V7 (2026-11-27): authoritative full-gait preview is now build/moon-v41-celestial-lancers/ironclad-full-run-charge-v7.blend. Native reference import had reset V6 scene range to0-14 despite full322-frame actions; corrected range1-322 and enabled preview loop191-274 (RUN+CHARGE). Same checked V6 full canter/gallop/seat/style data; source V6 preserved. full-gait-v7-report.json records loop and sourcehash. Fix-Ironclad-Run-Charge-Gaits.py now restores timeline after import. Resume V7, not V6 or older frozen overlays. Pack/game unchanged.

- IRONCLAD FULL RUN/CHARGE PREVIEW V6 (2026-11-27): user correctly reported horse frozen in run/charge. Previous selector used hr1_run_idle_01 (overlay with mostly static legs), not full locomotion. Current preview build/moon-v41-celestial-lancers/ironclad-full-run-charge-v6.blend branches saved live V5, retains Celestial shield/gold horse/materials/geometry/weights/rider bone clips. Replaces84horse frames: RUN191-232 native hr1_canter_01; CHARGE233-274 native hr1_gallop_01, phase mapped to existing rider cycles. Recomputed stationary root placement and V4 actual-saddle-surface hip fit on those frames. All four hoof motion ranges verified ~0.96-1.21m RUN/~1.16-1.66m CHARGE;0importwarnings,phase side renders reviewed. This is Blender-only gait/seat presentation, not a new game animation/export or proof of perfect saddle/stirrup/clipping/runtime synchronization. V41 pack/UI/launcher unchanged. Earlier V1-V5 frozen-gait montages superseded. tools/Prepare-Ironclad-Run-Gaits.py,Fix-Ironclad-Run-Charge-Gaits.py;full-gait-v6-report.json. Preserve all source checkpoints and live user windows.

- IRONCLAD CELESTIAL SHIELD + GOLD HORSE PREVIEW V5 (2026-11-27): user requested native Celestial Dragon Guard shield and gold instead of silver horse armour. Current Blender preview build/moon-v41-celestial-lancers/ironclad-celestial-shield-gold-horse-v5.blend branches exact latest live Ctrl+S v4; old Jade shield retained hidden, new native cth_celestial_guard_shield_01 RMV2/textures with original pivot and weapon_3 attachment. Reversible saturation/brightness/metalness-masked gold shader on horse only, preserving red/green cloth, brown leather/coat, relief, geometry/UV/weights; seat-surface v4 rider/horse actions unchanged.15prop samples/front/side/back/charge/attack renders reviewed; textures packed. User visual approval pending; not perfect clipping/runtime proof. No v41 pack/UI/launcher/game changes. tools/Style-Ironclad-Celestial-Shield-Gold-Horse.py; gold-horse-v5-report.json. Preserve all user scenes/windows; resume v5 for subsequent styling, not v4 or old native-review.

- IRONCLAD SEAT HEIGHT V4 (2026-11-27): user rejected v3 because rider sank into horse. Valid: hip was ~0.10-0.18m below evaluated saddle in several poses; anchor equality was NOT mesh-clearance proof. Current preview build/moon-v41-celestial-lancers/ironclad-lancers-seat-surface-v4.blend uses median vertical ray hits on actual posed saddle mesh and hip-joint clearance0.12m, all322frame heights checked; five side pose renders reviewed. Opened paused side view for user review, visual approval pending; do NOT call this perfect clipping or native engine attachment. V1-v3 previews preserved but superseded/rejected, no approved fit. Current v41 pack/UI/launcher unchanged. tools/Fix-Ironclad-Preview-Seat-Height.py; seat-surface-v4-report.json. Preserve all user windows/checkpoints.

- IRONCLAD BLENDER SEATING CORRECTION (2026-11-27): user correctly reported original mounted montage rider behind saddle. Horse root near rump, so root-relative preview is NOT seating proof; old v41 render/finite checks do not establish fit. Current fitted preview build/moon-v41-celestial-lancers/ironclad-lancers-saddle-corrected-v3.blend follows saddle centre between animated spine_0/spine_1 for322frames;15anchor samples+side stand/walk/run/charge/attack renders reviewed. Blender-only placement, not verified native-engine attachment emulation. Source montage/all user windows/meshes/weights/native bone clips preserved; no v41 pack/UI/launcher/game changes. Full cloth/stirrup/transition/runtime fit unproven. tools/Fix-Ironclad-Preview-Saddle.py; saddle-fix-report.json. Do not regenerate original root-only montage as the approved fitted preview.

- ACTIVE COMBINED V41 CAVALRY (2026-11-27): user requested Moon-only Celestial gold person on native armoured horse as shock cavalry at Longma Paddocks, named Thiet Dot Quan / Ironclad Lancers; explicitly chose Moon-only clone to rename Jade Lancers as Sacred Wing Loyalist Lancers. Installed/enabled mc_moonshadow_heroes_v41_ironclad_lancers.pack,1692760572bytes,SHA256 b89b5bcc45d1a671d6eb6cc2c4eec4cedc68e9886811fe7eaf8db4fb59fff12a,priorv40order65;v40 retained disabled,other launcher entries unchanged. Ironclad60men,tier3,1100/275,2turn,armour110,LD72,MA32/MD28,charge70,weapon24+12AP,bonusHP100;nativeJadeYang/hideforest,horse/movement/profile/lance/shield unchanged;no flight/fear/anti-large. LongmaPaddocks only,settlement4. Loyalist clone exact nativeJade base stats+allnativeunitsets,approvedMoonJadevariant;JadeStables/LongmaPaddocks,settlement3/4. NativeJade denied future Moonrecruitment only;existingarmies/queues/garrisons intact,retainoldname;otherfactionsnativeJade unchanged. English onscreen names,restofnameroster goal-only. Newunit CB permissions campaign-exclusive buildingpreviews only. All v40 payloads byte-identical,+19DB/loc/VMD/UI;no newmodel export/nativeanimation/Lua. ApprovedCelestialbody/head/4LODs/DDS reusedexact. Representativehorse/15samples5pairs,0importwarnings;renderschecked. Existing waist/cloth gaps/intersections,fullmount/turn/clipping/runtime/recruitment/balance unproven;externaldirect-keybuffs maynotrecognizeclone. RPFMroundtrip/hashpassed,diagnostics{'NoReferenceTableNorColumnFoundNoPak': 188},0otherissues. No game launch/save/native/Workshop/Git/LFS/model/pack upload. docs/MOON-CAVALRY-V41.md;src/campaign/moon-v41-cavalry.json;tools/*V41*,Prepare-Moon-Celestial-Lancers.py,Prepare-Moon-Ironclad-Animations.py;reports build/moon-v41-celestial-lancers. Supersedes activev40,not historicalcheckpoints.


- ACTIVE COMBINED V40 DA LIEN (2026-11-27): user approved current Xiao model/black leggings/boots and Neferata staff+sword option for integration; explicitly requested original mod UI, no new card renders. Installed/enabled mc_moonshadow_heroes_v40_da_lien.pack,1692586957bytes,SHA256 78a2b7bdcee80e60a31c5606895a000afd092e8b7a3286c53898c339ec9f122b,priorv39order65;v39 retained disabled,all other entries incl HuyenVe r7/r8 unchanged. All v39 payloads byte-identical;117new VMD/graphics/UI assets override Da Lien from existing HuyenVe packs. Native01ba inverse-skin export/top4/4LODs/DDS; swordbe_prop_0/staffbe_prop_5, existing battle/campaignNeferataprofiles unchanged,no montage export. Approved checkpoint SHA5ce7f79fde35e75e8e11e74b9d2e13525f38cdefa3742790649a3e71983e7238;source scenes/live unsaved windows preserved. Original optional Xiao reference sword excluded. Original Xiao card+portrait reused byte-identical4targets;factionleader resize-only85x115,no new UIrender. ActualRMV2/DDSreimport,27poses/9clips,0importwarnings,geometry/propchecks and diagnosticrenders reviewed;DB/locroundtrip/hashpassed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 179},0otherissues. Fullcloth/facial/transitions/runtime notproven; native retargeting may differ from preview beyond stand. No gameplay/stat/skill/quest/recruitment/save/native/Workshop/game launch/Git/LFS upload. Damsel/Shugengan rejected experiments not shipped. docs/DA-LIEN-XIAO-NEFERATA-V40.md;src/campaign/moon-v40-da-lien.json;tools/*Da-Lien-V40*,Build-/Install-Moon-V40-Da-Lien.py;reports build/moon-v40-da-lien. Supersedes activev39,not historical checkpoints.


- ACTIVE COMBINED V39 DA ANH (2026-11-27): user approved shown Zhao-based black/red Da Anh with Moonshadow hood, black skirt, right dagger/left handbow and requested integration. Installed/enabled mc_moonshadow_heroes_v39_da_anh.pack,1455415355bytes,SHA256 9488d15e5e27d0711ef5aaa17f7e7188798d8e95fdbdd12b04e4e5f18f8c0cdd, priorv38order65; v38 retained disabled, unrelated launcher entries unchanged. Exactly5existing payloads changed(VMD+4UI),51privateassets added; every otherv38byte exact incl DB/scripts/loc/animations/Zhao/Jade/Onyx/Privy/Celestial. No gameplay/skill/stats/recruitment changes. Approved checkpoint SHA5939a4dfc0c849fd1c0fb0a2f52ec8b7c7ae5d16f8c3e15aad067d5c03118355; original scenes/live unsaved windows preserved. Native01d inverse-skin export, normalizedtop4/4LODs,bakedDDS/PBR,integer-tileUVnormalization; native daggerbe_prop_1/handbowbe_prop_5 and original battle/campaignprofiles unchanged,no montage export. Actual RMV2/DDS reimport,27poses/9nativeclips,0importwarnings; front/back/attack/fire/campaign renders reviewed; DB/locroundtrip+payloadhashespassed. Diagnostics{'NoReferenceTableNorColumnFoundNoPak': 179},0otherissues. Hood/collar seam was NOT repaired; full cloth/clipping/facial/runtime stillunproven. User approval of shown checkpoint does not prove those fixed. No game launch/save/native/Workshop/Git/LFS/model/pack upload. docs/DA-ANH-APPEARANCE-V39.md;src/campaign/moon-v39-da-anh.json;tools/*Da-Anh-V39*,Build-/Install-Moon-V39-Da-Anh.py;reports build/moon-v39-da-anh. Supersedes activev38, not historical checkpoints.


- ACTIVE COMBINED V38 (2026-11-27): user explicitly rejected separate addon deployment; default future Moon updates to a new combined pack unless separately requested. Installed/enabled mc_moonshadow_heroes_v38_combined.pack,1379337765bytes,SHA256 379eca24869800fd612bf473c753da6e77d6716734266c15d9d5cfc2a82b4b8f, priorv37order65. Includes exact v37 Zhao/Jade +Onyx hidev1 +Privy Falconsv2 +Celestial goldv1. All4sourcepacks retained disabled; unrelated launcher entries/deps unchanged.1579payloads=1408baseunchanged+171addon; all mod payload hashes exact, no collisions;9addon editor reserved metadata excluded. Original packs/scenes untouched. DB/locroundtrip equals source;179schema/cachewarnings(168v37+11Privy),0otherdiagnostics. Consolidation only, no new runtime verification; prior waist/cloth, eye seams/facial, Longmaflight/rider/transition and Zhao migration limits persist. War Drum unchanged pending scope answer; no global crew change. No game/save/native/Workshop/Git/LFS/model/pack upload. Reports build/moon-v38-combined, docs/MOON-V38-COMBINED.md, src/campaign/moon-v38-combined.json; tools/Build-/Install-Moon-V38-Combined.py. Supersedes enabled-v37/addon state below.

- CELESTIAL RESKIN V1 (2026-11-27): approved exact live V2 body05 gold + mirrored eye, no eyepatch/belt dragon, fitted belt. Built/installed/enabled mc_moon_celestial_reskin_v1.pack,46818112bytes,SHA256 04c5f3c1eca1a1014fca385a2e3ce262301bca28dce497eec2e0baeff256aee6. Moon-only body/head replacement for native Celestial Dragon Guard/Crossbows/Great Longma Riders; all other native VMD slots/equipment/mount/cards/scales/gameplay unchanged, RoR/Ancestral untouched. War Drum driver NOT changed: battle_personality uses global variant, scope question pending; do not silently affect other Cathay or clone unit/recruitment. One body/head,4LODs,5body+8head visible source objects; hidden user parts retained/excluded. Exact live approved snapshot hash 56760f251cd4caa38d6c6e7f163980b53e697d7649fa1a0f7ad01f2dc57df0ed; all working scenes preserved. Local export-only underbelt cloth tuck recorded, source unchanged. Actual RMV2/DDS reimport/54poses18clips for3units (plus3 exploratory crew idle samples),0importwarnings; DB roundtrip/assets exact. Diagnostic0own,168v37schema/cache,0other. Remaining waist/cloth intersection, close-up eye seams/full facial animation and Longma flight/transition/rider fit require runtime; do not claim perfect clipping. No game launch/save/native/Workshop edits/Git or LFS. Reports build/moon-celestial-reskin-v1, docs/MOON-CELESTIAL-RESKIN-V1.md, src/campaign/moon-celestial-reskin.json.

- PRIVY FALCONS IMPLEMENTED (2026-11-27): user approved Khu Mat Ung / Privy Falcons as Moon-only tier2 fast, fragile dual-sword shock infantry using Death Squad appearance. FINAL installed/enabled mc_privy_falcons_v2.pack,25396354bytes,SHA256 94e2ebee6b27625f47410806eb8c42778156cb046413ef7974969eff4cb0cc28 alongside unchanged v37+Onyx patch; owned intermediatev1 retained disabled, unrelated launcher entries preserved, backup build/moon-privy-falcons-v1/launcher-before-20261127T040045Z.json. V2 fixes8knife materialshaders to rigid_character for staticVF0; body/head remainweighted4. DecodedDB,mesh/texture/UIbytes identical to initialv1; DBbinarymetadata regenerated. Local reportfolder still moon-privy-falcons-v1, distribution dist/moon-privy-falcons-v2. Private unit mc_privy_falcons; Jade Barracks2/3 only, faction cr_cth_agents_of_the_moon; no tier1, regular repeatable,1turn,700/175.100DBmodels,60HP each(52bonus+8entity),armour15,leadership65,MA34/MD24,charge40,24+10AP,+8antiinfantry,run5.2,0physicalresist. Exactly Stalk/Vanguard/DevastatingFlanker; no source9abilities,magical/WeepingBlade/contact poison,custom timed debuff or Lua. Generic cth_all/infantry/melee sets only, not Jade or Elf sets. Moon campaign-exclusive CB permission for building previews only, no shared Cathay CB roster grant. Source6meshes with2bodies/2heads/2knife choices,4LODs preserve rawvertices/indices/weights/pivots; private rewritten texture paths and modern WS/material override. Original RoR pack NOT required; declares IEE. Native humanoid01d/hu1d_elf_dual_sword,6clips18pose samples/alloptions/propconstraints,0importwarnings; outputfront/back renders reviewed,packedscene local. Three UI PNGs includingminspec. DB/loc roundtrip/packedbytes passed;11ownschema/cachewarnings+168v37baseline,0otherdiagnostics. Runtime recruitment/clipping/Stalk/balance NOT verified. No game launch/save/native/Workshop changes, no Git/model/pack upload or LFS rules. Tools Prepare-/Build-/Review-/Install-Privy-Falcons*, docs/PRIVY-FALCONS-V1.md, src/campaign/privy-falcons.json. Preserve reviewedscenes and source packs.

- SOURCE-ONLY GIT BACKUP (2026-11-27): user requested updating Goals and pushing all Zhao/Jade/Onyx changes while explicitly excluding model files and built mod packs. This backup includes authored tools, Lua template/test, campaign metadata and documentation only; preserve existing historical tracked binaries, do not add new model/pack/build/cache/config/save/launcher data or LFS rules. Current local setup is v37 plus Moon-only Onyx patch; runtime review belongs to user and remains unconfirmed.

- MOON ONYX CROWMEN HIDDEN (2026-11-27): user requested hiding Onyx Crowmen for Agents of the Moon. Built/installed/enabled separate mc_moon_hide_onyx_crowmen_v1.pack (1155bytes,SHA256 8683b190ce867b9c6daf40e519d448bfb14409ec3183777e6b2644a92211480b) alongside unchanged v37. Two faction-scoped campaign recruitment denials, regular+RoR, and two Moon-only campaign_exclusive CB permission rows; native Cathay/other factions untouched. No models/scripts/garrison or existing army deletion. Declares IEE dependency. RPFM roundtrip passed,0patch diagnostics when checked with v37 faction definition; v37 retains168schema/cache warnings. Native-only cache lacks IEE faction, so standalone diagnose without dependency falsely reports4InvalidReference; do not claim native-only cache resolves Moon. Launcher backup in build/moon-hide-onyx-crowmen-v1/launcher-before-20261127T021947Z.json; all existing entries unchanged. Runtime not verified; no game launch/Git/LFS change. Build tool tools/Build-Moon-Hide-Onyx-Crowmen.py; dist/moon-hide-onyx-crowmen-v1. Skywing replacement still not integrated.

- V37 ZHAO CUSTOM BATTLE REPAIR (2026-11-27): user reported duplicate Zhao cards and spell/passive checkboxes in v36. Built/installed/enabled mc_moonshadow_heroes_v37_zhao_cb_fix.pack SHA256 da1d0ffe06b5ea210b55e1941bc43ed609dcbfda2680bc84209e8a4b1d2df2c1,1307123794bytes. V36 disabled at same order65; unrelated launcher entries unchanged, backup build/moon-v37-zhao-cb-fix/launcher-before-20261127T020042Z.json. Exactly2DBpayloads changed: remove39 direct private lore spell/passive grants (lore group remains); consistent blank CB general_uniform uses per-unit approved foot/mounted variants, avoiding separate uniform families. All other v36 payloads byte-identical incl stats/tree/migration/model/Jade. Actual roundtrip passed;168schema/cache warnings,0other diagnostics. Runtime/mounted appearance confirmation pending. Docs docs/ZHAO-CUSTOM-BATTLE-DUPLICATES-V37.md. Preserve originalv36 and all user scenes; no Git/LFS changes.

- V36 ZHAO + JADE COMBINED CANDIDATE (2026-11-26): user authorized recovered v35 as base, approved agile Shugengan-role Zhao redesign, and approved five-type Jade reskin. Built/installed mc_moonshadow_heroes_v36_zhao_jade.pack, 1,307,126,079bytes, SHA256 2584f38b44cf2e9d8f9f4feba87a809cfbfc187dd17f71d638292c2d905087e3; data at verified H game and dist/moon-v36-zhao-jade. NOT ENABLED; launcher unchanged, no game launch. Exact root v35 SHA109bb96662d68e2c0054b3fb17d5d6959fe227b620db872d9f2dce0bb9c4b37e preserved. All unrelated v35 payloads + all Jade v2 payloads byte-identical; 18 old Zhao payloads changed, 136 added. Zhao54visible/68total nodes,17magicpoints, six native spells Storm/Talons/Tidecall/Fog/Fireball/FlamingSword, one Yin passive, four1point mutually exclusive bound affinities, six native Yin uniques, Moon-only -20% personal cooldown; no Earth Blood. Foot bonusHP4160/armour20/MA45/MD35/charge20/weapon210+90AP/run4.2/cost1000/upkeep300/CB700. Native mount deltas: horseHP4764,LongmaHP5364,armour60,MA45/MD35,charge40/60; weapons210+90/240+100, native movement; unlock5/15 display. Foot Zhao body/sword/YuanBo profiles unchanged. Mounted-only sword transformed all4LODs to hand_right with readback maxerror<.000017; not a body/weight edit or custom animation export. 15nativeclips/45samples,0importwarnings; body/horse renders reviewed, but full rider fit/flight clipping/transition and runtime NOT proven (Longma flying preview placement/fit remains a test concern). Native API scoped one-time reset/legacy hidden-grant cleanup, Command Seal removal, new foundation/mount refresh and purchased-Immortality policy for Moon mc_mooncourt_lord only; boundary tests passed, actual old-save refunds/migration NOT runtime verified. RPFM DB/loc roundtrip + design/graph/hash checks passed; after correcting draft table names/duplicate seal,168 NoReferenceTableNorColumnFoundNoPak schema/cache warnings remain,0other types; do not call this zero diagnostics. Preserve all user Blender checkpoints. Names roster remains goal-only; Skywing model not integrated. No Git push or added LFS rules. Source tools Build-/Prepare-/Review-/Validate-/Install-Moon-V36*, tools/templates/zhao-v36-migration.lua, tools/tests/zhao-v36-migration.lua. Reports build/moon-v36-zhao-jade. New candidate supersedes earlier missing-base/deferred-Zhao implementation status; older notes are historical.

- MOON JADE FAMILY V2 BUILT (2026-11-26): user requested four other Jade types share approved reskinned Jade Warrior human model. v2 mc_moon_jade_warriors_reskin_v2_family.pack,99,709,378bytes,SHA256 9d711a7f571501f3c67a80b4f6d68da1b453f2a20d29c7e8e8248ddb68ba3ee1 installed beside v1 and dist/moon-jade-warriors-reskin-v2. Launcher untouched/not enabled/no game launch. V2 includes v1; user should enable v2 and disable v1. Adds Moon-only appearance rows for native halberds, crossbowmen0/1 and jade_lancers0, sharing EXACT unchanged common body05/neckguard/brown boots and7heads. For four new types ONLY body/head slots changed; native weapons/sidearms/shields/horse/stumps/attachments retained. Sword-shield v1 custom dao/round 陳 shield remains unchanged. All human profiles native humanoid01e; no gameplay/recruitment/animation/mount/other-faction changes. Exactly2existingDBpayloads changed +4privateVMD added; all other v1bytes identical. Actual shipped human models+native equipment reviewed18clips/54frames/all7heads, full mounted idle render inspected; rider root-relative presentation only, engine untouched. RPFM roundtrip/payload audit/zero diagnostics passed, runtime and full clipping/reload mechanics not proven. Reports/scenes build/moon-jade-reskin-v2, docs/MOON-JADE-WARRIOR-APPROVED-RESKIN.md. No LFS added or Git push; retained source checkpoints not overwritten.

- STORAGE POLICY: AVOID UNNECESSARY LFS (2026-11-26): user explicitly requested avoiding LFS when not required due to cost. Jade pack99,690,815bytes, three Jade Blender scenes and Divine Wing Guard36,903,322bytes are now ordinary Git binaries at their existing tracked paths. Do not re-add LFS rules for files below GitHub's100MiB hard limit by default. Only existing Moon Casters374,182,250-byte scene remains LFS because it exceeds that limit. New regular-binary commits preserve exact file hashes and prior history; previous LFS objects remain stored remotely and quota has NOT been reclaimed. No history rewrite, force push, remote repository deletion or remote LFS purge performed. This policy supersedes earlier LFS directions for the five converted files. Packed scenes, mod state and game/launcher remain unchanged.

- MOON JADE MODEL + PACK GIT BACKUP AUTHORIZED (2026-11-26): user explicitly requested pushing all current work including models and mod. Scope includes full editable family, single animation review and actual exported-assets review under assets/working/moon-jade-warriors, all via Git LFS; checkpoint.json records exact source hashes/bytes and portable-scene audit. Completed 99,690,815-byte pack is explicitly tracked via Git LFS at releases/moon-jade-warriors-reskin-v1/mc_moon_jade_warriors_reskin_v1.pack (SHA256 3809a4b684c0e9b3f3b1183ed9fb1d799bb7a05195bf8e91deb675932b02952e), with README/checksum/preview. Clone users run git lfs pull and open the tracked full scenes, preserving hidden objects/rigs; do not regenerate over them. This supersedes earlier local-only/no-Git-upload notes for these checkpoints and this one pack. Native/Workshop extraction, build caches, config and unrelated packs remain ignored. Mod remains locally installed but NOT enabled; runtime unverified, no launcher/game/Workshop changes authorized by backup.

- MOON JADE RESKIN STANDALONE PACK BUILT (2026-11-26): user requested creating the mod after approving seven variants. Built mc_moon_jade_warriors_reskin_v1.pack,99690815bytes,SHA256 3809a4b684c0e9b3f3b1183ed9fb1d799bb7a05195bf8e91deb675932b02952e; copied to verified H game data and dist/moon-jade-warriors-reskin-v1. NOT ENABLED; launcher/load order untouched, no game launch/runtime verification. Separate addon, declares !cr_immortal_empires_expanded.pack dependency, no DEER24 source-pack dependency. Exact Moon-only unit_variants row for cr_cth_agents_of_the_moon + wh3_main_cth_inf_jade_warriors_0 and one private variants row; native card/scale retained, no gameplay/recruitment/skill/script/animation/other-faction overrides. Commonbody+7heads+dao+shield,4LODs each, private namespace, baked DDS/PBR with explicit input sRGB; native weapon2/3 pivots retained. Actual exported RMV2/DDS reimport,all7heads/8clips/24poses finite+prop checks, inspected output renders, DB roundtrip/payload equality passed; RPFM diagnostics zero results. Lower LOD decimation top4 influence normalization recorded, not an unchanged-all-LODs-weight claim. Approved source scenes unchanged. Reports build/moon-jade-reskin-v1; docs/MOON-JADE-WARRIOR-APPROVED-RESKIN.md; source manifest src/campaign/moon-jade-warrior-reskin.json. Supersedes earlier Blender-only status, not v34 combined recovery. No Git/model upload or Workshop/native/save modifications. Runtime clipping remains for user testing.

- MOON JADE WARRIOR APPEARANCE APPROVED (2026-11-26): user approved current body05 from DEER24 Jade Warriors Reskin plus all seven source head options for Agents of the Moon reskin variants. Keep body05 armour/colours, rear neckguard ONLY from06, round red 陳 shield, reference dao with long brown handle/ring pommel and corrected native-side cutting edge/opposite flat blunt ~9.4437mm spine, flattened brown boot toes. Seven source heads h1-h7 are face/hair/beard OPTIONS, not necessarily seven distinct face geometries; no additional body/helmet randomisation. Editable checkpoint and seven-model family in build/moon-jade-approved-variants; docs/MOON-JADE-WARRIOR-APPROVED-RESKIN.md. Preserve complete saved scenes and user edits; do not regenerate over them. Eight-stage native sword/shield montage1-630 retained, stationary Blender review only, never export montage as game animation. CURRENTLY BLENDER ASSETS ONLY: no RMV2/DDS bake/LODs/VMD/DB/pack/deploy/launcher/game launch. Intended Moon-only, no global Cathay overrides; sword/shield equipment approved, other unit equipment not yet adapted. No new model Git upload requested; local assets remain ignored. Separate from Divine Wing Guard; Zhao deferred.

## Current handoff (2026-11-03)

- DIVINE WING GUARD EDITABLE MODEL GIT BACKUP (2026-11-26): user explicitly requested pushing the just-saved model to Git. This authorizes a scoped backup of the Jade Warriors/Angels-derived full editable scene plus its packed textures at assets/working/divine-wing-guard/divine-wing-guard-working.blend via Git LFS. Exact checkpoint copy: SHA256 3a649c18551828fd16510a4e7f0ee8ceb76bedc606f25e4d5bc257eca98b0711,36903322bytes,32packed images,0external images/libraries. Portable metadata in adjacent checkpoint.json and README. Clone users open this tracked full scene (preserve hidden donor/rig/studio flags), not missing build paths; do not regenerate over it. This supersedes earlier LOCAL-only/not-uploaded notes for this specific checkpoint. Scope is model backup, not game integration/animation export; two-rig/feather overlap/spear-choreography limitations remain. Native/Workshop pack extracts and all unrelated assets remain ignored.

- DIVINE WING GUARD SAVED CHECKPOINT (2026-11-26): user said to save this model and update goals. Live Ctrl+S completed on build/divine-wing-guard-animation/divine-wing-guard-animation-review-v2.blend at frame496, preserving current paused state/layout/visibility/material/animation. Full-scene snapshot build/divine-wing-guard-checkpoints/20261126T053543Z/divine-wing-guard-saved.blend, SHA256 3a649c18551828fd16510a4e7f0ee8ceb76bedc606f25e4d5bc257eca98b0711; authoritative resume pointer build/divine-wing-guard-checkpoints/resume-latest.json. Reopened snapshot in Blender5.2.2:32 packed images,0 external images,0 linked libraries,8markers,body/wing actions present. Continue from saved v2 or snapshot; do NOT regenerate over user edits. Original static/live windows preserved. Save request is not game-integration approval or proof of perfect animation: two preview rigs, folded feather overlap and spear-source air attack with sword still recorded. No game export/deploy/launch. Model checkpoint is LOCAL/ignored, not a Git asset upload. Zhao remains deferred.

- DIVINE WING GUARD ANIMATION REVIEW V2 (2026-11-26): requested Blender flight/landing/combat only. Current scene build/divine-wing-guard-animation/divine-wing-guard-animation-review-v2.blend opened, timeline enlarged/fitted1-626 and LEFT PLAYING; observed UI frames98->185. Eight labelled stages: takeoff1-82,flight83-202,hover203-292,airattack293-378,landing379-436,ground437-496,swordA497-548,swordB549-626. Native humanoid16c flight retarget (48 body/head mappings) plus original wing/feather channels; ground native01e sword/shield. Two rigs remain; meshes/weights and static packed source hash unchanged. 40 sampled mesh/prop poses, finite source matrices, zero importer warnings, 32 packed textures; three renders inspected. Preview height normalization and camera follow pelvis; V1 altitude/camera superseded. KNOWN limits: folded feathers can overlap shoulders/head in ground combat; air attack donor is spear choreography with sword grip. No perfect-clipping/game-ready claims, no montage export, DB/stat/recruitment/pack/deploy/save/game changes. Docs/DIVINE-WING-GUARD-ANIMATION-REVIEW.md; report in build/divine-wing-guard-animation. Preserve live/static user edits; no regeneration over approved scene. Zhao remains deferred.

- DIVINE WING GUARD BLENDER PREVIEW (2026-11-26): user chose native Jade Warriors armour + white feathered wings from Angels of Warhammer, name Divine Wing Guard, intended later Moon-only Onyx Crowmen replacement. PREVIEW ONLY, no game integration. Authoritative editable packed scene build/divine-wing-guard-preview/divine-wing-guard-preview-packed.blend; original un-packed scene/window preserved. Native body/head/sword/shield01 retained; Angels body_first_02 parts2-9 copied, donor hidden, wing scale0.78, reversible white shader. Separate humanoid01e body and humanoid16c wing rigs with back constraint: NOT a finished shared export rig or proof of flight/attack compatibility. Native sword/shield idle, front/back renders visually inspected; packed textures and no import warnings. No pack export, DB/stat/recruitment changes, deployment, launcher/save edits or game launch. Docs docs/DIVINE-WING-GUARD-PREVIEW.md; tools Prepare-/Build-Divine-Wing-Guard-Preview.py; report in build. Do not regenerate over user edits. Model/assets remain ignored, not committed. Zhao work deferred by explicit user instruction before this separate task.

- BUILD RECOVERY AUDIT / GIT BACKUP PRIORITY (2026-11-26): user requested updating goals and pushing current project changes to Git before further work. Zhao redesign implementation remains requested but NOT performed. Existing builders are incremental v34 <- v33 <- v32 and earlier; source plus tracked model checkpoints do not supply all base packs, user-edited scenes, renders and intermediate build/reference data. Exact v34 rebuild is not currently reproducible from this clone alone. Prefer recovery of any v32/v33/v34 pack or build backup; otherwise plan a separately validated functional reconstruction, preserving approved checkpoints and reviewing missing appearances. tools/Build-Mooncourt-Moon-Arts.py exists but is an older v35 design (different spells/choices), NOT the newly agreed agile caster proposal; do not run it as if equivalent or bypass hash guards. Current request is documentation/Git backup; no gameplay build/deploy or game launch. Keep extracted native/Workshop data, caches and machine config ignored.

- ZHAO IMPLEMENTATION REQUESTED, BASE PACK MISSING (2026-11-26): user explicitly requested applying the saved Shugengan-role/agile-weaker-melee proposal to the mod. This supersedes the earlier save-only authorization note below. No implementation/build/deploy yet: no mc_moonshadow_heroes_v34_yuan_bo_lord.pack or newer combined pack found in H game data, project/build, current launcher, D:/Test, G:/backup or H:/SteamLibrary searches. Old D:/Warhammer3_Modding project and F: game location absent. Asked user for base pack location/copy; need it to preserve unrelated payloads and approved appearances. Expected v34 SHA256 1c46a88ecfbcf54f7eb3481677775ebf9704d4bd90f3a4c2ca9aceb87e569b01. Do not regenerate approved scenes or claim integration from documentation changes. Config game/workshop fields still null; verified H paths during read-only audit. Continue implementation when base arrives without asking again to approve the already-requested redesign. No game launch authorized by this request.

- ZHAO SKILL PROPOSAL SAVED ONLY (2026-11-26): user requested saving the preview, NOT integration. Authoritative design: docs/ZHAO-YIXUAN-SHUGENGAN-SKILL-PROPOSAL.md; Project Goals updated. Shugengan-role regular caster lord, weaker melee/faster on foot: proposed bonus HP4160/armour20/MA45/MD35/charge20/weapon210+90AP/run4.2. Six native spells Moon/Deep/Fire, no Earth Blood; one Power of Yin passive; native-style red/blue/common lines, six donor-budget uniques, Moon-only unique cooldown reduction, one bound choice. Full proposed ranks/point gates recorded; mounts are design-only without finished riders. No DB/Lua/model/pack/build/deploy/game changes. Historical v34 remains WWD skills/stats. Current H-library WWD SHA68db9e4881bac0e41b7bd3ece71aaaf39be90053d9242abe15cd59dec287f528 differs from recorded v34 source; v34 pack unavailable here, so current source comparison is NOT direct v34 verification. Any later implementation needs explicit scope, dependency/v34 review, mounted stats/rider review and old-save skill/item/immortality migration planning. Do not infer integration approval from this save request.

- ACTIVE V34 ZHAO YUAN BO INTEGRATION (2026-11-24): user approved grip-fixed Blender and requested mod update. Enabled mc_moonshadow_heroes_v34_yuan_bo_lord.pack SHA256 1c46a88ecfbcf54f7eb3481677775ebf9704d4bd90f3a4c2ca9aceb87e569b01; v33 retained disabled; current load-order14 preserved (launcher reordered since previous deployment). mc_mooncourt_lord_human man_animation=hu1e_dlc24_yuan_bo_dragon_jade, art1986113200 campaign=cam_lord_hu1e_dlc24_yuan_bo_dragon_jade. Real native compiledbattleBIN+campaignBIN and nativehumanoid01e mappingverified; no customlookup/clipexport/Blender montage bundled. Private sword WS/material/textures, original RMV2 geometry/all4LODs/materialpivots byte-identical; native weapon_2 VMDslot added. Correct native materialpivot handles grip; no hand/body/weight or arbitrarymesh edits. Four portrait/card PNGs rerendered exactapprovedscene. Only7existingpayloads changed (2DB onefield each,VMD,4PNG)+7swordassets added; allother v33payloads exact, including skills/stats/recruitment/Moonveil. Source WWD skills REMAIN, Moon/water/fire redesign STILL PROPOSAL. RPFM roundtrip zero blocking diagnostics. No game launch/runtimeverified, no saves/native/Workshopmodified. Reports build/moon-v34-yuan-bo-lord; docs/ZHAO-YUAN-BO-INTEGRATION-V34.md; currentreference reference/local/moon-v34-roundtrip/db. Finalpreview build/zhao-yuan-bo-preview/zhao-yuan-bo-sword-grip-fixed.blend preserved.

- ZHAO SWORD GRIP FIX (2026-11-24): user correctly reported blade-in-hand on original trial. Cause was preview COPY_TRANSFORMS overriding imported native sword RMV2 pivot. Corrected separate scene build/zhao-yuan-bo-preview/zhao-yuan-bo-sword-grip-fixed.blend uses CHILD_OF identityinverse preserving matrix_basis pivot(-.4833669,-.0021239,-.0019782). Sword/body vertices, hands, skin weights and rig unchanged. All341frames matrix/palm-handle checks;attack+cast renders visually inspected. Original bad scene/report explicitlysuperseded, userunsavedwindowpreserved. Original builder corrected too. DO NOT rely on weapon2 attachment equality alone as grip proof; expected includes native material pivot. Active mod remainsv33, no integration. User visual approval pending. Docs ZHAO-YUAN-BO-ANIMATION-TRIAL.md, grip-fix-report.json, tools/Fix-Zhao-Yuan-Bo-Sword-Pivot.py.

- ZHAO/YUAN BO BLENDER TRIAL (2026-11-24): user requested trying Yuan Bo skeleton/weapon/animations on current Zhao Yixuan lord. Separate scene build/zhao-yuan-bo-preview/zhao-yuan-bo-sword-animation-trial.blend; v33 mod NOT changed. Native humanoid01e bind/weights preserved, original Yuan Bo sword zero-offset weapon_2;7native clips (idle,walk,run,2attacks,2casts) +stationary review montage with markers.21sampled body checks,per-frame native swordattachment checks passed;no missingtextures. Review docs/ZHAO-YUAN-BO-ANIMATION-TRIAL.md and preview-report.json. Montage is Blender-only;do not export as game animation. Await user visual approval before integration. Proposed Moon/water/fire skill redesign is STILL PROPOSAL, v33 retains WWD originalskills. Original open unsaved WWD gallery preserved.

- ACTIVE V33 LORD ROSTER (2026-11-24): enabled mc_moonshadow_heroes_v33_lord_roster.pack SHA256 909cab5c8a97ce6112b6bad90d8aa955ae0d336120a890a4b0690b13f936e16b, v32 retained disabled, active load-order11 preserved. Bastion+Assault now share native Shugengan category wh3_main_cth_dragon_blooded_shugengan (native Yin/Yang actually ONE tab); native Shugengan disabled Moon-only; private Assault category cleared; shared labels unchanged, no UI script. NativeCGcategory hosts mc_mooncourt_lord, temporary Zhao Yixuan, WWD gallery20 deer_cth_zhaoyixuan. User explicitly requested original WWD skills:73nodes,14customskills,3customabilities,5phases,original seal unlock/growth/rank gates/Yin+Undeath spells. Namespaced dependencies, English ASCII text and reused source icons, exact source unit stats/costs. Repeatable regular subtype, Vietnamese namepool; original female art/name mismatch corrected consistently. Source has no mounts. No original WWD pack dependency; no imported campaign scripts/other faction changes. Native hu1e_mage_lord, humanoid01e, source4LODs and textures;18 Blender samples passed. RPFM roundtrip zero blocking diagnostics and independent source graph/stats/category audit passed. Runtime NOT verified; no game launch. v32 Moonveil selections and all other v32 payloads unchanged except2category DBs. Reports build/moon-v33-lord-roster, docs/MOON-LORD-ROSTER-V33.md; current reference/local/moon-v33-roundtrip/db. No saves/native/Workshop/public modifications.

- ACTIVE V32 APPROVED MOONVEIL (2026-11-24): user selected BLACK gallery models02,06,10,14 = body01/body03/body01a/body03a with head2 for ALL FOUR. Do not add other heads/colours/body random options. Enabled mc_moonshadow_heroes_v32_moonveil_approved.pack SHA256 137dba76c2a95c065a935434fbf2ecd0ef67e6b4f1de050da1bca9c1715f702a, v30 retained disabled, load-order11 preserved. Built directly on v30, NOT rejected v31. Four old appearance IDs white/black/blue/red retained for saved artsets; each now exactly one selected black body + head2. Four VMD +12 PNG replacements only; all DB/scripts/localization/native mesh/material/texture DDS/weights/skeleton/LODs unchanged. Portrait/card rerenders,108 Blender animation samples passed, RPFM roundtrip and diagnostics passed. Runtime not verified; no game launch. Original16-model gallery unchanged; separate final editable scene build/moonveil-v32-approved-variants/moonveil-approved-02-06-10-14.blend. Docs MOONVEIL-APPROVED-VARIANTS-V32.md; current DB reference reference/local/moon-v32-roundtrip/db. Reports build/moonveil-v32-approved-variants. No saves/native/Workshop/public/Git modifications.

- V31 MOONVEIL CANDIDATE STOPPED / REJECTED (2026-11-24): user stopped black-body/four-head-family candidate because preview repeats one head. Source four palettes share only TWO head geometries (head1/head2); representative renders all used head1, differing accessory colours. Do not call these four distinct faces. V31 remains undeployed; active mod v30 unchanged. See build/moonveil-v31-black-outfits/USER-REJECTED.txt. Do not deploy this rejected candidate.

- ACTIVE V30 BUILDING PREVIEWS (2026-11-23): supersedes v29 activation below. Enabled mc_moonshadow_heroes_v30_building_previews.pack SHA256 06a2ac285b6ae858907061ad3f621daab95ffa2b771acaaa5c264ee229f80ff6, v29 retained disabled. Prior active load-order slot11 preserved (launcher had reordered since v29 deployment). Adds Moon-faction campaign_exclusive units_custom_battle_permissions for six regular heroes: Moonshadow, three casters, Ordnance Master, Moonveil. Moonshadow previously had no CB permission; adds its native Cathay military grouping too. All existing v29 payloads byte-identical; no recruitment/cap/skill/model/script changes. All portraits/cards/uniforms resolve; RPFM roundtrip and diagnostics passed. Building-browser rendering still requires live confirmation; do not claim runtime fix proven. Current DB reference reference/local/moon-v30-roundtrip/db. Reports build/moon-v30-building-previews and docs/MOON-HERO-BUILDING-PREVIEWS-V30.md. No game launch, save/native/Workshop modification.

- ACTIVE V29 GENERAL TABS (2026-11-23): supersedes the v26 activation in the crash rollback entry below. mc_moonshadow_heroes_v29_general_tabs.pack is deployed/enabled at load-order slot9; v26/v27/v28 disabled. SHA256 b2f13fdc6022b2459b15097be9a28298684f09bc7557ba03cc5a05d24c9dbf67. Built directly from v26: Bastion recruitment_category now wh3_dlc24_cth_celestial_general; private Bastion category removed; Assault retains its own category at order4. Shared native tab label remains Celestial General; native CG Yin/Yang subtypes remain disabled for Moon. Only two DB payloads changed, all other payloads byte-identical to v26. No UI hiding script. Static/RPFM checks passed, runtime and crash resolution unverified; no game launched. Current DB reference: reference/local/moon-v29-roundtrip/db. See docs/MOON-GENERAL-TABS-V29.md and build/moon-v29-general-tabs reports.

- LIVE CRASH / V28 ROLLED BACK (2026-11-22 local): user reports native CTD
  when clicking Huyen Ve army. CONFIRMED run used v28, script_log_221126_1813.txt
  has UI errors beginning152.8s in our mc_moon_hide_celestial_general_tab.lua
  matches/apply, then lord_list, followed by native and CustomLordCreation UI
  component failures; crash18:16:17 mdmp/unsymbolicated stack. Exact native
  crash cause not proven; new script is observed broken. DO NOT claim mocked
  UI tests prove live safety. Removed from active mod by RE-ENABLING EXISTING
  v26 mc_moonshadow_heroes_v26_recruitment_names.pack, SHA256
  c3b6a083c76d0f1360a4c6a3afef736921c115858fd54a56824c58d6c20d0e79.
  v28 disabled, all other versions disabled; order restored to active slot9.
  Payload audit: v28 minusexactONE tab-hiding script ==v26 byte-for-byte. All
  names/recruitment/buildings/Moonveil/skills/models/v25Assaultrepair retained.
  EmptyCGtab may reappear; native CG recruitment stilldisabled. No saves or
  pack files edited. Unsafe source and test now .lua.disabled, retained not
  destroyed. Four v27/v28 build/deploy scripts explicitly raise retired error.
  Do NOT rebuild/re-enable them or add another deferred UI/simulatedclick patch
  without actual lifecycle reproduction. Earlier v27/v28 success claims are
  STATIC/MOCK ONLY, invalid as runtime assurance. No other mods disabled.
  tools/Rollback-Moon-UI-Crash.py performed exact payload/hash audit and atomic
  launcher rollback, unrelatedentriesunchanged, backup in build/moon-ui-crash-
  rollback/rollback.json. Logs/usedmods/native stack preserved there; no debugger
  attach or game launch after rollback. User must restartgame/loadsame save and
  selectarmy to confirm whether removal resolvesCTD; runtime status UNKNOWN.
  docs/MOON-UI-CRASH-ROLLBACK.md, source manifests now activev26 +tabhidingoff.
  Do not mark crash fixed without that live confirmation. Other earlier intro/
  narrative Lua warnings exist but are separate, not patched in this turn.

- EMPTY CELESTIAL GENERAL TAB HIDDEN (2026-11-22 local): user explicitly
  clarified native CG recruitment tab is EMPTY, not recruitable lords. Native
  Yin/Yang permissions were alreadydisabled. Active final combined v28
  mc_moonshadow_heroes_v28_hide_celestial_tab.pack, SHA256
  10d30f33fb9b86cddf2d1e1127cb56f45afa157cfe1683ffa3abb48973ea5007.
  v27 interim and v26 retained disabled. One added UI-only campaign script over
  v26; no global category/DB/UI-XML overrides. All other payloads unchanged.
  src/script/campaign/mod/mc_moon_hide_celestial_general_tab.lua hides exact
  wh3_dlc24_cth_celestial_general button only for local Moon faction. Native
  character_panel/.../lords_and_agents_holder/lord_parent/list_box hierarchy
  and label child verified from current ui3.pack. Match categorykey or native
  localised label. If emptyCG selected, select Assault(Bastion fallback); preserve
  existingotherselection. IMPORTANT lord_parent:Visible guard prevents touching
  HERO recruitment (samepanel), added infinalv28 afterv27. Panelopenbounded
  refresh .1/.4/1sec; clickdebounce onlywhileopen; missing/closedpanels safe.
  Lua tests forscope, translationfallback, defaultselection, otherfactions/tabs,
  absent/closed/load/hero-modepassed. NativeUIAPI usagesverified. RPFM roundtrip
  zero blocking diagnostics. No game launch; visible tab removal NOT runtime
  observed. User restartv28 and reopen lordrecruitment, no newcampaign needed.
  No save/native/Workshop/Git/public writes. tools/Hide-Moon-Celestial-General-
  Tab.py and Deploy-Hide-Moon-Celestial-Tab.py built interimv27; FINAL tools/
  Hide-Moon-Celestial-Tab-Lord-Guard.py +Deploy-Moon-Celestial-Tab-Guard.py.
  tools/tests/moon-hide-celestial-general-tab.lua; docs/MOON-HIDE-CELESTIAL-TAB-
  V28.md; build/moon-v28-celestial-tab-guard reports/launcherbackup. DB reference
  remains reference/local/moon-v26-roundtrip (v27/v28 onlyLua); faction row now
  includes privateVietnamese namegroup fromv26, do not revert toold IEE template.

- MOON RECRUITMENT + VIETNAMESE NAMES (2026-11-22 local): user requested
  removing native Astromancer/Alchemist from Moon recruitment, Moonshadow at
  infantry buildingtier2, and Vietnamese ASCII names. Active combined v26
  mc_moonshadow_heroes_v26_recruitment_names.pack, SHA256
  c3b6a083c76d0f1360a4c6a3afef736921c115858fd54a56824c58d6c20d0e79.
  v25 retained disabled. Astromancer wizard permission mod_disabled=true added
  to existing Moonveil permission table; original Alchemist alreadydisabled,
  replacements unchanged. No characters deleted. Assassin availability AND +1
  cap moved from3 towerlevels to wh3_main_cth_jade_barracks_2/_3, ownercontext
  mc_moonshadow_owner/scopes/values unchanged; no tier1unlock/no stacking or
  native building stat/garrison/cost change. Threecasters still use towers.
  Authored src/data/agents-of-the-moon-vietnamese-names.json +CSV:50surnames,
  152male/283female/14unisex given names,499records,22450distinct combinations.
  StableID blocks1986120000/1000/2000/3000, positivefrequency, ASCIIletters/spaces.
  Private group names_mc_agents_of_the_moon_vietnamese, family_name before
  forename fordefault/cn/kr/zh. Actual current IEE faction row freshly extracted
  after auditing all active factions_tables: only IEE defines Moon. Only its
  name_group changed, all otherfields exact.8 authored regular subtypes get
  explicit group:2generals,3casters,Moonveil,Moonshadow,LukeOrdnance. Fixed
  HuyenVe/DaAnh untouched. Native humans withblank names_group inheritfaction;
  explicit nonhuman groups(Tigermen) retained. Existing characters, pregenerated
  pools and manualCustomLordCreation names NOT retroactively renamed; new names
  require generation/poolrefresh. No new renameLua or save migration.
  RPFM roundtrip/zero blocking diagnostics; IDcollisions/ASCII/uniqueness/CSVJSON
  equality/length<32/nativefaction/subtypefield equality checked. All script,
  model/UI/skill payloads retained byte-identical inclv25Assaultrepair. No game
  runtime test or save/native/Workshop/Git/public writes. tools/Create-Moon-
  Vietnamese-Name-Data.py(one-time refuses overwrite), Build-Moon-Recruitment-
  Vietnamese-Names.py, Deploy-Moon-Recruitment-Vietnamese-Names.py; docs/MOON-
  RECRUITMENT-NAMES-V26.md; src/campaign/moon-roster-names.json and moonshadow-
  heroes.json updated; build/moon-v26-recruitment-names reports/launcherbackup.

- ASSAULT CAMPAIGN MODEL REPAIR (2026-11-22 local): user reports wrong model
  BOTH map and character window. Deployed/enabled mc_moonshadow_heroes_v25_
  assault_campaign.pack, SHA256 7c8aca0609149db94d5a01ac77aea31e7655c4882ca1dbe6be57b6e2821fa283.
  v24 retained disabled. Approved model08 body/weapon/VMD bytes unchanged.
  Observed mismatch: original WWD guanshanart male=true, our Assault only had
  female artset. Added male-compatible mc_assault_general_art_male, id1986113100,
  same uniform/VMD and approved portrait images; existing female artset retained.
  All4 uniform filename fields explicitly mc_assault_general, politician was
  blank. Only existing changed payload agent_uniforms/zzzz_mc_moon_generals,
  only Assault politician field. Other assets/skills/stats/mounts/heroes unchanged.
  Added src/script/campaign/mod/mc_assault_campaign_appearance.lua: native
  cm:add_character_model_override chooses matching male/female private artset,
  exact subtype + Moon faction + main_warhammer/cr_combi_expanded only; old-save
  first tick, created/selected/transferred/recovered/turn events, session cache.
  Does not spawn/replace characters or alter XP/gear/skills/movement. Lua boundary
  tests and RPFM roundtrip/diagnostics passed. Native is_male, CharacterSelected
  context and model override usages verified from native/local scripts.
  Fuwuvi Custom Lord Creation active; its files/mapping not changed. Latest
  used_mods.txt listed v22 despite launcher v24 before update. User should launch
  v25, load existing save and select Assault; no new campaign required by repair.
  NO in-game visual confirmation yet: gender mismatch plausible, not proven
  sole root cause. No saves/native/Workshop/Git/public writes. Tools/Fix-Assault-
  Campaign-Appearance.py, Deploy-Assault-Campaign-Appearance.py (actual lowercase
  tools dir); tools/tests/assault-campaign-appearance.lua; docs/ASSAULT-CAMPAIGN-
  APPEARANCE-V25.md; build/assault-v25-campaign-appearance reports/launcher backup.

- MOONVEIL ADEPT IMPLEMENTED (2026-11-22 local): user approved an ordinary hero
  replacing Alchemist's role, Element Bender model, Lore of Light protective/
  control theme, no metallurgy. Active combined v24 mc_moonshadow_heroes_v24_
  moonveil_adept.pack, SHA256 fbc216739933f919c87326ed548e772f4148e6e13e432a7e6aa5d727e50af60f.
  v23 retained disabled; every v23 payload byte-identical. New subtype
  mc_moonveil_adept, agenttypeengineer (native Alchemist actions/capacity), caster,
  ordinary/repeatable. Moon faction-only Alchemist permission disabled, new
  private recruitment category enabled;7 original Alchemist building availability
  rows owner-scoped; no new building/cap. Native Alchemist foot/horse/lantern
  stats/costs exact. Full native Light hero tree, native spell names/icons/VFX,
  hidden starting Shem's, generic mage support; no Metal/metallurgy branches.
  Warhorse/Sky Lantern private mount grants, native level6/14;3 hero units in
  Cathay CB Heroes, wizard_light parentheroes_agents, general_unit=false.
 4 appearance families from Workshop3836052402 @taolu_cth_esoteric_masters.pack
  (hash b1eef9a9c77dec10cc8ef569f3419a506a5911ea09fbb6f89d011bd16ca0b9de):
  Air/sourcewhite visually GOLD, Earthblack, Waterblue, Firered. Source colours,
  visible clothing/skin unchanged.40 namespaced WSModels, each4LODs, complete
  materials/texture closure,8 body+2head options/family; coherent nested VMDs.
 4 artsets/uniforms/portrait settings; CB default sourcewhite/gold. No source
  regiment gameplay/assets outside private ignoredbuild. Source mod not required.
  108 representative native battle/cast/rider pose samples, no warnings;4 body/
  head portrait renders inspected. Native compiled anim profiles retained01e.
  RPFM roundtrip/diagnostics passed; stats/cost/starting spell/prerequisite/CB
  checks passed. No game runtime test: recruitment refresh, full mount/crew fit,
  campaign overrides, spell VFX in-game remain unverified. No saves/native/
  Workshop/Git/public writes. Source pack hash unchanged verified after deploy.
  tools/Prepare-Moonveil-Adept-Models.py, Review-Moonveil-Adept-Models.py,
  Build-Moonveil-Adept-Pack.py, Deploy-Moonveil-Adept.py; docs/MOONVEIL-ADEPT-V24.md,
  src/campaign/moonveil-adept.json, build/moonveil-v24 reports and launcher backup.

- THREE CASTER ASTROMANCER SUPPORT ADDED (2026-11-22 local): user approved
  seven native support skills for all3 regular casters, keeping all existing
  skills and skill points/level; omit Heavens-only cooldown. Deployed/enabled
  mc_moonshadow_heroes_v23_caster_support.pack, SHA256
  9224432b00ed01da007512bf24f28ada3371b1cb5d4270787196ef2607727e4e.
  v22 retained disabled. All v22 payloads byte-identical; additive tables only.
  Each caster tree41->48 nodes. Shared private NAME aliases: Attuned to the Moon,
  Martial Discipline, Counsel of the Moon, Lunar Conduit, Moonlit Warding,
  Moonbound Beasts, Mastery of the Moon. Native Astromancer effects/scopes/values,
  icons and rank gates exact; descriptions ASCII punctuation only. No new
  ability/effect/phase/VFX. 21nodes+21memberships,12links,18locks. Row3 Warding/
  Bonds/Mastery is native1-of-3 exclusive, level13. Attuned level11. Omitting
  Weavings leaves Martial/Counsel as both required subset parents for Conduit;
  native threshold2 and initial Attuned prerequisite retained, same point cost.
  Existing spell lines/campaign actions/innates/points/capacity/buildings/CB
  spell presets/models/animations/lords/heroes unchanged. Verified free node
  positions, reachable capstone and exact source data; RPFM roundtrip and zero
  blocking diagnostics. No game launch/runtime test/save edit/public/Git write.
  tools/Build-Moon-Caster-Astromancer-Support.py,
  Deploy-Moon-Caster-Astromancer-Support.py; docs/MOON-CASTER-SUPPORT-V23.md;
  src/campaign/moon-casters.json updated. build/moon-casters-v23-astromancer-
  support contains validation/deployment reports and launcher backup.

- ORDINARY GENERAL NATIVE SKILLS (2026-11-22 local): user requires only existing
  game skills, six special nodes like CG; Bastion rename-only, Assault replace
  Bulwark with native offensive skill. Deployed/enabled combined v22
  mc_moonshadow_heroes_v22_native_general_skills.pack, SHA256
  9770b6e5e89cfa4dd3f1983d2379a83e8b75feabcfeb1717270a60571e086f48.
  v21 retained disabled. Each lord has6 private NAME aliases of native skills,
  no new ability/phase/effect/icon/VFX/mechanics. Bastion donorCG unique1-6 exact;
  Assault donorunique2 replaced by wh_main_skill_all_all_self_deadly_onslaught.
  Names: Lunar Command, Moonlit Bulwark (Assault Moonlit Onslaught), Might of the
  Moon, Moonfall Charge, Lunar Impact, Unyielding Advance. Native icons, effects,
  rank details and criteria copied exactly. Stable node keys/count/positions/
  prerequisites retained.12 mutually exclusive lock rows mapped to aliases:
  Bulwark(or Onslaught)/Hammer/Comet still one choice, not all three together.
  Native Deadly Onslaught effect-gated on Assault foot/horse/stag. CB correction:
  native CG level1/empty skillset replaces prior over-granted all-yellow/all-six
  preset on these2 characters. Old unused preset rows inert, unrelated payloads
  preserved. Only3 existing payloads changed: own nodes, locks and CB characters.
  All5 mounts/appearances/stats/animations/other heroes/Lua unchanged. RPFM
  roundtrip/diagnostics and exact donor equality checks passed. No game runtime
  test/save migration; old recruited lords may retain prior skill investments,
  use new recruits/campaign for clean test. No save/native/Workshop/Git writes.
  tools/Build-Moon-General-Native-Skills.py, Deploy-Moon-General-Native-Skills.py;
  docs/MOON-GENERALS-NATIVE-SKILLS-V22.md; build/moon-generals-v22-native-skills
  reports, hash and launcher backup. This supersedes earlier skill proposals.

- MOUNT BRANCHES RESTORED (2026-11-22 local): user explicitly requested mounts
  restored for both generals. Deployed/enabled combined v21 mc_moonshadow_heroes_
  v21_general_mounts.pack, SHA256 52f5d8a84b392074c6f135233aaea386a1c52a5f1dbc78b02d1b903ccd246aa2.
  v20 retained disabled. Every v20 internal payload unchanged. Assault White
  Warhorse + Great Stag (original donor mounts, native01b rider profiles),
  Bastion Warhorse + Jade Longma + Celestial Lion (native CG mount profiles).
  Five private mount skills/ancillaries/units, subtype permissions, automatic
  level criteria4/14 and4/9/15, campaign rider overrides and CB selectors. Source
  WWD Bastion Longma/Lion campaign overrides were swapped; use correct native
  CG mappings instead. Assault mounted weapon slot be_prop_1; foot remains
  be_prop_0. Approved exported bodies/colours/weapons reused. Four source LODs
  for both custom mount bodies, namespaced WS/material/DDS; every LOD/part has
  material override. Creature/rider native compiled BIN keys and Cathay culture
  mappings verified. Native mounted stats/cost deltas; no Elf bow/firing/vanguard
  traits copied to Assault stag (CG mounted attrs + fear, melee AI). Five chain
  checks and45 rider-only animation samples passed; idle renders inspected.
  RPFM roundtrip/diagnostics passed, no blocking issues. Game NOT launched;
  existing-save refresh, full rider/mount clipping, flight transitions and
  campaign acquisition NOT runtime verified. No save/native/Workshop/Git writes.
  tools/Prepare-Moon-General-Mounts.py, Build-Moon-General-Mount-Pack.py,
  Review-Moon-General-Mount-Animations.py, Deploy-Moon-General-Mounts.py;
  docs/MOON-GENERALS-MOUNTS-V21.md, build/moon-generals-v21-mounts reports and
  launcher backup. Earlier foot-only statements below superseded.

- TWO GENERALS INTEGRATED AND DEPLOYED (2026-11-22 local): user approved
  adding reviewed models to mod. Active combined v20 mc_moonshadow_heroes_v20_
  two_generals.pack, SHA256 03a7f8819c51c1ff913b1b8e11b1f3359436bfe49fc7d262ba0fb8100fa9686f.
  v19 retained disabled; all v19 internal payloads byte-identical. Agents of the
  Moon now has regular Assault/Bastion lord recruitment, replacing its native CG
  Yin/Yang permissions only; both in Cathay Custom Battle LORDS. Assault native
  humanoid01b/hu1b_elf_2handed_spear, campaign cam_hu1b_bretonnian_staff_and_sword
  (same native profile as original WWD donor). Bastion native humanoid01e/CG,
  true vanilla hammer shaft + strike-axis-aligned guandao head. Exact latest
  connected-polearm static source retained. Approved black/white palette baked
  to DDS, human skin preserved. Four LODs each body/weapon; actual RMV/DDS
  reimported, 20 native battle/campaign clips x3 samples passed. Compiled native
  BIN lookups include all reviewed battle clips; explicit Cathay culture mapping.
  Native CG Yang/Yin skill trees cloned excluding3 mounts; foot only. Assault
  armour90/MA65/MD35/charge45; Bastion110/55/50/20; other core stats nativeCG.
  English ASCII names and private portraits/cards. RPFM roundtrip and diagnostics
  passed (only known metadata reference warning exempted); banned ownership
  tables NOT packaged, native DLC tables untouched. No donor model mod needed.
  tools/Export-Moon-General-Models.py, Review-Moon-General-Exports.py,
  Build-Moon-Generals-Pack.py, Deploy-Moon-Generals.py; docs/MOON-GENERALS-V20.md.
  build/moon-generals-v20 reports/deployment backup. Native/Workshop packs,
  saves and unrelated launcher entries unchanged. No game launch/runtime test,
  public upload or Git operation. Native Assault twirl hand-release preserved
  from user-approved review; no claim of perfect grip. Earlier not-exported /
  not-deployed preview entries below are historical, superseded by this entry.

- TWO-GENERAL ANIMATION REVIEW (2026-11-22 local): user requested animation
  test, then explicitly SELF-VIEW test playback. Opened and LEFT PLAYING native
  timeline build/moon-generals-preview/moon-generals-animation-review-v3.blend,
  Outliner + enlarged fitted timeline. 1-120Idle,121-240Walk,241-360Run,
  361-480Charge,481-685AttackA,686-766AttackB,767-871JumpAttack,872-918Defend.
  Space pauses/resumes; captions identify model/stage.16 original clips (8 per
  native rig), native hand grip applied; all constant pose channels and every
  bone baked (prevents residual poses/action-slot issues). Root animroot XY
  removed in ARMATURE pose space, not local basis axes (v1/v2 bad root-motion
  previews superseded). Locomotion loops120frames; shorter attack holds endpoint
  until other model finishes. Geometry/weapon frames unchanged.80 source pose
  samples finite, body deforms, importer warnings0, weapon-frame errors<1e-4.
  Rendered+inspected frames180walk/530attack/815jump; UI playback observed running
  (about16fps with frame drop). No T-pose freeze or separating weapon joints.
  IMPORTANT UNRESOLVED VISUAL: Assault AttackA has open/released hands during
  spear twirl; closest hand-axis midpoint distance up to.168m versus.077-.083
  elsewhere. Could be native choreography; not proven intentional, not corrected.
  Assault jump very acrobatic. Do not claim perfect grip/full runtime pass.
  Bastion sampled nearest-hand distances .038-.064m; joints stay rigid.
  User wants to judge animation themselves, avoid overlong reports or changing
  native moves without further direction. Engine NOT tested/exported/deployed.
  Source static checkpoint remains moon-generals-assault-polearm-connected.blend.
  tools/Prepare-Moon-General-Animation-Review.py, Build-Moon-Generals-Animation-
  Review.py; animation-review-report.json, animation-review-clips.json and three
  animation-review-frame-*.png. No game/Workshop/save/Git changes.

- ASSAULT POLEARM JOINT FIX (2026-11-22 local): user observed three separated
  pieces. Saved live edits in aligned.blend first. Root cause model09 collar
  centred localY=-.04866 while shaft/blade axisY=.02338. Shifted collar +.07204Y
  and -.003X to overlap blade base; attached flag moved with collar. Original
  shaft/blade/pommel dimensions and attachment be_prop_0 unchanged. Joined four
  copied visible meshes into Assault | Connected model09 polearm; retained all
  originals hidden. Latest scene build/moon-generals-preview/moon-generals-assault-
  polearm-connected.blend opened, visibly continuous neck and saved. Bastion
  aligned blade/body/palettes and user mesh visibility preserved. tools/Fix-
  Assault-General-Polearm-Joints.py, assault-polearm-joint-fix.json; ignored
  assault-weapon-audit.json records original disconnected part bounds. No game
  integration, source pack edits or Git upload.

- BASTION BLADE ROLL FIX (2026-11-22 local): user said guandao was sideways
  relative to hammer strike direction. Undid cosmetic local X90 roll on blade
  ONLY (-90 correction). Wide cutting profile now local XY, normal Z; width/edge
  aligned with native hammer opposed Y impact caps. Blade extentY >5*extentZ;
  shaft vertex equality and weapon_1 unchanged verified. Authoritative trial
  build/moon-generals-preview/moon-generals-bastion-guandao-aligned.blend opened
  and saved with three-quarter view. Front view sees blade edge-on by design.
  tools/Align-Bastion-Guandao-To-Hammer.py and guandao-alignment.json. Prior
  hybrid preview had incorrect roll; no body/material/rig/game changes.

- BASTION HYBRID WEAPON PREVIEW (2026-11-22 local): user requested retaining
  native CG hammer SHAFT, replacing only golden head with guandao head. Opened
  build/moon-generals-preview/moon-generals-bastion-hammer-shaft-guandao.blend.
  Native head disconnected components split into hidden OPTION object; original
  full hammer also hidden. Visible original shaft vertices/UV unchanged. Copied
  only416 blade vertices from guandao spear_to (excluded donor pommel/shaft),
  untransformed to donor local then Tx(-.80) Rx90, native weapon_1 attachment.
  Original collar/cube grip and shaft retained. Body/palette/rig/Assault untouched.
  Render inspected and UI opened. tools/Build-Bastion-Hammer-Shaft-Guandao.py,
  hammer-shaft-guandao.json/.log and same-name PNG. Appearance review only, no
  mod/DB/Workshop/game/save changes; prior previews retained.

- BASTION NATIVE HAMMER TRIAL (2026-11-22 local): user rejected guandao and
  asked to preview DEFAULT Celestial General hammer. Opened and saved private
  build/moon-generals-preview/moon-generals-bastion-native-hammer.blend; guandao
  and shaft continuation retained hidden, corrected palette/skin/body/Assault
  untouched. Actual vanilla RMV+WS+3 textures extracted to separate ignored
  reference/local/vanilla-celestial-hammer from native game packs. IMPORTANT:
  same-path WWD hammer_2h_01 is an override with SIX assembled parts; native
  hammer_2h_01 has ONE mesh. Do not restore WWD fake hammer when user asks vanilla.
  Native hammer unchanged default gold/grey texture, direct weapon_1 attachment,
  native original proportions, no custom offset. tools/Preview-Bastion-Native-
  Hammer.py, native-hammer-preview.json. Appearance trial only, not approval for
  final weapon selection; no mod/DB/game/save/Git changes.

- BASTION PALETTE CORRECTION (2026-11-22 local): user rejected globally grey
  skin and requested model08-style BLACK plate borders / WHITE scale fields.
  Saved live edits before snapshot before-palette-fix.blend. Authoritative preview
  NOW build/moon-generals-preview/moon-generals-skin-and-armour-v3.blend.
  Face restores ORIGINAL shared guard-head texture only within its two face UV
  islands; hands restore original source colour based on hand/finger weights,
  excluding cuffs. Existing gloves remain gloves. Reuses model08 compatible white
  Celestial Guard and Alchemist atlases, WWD General iron_white compatible atlas,
  and explicit original Yuan Bo body UV scale-field masks (white inside, dark
  borders). Source DDS unchanged; materials copied, no mesh/rig/weapon/visibility
  change, Assault unchanged. Render inspected: skin warm, white scale fields,
  black surrounds. tools/Fix-Bastion-General-Palette.py, palette-fix.json and
  moon-generals-skin-and-armour-v3.png. Shader-only private preview; not deployed.
  Prior final.blend and source checkpoint retained. Corrects prior blanket
  charcoal/ivory and head hue-mask approach; never globally desaturate skin.

- TWO REGULAR LORD TYPES selected (2026-11-22 local), APPEARANCE PREVIEW ONLY:
  Assault General = user's CURRENT edited WWD gallery08 Guan Zimo body + gallery09
  Yi Qing long polearm, native humanoid01b/cth_hu1b_elf_2handed_spear retained.
  Model09 offhand sword kept hidden as an option; native two-handed anim requires
  the other hand on the shaft. Bastion General = CURRENT gallery01 Yi Shao body,
  native humanoid01e/Celestial General animation, WWD Guan Yu guandao replacing
  hammer, private charcoal/ivory-steel shader palette. Original hidden pieces and
  weapons retained, all source DDS/body geometry untouched. Shaft continuation
  bridges an existing donor guandao pommel gap. User-edited gallery CtrlS saved
  BEFORE copying exact build/moon-generals-preview/user-edited-gallery-source.blend.
  Authoritative editable preview: build/moon-generals-preview/moon-generals-final.blend,
  checkpoint.json; Outliner open for individual part toggles. Six sampled attack
  poses (3 per native clip) finite and deforming, importer warnings empty; no
  engine/LOD/export/DB integration yet. Original idle reimported after attack tests
  to restore constant pose channels (merely reassigning action left attack pose).
  src/campaign/moon-generals.json records roles/names and planned CG skill base;
  stats/personal branches/recruitment remain pending. Active game pack remains
  v19 unchanged. tools/Build-Moon-Generals-Preview.py and
  Refine-Moon-Generals-Preview.py; supporting ignored scripts in preview directory.
  No Workshop/game/save modification or Git upload. Do not deploy preview shaders
  directly: bake private base-colour textures and export/check LODs first.

- DEPLOYED Ordnance Master Hero CATEGORY FIX v19 (2026-11-22 local): user
  observed engineer under Lords. Root: original main_units.ui_unit_group_land
  wh3_dlc24_cth_cha_celestial_general has parent_group=commander, despite caste=hero
  and general_unit=false. Prior validation missed the UI hierarchy. MUST verify
  all3 controls for hero categorization, not just caste/permission flags.
  Exactly ui_unit_group_land changed to native emp_engineer (heroes_agents parent)
  in all5 engineer unit rows; every other payload/field identical to v18. Hero
  remains ordinary repeatable, campaign/stats/skills/models/mounts unchanged.
  Active mc_moonshadow_heroes_v19_hero_category.pack SHA
  2ee1d5ce81a64ab5979ab0b4d3201492e346d3f3d034d99a0a945401076bed33;
  v18 retained disabled, original engineer/portrait Workshop mods still off.
  Regression checks all5 variants caste=hero, general_unit=false and referenced
  UI group parent=heroes_agents; roundtrip passed, zero blocking diagnostics.
  Launcher backed up, unrelated entries/active hashes preserved. No game launch/
  save/native/Workshop edits/Git upload. UI/engine NOT verified. Restart, inspect
  Grand Cathay > Heroes > Ordnance Master. docs/ORDNANCE-MASTER-HERO-CATEGORY-V19.md,
  tools/Fix-Ordnance-Master-Hero-Category.py, Deploy-Ordnance-Master-Hero-Fix.py;
  build/ordnance-master-v19-hero-category reports. Supersedes v18 active and prior
  inaccurate statements that its Lord/Hero UI categorization had been verified.

- DEPLOYED Ordnance Master rename + Custom Battle v18 (2026-11-22 local): user
  requested hero display name Ordnance Master, then enable in Custom Battle.
  Active mc_moonshadow_heroes_v18_ordnance_master.pack SHA
  7efa84399e3014fefdd77769bac8ec979d8c37e00550b4ceea42fe778502af2a;
  v17 retained disabled. Both original engineer/portrait Workshop mods still off.
  All5 unit names, subtype labels and engineer effect descriptions use English
  Ordnance Master; stable Luke_cth_master_engineer subtype/unit keys retained.
  Added explicit mc_ordnance_master_cb_character, male wizard-category non-caster,
  own English zero-frequency name, art354212573, CB level40, preset4 existing
  source-tree options: engineer_rocket, Ballistics Calibration, Flash Bomb,
  wh2_dlc11_skill_cst_gunnery_wight_support_2. Five CB permissions remain Hero
  entries under Grand Cathay; set-piece and proper foot/horse/Gyrobomber uniforms
  now explicit. Four original mount links unchanged. Ability availability per
  mounted unit remains source-defined. No campaign XP/skills/stats/recruitment/
  capacity/model changes. Ordinary repeatable hero retained, other heroes/Tide
  healing fix unchanged. Roundtrip and CB/name/mount checks pass, zero blocking
  diagnostics. Launcher backed up, other entries/hashes preserved. No gameplay
  launch/native/Workshop/save edits/Git upload. UI/runtime UNVERIFIED.
  docs/ORDNANCE-MASTER-V18.md; tools/Build-Ordnance-Master-Custom-Battle.py,
  Deploy-Ordnance-Master-Custom-Battle.py; build/moon-heroes-v18-ordnance-master
  reports authoritative. Restart, Grand Cathay > Heroes > Ordnance Master.
  Supersedes v17 active pack and Master Engineer display name below.

- DEPLOYED STANDALONE Master Engineer integration v17 (2026-11-22 local): user
  requested original Cathay engineer in Agents of the Moon, then explicitly ONLY
  current pack enabled (no original/submod runtime dependency). Active
  mc_moonshadow_heroes_v17_master_engineer.pack SHA
  199413834a0e024b7bcf580dc3ca565689e1d38ab6a823a8ba438972fd599c00.
  V16 retained disabled. Both original Luke_cth_master_engineer.pack (2815205063)
  and portrait !Luke_cth_master_engineer.pack (3782216577) disabled in launcher.
  Required hero DB/model/UI assets embedded privately in ignored build. Workshop
  source hash f63f7488dca880768851400e7be2c23715757f92b01370c8147064679e6f1c4f
  unchanged; no Workshop/native/save modifications/public redistribution/Git push.
  Master Engineer subtype Luke_cth_master_engineer, ordinary repeatable hero,
  auto_generate/recruitable=true, subtype cap=-1, five main unit campaign caps=-1.
  Faction permission ONLY cr_cth_agents_of_the_moon, original wizard category.
  Existing gunners1/2/3 Forge enables hero, adds1/2/3 SHARED wizard capacity as
  donor does; owner context limits Forge additions to Agents of the Moon. Not
  a separate independent engineer pool. Original stats/costs/weapons/skill effects/
  ability definitions/four mount criteria retained. Foot/Sky Lantern/Sky Junk/
  Warhorse/Gyrobomber; original Grand Cathay CB entries retained.
  All new text English ASCII. Original PNGs reused for missing cards/minspec,
  invalid portrait mask path0 fixed, material namespace isolates native peasant
  head overwrite. Omitted5 unrelated native Astromancer art overrides and3 global
  native tech effect additions; no invented hero skill/balance redesign.
  ALL v16 payloads byte-identical incl Tidecaller heal fix/Da Anh/movement Lua.
  Roundtrip and independent recruitment/stat equality checks passed, zero blocking
  diagnostics. Launcher backed up, unrelated entries/active hashes preserved.
  Engine NOT tested; no gameplay launch. Existing saves may need recruit pool
  refresh. Existing IEE/MIXER/project dependencies remain; only engineer donor/
  portrait runtime requirements eliminated. docs/MASTER-ENGINEER-INTEGRATION-V17.md,
  src/campaign/master-engineer.json; tools/Integrate-Cathay-Master-Engineer.py,
  Deploy-Integrated-Master-Engineer.py; build/moon-heroes-v17-engineer reports.
  This supersedes v16 as current active pack and earlier dependency-patch proposal.

- DEPLOYED Tidecaller healing selection FIX v16 (2026-11-22 local): user
  reported missing healing spells in Custom Battle. V15 CB selected Deep group
  only while Earth Blood/Regrowth lived in separate Life page1. Prior validator
  wrongly accepted union of owned groups instead of actual CB-selected group.
  New mc_tidecaller_lore_combined composite UI group (native Teclis pattern),
  single assigned page0, includes6spells+Life Bloom; companion upgraded group6.
  Actual CB magic_lore now points to combined group. Original Deep/Life private
  groups/member lists/modifier bindings retained for native lore-specific effects.
  Native Deep icon unchanged, no image/VFX/ability definition/skill/stat/model/
  recruitment/AP Lua changes. Other heroes and Da Anh unchanged.
  Active mc_moonshadow_heroes_v16_tidecaller_healing.pack SHA
  594a980327a20e439692106d71116b8f8313f8bcd5744aa30e046df881eba6ce;
  v15 retained disabled (this postdates20-old-pack cleanup below). Launcher
  backed up, active hashes/unrelated entries preserved. Regression checks require
  both heals in actual CB-selected group + matching preset skills + level1
  enable effects. Roundtrip passed, zero blocking diagnostics. Game/UI runtime
  UNVERIFIED; no game launch/native/Workshop/save edits/Git push. Restart and
  re-add fresh Tidecaller to CB army; saved army preset may retain old selections.
  docs/TIDECALLER-HEALING-SELECTION-V16.md; tools/Fix-Tidecaller-Healing-Selection.py,
  Deploy-Tidecaller-Healing-Fix.py; build/tidecaller-v16-healing-selection reports.
  Supersedes v15 as active pack and two-visible-group configuration below.

- OLD INSTALLED PACK CLEANUP (2026-11-22 local), explicitly requested by user:
  sent20 INACTIVE previous handmade packs in game/data to Windows Recycle Bin
  via FileIO SendToRecycleBin (no permanent fallback), total2.620769 GiB. Removed
  corresponding20 inactive launcher entries after backup; all active entries and
  active pack hashes preserved. Kept active Moonshadow v15, Huyen Ve r7+r8 and
  both active EDH packs. Project source/build archives/Blender files, Workshop,
  native packs and saves untouched. Historical installed fallback paths v5-v14
  Moonshadow, r5/r6 Huyen Ve and old EDH versions are now absent; restore from
  Recycle Bin or use retained build outputs when needed. Reports, exact original
  paths/hashes and launcher backup: build/cleanup-old-mods-20261122/.
  tools/Recycle-Old-Installed-Mods.ps1 used the prevalidated exact20-file inventory.
  Earlier retained-installed rollback notes below are superseded for these files.

- USER CLARIFICATION (2026-11-22 local): Pyromancer, Tidecaller and Astral Weaver
  are REGULAR recruitable heroes, many copies per subtype, not legendary/unique.
  Verified deployed v15 decoded DB: auto_generate/recruitable=true, subtype cap=-1,
  main_units campaign_cap=-1, contributes_to_agent_cap=true. Shared native wizard
  capacity and ordinary recruitment pool still apply. No pack change needed.
  Preserve this classification in future edits; Da Anh remains the separate LH.

- DEPLOYED native caster spells v15 (2026-11-22 local): user approved revised
  proposal using EXISTING spells/skills ONLY, renamed English, NO icon/VFX edits.
  Active mc_moonshadow_heroes_v15_caster_spells.pack; v14 retained disabled.
  SHA f760fa5fc705efaa12c945805a4076e5e8f2bb5cd4d4ee717ba2c79d44868648.
  Pyromancer=full Fire +Kindleflame; Tidecaller=Spiteful Shot, Tidecall, Fog of
  the Damned, Kraken's Pull, Earth Blood, Regrowth +Life Bloom; Astral Weaver=
  full Yin +Power of Yin. Approved English names in src/campaign/moon-caster-
  spells.json; private skills/abilities/effects/groups preserve vanilla labels.
  Each magic row11 visible nodes (6spells+passive+Evasion/Earthing/Reserves/Conduit)
  and one hidden starter, native graph/requirements and skill rank effects.
  New recruits: Fireball / Blessing of the Tides / Veil of the Moon starter.
  Native active definitions mechanically identical except IDs/link remapping;
  native icons, VFX, projectiles, phases, costs, cooldowns, overcasts untouched.
  No icon/VFX/model/animation payload added or changed. Native effect/group
  mappings extended to private copies; Tide separates Deep/Life native groups
  (original icons) to preserve source-lore modifiers. Life healing VFX stays green.
  Custom Battle Grand Cathay > Heroes level40 spell presets for all3 casters;
  Da Anh preset unchanged. All models/stats/recruitment/capacity/general nodes/
  existing skills/AP Lua preserved. No fabricated three-skill personal branches.
  Roundtrip, native mechanics/rank equivalence and independent starter/title/
  ownership/CB preset checks passed; zero blocking RPFM diagnostics. Launcher
  backed up; unrelated entries and previous pack hashes unchanged. No saves/
  native/Workshop edits, game launch or Git upload. Engine UNVERIFIED; existing
  save free-starter migration unverified, freshly recruited heroes baseline.
  docs/MOON-CASTER-SPELLS-V15.md; tools/Build-Moon-Caster-Spells.py,
  Validate-Moon-Caster-Spells.py, Deploy-Moon-Caster-Spells.py; reports under
  build/moon-casters-v15-spells. Supersedes v14 active and spells-pending notes.

- DEPLOYED four heroes Custom Battle v14 (2026-11-22 local): user explicitly
  requested all three casters, then also Da Anh, for convenient Custom Battle tests.
  Active mc_moonshadow_heroes_v14_custom_battle.pack; v13 retained disabled.
  SHA 4eead338f8daab6f76f5dab468b71d17a03f7806267ab59f05fe94d1d40a5ce6.
  Grand Cathay > Heroes (native wh3_main_cth_cathay_mp, same CB faction as Huyen Ve
  and Da Lien), not a new playable Agents of the Moon frontend faction. Four hero
  entries (general_unit=false): Pyromancer, Astral Weaver, Tidecaller, Da Anh.
  Own portrait/uniform/art/subtype and English names, Cathay military grouping.
  Da Anh CB level40 preset: mc_da_anh_veil, mc_da_anh_execution (Moonlit Prey),
  mc_da_anh_last_shadow. Casters still NO lore or starting spell, pending user's
  explicit decision to design spell trees later. No campaign XP/points/skills.
  All v13 payloads byte-identical; new CB tables/names/loc only. Roundtrip passed,
  zero blocking diagnostics. Launcher backed up, unrelated entries unchanged.
  No native/Workshop/save edits, game launch or Git upload. UI/engine UNVERIFIED.
  docs/MOON-HEROES-CUSTOM-BATTLE-V14.md, tools/Build-Moon-Heroes-Custom-Battle.py,
  Deploy-Moon-Heroes-Custom-Battle.py; build/moon-heroes-v14-custom-battle reports.
  Supersedes v13 below as latest active pack and its absence from Custom Battle.

- DEPLOYED three-caster MODEL/RECRUITMENT preview v13 (2026-11-22 local): user
  chose Hakutaku Diviners three models and native Astromancer building recruitment.
  Explicit async answer 2: decide spell lists LATER, do models/recruitment first.
  Model1=Pyromancer (charcoal/red), model2=Astral Weaver (charcoal/silver garment),
  model3=Tidecaller (dark blue garment). ALL new UI text English ASCII.
  Active mc_moonshadow_heroes_v13_three_casters.pack; v12 retained disabled.
  SHA 841d7c91ccab5c97442d9538189e8f4db6a6ec4449c9f8debaf35cd3c31842ea.
  Three new wizard subtypes mc_pyromancer, mc_astral_weaver, mc_tidecaller,
  faction cr_cth_agents_of_the_moon ONLY, at native magic_tower_1/_2/_3. Share
  existing wizard/Astromancer capacity; ZERO extra capacity effects. Native foot
  Astromancer costs/stats, female names/art/VO, general actions/support tree.
  NO lore/starting spell assigned, no mounts or Astromancer-specific magic/unique/
  army branches. Spell design intentionally deferred, not a complete spell roster.
  Namespaced self-contained WSModel/material/texture/VMDs, actual rendered cards.
  Source Workshop3270368516 @mustdy_sarv_hakutaku_diviner.pack read-only hash
  13db2dc05aa189820c26a058ad79c8351184e71bce8f572eecb548ae2e849f5d.
  Geometry bytes unchanged, native humanoid01e 96 bones, original four LODs
  (27/26/24 parts respectively), shader bakes for moon garment and darker blue.
  Native hu1e_mage_storm_dragon + cam_hu1e_mage_storm_dragon lookup; compiled
  battle BIN verified. 63 pose samples (7 clips x3frames x3models), packed editable
  assets/working/moon-casters/moon-casters-models.blend and checkpoint.json.
  All existing v12 payloads byte-identical including Da Anh/Moonshadow models,
  skills and turn1 AP Lua. Roundtrip passed, zero blocking RPFM diagnostics.
  Launcher backed up, unrelated entries unchanged. No saves/native/Workshop edits,
  gameplay launch or Git upload. Engine recruitment/capacity/animation UNVERIFIED.
  docs/MOON-CASTERS-V13.md; src/campaign/moon-casters.json; tools/Prepare-Moon-
  Caster-Models.py, Review-Moon-Caster-Models.py, Build-Moon-Casters-Pack.py,
  Deploy-Moon-Casters.py; build/moon-casters-v13 reports authoritative.
  This supersedes v12 below as latest active roster pack.

- DEPLOYED moon skills v12 (2026-11-22 local): user approved Da Anh signature
  skills and faction-themed English names; explicitly NO Vietnamese game names.
  Active mc_moonshadow_heroes_v12_moon_skills.pack; v11 retained disabled.
  SHA ec666bfa8561a7b8e3b7ead6159e1d68fe8004c6923c2f8dea865a87ada9d24f.
  27 visible native/shared skills cloned as private mc_moon_skill_* keys with
  English ASCII names/descriptions; original nodes preserved, effect/rank copies
  exact, poison locks remapped. No global vanilla localization overrides.
  Da Anh Silent Execution key mc_da_anh_execution now Moonlit Prey, level12:
  enemy lord/hero within100m, -15MD, speed x0.8, 20s, 90s cooldown.
  New The Last Shadow level20 requires Prey: self melee base/AP x1.5, -15MD,
  10s, 120s cooldown. Both skill-unlocked, zero WoM, unlimited uses with cooldown.
  Veil6/Supply8 unchanged; personal row Veil, Supply, Prey, Last Shadow.
  All non-skill/ability/loc payloads byte-identical to v11, including movement
  Lua, unit stats, approved graphics, recruitment/spawn. Roundtrip passed, zero
  blocking RPFM diagnostics. Launcher backed up, unrelated entries unchanged.
  No saves/native/Workshop edits, game launch or Git upload. Engine and old-save
  learned-skill migration UNVERIFIED (shared skills now new keys; use fresh game
  as baseline, inspect learned ranks/reset via in-game UI if needed).
  docs/MOONSHADOW-MOON-SKILLS-V12.md; tools/Build-Moonshadow-Moon-Skills.py,
  Deploy-Moonshadow-Moon-Skills.py; build/moonshadow-v12-moon-skills reports.
  This supersedes v11 as latest active pack and old skill-comparison facts below.

- DEPLOYED APPROVED Da Anh dagger/handbow v11 (2026-11-21): user accepted corrected
  nỏ fitting and explicitly requested mod update. Enabled
  mc_moonshadow_heroes_v11_da_anh_handbow.pack; v10 retained disabled. SHA
  7ed15a7ea89b7cfab44c0096709a7887a872953d4973a985177ff1c9572b40cb.
  Authoritative source assets/working/da-anh/da-anh-dagger-handbow-approved.blend
  (96-bone 01e editable preview); checkpoint.json current. Runtime is NOW native
  83-bone humanoid01d, same as Moonshadow Assassin, with native sword/handbow battle
  + campaign lookup keys. Inverse-skinned approved posed surface/normals into true
  native bind with native grip overlay; static knife/handbow offsets preserve
  corrected approved world grips via be_prop_1/be_prop_5 VMD slots. No custom lookup.
  Three RMVs, four LODs, self-contained textures, new cards and portraits. Restored
  Da Anh handbow/50ammo/ranged class/skirmish/missile value; combat stats/skills/
  spawn/recruitment unchanged. V10 turn1 AP fix Lua byte-identical; ALL Moonshadow
  and skill/loc payloads unchanged. Actual exported models reimported and checked
  in30 pose samples (8battle+2campaign clips); zero blocking pack diagnostics.
  Native/Workshop/saves untouched, launcher backed up, no Git upload/game launch.
  Runtime/projectile muzzle alignment/old-save caching/clipping remain UNVERIFIED.
  docs/DA-ANH-V11-DAGGER-HANDBOW.md and build/da-anh-v11-dagger-handbow reports.
  This supersedes earlier trial NOT-deployed and v10 active statements below.


- CURRENT Da Anh handbow grip trial FIX (2026-11-21), NOT deployed: user requested
  trying Moonshadow Assassin weapons/animations on Da Anh, then correcting nỏ.
  Authoritative trial: build/da-anh-moonshadow-animation-trial/
  da-anh-moonshadow-handbow-native-grip-fixed.blend. Script
  tools/Fix-Da-Anh-Native-Handbow-Grip.py. Original native Khainite handbow replaces
  the exported donor bow that carried an inherited bad offset. Native 01d standing
  prop + grip overlay hand frames, target 01e rest-axis/palm compensation; copied
  existing bow material retains textures. Old bow retained hidden; body and right
  knife unchanged. Eleven attachment frame checks passed, close front/side renders
  inspected: bow-native-grip-after-*.png. Timeline explicitly restored to 1..442
  after importing grip pose. Opened latest Blender window id330832, paused aim370.
  Earlier guessed-handle intermediate da-anh-moonshadow-handbow-grip-fixed.blend
  was rejected (hand in loop/void); DO NOT use it. Report handbow-native-grip-fix.json.
  Original trial window id5177590 retains unsaved user view changes. No deployment.

- Prior Da Anh retarget trial: tools/Try-Da-Anh-Moonshadow-Animations.py and
  build/da-anh-moonshadow-animation-trial/da-anh-moonshadow-dagger-handbow-trial.blend.
  Eight native Moonshadow 01d sword/handbow clips retargeted onto approved Da Anh
  01e 96-bone rig with rest-axis rotation correction and finger grip overlay;
  24 finite/moving sampled poses. Dao + nỏ tay, left knife hidden. Native unmatched
  cloth/hair may clip. Blender playback and aiming observed; no engine claims.
  User has NOT adopted this trial into the mod; v10 below remains sword/shield.

- DEPLOYED Da Anh turn-one movement fix v10 (2026-11-21): user clarified normal
  AVAILABLE MOVEMENT/AP at spawn, NOT max Increase Mobility skill. Mistaken v9
  max-skill build was briefly enabled, then immediately disabled; no saves/game
  launch. V10 derives directly from v8, all DB/loc/model/UI payloads byte-identical.
  Exactly mc_moonshadow_start.lua changes: enable movement + replenish normal AP
  once after spawn; existing turn-1 independent unwounded zero-AP Da Anh repaired
  once. Saved per-CQI marker prevents reload/retry grants. No later-turn refill,
  embedded-army refill, XP/free points/skill/range bonus. Original new-game-only
  spawn/duplicate guards preserved. 23 Lua boundary scenarios passed; zero blocking
  pack diagnostics. Enabled mc_moonshadow_heroes_v10_starting_movement.pack,
  SHA b8a6ee8424e56f407b1ae20e17965cc5bd9a55123ffde92247708485cddbadb4.
  v8/v9 retained disabled, unrelated entries and previous packs unchanged. Runtime
  NOT verified. docs/DA-ANH-STARTING-MOVEMENT.md and build/da-anh-v10-starting-movement
  reports authoritative. Restart/reload turn1 save to test. No Git upload.

- Skill comparison verified from v10: Da Anh has 28 visible skills, generic
  Moonshadow Assassin 27; 25 shared visible. Same melee, poison, ranged, campaign
  action and support skills. Da Anh personal row Moonshadow Veil (display rank6),
  Sever the Supply Lines (rank8, action cost -15%, success +10 percentage points),
  Silent Execution (rank12). Execution effects IDENTICAL to generic Assassin's
  Trophy, renamed/repositioned rather than a new effect. Generic has Immortality
  rank20; Da Anh immortal at spawn. Ranged skills remain on melee Da Anh and were
  flagged to user; no skill-tree redesign authorized. Comparison artifact:
  build/da-anh-skill-comparison/comparison.txt; tools/Compare-Moonshadow-Skill-Trees.py.

- DEPLOYED Da Anh Legendary Hero appearance v8 (2026-11-21), superseded by v10:
  approved Celestial Concubines body01/head01; black fitted torso/arm/leg fabric;
  original charcoal outer cloth across chest; gold ornaments/shoulder dragons
  hidden, plain shoulder plates retained; structural footwear charcoal. Two Death
  Squad knives corrected to this model's finger/palm geometry. User explicitly
  chose sword/shield animation while retaining two knives. Self-contained editable
  assets/working/da-anh/da-anh-legendary-hero.blend and checkpoint.json. Native 96-bone
  humanoid01e, nine-part RMV with hand-weighted knives; four LODs 46296/23145/11570/5781.
  Battle hu1e_sword_and_shield; campaign cam_hero_hu1e_dlc24_gatemaster_sword_and_shield.
  Old bow/ammo/skirmish disabled for Da Anh melee configuration, combat stats,
  skills, spawn/recruitment unchanged. ALL Moonshadow appearances preserved. New
  cards/portraits/uniform/VMD. Reimported exported RMV checked in 18 battle +6
  campaign poses; zero blocking diagnostics. SHA v8:
  37f3aa7a52438aca2ff56e439feb073d76135890dd5f3ad168036222695a26e6.
  docs/DA-ANH-V8-APPEARANCE.md and build/da-anh-v8-appearance reports authoritative.
  No native/Workshop/save modifications, no game runtime test, no Git upload.

- Da Anh appearance authoring history (all separate files in
  build/celestial-concubines-dual-knives): corrected grips
  celestial-concubine-01-dual-knives-grip-fixed.blend; black-leggings; black-bodysuit;
  no-gold-ornaments (ornaments retained hidden, shoes recoloured); closed-chest-outfit
  intermediate then approved closed-chest-textured.blend. Source torso Iron_Body,
  outfit IronWarriors_01, two shoulder base islands keys2408/2600 retained. Source
  backup geometry and all rejected/hidden variants preserved. Relevant tools
  Fit-Concubine-01-Dual-Knives.py, Fix-Concubine-01-Knife-Grips.py,
  Add-Concubine-Black-Leggings.py, Extend-Concubine-Black-Bodysuit.py,
  Hide-Concubine-Gold-Ornaments.py, Close-Concubine-Chest-Outfit.py,
  Match-Concubine-Chest-Cloth.py. Native sword/shield comparison file:
  build/celestial-concubines-animation/celestial-concubines-animation-review.blend.

- DEPLOYED Moonshadow Assassin appearance v7 (2026-11-21), included unchanged in
  later v8/v10. mc_moonshadow_heroes_v7_appearance.pack SHA
  69da89bd4e3b462d3bf21b46b1d98bbe69269df59afe08a5e3c4d620d1e4643a.
  Four approved faces8/11/3/12, four LODs each, self-contained baked maps, native
  prop-bound knife/handbow, uniforms/VMDs/cards/portraits. Generic art original ID
  maps face8; other rows offer 11/3/12. Gameplay unchanged. Genuine83-bone native
  humanoid01d bind, inverse skinning preserves approved evaluated source surface;
  direct-rest conversion attempts rejected. Native hu1d_elf_sword_and_handbow and
  cam_hero_hu1d_elf_sword_and_handbow links avoid source-only T-pose lookup bug.
  96 sampled poses on reimported exported geometry passed; zero blocking pack
  diagnostics. Actual engine untested; finger/cloth clipping may remain.
  docs/MOONSHADOW-ASSASSIN-V7-INTEGRATION.md and build/moonshadow-v7-appearance reports.

- APPROVED editable Moonshadow final checkpoint (2026-11-21): user requested save
  final files and close Blender; all ten windows saved/closed then. Authoritative
  build/moonshadow-assassin-final/moonshadow-assassin-final.blend plus face08/11/03/12
  .blends; final-checkpoint.json hashes. Original editable rig is 96-bone 01e,
  unlike actual exported 83-bone 01d runtime above. Same model11 outfit, black hood,
  charcoal formerly-gold ornaments, original short lower robe. Rear cape, centre
  strip, red shoulder plates and patterned shoulder ribbons hidden; legs retained.
  Corrected Death Squad knife actual handle midpoint(.3226,0,0) aligned to palm;
  left Khainite handbow. Four faces preserve body; face03/12 upper bun/hairpin islands
  and face12 wide scarf omitted to fit hood. Hidden originals preserved.
  docs/MOONSHADOW-ASSASSIN-FOUR-FACES.md, build/moonshadow-assassin-four-faces reports.
  Earlier source assets/working/moonshadow-assassin/alchemist-11-working.blend remains
  pre-later-edits tracked portable backup, not the current final checkpoint.

- Sariwa campaign model v6 hotfix (2026-11-21): original v4 assets/config hashes
  valid, no active collision found; root cause of dwarf-like campaign model UNPROVEN.
  edh_east_sea_charter_sariwa_model_v6.pack adds native add_character_model_override
  for edh_sariwa only, art edh_sariwa_art; old-save first tick plus lifecycle events.
  No gameplay/respawn/save changes, v5 payloads preserved; v4 assets remain active.
  Status build/sariwa-campaign-appearance/deployment.json and
  docs/SARIWA-CAMPAIGN-APPEARANCE.md authoritative. Runtime unconfirmed.

- Donor previews inspected/opened (2026-11-21), no donor pack edits: Dragon Witch
  3820285833 (body/head/hair/eye/armour five parts, native01e, four identical-density
  LODs, halberd; preview-only longv_weapon texture typo mapped to hongye_weapon).
  Hakutaku continued3270368516 three models; DEER24 Miao2824431771 two RMVs assemble
  one appearance. DEER Miao Witch Elf two-knife trial uses native01b->01e retarget,
  saved build/deer-miao-witch-preview, not deployed. Night Assassin3810018142 pack
  contains no model, uses vanilla def_assassin + 01d sword/handbow; opened four
  native outfit combinations. Steam download had been paused; resumed authorized
  Workshop queue, confirmed completion. Original Xiao3107188023 @sarv_lord_judge.pack
  correctly opened build/xiao-original-preview/xiao-original-preview.blend. Earlier
  build/xiao-preview/sarvente-xiao-preview.blend is actually ENHI3317294488,
  misidentification acknowledged to user; correct continued Xiao is3271568934.

- Handoff note recovery: an encoding error while adding the latest handbow note
  truncated AGENTS.md. Restored the complete committed baseline below and rebuilt
  these recent handoff notes from verified reports/docs and session context, using
  explicit UTF-8 and atomic replacement. No model/script/pack was affected.


- Explicit editable-model Git backup (2026-11-21): user clarified that the
  current model MUST be uploaded, not just code. This authorizes tracking the
  reference-derived editable checkpoint and its packed textures at
  assets/working/moonshadow-assassin/alchemist-11-working.blend, as a scoped
  exception to prior no-third-party-assets-in-Git guidance. Source is latest
  user-saved weapon v3, original SHA 677949771e154bc6b348bbb92e6849e056d0011a48bfb685ecc34b9c131a8bd6.
  Earlier claim that v3 was already fully packed was incorrect: portability
  audit found external image references. New tracked copy explicitly packs all
  used textures, no linked libraries, compressed .blend ~95 MB; local original
  remains unchanged. User pose/visibility/material edits preserved. Portable
  version and SHA are in adjacent portability.json. Clone users continue from
  this tracked file; do not regenerate over it. Still no target animation or
  game deployment approval implied by this backup request.

- Assassin appearance checkpoint (2026-11-21): user asked to SAVE the current
  model for later work, not integrate or animate yet. Live Blender Save completed
  on alchemist-11-khainite-dagger-and-handbow-v3.blend, including latest user
  changes. Authoritative resume path/hash/immutable backup are recorded in
  build/alchemist-11-khainite-weapons/resume-latest.json. Use THIS saved v3 or its
  checkpoint, never regenerate from the build script over the user's edits.
  More Alchemists variant 11, black cloth shader, red/gold details and grey hood,
  Khainite dagger right/handbow left. Native humanoid01e target rig/body retained;
  only native humanoid01d reference stand used to resolve prop grip transforms.
  Target animation/game export remain pending. Keep all user-hidden parts and
  per-view-layer visibility: open full scene, do NOT append all objects (which
  loses hide flags). V1/V2 weapon files are superseded bad attachment/visibility
  previews. See docs/MOONSHADOW-APPEARANCE-CHECKPOINT.md. Do not deploy this scene.

- Moonshadow recruitment revision (2026-11-21): user rejected the new Hideout
  for balance and explicitly requested recruitment at Celestial Tower. V6
  mc_moonshadow_heroes_v6_celestial_tower.pack replaces v5. All seven Hideout
  definition tables and its loc rows removed. Add recruitment and +1 capacity
  to existing magic_tower_1/2/3 (Celestial Tower/Observatory/Beacon), with native
  Region.Owner.RecordKey context restricting both effects to Moon faction.
  +1 at every upgrade, no cumulative +2/+3. No native construction/name/cost or
  Astromancer changes. Character/skill/graphic/spawn payloads byte-identical to
  v5. Authorizes scoped private deployment replacing v5 with launcher backup;
  old pack retained/disabled, unrelated entries and saves untouched. Reports:
  build/moonshadow-celestial-tower/build-report.json and deployment.json.
  No game launch; engine recruitment/context/cap behavior remains unverified.

- Moonshadow Heroes (2026-11-21): user approved BOTH a recruitable assassin line
  and Da Anh as a starting Legendary Hero, using a native temporary model until
  the user selects appearances. Scoped faction-only subtype/unit/art/skill DB,
  tier-III Moonshadow Hideout, new-game-only independent spawn, ASCII English
  localization and private additive deployment are authorized. Intact native
  Khainite Assassin model/rig/animations; no head graft, imported donor pack or
  custom runtime animation key. See docs/MOONSHADOW-HEROES.md and authoritative
  build/moonshadow-heroes/build-report.json + deployment.json. Existing packs,
  launcher entries, saves and Workshop/native files must remain unchanged.
  Static and mocked Lua checks do not establish engine runtime behavior. Game
  testing remains deferred; do not launch the game for this task.
  DEPLOYED/ENABLED additive mc_moonshadow_heroes_v5.pack; all four previously
  active local packs and launcher records unchanged. Static DB/loc/skill graph,
  native compiled battle/campaign animation lookups and 17 mocked spawn cases
  pass. RPFM has 14 schema metadata warnings, zero blocking diagnostics. No
  game launch or engine runtime claims. Da Anh requires a NEW campaign; regular
  assassins recruit via the faction-only Hideout at settlement tier III (+1 cap).

- Playable East Sea Charter (2026-11-18): user asked to select/play the faction.
  v5 `edh_east_sea_charter_playable_v5.pack` exposes original MIXER character
  ID 186992224 via supported frontend enable/major/name/unit-preview APIs.
  Three additive payloads; all v4 campaign/startpos/refuge/model/skill payloads
  byte-identical. Heinrich portrait/subtype; native Karl Franz selection scene
  temporarily reused. New IEE campaign / The Empire; existing saves not converted.
  Actual MIXER library Lua contract and DB roundtrip/diagnostics checks; no game
  testing, human campaign startup not runtime-verified. Deployment authoritative
  in build/east-sea-playable/deployment.json; docs/EAST-SEA-PLAYABLE.md. v5 replaces
  v4, retaining the latter disabled. Character-assets pack remains enabled.

- Refuge/homecoming extension (2026-11-18): user requested Heinrich and Sariwa
  DEPLOYED: v4 enabled locally, v3 retained/disabled. Latest IEE fingerprint
  differs from v3; targeted review preserves original mod startpos, faction-key
  resolution avoids CQI renumbering. See build/east-sea-refuge/dependency-review.json;
  full updated-IEE/runtime compatibility remains unverified. No game/save changes.
  User requested they
  automatically join Agents of the Moon when East Sea Charter dies, then return
  when Home revives. New additive v4 `edh_east_sea_charter_refuge_v4.pack`; v3 is
  the byte-preserved base. Source `edh_east_sea_charter_refuge.lua` +
  `src/campaign/east-sea-refuge.json`; two automatic incidents and Cathay subtype/
  military permissions. Native reassign_character on original CQI/FM identities,
  no character clones, faction revival, XP/skill/inventory rebuilds. Pending
  wounded/partial transfers reconciled on load/round/turn. Return detaches an
  active Heinrich using a Cathay Magistrate replacement so Moon keeps its army.
  No transfers from third-party factions; no event until both ownerships confirm.
  15 mocked Lua scenarios/39 assertions pass; six additive payloads, DB/loc
  roundtrip, all v3 payloads identical, no unexpected diagnostics. In-game native
  reassignment/timing/inventory/recruitment remain UNVERIFIED; user still has
  game testing deferred, DO NOT launch. Deployment status/hashes are recorded in
  `build/east-sea-refuge/deployment.json`. Docs `docs/EAST-SEA-REFUGE.md`.

- Heinrich/Sariwa campaign integration (2026-11-11): user clarified Heinrich is
  Legendary Lord, faction leader/army commander. Sariwa temporarily spawns as an
  independent Hero beside his initial army. `edh_east_sea_charter_characters_v3.pack`
  enabled, territorial v2 disabled; existing graphics/tree v4 remains enabled.
  Static leader replacement preserves IDs 515/2454, government post and force;
  named immortal flags, private art/unit/tree/name changes only. Sariwa native
  create_agent wizard, saved duplicate guard, new-game-only. DB/loc roundtrip,
  exact record reversal, unchanged territorial payloads, 22 Lua cases pass.
  User explicitly said "chưa cần test" after launch: QA process stopped before
  any campaign was selected/created. NO runtime claims for this integration.
  Do not resume in-game testing without further user instruction. QA restoration
  status in `build/east-sea-characters/qa-session.json`; all original saves must
  remain hash-identical, intro option restored. Docs `docs/EAST-SEA-CHARACTERS.md`.

- East Sea Charter (2026-11-10): user requested Dai Loa + Preenn be transferred
  from Agents of the Moon to a new Empire faction, and approved the name East Sea
  Charter. Private add-on `edh_east_sea_charter_faction_v2.pack` deployed/enabled
  ahead of r8. Uses landless MIXER slot `mixer_emp_vaults_gigasdongo`, retains its
  technical key/index; incompatible with another mod activating that slot.
  New IEE campaigns only, native pre-first-tick transfer; Dai Loa capital, Moon
  capital Long Vi. Existing General repositioned/renamed Expedition Commander,
  six native Empire units added. AI faction for now, not frontend-playable;
  Heinrich/Sariwa campaign spawning remains separate. Native campaign reached:
  diplomacy shows East Sea Charter / The Empire / 2 settlements, Preenn tooltip
  confirms ownership; Huyen Ve remains at Long Vi. Read-only native save audit
  confirms exactly the requested ownership and both capitals, eight-unit field
  army and two garrisons. Game exited; all 88 original save hashes verified and
  QA save retained outside user save folder. No engine reload/end-turn test.
  Reports in `build/east-sea-faction/`. Docs `docs/EAST-SEA-CHARTER-FACTION.md`.
  Native campaign/save tested v1. Steam then updated MIXER at Nov10 01:11 local
  (manifest 5077045964861114283), resolving its 301 orphan survival army-unit rows
  with 35 restored parent records. V2 removes the obsolete v1 zero-row workaround;
  all other gameplay/startpos/script/loc payloads are byte-identical to tested v1.
  Faction DB in new MIXER is byte-identical. V1 retained/disabled. Initial
  campaign native intro/narrative warnings persist (already known), not the new
  transfer script. 88 save files backed up/hashed before QA. Never rerun Prepare
  during an active QA session; restore only after exiting the game.

- Latest v25 r7 deployed/enabled; r6 disabled and retained installed rollback. New native pre-first-tick/new-game-only script places existing Huyen Ve commander/army on valid land beside owned Long Vi (player/AI). No direct ESF/save edits; no changes on loading saves. One Lua added, all r6 payloads byte-identical. Ten placement boundary checks plus existing Lua suite pass; actual new-game spawn/camera remains runtime QA. docs/HUYEN-VE-LONG-VI-START.md, src/campaign/huyen-ve-start.json.

- Fantasy longsword preview approved; user then explicitly requested game integration. V25 r6 privately deployed and enabled, r5 disabled and retained as installed rollback (older v24 pack no longer installed). Static sword has four LODs 12000/6000/3000/1200 triangles, 2K DDS PBR/mips, same preview placement/weapon_2. Exact exported RMV2/DDS reimport/render and12 native pose samples pass. Six graphics payloads added/replaced, every unrelated payload byte-identical to r5, diagnostics unchanged. No game runtime sword QA claimed. src/campaign/huyen-ve-sword.json records selection; full builder preserves it. Backup/hash report in quest-chain deployment.json.

- Historical Blender-first step (superseded by approved r6 integration above): Separate scene
  build/huyen-ve-fantasy-longsword/huyen-ve-fantasy-sword-preview.blend opened;
  approved body/rig unchanged, old sword hidden/preserved, full 467k-triangle FBX
  retained with 4K PBR maps. Nine stand/run/attack attachment samples pass. No new
  game pack/deploy; v25 r5 remains active. Await visual feedback before exporting.
  See docs/HUYEN-VE-FANTASY-LONGSWORD-PREVIEW.md.

- V25 r5 imports user-supplied Da Lien PNG: five portrait/card PNGs resized to native dimensions. All other payloads byte-identical to r4. Privately deployed after user closed game; r5 on/r4 off, backup/hashes verified. Source/manifest: assets/authored/da-lien/portraits; docs/DA-LIEN-USER-PORTRAIT.md. No runtime portrait QA claimed.

- V25 r4 changes Crimson Moonstone icon to native Gem of Blood artwork at user request. Only ancillary type icon data changed; other DB rows equal, scripts/assets byte-identical. No new runtime QA needed/claimed for this visual reference change.

- User requested integration of the entire six-chapter quest chain and continued
  work/testing. All six are implemented and privately deployed in v25 r7,
  mc_huyen_ve_v25_quest_chain_test_r7.pack. R6 is installed/inactive fallback;
  prototypes and r1/r2 inactive. Other mods unchanged. No public distribution.
- Gates 6/8/10/14/18/22: Long Vi + two wins -> pendant; only QB rescues Da Lien
  rank 5 + gem; Avauka or 2000 ransom -> armour; independent Hero archive near
  Leilou then movement to owned Long Vi -> seal; own army kills -> lantern;
  Huyen Ve at owned Long Vi pays 3000 once, two later faction turns -> sword.
  Ownership loss pauses chapter 6; return resumes. No full-set/level25 Hero gate.
- Version2 scalar save state; migration preserves C1; no duplicate/downgraded
  Hero/item, wounded Hero markers prevent respawn. Visual test auto grants/spawn
  suppressed only in progression by saved flag. All previous appearances,
  animations, caster tree (26 nodes/51 points), Moonstone and CB presets retained.
- 13 C1 state regressions, 58 full adapter checks, 10 Hero reward scenarios,
  mocked battle and native generated_battle library boundary contract pass.
  DB roundtrip, hashes, no new blocking diagnostics/metadata warnings.
  Custom kill set covers all13 native land classes incl inf_spr/spcl.
- Live r2 smoke found campaign alias bug: IEE map cr_combi_expanded scripts as
  main_warhammer. R3 accepts both plus requires Long Vi region, excludes ROC.
  R3 native campaign initialisation smoke passed; no old visual spawn observed. Do not claim full campaign playthrough.
- Before campaign QA, all69 user saves copied/hashed. Current restoration status:
  build/huyen-ve-v25-quest-chain/campaign-smoke-session.json. Do not rerun Prepare
  while QA active; exit game then use Restore-Quest-Campaign-Smoke.py. All69 original save hashes and intro preference restored after exiting game. User already approved launcher warning Play and
  game warning Exit; no repeated question needed for the same test flow.
- Rescue prototype v4 (Amber Bow) won in real engine, Da Lien alive/objectives
  green; too easy. New v25 enemy targets escort (unverified balance). No waves or
  timer victory. Fail/death, teleport/return/rewards, kill accounting manual/auto,
  save/load and six-chapter full playthrough remain runtime QA, not unimplemented.
  Frontend v4 Continue returned to Trials of Fate; routing remains QA issue.
- Current sources src/campaign/huyen-ve-quests.json, huyen-ve-rescue-battle.json,
  da-lien.json and mc_huyen_ve_quest_* Lua; shim quest_campaign.lua inert.
  Current status docs/HUYEN-VE-V25-QUEST-INTEGRATION.md, PROJECT_GOALS.txt.
- Game currently9.0.5 (old battle QA9.0.4). Native minor-faction intro/narrative
  warnings observed on new IEE campaign; do not conflate with own quest errors.
- Da Lien is living human wizard using private Beautiful Neferata derivative,
  removed raised collar, warm skin, crescent staff; Moon Arts Yin/Heavens + Life
  healing/armour, no Undead mechanics. Source Workshop pack read-only.

## User-authorized exceptions (2026-10-31)

- Da Lien signature item v24 (2026-11-03): user explicitly requested integration
  of the proposed Crimson Moonstone. Authorizes scoped item/effect/ability DB,
  native-art references, CB equipment and one-time grant/equip for existing/new
  Da Lien, with private test deployment over v23 and launcher backup. 14 additive
  payloads, roundtrip/item gate checks pass; 6 schema enum metadata warnings,
  zero new blocking diagnostics. Grant/reequip/healing runtime remains pending.

- Da Lien skills v23 (2026-11-03): user approved revised Yin/Heavens direction
  with Earth Blood/Flesh to Stone, explicitly requested integration for testing
  and goal update. Authorizes scoped custom tree/effects, CB preset and legacy
  skill reset via documented native API; private deployment over v22 with backup.
  Static DB/overcast/gate/roundtrip checks pass; model and other characters remain
  byte-identical. No direct save edits, public publishing or runtime claims.

- Da Lien appearance integration v22 (2026-11-03): user approved the moon-staff
  preview and explicitly requested mod integration/game testing. Exported collar
  removal and static moon prop, converted approved warm material tint to native
  DDS and deployed v22 over v21 with launcher backup/hash checks. No gameplay
  payload changes; native rig/animation lookups, Custom Battle and Long Vi spawn
  remain. Six exported-mesh/native-clip regressions pass; game runtime pending.
  Earlier scene-only notes below are historical. No public asset redistribution.

- Da Lien moon-staff edit (2026-11-03): user accepted the subtle warm skin and
  requested replacing only the goblet staff head with a moon symbol. Latest
  scene: build/da-lien-moon-staff/da-lien-moon-staff.blend. Silver upward crescent
  with gold edges and wine-enamel/gold connector; original shaft/tassel preserved,
  all new pieces follow be_prop_5. Keeps collar removal and warm-skin material.
  Scene only, not exported/deployed; see docs/DA-LIEN-MOON-STAFF.md.

- Da Lien skin tone (2026-11-03): user requested slightly healthier warm/rosy
  human skin. Latest scene is build/da-lien-skin-warm/da-lien-skin-warm.blend,
  based on the collar-removed scene. Only a copied body material has a reversible
  tint node; source texture pixels and other materials/geometry remain unchanged.
  Must bake/convert this tint before game integration; v21 remains unchanged.
  See docs/DA-LIEN-SKIN-WARM.md.

- Da Lien collar edit (2026-11-03): user requested removal of only the raised
  rear collar assembly within Neferata_Outfit_Sleeves_Collar. Preserve sleeves,
  front choker, other meshes, rig/weights/UVs and source assets. Live unsaved
  Blender state was saved as a separate before-edit snapshot. Edited scene:
  build/da-lien-collar-edit/da-lien-collar-removed.blend; see docs/DA-LIEN-COLLAR-EDIT.md.
  This scene edit has not been exported/deployed over the v21 game appearance.

- Da Lien Custom Battle extension (2026-11-03): user requested Custom Battle
  animation testing. v21 adds scoped Cathay MP Hero permission, character,
  names and temporary native Alchemist magic preset, with private deployment
  over v20 and launcher backup. No new map or final spell-tree implementation.

- Da Lien visual-test integration (2026-11-03): user explicitly requested
  integration of the selected Beautiful Neferata appearance into the mod and
  a spawn at Long Vi to inspect it in game. Authorizes private scoped Hero DB,
  re-keyed reference-derived graphics/portraits, a one-time campaign spawn
  script and integrated v20 deployment over v19 with launcher backup/hash checks.
  Keep Beautiful Neferata source pack, native packs, other mods and saves intact.
  No final custom skill tree, quest acquisition or public redistribution is
  implied. Use the living Cathay Hero framework, not Neferata's Undead/Lord tree.

- Moonlit Command (2026-11-03): user requested the skill after Earth Blood and
  before Flame Storm, plus a native provenance check of Army of Renown +6.
  v19 adds one purchased Moonlit Command level in the existing magic row,
  clones native Spite of da Bad Moon's buff, and keeps Flame Storm's existing
  prerequisite links. Army of Renown is the unmodified native legendary-lord
  skill (+2/+4/+6 RoR army capacity), present on Yuan Bo, Miao Ying, Zhao Ming,
  Karl Franz and other native skillsets; do not reduce it as an invented bonus.
  v19 deployed over active v18 with launcher backup; saves unchanged. Native
  icon alias remains private build only. See docs/HUYEN-VE-MOONLIT-COMMAND.md.

- Item re-equip hotfix (2026-11-03): user reports campaign items cannot be
  equipped again after removal. v18 changes only unique_to_world and
  unique_to_faction on the five custom ancillaries from true to false, matching
  the native Yuan Bo donor. These non-native flags are the working hypothesis,
  not an engine-confirmed root cause. Subtype whitelist, transferrable=false,
  item stats and one-time grant markers remain unchanged. v18 was deployed over
  the active v17 launcher entry with backup. See build/huyen-ve-v18-item-reequip/
  pack-validation.json and deployment-report.json. Re-equip requires user runtime
  verification on an existing save; no new grant or save edit was performed.

- Campaign UI/test extension (2026-11-03): user requested repair of blank campaign
  names, updated character cards, ASCII-only mod UI text, English magic-item
  names, and the complete item set in campaign for testing. v17 implements a
  scoped ASCII direct-name repair, native portrait-settings for mc_moon_warden_art,
  model-rendered portraits, and one-time force-equip of the five existing items.
  The private test update was deployed as mc_huyen_ve_v17_campaign_test.pack;
  its launcher entry replaces active v16. Launcher backup/deployment report:
  build/huyen-ve-v17-campaign/deployment-report.json. Other mods, saves and
  Workshop files are preserved. No gameplay run or public publishing performed.
  Use docs/HUYEN-VE-CAMPAIGN-V17.md for build and runtime test details.

- Runtime animation correction (2026-11-03): user reports v15 is T-posed in game
  and requests diagnosis/prevention for v16. v15/intermediate v16 wrongly use
  mc_huyen_ve_human as man_animation without a runtime BIN/ANIMPACK. Use native
  hu1e_dlc24_yuan_bo_dragon_jade; fixed candidate is
  build/huyen-ve-v16-approved/mc_huyen_ve_v16_native_anim_fix.pack.
  See runtime-animation-fix.json and docs/HUYEN-VE-APPROVED-MODEL.md.
  Do not deploy the intermediate mc_huyen_ve_v16_approved_model.pack or rely on
  Blender direct clip playback / finite coordinates as an engine lookup test.
  Fixed candidate remains undeployed and not game-runtime verified.

- Approved model integration (2026-11-03): user selected the intact model from
  Workshop 3468491534 with the clean-shaven texture and recorded visibility,
  then requested integration and reuse of the mod's original LODs if possible.
  Private local v16 graphics derivatives and integration over v15 are authorized.
  Use docs/HUYEN-VE-APPROVED-MODEL.md and the pinned approved-model.json snapshot.
  Native LOD vertex channels remain unchanged except excluding disabled parts;
  restore lotus sword native alignment by removing the concept03-only offset.
  Do not import the donor mod's buffs, DB rows or flags. Reference/build only
  for third-party assets; no public redistribution. v16 is not deployed.

- Deployment scope extension (2026-11-02): user explicitly requested putting
  v15 into the game for testing. This authorizes copying the validated private
  pack into the configured WH3 data directory and replacing the active v14
  test entry in local launcher/mod configuration, with backups and hash checks.
  Preserve native game packs, Workshop/dependency packs and saves. No publishing.
  Earlier no-deployment rules below are superseded only for this scoped test
  deployment. Opening the launcher for the user's test is within this scope.

- Animation integration extension (2026-11-02): user requested the complete
  animation integration after approving manual sword placement on
  before-hand-fix. Preserve that body's hands, mesh, skin and native bone bind.
  Local integration may apply the recorded sword offset to all prop LODs,
  export authored graphics, add the scoped native-derived animation table and
  DB links for battle/campaign uniforms, and build a private integrated pack
  based on v14. Native clips/fragments and metadata are referenced in-game,
  not bundled as copied game assets. No deployment, gameplay launch or public
  redistribution is included. Do not use the rejected rebuilt-hand scene.

- Model scope extension (2026-11-02): user explicitly authorized optimizing the
  supplied concept03 Tripo mesh, fitting Yuan Bo's humanoid01e skeleton,
  rigging/weighting, converting materials and attaching the authored lotus
  sword to weapon_2. Local Blender/RMV2/LOD/VMD and graphics-only test pack
  outputs are authorized. Preserve source FBX and sword assets; native donor
  geometry/animations remain in ignored reference/build only. No game/Workshop
  deployment, gameplay launch or publishing is included.

- Tooling scope extension (2026-11-01): user authorized downloading and preparing
  tools for the new lord's 3D model. Portable Blender, Asset Editor, Paint.NET,
  the Total War RMV2 add-on and DirectXTex are prepared under ignored
  `tooling/model-workbench`; paths and validation are documented in
  `docs/MODEL-TOOLS.md`. This does not authorize game/Workshop deployment.

- Campaign scope expanded specifically to regroup Primal Labyrinth (Long Vi capital,
  Leilou) and Paradise Spires (Dai Loa capital, Avauka, Preenn).
- User explicitly approved installing EditSF 1.3.0 under local tooling and packaging
  derived IEE startpos plus the two province-related DB tables in a private local
  test pack. This is an exception to the third-party bundling prohibition below
  only for this ignored local test artifact; no third-party content enters Git/src.
- Deployment to game/Workshop, gameplay launch and public redistribution are not
  included in those approvals. Preserve original dependency packs and live saves.
- User additionally requested 8 total building slots at Long Vi, preserving its
  existing buildings including the port, and approved a separate current WH3
  RPFM schema in local tooling. The private test pack may include the scoped
  building definitions and localization required for that change.
- User selected Cathay major-settlement tiers I-V for Long Vi, including major
  settlement stats/garrison and normal tier-dependent slot unlocking, capped at
  eight total slots. Keep the existing port and resources.

## General constraints

- User preference (2026-11-02): use existing game artwork for equipment/ability
  icons for now; do not generate new art. Native paths are referenced directly;
  the three phase-ID icon aliases may reuse native PNGs byte-for-byte only in
  the ignored private build. No native artwork enters src or authored assets.

- Scope extension (2026-11-02): user requested the five proposed Huyen Ve items
  implemented in the private local mod and equipped/selectable in Custom Battle
  for testing where supported. This authorizes authored icons, scoped ancillary,
  effect/ability/set definitions and native Custom Battle item links. Campaign
  quest acquisition is still pending; no automatic campaign grant, game/Workshop
  deployment, gameplay launch or publishing is included.

- Scope extension (2026-11-01): user authorized implementation of the Legendary
  Lord described in PROJECT_GOALS.txt, replacing Ju Di. Male, temporary name,
  existing human sword model, healing/AOE/Yang Dragon's Breath, no dragon form
  or Blood-line branch. Private local prototype derivatives are part of this
  implementation; preserve v3 campaign changes and do not deploy or publish.

- Phase 1 only until the user explicitly expands scope. Do not change gameplay/campaign.
- Never write to game installation or Workshop paths. Reference packs are read-only inputs.
- Do not install/update software or schemas without user permission.
- All extraction goes to ignored `reference/local/`. Never bundle or commit third-party assets.
- Only authored source may enter `src/`. Keep source, reference, build, and dist separate.
- Use verified paths in ignored `config/local.json`; do not guess tool commands or Lua APIs.
- Any future runtime claim must distinguish static startpos, frontend placeholders, MCT options, and a live save.
- Re-check dependency hashes after Steam updates. Validate schema before importing changed DB tables.
- No publishing or gameplay launch is part of Phase 1.
