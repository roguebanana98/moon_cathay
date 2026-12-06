-- Engine adapter. All model getters run after the first campaign tick.
mc_moon_council_campaign={}
local A=mc_moon_council_campaign
local D=mc_moon_council_data
local M=mc_moon_council_model
local PREFIX='mc_moon_council_'
local S=nil
local ready=false
local busy=false
local logged={}
local function report(msg)
    local key=tostring(msg)
    if not logged[key] then logged[key]=true;out('[Moon Council] '..key) end
    A.last_error=key
end
local function live() return ready and cm.game_is_running==true end
local function exists(x) return x and not x:is_null_interface() end
local function faction()
    if not live() then return nil end
    local f=cm:get_faction(D.faction)
    if exists(f) and not f:is_dead() and f:culture()==D.culture then return f end
end
local function persist() if S then cm:set_saved_value(D.save_key,S) end end
local function regular(force)
    if not exists(force) or not force:is_army() or force:is_armed_citizenry() or force:has_limited_lifespan() then return 0 end
    local units=force:unit_list();local n=0
    for i=0,units:num_items()-1 do if D.regular[units:item_at(i):unit_key()] then n=n+1 end end
    return n
end
local function land_general(force)
    if not force:has_general() or not force:is_army() or force:is_armed_citizenry() then return nil end
    if force:force_type()=='CARAVAN' or force:force_type()=='caravan' then return nil end
    local c=force:general_character()
    if exists(c) and not c:is_wounded() and not c:is_at_sea() and c:has_region() then return c end
end
local function arrived(f)
    local q=cm:get_saved_value(D.quest_key)
    -- Verified source: chapter 2 completed only after the unique rescue reward service confirms Da Lien.
    local verified=type(q)=='table' and ((q.completed and q.completed[2]==true) or q.chapter and q.chapter>2)
    if not verified and not (S and S.arrived_once) then return false end
    local chars=f:character_list()
    for i=0,chars:num_items()-1 do
        local c=chars:item_at(i)
        if c:character_subtype(D.da_lien_subtype) then return true end
    end
    -- Absence alone does not prove permanent death: retain verified returned chair while convalescing.
    local dead=cm:get_saved_value(PREFIX..'da_lien_permanently_departed')
    return verified and not dead or (S and S.arrived_once and not dead) or false
