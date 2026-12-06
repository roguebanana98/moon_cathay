local function mc_qa_character(ctx,label)
    out("[MC_QA_CHARACTER] "..label)
    return ctx:character()
end
-- Rename/rebind the existing Compact leader; preserve his persistent identity.
local SUBTYPE, ART, NAME = "edh_heinrich_cb", "edh_heinrich_cb_art", "Thieu Uy"
local OWNERS = {"mixer_emp_vaults_gigasdongo", "cr_cth_agents_of_the_moon"}
local allowed = {[OWNERS[1]]=true,[OWNERS[2]]=true}
local applied, pending = {}, {}
local function valid(v) return v and not v:is_null_interface() end
local function supported()
    local campaign=cm:get_campaign_name()
    return campaign=="main_warhammer" or campaign=="cr_combi_expanded"
end
local function eligible(c)
    return supported() and valid(c) and c:character_subtype_key()==SUBTYPE
        and valid(c:faction()) and allowed[c:faction():name()]
end
local function bind(c,refresh)
    if not eligible(c) then return end
    local fm=c:family_member()
    if not valid(fm) then return end
    local known=cm:get_saved_value("edh_refuge_v1_"..SUBTYPE.."_fm")
    if known and known~=fm:command_queue_index() then return end
    local key="mc_thieu_uy_named_"..tostring(fm:command_queue_index())
    if not cm:get_saved_value(key) then
        cm:change_character_custom_name(c,NAME,"","","")
        cm:set_saved_value(key,true)
    end
    if c:is_wounded() then return end
    local cqi=c:command_queue_index()
    if applied[cqi] and not refresh then return end
    cm:add_character_model_override(c,ART)
    applied[cqi]=true
end
local function scan(f)
    if not valid(f) or not allowed[f:name()] then return end
    local chars=f:character_list()
    for i=0,chars:num_items()-1 do bind(chars:item_at(i),false) end
end
cm:add_first_tick_callback(function()
    if not supported() then return end
    cm:callback(function() for _,owner in ipairs(OWNERS) do scan(cm:get_faction(owner)) end end,.5)
end)
core:add_listener("mc_thieu_uy_turn","FactionTurnStart",function(ctx)
    return valid(ctx:faction()) and allowed[ctx:faction():name()]
end,function(ctx) scan(ctx:faction()) end,true)
for _,event in ipairs({"CharacterCreated","CharacterRecruited",                    "CharacterFactionChangeEvent","CharacterConvalescedOrKilled"}) do
    core:add_listener("mc_thieu_uy_"..event,event,function(ctx) return eligible(mc_qa_character(ctx,"zzzz_mc_thieu_uy_identity.lua:45")) end,function(ctx)
        local cqi=mc_qa_character(ctx,"zzzz_mc_thieu_uy_identity.lua:46"):command_queue_index()
        if pending[cqi] then return end
        pending[cqi]=true
        cm:callback(function()
            pending[cqi]=nil;bind(cm:get_character_by_cqi(cqi),true)
        end,.2)
    end,true)
end
