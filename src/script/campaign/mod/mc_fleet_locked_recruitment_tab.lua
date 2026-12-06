-- Native candidate pools remain authoritative; the extra tab is display-only.
local ID='mc_fleet_locked_recruitment_tab'
local CATEGORY='mc_af_fleet_admiral'
local TITLE_KEY='agent_recruitment_categories_onscreen_name_'..CATEGORY
local TEMPLATE='ui/templates/square_medium_text_tab_toggle.twui.xml'
local allowed,opened,pending,failed=false,false,false,false
local epoch=0
local function trace(s)
 if core.mc_fleet_tab_trace==true then out('[MC_FLEET_UI] '..s) end
end
local function step(n,f)
 trace('before '..n)
 local v=f()
 trace('after '..n..' type='..type(v))
 return v
end
local function valid(u)
 return u and step('IsValid',function() return u:IsValid() end)==true
end
local function stop(s)
 failed=true;core.mc_fleet_tab_error=s
end
local function ready()
 return allowed and opened and not failed and cm.game_is_running==true and core:is_ui_created()
end
local function refresh()
 if not ready() then return end
 trace('refresh-enter')
 local panel=find_uicomponent(core:get_ui_root(),'character_panel')
 if not valid(panel) or panel:Visible()~=true then return end
 local parent=find_uicomponent(panel,'character_panel_info_holder','lords_and_agents_holder','lord_parent')
 if not valid(parent) or parent:Visible()~=true then return end
 local tabs=find_uicomponent(parent,'list_box')
 if not valid(tabs) then return end
 local title=step('localised-title',function() return common.get_localised_string(TITLE_KEY) end)
 if type(title)~='string' or title=='' then stop('Invalid localized title');return end
 local placeholder=find_uicomponent(tabs,ID)
 local count=step('ChildCount',function() return tabs:ChildCount() end)
 if type(count)~='number' or count<0 or count>64 or count~=math.floor(count) then stop('Invalid tab count');return end
 local reference=nil
 for i=0,count-1 do
  local address=step('Find '..i,function() return tabs:Find(i,false) end)
  if not address then return end
  local child=step('UIComponent '..i,function() return UIComponent(address) end)
  if not valid(child) then return end
  local key=step('Id '..i,function() return child:Id() end)
  if type(key)~='string' then stop('Id returned '..type(key));return end
  if key~=ID and child:Visible()==true then
   -- CA's native scripts use the two/three-argument form, not the plain flag.
   local matching=step('string.find '..i,function() return string.find(key,CATEGORY) end)
   local text=step('GetStateText '..i,function() return child:GetStateText() end)
   if type(text)~='string' then stop('GetStateText returned '..type(text));return end
   if text=='' then
    local label=find_uicomponent(child,'label')
    if valid(label) then text=step('label-text '..i,function() return label:GetStateText() end) end
    if type(text)~='string' then stop('Label returned '..type(text));return end
   end
   if matching or text==title then
    if valid(placeholder) then placeholder:SetVisible(false) end
    trace('native-fleet-tab-present');return
   end
   reference=reference or child
  end
 end
 if not valid(reference) then return end
 local width=step('Width',function() return reference:Width() end)
 local height=step('Height',function() return reference:Height() end)
 if type(width)~='number' or type(height)~='number' or width<=0 or height<=0 or width>2000 or height>1000 then stop('Invalid tab geometry');return end
 if not valid(placeholder) then
  placeholder=step('create-placeholder',function() return core:get_or_create_component(ID,TEMPLATE,tabs) end)
 end
 if not valid(placeholder) then return end
 step('resize-width',function() placeholder:SetCanResizeWidth(true) end)
 step('resize-height',function() placeholder:SetCanResizeHeight(true) end)
 step('resize',function() placeholder:Resize(width,height) end)
 step('inactive-state',function() placeholder:SetState('inactive') end)
 step('title',function() placeholder:SetStateText(title,TITLE_KEY) end)
 step('tooltip',function() placeholder:SetTooltipText('Fleet Admiral recruitment requires an owned provincial-capital port. No Fleet Admiral candidate is currently available in this recruitment panel.','',true) end)
 step('noninteractive',function() placeholder:SetInteractive(false) end)
 step('visible',function() placeholder:SetVisible(true) end)
 step('layout',function() tabs:Layout() end)
end
local function schedule()
 if not ready() or pending then return end
 pending=true;local generation=epoch
 cm:callback(function()
  if generation~=epoch then return end
  pending=false
  if not ready() then return end
  local ok,err=pcall(refresh)
  -- A poisoned native bridge cannot safely call campaign out() to report errors.
  if not ok then failed=true;core.mc_fleet_tab_error=err end
 end,0.1)
end
cm:add_first_tick_callback(function()
 local key=cm:get_local_faction_name(true)
 allowed=key=='cr_cth_agents_of_the_moon' or key=='mixer_emp_vaults_gigasdongo'
end)
core:add_listener(ID..'_open','PanelOpenedCampaign',function(c) return allowed and c.string=='character_panel' end,function()
 opened=true;failed=false;pending=false;epoch=epoch+1;schedule()
end,true)
core:add_listener(ID..'_close','PanelClosedCampaign',function(c) return c.string=='character_panel' end,function()
 opened=false;pending=false;epoch=epoch+1
end,true)
core:add_listener(ID..'_refresh','ComponentLClickUp',function() return allowed and opened end,schedule,true)
core:add_ui_destroyed_callback(function() opened=false;pending=false;epoch=epoch+1 end)
if rawget(_G,'MC_FLEET_LOCKED_TAB_TEST') then return {refresh=refresh,schedule=schedule,id=ID} end