end
local function snapshot()
    local f=faction();if not f then return {valid=false,membership_valid=false} end
    local w={valid=true,membership_valid=true,turn=cm:turn_number(),arrived=arrived(f),provinces={},cores={},forces={},faction_cqi=f:command_queue_index(),human=f:is_human(),in_war=false}
    local enemies=f:factions_at_war_with();w.in_war=enemies:num_items()>0
    local owned=f:region_list()
    for i=0,owned:num_items()-1 do
        local r=owned:item_at(i);local key=r:province_name();local cr=D.regions[r:name()]
        if cr then w.cores[cr.core]=(w.cores[cr.core] or 0)+1 end
        local p=w.provinces[key]
        if not p then
            p={key=key,owned=true,data_valid=true,regions={},cores={},buildings={},damaged={},constructing={},farm=false,faith=false,port=false,military=false,military2=false,farm_buildable=false,control=r:public_order(),enemy_near=false,defending=false,port_besieged=false,recent_threat=S and (S.recent_threat[key] or -99)>cm:turn_number()-D.params.RECENT_WINDOW or false}
            local cap=r:province():capital_region()
            if exists(cap) then
                local slots=cap:slot_list()
                for j=0,slots:num_items()-1 do local sl=slots:item_at(j)
                    if sl:has_building() then local b=sl:building();local def=D.buildings[b:name()]
                        if def and def.primary then p.capital_tier=def.tier end
                    end
                end
            end
            p.corruption=cm:get_total_corruption_value_in_region(r)
            p.self_changes=S and S.self_changes or {}
            w.provinces[key]=p
        end
        p.regions[#p.regions+1]=r:name();if cr then p.cores[cr.core]=true end
        local settlement=r:settlement();local slots=r:slot_list();local region_tier=settlement:primary_slot():building():building_level()+1
        local vacant=false;local upgradable=false
        for j=0,slots:num_items()-1 do
            local sl=slots:item_at(j);local slot=r:name()..':'..sl:name()
            if sl:is_working() then p.constructing[slot]=true end
            if sl:has_building() then
                local b=sl:building();local keyb=b:name();local def=D.buildings[keyb]
                if not def then error('Missing building binding: '..keyb) end
                p.buildings[slot]={key=keyb,health=b:percent_health(),tier=def.tier,kind=def.kind,region=r:name()}
                if b:percent_health()<100 then p.damaged[#p.damaged+1]={slot=slot,key=keyb} end
                if b:percent_health()>0 then
                    if def.kind=='farm' then p.farm=true;if def.tier==1 and not sl:is_working() and region_tier>=2 then upgradable=true end end
                    if def.kind=='faith' then p.faith=true end
                    if def.kind=='port' and not keyb:find('ruin',1,true) then p.port=true;if r:garrison_residence():is_under_siege() then p.port_besieged=true end end
                    if def.kind=='military' then p.military=true;if def.tier>=2 then p.military2=true end end
                end
            elseif sl:active() and not sl:is_working() and sl:resource_key()=='' then vacant=true end
        end
        -- Growth chains have no tech prerequisite in the pinned dependency; candidate is a real active slot or tier-I upgrade.
        if region_tier>=2 and (vacant or upgradable) and not r:garrison_residence():is_under_siege() then p.farm_buildable=true end
    end
    local forces=f:military_force_list()
    for i=0,forces:num_items()-1 do
        local force=forces:item_at(i);local c=land_general(force)
        if c then
            local key=c:region():province_name();local p=w.provinces[key]
            w.forces[#w.forces+1]={cqi=force:command_queue_index(),province=key}
            if p and regular(force)>=4 then p.defending=true end
        end
    end
    for i=0,enemies:num_items()-1 do
        local e=enemies:item_at(i);local forces=e:military_force_list()
        for j=0,forces:num_items()-1 do
            local force=forces:item_at(j);local c=land_general(force)
            if c then
                for _,p in pairs(w.provinces) do
                    if force:active_stance()=='MILITARY_FORCE_ACTIVE_STANCE_TYPE_LAND_RAID' and c:region():province_name()==p.key then p.recent_threat=true;if S then S.recent_threat[p.key]=w.turn end end
                    for _,key in ipairs(p.regions) do
                        local st=cm:get_region(key):settlement()
                        local dx=c:logical_position_x()-st:logical_position_x();local dy=c:logical_position_y()-st:logical_position_y()
                        if regular(force)>=D.params.THREAT_UNITS and dx*dx+dy*dy<=D.params.THREAT_DISTANCE^2 then p.enemy_near=true end
                    end
                end
            end
        end
    end
    return w
end
A.snapshot=snapshot
A.state=function() return S end
local function bundles()
    local list={PREFIX..'tax',PREFIX..'replenishment'}
    for i=1,6 do list[#list+1]=PREFIX..'policy_'..i end
    return list
end
local function sync_effects(w)
    local previous=S.effect_regions or {};local current={}
    for _,p in pairs(w.provinces or {}) do for _,key in ipairs(p.regions) do current[key]=true end end
    local all={};for k in pairs(previous) do all[k]=true end;for k in pairs(current) do all[k]=true end
    -- Remove only our private bundles from previously owned regions, even after ownership transfer.
    for key in pairs(all) do
        local r=cm:get_region(key)
        if exists(r) then for _,b in ipairs(bundles()) do cm:remove_effect_bundle_from_region(b,key) end end
    end
    local seen_provinces={}
    for key in pairs(all) do
        local r=cm:get_region(key)
        if exists(r) and r:owning_faction():name()==D.faction and not seen_provinces[r:province_name()] then
            seen_provinces[r:province_name()]=true
            for i=1,6 do cm:remove_effect_bundle_from_faction_province(PREFIX..'policy_'..i,r) end
            cm:remove_effect_bundle_from_faction_province(PREFIX..'tax',r)
        end
    end
    local apply={}
    for _,policy in ipairs(S.policies) do for _,key in ipairs(policy.targets) do
        if w.provinces[key] then apply[#apply+1]={key=key,id=policy.policy,remaining=math.max(1,policy.ends-w.turn)} end
    end end
    for _,p in ipairs(S.pledges) do if p.status=='active' and p.type==5 and w.provinces[p.target] then apply[#apply+1]={key=p.target,id=0,remaining=math.max(1,p.deadline-w.turn)} end end
    for _,x in ipairs(apply) do
        local p=w.provinces[x.key];local key=PREFIX..(x.id==0 and 'tax' or 'policy_'..x.id)
        local bundle=cm:create_new_custom_effect_bundle(key);bundle:set_duration(x.remaining)
        -- These are validated private DB effects; scope matches native edicts, once per own faction-province.
        for _,e in ipairs(D.effects[x.id==0 and 'tax' or tostring(x.id)] or {}) do bundle:add_effect(e.key,e.scope,e.value) end
        cm:apply_custom_effect_bundle_to_faction_province(bundle,cm:get_region(p.regions[1]))
    end
    -- Replenishment must follow actual land commanders, not a sea-reaching province aura.
    for _,id in ipairs(S.effect_forces or {}) do
        local force=cm:get_military_force_by_cqi(id)
        if exists(force) then cm:remove_effect_bundle_from_force(PREFIX..'replenishment',id) end
    end
    local affected={}
    for _,force in ipairs(w.forces or {}) do
        local enabled=false
        for _,a in ipairs(S.policies) do if a.policy==5 then for _,key in ipairs(a.targets) do if force.province==key then enabled=true end end end end
        if enabled then
            local bundle=cm:create_new_custom_effect_bundle(PREFIX..'replenishment');bundle:set_duration(0);bundle:add_effect(PREFIX..'replenishment','force_to_force_own',3)
            cm:apply_custom_effect_bundle_to_force(bundle,force.cqi);affected[#affected+1]=force.cqi
        end
    end
    S.effect_regions=current;S.effect_forces=affected
end
local function safe(callback)
    if not live() or busy then return end
    busy=true;local ok,err=pcall(callback);busy=false
    if not ok then report(err);A.blocked=true end
end
local function ui_refresh() if mc_moon_council_ui then mc_moon_council_ui.refresh() end end
function A.refresh(is_turn)
    safe(function()
        local f=faction()
        if not f then
            if S then sync_effects({turn=cm:turn_number(),provinces={},forces={}});persist() end
            return
        end
        if not S then
            local saved=cm:get_saved_value(D.save_key)
            if saved and saved.schema_version~=D.schema then report('Unsupported saved Council schema; migration required');A.blocked=true;return end
            S=saved or M.new(cm:turn_number())
        end
        local w=snapshot();A.world=w
        if is_turn then M.tick(S,w) else M.refresh(S,w) end
        persist();sync_effects(w);persist();A.blocked=false;ui_refresh()
        if is_turn and not w.human and not S.motion then
            local plan=M.ai_plan(S,w)
            if plan and M.submit(S,w,plan.policy,plan.targets) then
                for _,a in ipairs(plan.actions) do M.lobby(S,a.rep,a.strong) end
                for _,p in ipairs(plan.pledges) do M.pledge(S,w,p.rep,p.kind,p.target) end
                persist()
            end
        end
    end)
end
local function split(s,sep) local r={} for p in (s..sep):gmatch('(.-)'..sep) do r[#r+1]=p end return r end
function A.send(op,a,b,c)
    if not live() or not S or A.blocked then return end
    local f=faction();if not f or cm:get_local_faction_name(true)~=D.faction or not cm:is_factions_turn_by_key(D.faction) then return end
    local text=table.concat({PREFIX..'cmd',tostring(S.command_seq+1),op,a or '',b or '',c or ''},'|')
    CampaignUI.TriggerCampaignScriptEvent(f:command_queue_index(),text)
end
local function command(context)
    safe(function()
        local f=faction();if not f or context:faction_cqi()~=f:command_queue_index() or not cm:is_factions_turn_by_key(D.faction) then return end
        local parts=split(context:trigger(),'|');if #parts~=6 then return end
        local seq=tonumber(parts[2]);if not seq or seq%1~=0 then return end
        local c={seq=seq,op=parts[3]}
        if c.op=='submit' then c.policy=tonumber(parts[4]);c.targets=split(parts[5],',')
        elseif c.op=='amend' then c.targets=split(parts[4],',')
        elseif c.op=='lobby' then c.rep=parts[4];c.strong=parts[5]=='strong'
        elseif c.op=='pledge' then c.rep=parts[4];c.kind=tonumber(parts[5]);c.target=parts[6]
        elseif c.op=='cancel_pledge' then c.id=tonumber(parts[4]) end
        local w=snapshot();local ok,why=M.command(S,w,c)
        A.message=ok and 'Đã ghi nhận quyết định.' or why;A.world=w
        persist();sync_effects(w);persist();ui_refresh()
    end)
end
local function listen(name,event,callback)
    core:add_listener(PREFIX..name,event,function() return live() end,function(ctx) safe(function() callback(ctx) end) end,true)
end
cm:add_first_tick_callback(function()
    if mc_moon_council_runtime_registered then return end
    mc_moon_council_runtime_registered=true;ready=true
    -- UI/model getter protection: never register CharacterSelected, never touch campaign context from UICreated.
    core:add_listener(PREFIX..'command','UITrigger',function(ctx) return live() and ctx:trigger():sub(1,#PREFIX+3)==PREFIX..'cmd' end,command,true)
    core:add_listener(PREFIX..'turn','FactionTurnStart',function(ctx) return live() and ctx:faction():name()==D.faction end,function() A.refresh(true) end,true)
    for _,event in ipairs({'RegionFactionChangeEvent','CharacterFinishedMovingEvent','CharacterEmbarksNavy','CharacterDisembarksNavy','CharacterRecruited','MissionSucceeded','ForceAdoptsStance'}) do
        core:add_listener(PREFIX..event,event,function() return live() end,function() A.refresh(false) end,true)
    end
    listen('building_started','BuildingConstructionIssuedByPlayer',function(ctx)
        if not S then return end
        local g=ctx:garrison_residence();if not exists(g) or g:faction():name()~=D.faction then return end
        local key=ctx:building();if type(key)~='string' then return end
        S.build_sequence=(S.build_sequence or 0)+1
        S.construction_starts=S.construction_starts or {}
        S.construction_starts[g:region():name()..':'..key]={turn=cm:turn_number(),seq=S.build_sequence}
        persist()
    end)
    listen('building_done','BuildingCompleted',function(ctx)
        if not S then return end
        local b=ctx:building();if not exists(b) or b:faction():name()~=D.faction then return end
        local r=b:region();local sl=b:slot();local slot=r:name()..':'..sl:name();local info=D.buildings[b:name()]
        if not info then return end
        S.build_events=S.build_events or {}
        S.self_changes=S.self_changes or {};S.self_changes[slot]=cm:turn_number()
        local start_key=r:name()..':'..b:name()
        local started=S.construction_starts and S.construction_starts[start_key]
        if started then S.build_events[#S.build_events+1]={slot=slot,province=r:province_name(),farm=info.kind=='farm',tier=info.tier,turn=cm:turn_number(),started=started.turn,start_seq=started.seq} end
        if S.construction_starts then S.construction_starts[start_key]=nil end
        persist();cm:callback(function() A.refresh(false) end,0.1)
    end)
    listen('building_demolished','BuildingDemolished',function(ctx)
        if not S then return end
        local b=ctx:building();local g=ctx:garrison_residence()
        if exists(b) and exists(g) and g:faction():name()==D.faction then
            local slot=g:region():name()..':'..b:slot():name()
            S.self_changes=S.self_changes or {};S.self_changes[slot]=cm:turn_number();persist()
        end
    end)
    listen('hero_threat','CharacterCharacterTargetAction',function(ctx)
        if not S or not (ctx:mission_result_success() or ctx:mission_result_critial_success()) then return end
        local target=ctx:target_character();local actor=ctx:character()
        if exists(target) and exists(actor) and target:faction():name()==D.faction and actor:faction():name()~=D.faction and target:has_region() and not target:is_at_sea() then
            local r=target:region()
            if r:owning_faction():name()==D.faction then S.recent_threat[r:province_name()]=cm:turn_number();persist() end
        end
    end)
    listen('settlement_threat','CharacterGarrisonTargetAction',function(ctx)
        if not S or not (ctx:mission_result_success() or ctx:mission_result_critial_success()) then return end
        local g=ctx:garrison_residence();local actor=ctx:character()
        if exists(g) and g:faction():name()==D.faction and exists(actor) and actor:faction():name()~=D.faction then S.recent_threat[g:region():province_name()]=cm:turn_number();persist() end
    end)
    listen('pending','PendingBattle',function()
        if not S or not faction() then return end
        local pb=cm:model():pending_battle();S.battle_sequence=(S.battle_sequence or 0)+1;S.pending_battle=nil
        if cm:pending_battle_cache_is_quest_battle() then persist();return end
        local defending=false
        for i=1,cm:pending_battle_cache_num_defenders() do local _,_,defender=cm:pending_battle_cache_get_defender(i);if defender==D.faction then defending=true end end
        if pb:has_contested_garrison() and pb:contested_garrison():faction():name()==D.faction then defending=true end
        local rd=pb:region_data()
        if defending and exists(rd) and not rd:is_sea() then
            local r=rd:region()
            if exists(r) and r:owning_faction():name()==D.faction then S.pending_battle={id=tostring(S.battle_sequence),province=r:province_name()};S.recent_threat[r:province_name()]=cm:turn_number() end
        end
        persist()
    end)
    listen('battle_done','BattleCompleted',function()
        if not S or not S.pending_battle then return end
        if cm:pending_battle_cache_defender_victory() then M.defence(S,snapshot(),S.pending_battle.id,S.pending_battle.province) end
        S.pending_battle=nil;persist()
    end)
    listen('da_lien_departure','CharacterFactionChangeEvent',function(ctx)
        if not S then return end
        local c=ctx:character()
        if exists(c) and c:character_subtype(D.da_lien_subtype) then cm:set_saved_value(PREFIX..'da_lien_permanently_departed',c:faction():name()~=D.faction) end
    end)
    -- No real-time timer mutates campaign state; all changes are synchronized campaign events.
    A.refresh(false)
    if mc_moon_council_ui then mc_moon_council_ui.schedule_start() end
end)
