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

- AULORIAN AUTOMATIC TEST WATCHER (2026-12-01): user requested tool that records test crashes/errors without AI. Start-Aulorian-Test.cmd launches external Windows PowerShell5.1 GUI/tray watcher, does NOT modify pack/game/save/launcher/Registry or launch/kill game. Main tools/Watch-Aulorian-Test.ps1 + AulorianWatcher.Core.psm1; docs/AULORIAN-TEST-WATCHER.md; tests/aulorian-watcher.tests.ps1. Auto append AUTO-ID records to AULORIAN_BUG_STATUS.txt, evidence under gitignored reports/auto-bugs. Lua/Windows crash/hang/newMDMP/process-exit monitoring; exit alone UNKNOWN, no automatic root-cause/fix/PASS claims; metadata SHA labelled reference only. Single-instance per project, bounded snapshots/Lua spam, persistent queue/retry on locked TXT. 25 synthetic PS5.1 checks + idle headless/duplicate-instance/GUI-timer-tray smoke PASS. No real game crash test; CAM-001 remains OPEN. Must launch before testing; X hides tray, explicit stop ends watcher; no Windows autorun. Machine-local GameRoot config gitignored. Keep TXT updated for handoff.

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
