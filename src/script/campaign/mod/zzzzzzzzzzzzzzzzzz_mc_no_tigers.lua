local CULTURE = "mc_aulorians"
local UNITS = {"mc_aul_wh3_cp1_cth_inf_iron_claw_guandao","mc_aul_wh3_cp1_cth_inf_iron_claw_guandao_summoned","mc_aul_wh3_cp1_cth_inf_stalkers_throwing_disc","mc_aul_wh3_cp1_cth_inf_tiger_warriors_dual_axe","wh3_cp1_cth_cha_bhashiva","wh3_cp1_cth_cha_clawspeaker_beasts","wh3_cp1_cth_cha_clawspeaker_life","wh3_cp1_cth_cha_clawspeaker_shadows","wh3_cp1_cth_cha_sawai","wh3_cp1_cth_inf_iron_claw_guandao","wh3_cp1_cth_inf_iron_claw_guandao_summoned","wh3_cp1_cth_inf_stalkers_throwing_disc","wh3_cp1_cth_inf_tiger_warriors_dual_axe"}
local TROOPS = {["mc_aul_wh3_cp1_cth_inf_iron_claw_guandao"]=true,["mc_aul_wh3_cp1_cth_inf_iron_claw_guandao_summoned"]=true,["mc_aul_wh3_cp1_cth_inf_stalkers_throwing_disc"]=true,["mc_aul_wh3_cp1_cth_inf_tiger_warriors_dual_axe"]=true,["wh3_cp1_cth_inf_iron_claw_guandao"]=true,["wh3_cp1_cth_inf_iron_claw_guandao_summoned"]=true,["wh3_cp1_cth_inf_stalkers_throwing_disc"]=true,["wh3_cp1_cth_inf_tiger_warriors_dual_axe"]=true}
local BUILDINGS = {"mc_af_tiger_den_01","mc_af_tiger_den_02","mc_af_tiger_den_03","wh3_cp1_cth_alchemist_tigers_1","wh3_cp1_cth_alchemist_tigers_2","wh3_cp1_cth_alchemist_tigers_3","wh3_cp1_cth_armoury_tigers_0","wh3_cp1_cth_armoury_tigers_1","wh3_cp1_cth_armoury_tigers_2","wh3_cp1_cth_bhashiva_settlement_major_1","wh3_cp1_cth_bhashiva_settlement_major_2","wh3_cp1_cth_bhashiva_settlement_major_3","wh3_cp1_cth_bhashiva_settlement_major_4","wh3_cp1_cth_bhashiva_settlement_major_5","wh3_cp1_cth_bhashiva_settlement_major_ruin","wh3_cp1_cth_bhashiva_settlement_minor_1","wh3_cp1_cth_bhashiva_settlement_minor_2","wh3_cp1_cth_bhashiva_settlement_minor_3","wh3_cp1_cth_bhashiva_settlement_minor_ruin","wh3_cp1_cth_defence_yang_tigers_1","wh3_cp1_cth_defence_yang_tigers_2","wh3_cp1_cth_defence_yang_tigers_3","wh3_cp1_cth_defence_yin_tigers_1","wh3_cp1_cth_defence_yin_tigers_2","wh3_cp1_cth_defence_yin_tigers_3","wh3_cp1_cth_den_tigers_1","wh3_cp1_cth_den_tigers_1_bhashiva","wh3_cp1_cth_den_tigers_2","wh3_cp1_cth_den_tigers_2_bhashiva","wh3_cp1_cth_den_tigers_3","wh3_cp1_cth_den_tigers_3_bhashiva","wh3_cp1_cth_foreign_slot_discovery_tigers_1","wh3_cp1_cth_foreign_slot_discovery_tigers_2","wh3_cp1_cth_foreign_slot_discovery_tigers_3","wh3_cp1_cth_gunpowder_tigers_1","wh3_cp1_cth_gunpowder_tigers_2","wh3_cp1_cth_gunpowder_tigers_3","wh3_cp1_cth_living_forge_tigers_1","wh3_cp1_cth_living_forge_tigers_2","wh3_cp1_cth_living_forge_tigers_3","wh3_cp1_cth_peasants_tigers_1","wh3_cp1_cth_peasants_tigers_2","wh3_cp1_cth_special_tiger_village_monument","wh3_cp1_cth_tiger_court_kamau_1","wh3_cp1_cth_tiger_court_kamau_yang_2","wh3_cp1_cth_tiger_court_kamau_yang_3","wh3_cp1_cth_tiger_court_kamau_yin_2","wh3_cp1_cth_tiger_court_kamau_yin_3","wh3_cp1_cth_tiger_court_thousand_gods_1","wh3_cp1_cth_tiger_court_thousand_gods_yang_2","wh3_cp1_cth_tiger_court_thousand_gods_yang_3","wh3_cp1_cth_tiger_court_thousand_gods_yin_2","wh3_cp1_cth_tiger_court_thousand_gods_yin_3","wh3_cp1_cth_tiger_court_white_tiger_1","wh3_cp1_cth_tiger_court_white_tiger_yang_2","wh3_cp1_cth_tiger_court_white_tiger_yang_3","wh3_cp1_cth_tiger_court_white_tiger_yin_2","wh3_cp1_cth_tiger_court_white_tiger_yin_3","wh3_cp1_cth_walls_minor_tigers_1","wh3_cp1_cth_walls_minor_tigers_2"}
local installed = {}
local scheduled = {}

