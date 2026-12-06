-- Runs the exact engine adapter/UI files against documented-interface fixtures.
-- This verifies binding calls and lifecycle ordering, not native engine behavior.
local function list(t) return {num_items=function() return #t end,item_at=function(_,i) assert(t[i+1],'list index');return t[i+1] end} end
local NULL={is_null_interface=function() return true end}
local listeners={};local first={};local saved={};local applied={};local removed={};local now=1;local localf='cr_cth_agents_of_the_moon'
local delayed={};local ui_created={};local ui_destroyed={};local ui_up=false;local ui_generation=0
local function flush_delayed() local pending=delayed;delayed={};for _,v in ipairs(pending) do v.cb() end end
local function count(t) local n=0;for _ in pairs(t) do n=n+1 end;return n end
local calls=0;local function getter() calls=calls+1;assert(cm.game_is_running,'model getter before campaign tick') end
local check=0;local function eq(a,b,why) check=check+1;assert(a==b,(why or '')..' expected '..tostring(b)..', got '..tostring(a)) end
local f,enemy,region,province,settlement,slot,building
f={is_null_interface=function() getter();return false end,is_dead=function() getter();return false end,culture=function() getter();return 'mc_aulorians' end,name=function() getter();return localf end,command_queue_index=function() getter();return 42 end,is_human=function() getter();return true end}
enemy={is_null_interface=function() return false end,name=function() return 'enemy' end}
local farmslot={name=function() return 'farm' end,has_building=function() return true end,is_working=function() return false end,active=function() return true end,resource_key=function() return '' end}
local farm={name=function() return 'wh3_main_cth_growth_yin_1' end,percent_health=function() return 100 end}
farmslot.building=function() return farm end
slot={name=function() return 'primary' end,has_building=function() return true end,is_working=function() return false end,active=function() return true end,resource_key=function() return '' end}
building={name=function() return 'mc_long_vi_cth_settlement_1' end,building_level=function() return 1 end,percent_health=function() return 100 end}
slot.building=function() return building end
settlement={is_null_interface=function() return false end,primary_slot=function() return slot end,logical_position_x=function() return 1406 end,logical_position_y=function() return 281 end}
local garrison={is_under_siege=function() return false end,is_null_interface=function() return false end,faction=function() return f end}
province={capital_region=function() return region end}
region={is_null_interface=function() return false end,name=function() return 'cr_combi_region_long_vi' end,province_name=function() return 'cr_combi_province_primal_labyrinth' end,public_order=function() return -30 end,province=function() return province end,settlement=function() return settlement end,slot_list=function() return list({slot,farmslot}) end,garrison_residence=function() return garrison end,owning_faction=function() return f end}
garrison.region=function() return region end
f.character_list=function() getter();return list({}) end
f.region_list=function() getter();return list({region}) end
f.factions_at_war_with=function() getter();return list({}) end
f.military_force_list=function() getter();return list({}) end
cm={game_is_running=false,add_first_tick_callback=function(_,cb) first[#first+1]=cb end,get_saved_value=function(_,key) getter();return saved[key] end,set_saved_value=function(_,key,value) getter();saved[key]=value end,get_faction=function(_,key) getter();if key=='cr_cth_agents_of_the_moon' then return f end return NULL end,turn_number=function() getter();return now end,get_total_corruption_value_in_region=function() getter();return 0 end,get_region=function(_,key) getter();if key=='cr_combi_region_long_vi' then return region end return NULL end,get_local_faction_name=function() getter();return localf end,is_factions_turn_by_key=function(_,key) getter();return key==localf end,get_military_force_by_cqi=function() getter();return NULL end,callback=function(_,cb,delay) if delay and delay>0 then delayed[#delayed+1]={cb=cb,delay=delay} else cb() end end}
cm.create_new_custom_effect_bundle=function(_,key)
    getter();local b={key=key,effects={}}
    b.set_duration=function(_,d) b.duration=d end
    b.add_effect=function(_,k,scope,v) b.effects[#b.effects+1]={key=k,scope=scope,value=v} end
    return b
end
for _,method in ipairs({'remove_effect_bundle_from_region','remove_effect_bundle_from_faction_province','remove_effect_bundle_from_force'}) do cm[method]=function(_,key,target) getter();removed[#removed+1]={key=key,target=target} end end
cm.apply_custom_effect_bundle_to_faction_province=function(_,bundle,r) getter();eq(r,region);applied[#applied+1]=bundle end
cm.apply_custom_effect_bundle_to_force=function(_,bundle,id) getter();applied[#applied+1]=bundle end
local components={};local root={Width=function() return 1366 end,Height=function() return 768 end}
local sizes={};local positions={};local texts={};local states={};local displayed={}
core={add_listener=function(_,id,event,condition,callback) assert(not listeners[id],'duplicate listener '..id);listeners[id]={event=event,condition=condition,callback=callback} end,get_ui_root=function() assert(ui_up,'UI root before UICreated');return root end,is_ui_created=function() return ui_up end,add_ui_created_callback=function(_,cb) ui_created[#ui_created+1]=cb end,add_ui_destroyed_callback=function(_,cb) ui_destroyed[#ui_destroyed+1]=cb end}
local function make_component(id)
    local generation=ui_generation;local function live() assert(ui_up and generation==ui_generation,'Access to destroyed UI handle: '..id) end
    local c={generation=generation,children={}}
    c.Id=function() live();return id end
    for _,method in ipairs({'SetDockingPoint','SetCanResizeWidth','SetCanResizeHeight','PropagatePriority','SetInteractive','SetTooltipText'}) do c[method]=live end
    c.Resize=function(_,w,h) live();assert(w>0 and h>0);sizes[id]={w,h} end
    c.MoveTo=function(_,x,y) live();positions[id]={x,y} end
    c.SetStateText=function(_,v) live();texts[id]=v end
    c.SetVisible=function(_,v) live();displayed[id]=v end
    c.SetState=function(_,v) live();states[id]=v end
    components[id]=c;return c
end
core.get_or_create_component=function(_,id,template,parent)
    assert(ui_up,'Creating UI before UICreated')
    assert(template=='ui/templates/panel_frame.twui.xml' or template=='ui/templates/square_medium_text_button.twui.xml','Must use native game templates')
    if components[id] and components[id].generation==ui_generation then return components[id] end
    local c=make_component(id)
    if template:find('square_medium',1,true) then
        c.children.button_txt=make_component(id..':button_txt');c.children.button_flame=make_component(id..':button_flame')
    end
    return c
end
find_uicomponent=function(c,id) assert(c.generation==ui_generation,'Stale parent');return c.children[id] end
common={get_localised_string=function(key) return key end}
out=function(message) error('Unexpected runtime log: '..tostring(message)) end
CampaignUI={TriggerCampaignScriptEvent=function(cqi,trigger)
    local ctx={trigger=function() return trigger end,faction_cqi=function() return cqi end}
    for _,l in pairs(listeners) do if l.event=='UITrigger' and l.condition(ctx) then l.callback(ctx) end end
end}
function FIXTURE_LOAD(adapter,ui)
    assert(loadstring(adapter))();assert(loadstring(ui))();eq(calls,0,'registration must not touch model')
    cm.game_is_running=true;for _,cb in ipairs(first) do cb() end
    eq(count(components),0,'first tick must not create UI')
    if ui~='' then
        eq(#delayed,1);eq(delayed[1].delay,2);flush_delayed();eq(count(components),0,'no UICreated means no UI')
        ui_up=true;for _,cb in ipairs(ui_created) do cb() end;eq(count(components),0,'UICreated only schedules presentation')
        flush_delayed();eq(components.mc_moon_council_ui_panel,nil,'no panel during map entry');eq(displayed.mc_moon_council_ui_launcher,true)
        local initial_count=count(components);mc_moon_council_ui.schedule_start();flush_delayed();eq(count(components),initial_count,'idempotent startup')
    end
    eq(mc_moon_council_campaign.blocked,false);local s=mc_moon_council_campaign.state();eq(s.cp,40);eq(mc_moon_council_model.members(s),5)
    eq(s.seats.F01.occupied,false,'no fake Da Lien from model name')
    mc_moon_council_campaign.send('submit','1','cr_combi_province_primal_labyrinth')
    eq(s.cp,35);eq(s.motion.submission_fee_paid,5)
    -- Duplicate synchronized command cannot debit a second time.
    CampaignUI.TriggerCampaignScriptEvent(42,'mc_moon_council_cmd|1|submit|1|cr_combi_province_primal_labyrinth|')
    eq(s.cp,35)
    for turn=2,3 do now=turn;mc_moon_council_campaign.refresh(true) end
    eq(s.cp,39);eq(#s.policies,1);eq(s.policies[1].policy,1);eq(#applied>0,true)
    local last=applied[#applied];eq(last.key,'mc_moon_council_policy_1');eq(#last.effects,3);eq(last.duration,8)
    if ui=='' then eq(count(components),0);ENGINE_FIXTURE_ASSERTIONS=check;return end
    local function click(id)
        for _,l in pairs(listeners) do if l.event=='ComponentLClickUp' then local ctx={string=id};if l.condition(ctx) then l.callback(ctx) end end end
    end
    click('mc_moon_council_ui_launcher')
    local seats=0;for id,v in pairs(displayed) do if v and id:match('ui_seat_[FC]%d+$') then seats=seats+1 end end;eq(seats,11,'all seats on one board')
    for _,resolution in ipairs({{1366,768},{1920,1080},{910,512},{1280,720}}) do
        root.Width=function() return resolution[1] end;root.Height=function() return resolution[2] end
        mc_moon_council_ui.refresh()
        for id,visible in pairs(displayed) do if visible and positions[id] and sizes[id] and id~='mc_moon_council_ui_launcher' then
            local pos,size=positions[id],sizes[id]
            eq(pos[1]>=0 and pos[2]>=0 and pos[1]+size[1]<=resolution[1]+1 and pos[2]+size[2]<=resolution[2]+1,true,'UI bounds '..id)
        end end
    end
    click('mc_moon_council_ui_compose');eq(displayed.mc_moon_council_ui_confirm,true)
    -- No CharacterSelected listener and no UI context character getter.
    for _,l in pairs(listeners) do eq(l.event~='CharacterSelected',true) end
    local before=s.cp;mc_moon_council_campaign.refresh(true);eq(s.cp,before,'same-turn replay')
    -- Pending callbacks and cached widgets cannot outlive a native UI teardown.
    ui_up=false;ui_generation=ui_generation+1
    for _,cb in ipairs(ui_destroyed) do cb() end
    mc_moon_council_ui.refresh();flush_delayed()
    displayed={};positions={};sizes={};texts={};states={}
    ui_up=true;for _,cb in ipairs(ui_created) do cb() end;flush_delayed()
    eq(displayed.mc_moon_council_ui_launcher,true);eq(displayed.mc_moon_council_ui_panel,nil,'panel remains lazy after UI reconstruction')
    click('mc_moon_council_ui_launcher');eq(displayed.mc_moon_council_ui_panel,true)
    eq(s.cp,before,'UI lifecycle must not alter Prestige')
    ENGINE_FIXTURE_ASSERTIONS=check
end
