-- QA runtime state R7 (2026-12-06).
-- Keeps the CAM-001 event-context guard from V6 unchanged in behaviour.
-- Removes the D5/D6 tracing (listener wrapping, AddScriptEventReporter, hover hooks).
-- Adds a READ-ONLY Building Browser probe: it only reads UI/context values and writes
-- [MC_BROWSER_PROBE] lines to script_log. It never constructs, recruits, selects,
-- registers UI event reporters or changes any UI context.
if core.mc_qa_runtime_r7 then return end
core.mc_qa_runtime_r7=true
core.mc_cam_guard_v2=true

-- CAM-001 guard (same rejection rule as V6).
local original=core.event_callback
function core:event_callback(e,c)
 if e=='CharacterSelected' or e=='UnitCreated' then
  if not cm.game_is_running or type(c)~='userdata' or tostring(c):sub(1,14)~='Pointer<EVENT>' then return end
 end
 return original(self,e,c)
end
local env=core:get_env()
local old=env.is_uicomponent or is_uicomponent
local check=function(v)
 if type(old)=='function' and old(v) then return true end
 return type(v)=='userdata' and tostring(v):match('^UIComponent %(%x+%)$')~=nil
end
env.is_uicomponent=check
is_uicomponent=check

-- Building Browser probe.
local P='[MC_BROWSER_PROBE] '
local EXPR='UnitList(Buildings.StoredSettlementOrCharacter, PlayersFaction)'
local MAX_LINES,MAX_NODES,MAX_RUNS=700,25000,3
local lines,runs,epoch,open=0,0,0,false
local function emit(s)
 if lines<MAX_LINES then lines=lines+1;out(P..s) end
end
local function str(v)
 if v==nil then return 'nil' end
 return tostring(v)
end
local function try(f,...)
 local ok,v=pcall(f,...)
 if ok then return str(v) end
 return 'ERR:'..str(v)
end
local function ctx(...)
 local a={...}
 return try(function() return common.get_context_value(unpack(a)) end)
end
-- Pairs: private Aulorian level shown in the browser / native level it was copied from.
local BUILDINGS={
 'mc_arb_054a83c301fb8f9f61','wh3_main_cth_jade_barracks_1',
 'mc_arb_ad3b912d8221fa8cf8','wh3_main_cth_gunners_1',
 'mc_long_vi_cth_settlement_1','wh3_main_cth_settlement_major_1',
}
local UNITS={
 'mc_aul_wh3_main_cth_inf_jade_warriors_0','wh3_main_cth_inf_jade_warriors_0',
 'mc_aul_wh3_main_cth_inf_iron_hail_gunners_0','mc_crane_handgunners',
 'mc_aul_wh3_main_cth_inf_peasant_spearmen_1','mc_levy_handgunners',
}
local function header()
 local f=str(cm.local_faction_name)
 if f=='nil' then f=try(function() return cm:get_local_faction_name(true) end) end
 emit('BEGIN run='..runs..' faction='..f..' campaign='..try(function() return cm:get_campaign_name() end))
 emit('SCOPE Buildings.StoredSettlementOrCharacter='..ctx('Buildings.StoredSettlementOrCharacter'))
 emit('SCOPE PlayersFaction.Key='..ctx('PlayersFaction.Key'))
 for i=1,#BUILDINGS do
  local k=BUILDINGS[i]
  emit('RECORD building='..k..' key='..ctx('CcoBuildingLevelRecord',k,'Key')..' units='..ctx('CcoBuildingLevelRecord',k,EXPR..'.Size'))
 end
 for i=1,#UNITS do
  local k=UNITS[i]
  emit('UNITREC unit='..k..' name='..ctx('CcoMainUnitRecord',k,'Name')..' category='..ctx('CcoMainUnitRecord',k,'CategoryName'))
 end
end
local function building_of(u)
 for depth=1,30 do
  if not u or not u:IsValid() then return nil end
  local id=u:GetContextObjectId('CcoBuildingLevelRecord')
  if id and id~='' then return u,id end
  local p=u:Parent()
  if not p then return nil end
  u=UIComponent(p)
 end
 return nil
end
local function scan(generation)
 if not open or epoch~=generation then return end
 local root=find_uicomponent(core:get_ui_root(),'building_browser')
 if not root or not root:IsValid() then emit('END run='..runs..' result=root_not_found');return end
 local nodes,seen,nb,ncards,zero,lists=0,{},0,0,0,0
 local function visit(u,depth)
  if nodes>=MAX_NODES or depth>40 or not u or not u:IsValid() then return end
  nodes=nodes+1
  local id=u:GetContextObjectId('CcoBuildingLevelRecord')
  if id and id~='' and not seen[id] then
   seen[id]=true;nb=nb+1
   local b=u:GetContextObject('CcoBuildingLevelRecord')
   local size='nil-object'
   if b then size=try(function() return b:Call(EXPR..'.Size') end) end
   emit('BUILDING key='..id..' unitlist_size='..size..' slot='..str(u:GetContextObjectId('CcoCampaignBuildingSlot')))
  end
  if u:Id()=='unit_list' then
   lists=lists+1
   local _,owner=building_of(u)
   local n=u:ChildCount()
   local keys={}
   for i=0,n-1 do
    local c=u:Find(i,false)
    if c then
     local cu=UIComponent(c)
     local unit=cu:GetContextObjectId('CcoMainUnitRecord')
     if unit and unit~='' and #keys<12 then keys[#keys+1]=unit end
    end
   end
   ncards=ncards+#keys
   if n==0 then zero=zero+1 end
   emit('UNITLIST building='..str(owner)..' children='..n..' visible='..str(u:Visible())..' units='..table.concat(keys,','))
  end
  local unit=u:GetContextObjectId('CcoMainUnitRecord')
  if unit and unit~='' and u:Id()~='unit_list' then
   local _,owner=building_of(u)
   emit('CARD component='..u:Id()..' unit='..unit..' building='..str(owner)..' visible='..str(u:Visible()))
  end
  for i=0,u:ChildCount()-1 do
   if nodes>=MAX_NODES then break end
   local child=u:Find(i,false)
   if child then visit(UIComponent(child),depth+1) end
  end
 end
 local ok,err=pcall(visit,root,0)
 if not ok then emit('SCANERROR '..str(err)) end
 emit('END run='..runs..' nodes='..nodes..' capped='..str(nodes>=MAX_NODES)..' buildings='..nb..' unit_lists='..lists..' empty_unit_lists='..zero..' cards='..ncards)
end
core:add_listener('mc_browser_probe_open','PanelOpenedCampaign',function(c)
 return cm.game_is_running and c.string=='building_browser'
end,function()
 open=true;epoch=epoch+1
 if runs>=MAX_RUNS then return end
 runs=runs+1
 local generation=epoch
 local ok,err=pcall(header)
 if not ok then emit('HEADERERROR '..str(err)) end
 cm:callback(function()
  local ok2,err2=pcall(scan,generation)
  if not ok2 then emit('END run='..runs..' result=error '..str(err2)) end
 end,1.0)
end,true)
core:add_listener('mc_browser_probe_close','PanelClosedCampaign',function(c)
 return c.string=='building_browser'
end,function() open=false;epoch=epoch+1 end,true)
core:add_ui_destroyed_callback(function() open=false;epoch=epoch+1 end)
cm:add_first_tick_callback(function()
 out('[MC_QA_RUNTIME_R7] ready; D5/D6 tracing removed; Building Browser probe armed')
end)