local function valid(value) return value and not value:is_null_interface() end
local function eligible(faction)
    return valid(faction) and faction:culture() == CULTURE
end

local function restrict(faction)
    if not eligible(faction) then return end
    local name = faction:name()
    if installed[name] then return end
    for _, unit in ipairs(UNITS) do cm:add_event_restricted_unit_record_for_faction(unit, name) end
    for _, building in ipairs(BUILDINGS) do cm:add_event_restricted_building_record_for_faction(building, name) end
    installed[name] = true
end

local function remove_scripted_troops(force)
    if not valid(force) or not force:has_general() then return end
    local general = force:general_character()
    if not valid(general) or not eligible(general:faction()) then return end
    local counts = {}
    local units = force:unit_list()
    for i = 0, units:num_items() - 1 do
        local key = units:item_at(i):unit_key()
        if TROOPS[key] then counts[key] = (counts[key] or 0) + 1 end
    end
    local lookup = cm:char_lookup_str(general:command_queue_index())
    for key, count in pairs(counts) do
        for i = 1, count do cm:remove_unit_from_character(lookup, key) end
    end
end

local function enforce(faction)
    if not eligible(faction) then return end
    restrict(faction)
    local seen = {}
    local function visit(force)
        if not valid(force) then return end
        local cqi = force:command_queue_index()
        if seen[cqi] then return end
        seen[cqi] = true
        remove_scripted_troops(force)
    end
    local forces = faction:military_force_list()
    for i = 0, forces:num_items() - 1 do visit(forces:item_at(i)) end
    local regions = faction:region_list()
    for i = 0, regions:num_items() - 1 do
        local residence = regions:item_at(i):garrison_residence()
        if valid(residence) and residence:has_army() then visit(residence:military_force()) end
    end
end

local function schedule(faction)
    if not eligible(faction) then return end
    local name = faction:name()
    if scheduled[name] then return end
    scheduled[name] = true
    cm:callback(function()
        scheduled[name] = nil
        enforce(cm:get_faction(name))
    end, 0.2)
end

local function initialize()
    local factions = cm:model():world():faction_list()
    for i = 0, factions:num_items() - 1 do enforce(factions:item_at(i)) end
end

if rawget(_G, "MC_NO_TIGERS_TEST") then
    return {eligible=eligible,restrict=restrict,enforce=enforce,schedule=schedule,
        initialize=initialize,units=UNITS,troops=TROOPS,buildings=BUILDINGS}
end

cm:add_first_tick_callback(function() cm:callback(initialize, 0.5) end)
core:add_listener("mc_no_tigers_turn", "FactionTurnStart", function(context)
    return eligible(context:faction())
end, function(context) schedule(context:faction()) end, true)
for _, event in ipairs({"UnitTrained"}) do
    core:add_listener("mc_no_tigers_" .. event, event, function(context)
        return eligible(context:unit():faction())
    end, function(context) schedule(context:unit():faction()) end, true)
end
core:add_listener("mc_no_tigers_region", "RegionFactionChangeEvent", function(context)
    return eligible(context:region():owning_faction())
end, function(context) schedule(context:region():owning_faction()) end, true)
core:add_listener("mc_no_tigers_garrison", "RegionTurnStart", function(context)
    return eligible(context:region():owning_faction())
end, function(context) schedule(context:region():owning_faction()) end, true)
core:add_listener("mc_no_tigers_UnitCreated", "UnitCreated", true, function()
    if scheduled.__all then return end
    scheduled.__all = true
    cm:callback(function()
        scheduled.__all = nil
        initialize()
    end, 0.2)
end, true)

--                                                                                  