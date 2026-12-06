-- Fixture for the R7 QA runtime file: CAM guard behaviour + read-only Building Browser probe.
local output,calls,ticks,timers={},0,{},{}
out=function(s) output[#output+1]=s end
core={event_listeners={},destroyed={}}
function core:get_env() return _G end
function core:add_listener(n,e,c,b,p)
 self.event_listeners[e]=self.event_listeners[e] or {}
 table.insert(self.event_listeners[e],{name=n,condition=c,callback=b,persistent=p})
end
function core:add_ui_destroyed_callback(f) self.destroyed[#self.destroyed+1]=f end
function core:event_callback(e,c)
 local pending={}
 for _,l in ipairs(self.event_listeners[e] or {}) do
  if l.condition==true or l.condition(c) then pending[#pending+1]=l end
 end
 for _,l in ipairs(pending) do l.callback(c) end
end
local writes=0
cm={game_is_running=false,local_faction_name='cr_cth_agents_of_the_moon',
 add_first_tick_callback=function(self,f) ticks[#ticks+1]=f end,
 callback=function(self,f,t) timers[#timers+1]=f end,
 get_campaign_name=function() return 'main_warhammer' end}
-- Any mutating call fails the fixture.
for _,name in ipairs({'add_building_to_settlement','instantly_upgrade_building_in_region','create_force','add_unit_to_province_mercenary_pool'}) do
 cm[name]=function() writes=writes+1;error('WRITE_'..name) end
end
common={get_context_value=function(a,b,c)
 if a=='CcoBuildingLevelRecord' and c=='Key' then return b end
 if a=='CcoBuildingLevelRecord' then error('Buildings scope missing') end
 if a=='CcoMainUnitRecord' then return 'name:'..b end
 if a=='PlayersFaction.Key' then return 'cr_cth_agents_of_the_moon' end
 return nil
end}
-- Mock UI tree.
local Comp={};Comp.__index=Comp
local function node(id,ctx,children,obj)
 local n=setmetatable({id=id,ctx=ctx or {},children=children or {},obj=obj,valid=true},Comp)
 for _,c in ipairs(n.children) do c.parent=n end
 return n
end
function Comp:IsValid() return self.valid end
function Comp:Id() return self.id end
function Comp:Visible() return true end
function Comp:ChildCount() return #self.children end
function Comp:Find(i) return self.children[i+1] end
function Comp:Parent() return self.parent end
function Comp:GetContextObjectId(t) return self.ctx[t] end
function Comp:GetContextObject(t) if t=='CcoBuildingLevelRecord' then return self.obj end end
function Comp:AddScriptEventReporter() error('REPORTER_NOT_ALLOWED') end
UIComponent=function(c) return c end
local function rec(size) return {Call=function(self,e) assert(e:find('UnitList',1,true));return size end} end
local private=node('mc_arb_054a83c301fb8f9f61',{CcoBuildingLevelRecord='mc_arb_054a83c301fb8f9f61',CcoCampaignBuildingSlot='region_slot_1'},
 {node('unit_list',{},{})},rec(0))
local native=node('wh3_main_cth_port_1',{CcoBuildingLevelRecord='mc_long_vi_cth_settlement_1'},
 {node('unit_list',{},{node('card',{CcoMainUnitRecord='mc_levy_handgunners'}),node('card',{CcoMainUnitRecord='mc_levy_swordsmen'})})},rec(2))
local browser=node('building_browser',{},{private,native})
local uiroot=node('root',{},{browser})
core.get_ui_root=function() return uiroot end
find_uicomponent=function(r,id) if id=='building_browser' then return browser end end

is_uicomponent=function() return false end
core:add_listener('model','UnitCreated',true,function() calls=calls+1 end,true)
dofile('src/script/campaign/mod/zzzzzzzzzzzzzzzzzzzzzz_mc_qa_runtime_state.lua')
-- Guard: rejects before game running and non-event contexts; passes real events.
core:event_callback('UnitCreated',nil);assert(calls==0)
cm.game_is_running=true
local event=newproxy(true);getmetatable(event).__tostring=function() return 'Pointer<EVENT> abcd' end
core:event_callback('UnitCreated',{});assert(calls==0)
core:event_callback('UnitCreated',event);assert(calls==1)
local uic=newproxy(true);getmetatable(uic).__tostring=function() return 'UIComponent (1F2A)' end
assert(is_uicomponent(uic)==true)
for _,f in ipairs(ticks) do f() end
-- Probe: other panels ignored.
core:event_callback('PanelOpenedCampaign',{string='character_panel'})
assert(#timers==0)
core:event_callback('PanelOpenedCampaign',{string='building_browser'})
assert(#timers==1);timers[1]()
local all=table.concat(output,'\n')
assert(all:find('[MC_QA_RUNTIME_R7] ready',1,true))
assert(all:find('[MC_BROWSER_PROBE] BEGIN run=1 faction=cr_cth_agents_of_the_moon',1,true))
assert(all:find('RECORD building=mc_arb_054a83c301fb8f9f61 key=mc_arb_054a83c301fb8f9f61 units=ERR:',1,true))
assert(all:find('UNITREC unit=mc_aul_wh3_main_cth_inf_jade_warriors_0 name=name:mc_aul_wh3_main_cth_inf_jade_warriors_0',1,true))
assert(all:find('BUILDING key=mc_arb_054a83c301fb8f9f61 unitlist_size=0 slot=region_slot_1',1,true))
assert(all:find('BUILDING key=mc_long_vi_cth_settlement_1 unitlist_size=2',1,true))
assert(all:find('UNITLIST building=mc_arb_054a83c301fb8f9f61 children=0',1,true))
assert(all:find('UNITLIST building=mc_long_vi_cth_settlement_1 children=2 visible=true units=mc_levy_handgunners,mc_levy_swordsmen',1,true))
assert(all:find('END run=1 nodes=7 capped=false buildings=2 unit_lists=2 empty_unit_lists=1 cards=2',1,true),all)
-- Closing invalidates a pending scan.
core:event_callback('PanelOpenedCampaign',{string='building_browser'})
core:event_callback('PanelClosedCampaign',{string='building_browser'})
local before=#output;timers[2]();assert(#output==before,'stale scan must not run')
-- Browser root missing is reported, never thrown.
find_uicomponent=function() return nil end
core:event_callback('PanelOpenedCampaign',{string='building_browser'})
timers[3]()
assert(table.concat(output,'\n'):find('END run=3 result=root_not_found',1,true))
-- Run cap: at most 3 runs logged.
for i=1,5 do core:event_callback('PanelOpenedCampaign',{string='building_browser'}) end
assert(#timers==3,'runs capped at 3, got '..#timers)
-- Reloading the file is idempotent.
dofile('src/script/campaign/mod/zzzzzzzzzzzzzzzzzzzzzz_mc_qa_runtime_state.lua')
assert(writes==0)
print('PASS R7 guard unchanged, D5/D6 removed, read-only browser probe, stale/close/cap/missing-root handling')
