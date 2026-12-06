-- Name-only identities. No global localization override or force reconstruction.
local MAP = {
    ["wh3_cp1_cth_inf_iron_claw_guandao"] = "mc_aul_wh3_cp1_cth_inf_iron_claw_guandao",
    ["wh3_cp1_cth_inf_iron_claw_guandao_summoned"] = "mc_aul_wh3_cp1_cth_inf_iron_claw_guandao_summoned",
    ["wh3_cp1_cth_inf_stalkers_throwing_disc"] = "mc_aul_wh3_cp1_cth_inf_stalkers_throwing_disc",
    ["wh3_cp1_cth_inf_tiger_warriors_dual_axe"] = "mc_aul_wh3_cp1_cth_inf_tiger_warriors_dual_axe",
    ["wh3_cp1_cth_mon_celestial_lion_summoned"] = "mc_aul_wh3_cp1_cth_mon_celestial_lion_summoned",
    ["wh3_dlc24_cth_inf_dragon_guard_crossbowmen_ror"] = "mc_aul_wh3_dlc24_cth_inf_dragon_guard_crossbowmen_ror",
    ["wh3_dlc24_cth_inf_onyx_crowmen"] = "mc_aul_wh3_dlc24_cth_inf_onyx_crowmen",
    ["wh3_dlc24_cth_inf_onyx_crowmen_ror"] = "mc_aul_wh3_dlc24_cth_inf_onyx_crowmen_ror",
    ["wh3_dlc24_cth_mon_celestial_lion"] = "mc_aul_wh3_dlc24_cth_mon_celestial_lion",
    ["wh3_dlc24_cth_mon_great_moon_bird"] = "mc_aul_wh3_dlc24_cth_mon_great_moon_bird",
    ["wh3_dlc24_cth_mon_jade_lion"] = "mc_aul_wh3_dlc24_cth_mon_jade_lion",
    ["wh3_dlc24_cth_mon_jet_lion"] = "mc_aul_wh3_dlc24_cth_mon_jet_lion",
    ["wh3_dlc24_cth_veh_zhangu_war_drum"] = "mc_aul_wh3_dlc24_cth_veh_zhangu_war_drum",
    ["wh3_dlc24_cth_veh_zhangu_war_drum_ror"] = "mc_aul_wh3_dlc24_cth_veh_zhangu_war_drum_ror",
    ["wh3_main_cth_art_fire_rain_rocket_battery_0"] = "mc_aul_wh3_main_cth_art_fire_rain_rocket_battery_0",
    ["wh3_main_cth_art_grand_cannon_0"] = "mc_moon_grand_cannons",
    ["wh3_main_cth_cav_jade_lancers_0"] = "mc_moon_loyalist_lancers",
    ["wh3_main_cth_cav_jade_longma_riders_0"] = "mc_aul_wh3_main_cth_cav_jade_longma_riders_0",
    ["wh3_main_cth_cav_peasant_horsemen_0"] = "mc_aul_wh3_main_cth_cav_peasant_horsemen_0",
    ["wh3_main_cth_inf_ancestral_warriors_summoned_0"] = "mc_aul_wh3_main_cth_inf_ancestral_warriors_summoned_0",
    ["wh3_main_cth_inf_crane_gunners_0"] = "mc_aul_wh3_main_cth_inf_crane_gunners_0",
    ["wh3_main_cth_inf_dragon_guard_0"] = "mc_aul_wh3_main_cth_inf_dragon_guard_0",
    ["wh3_main_cth_inf_dragon_guard_crossbowmen_0"] = "mc_aul_wh3_main_cth_inf_dragon_guard_crossbowmen_0",
    ["wh3_main_cth_inf_grenadiers"] = "mc_aul_wh3_main_cth_inf_grenadiers",
    ["wh3_main_cth_inf_iron_hail_gunners_0"] = "mc_aul_wh3_main_cth_inf_iron_hail_gunners_0",
    ["wh3_main_cth_inf_jade_warrior_crossbowmen_0"] = "mc_aul_wh3_main_cth_inf_jade_warrior_crossbowmen_0",
    ["wh3_main_cth_inf_jade_warrior_crossbowmen_1"] = "mc_aul_wh3_main_cth_inf_jade_warrior_crossbowmen_1",
    ["wh3_main_cth_inf_jade_warriors_0"] = "mc_aul_wh3_main_cth_inf_jade_warriors_0",
    ["wh3_main_cth_inf_jade_warriors_1"] = "mc_aul_wh3_main_cth_inf_jade_warriors_1",
    ["wh3_main_cth_inf_peasant_archers_0"] = "mc_aul_wh3_main_cth_inf_peasant_archers_0",
    ["wh3_main_cth_inf_peasant_spearmen_1"] = "mc_aul_wh3_main_cth_inf_peasant_spearmen_1",
    ["wh3_main_cth_mon_terracotta_sentinel_0"] = "mc_aul_wh3_main_cth_mon_terracotta_sentinel_0",
    ["wh3_main_cth_veh_sky_junk_0"] = "mc_aul_wh3_main_cth_veh_sky_junk_0",
    ["wh3_main_cth_veh_sky_lantern_0"] = "mc_aul_wh3_main_cth_veh_sky_lantern_0",
    ["wh3_main_cth_veh_war_compass_0"] = "mc_aul_wh3_main_cth_veh_war_compass_0",
    ["wh3_twa06_cth_inf_dragon_guard_ror_0"] = "mc_aul_wh3_twa06_cth_inf_dragon_guard_ror_0",
    ["wh3_twa07_cth_cav_jade_longma_riders_ror_0"] = "mc_aul_wh3_twa07_cth_cav_jade_longma_riders_ror_0",
    ["wh3_twa08_cth_mon_terracotta_sentinel_0_ror"] = "mc_aul_wh3_twa08_cth_mon_terracotta_sentinel_0_ror",
    ["wh3_twa10_cth_inf_peasant_archers_ror"] = "mc_aul_wh3_twa10_cth_inf_peasant_archers_ror",
}
local CULTURE = "mc_aulorians"
local FACTION = "mixer_emp_vaults_gigasdongo"
local scheduled = false

local function eligible(faction)
    return faction and not faction:is_null_interface()
        and faction:name() == FACTION
end

local function convert_force(force)
    if not force or force:is_null_interface() then return end
    -- Reacquire the list after every upgrade: engine invalidates the old unit.
    for i = force:unit_list():num_items() - 1, 0, -1 do
        local unit = force:unit_list():item_at(i)
        local replacement = MAP[unit:unit_key()]
        if replacement then
            local strength = unit:percentage_proportion_of_full_strength() / 100
            local rank = unit:experience_level()
            local upgraded = cm:upgrade_unit(unit, replacement)
            if upgraded and not upgraded:is_null_interface() then
                -- Do not write HP when the engine preserved strength. In
                -- particular, a one-model monster's soldier count is not its HP.
                if math.abs(upgraded:percentage_proportion_of_full_strength() / 100 - strength) > 0.0001 then
                    cm:set_unit_hp_to_unary_of_maximum(upgraded, math.max(0, math.min(strength, 1)))
                end
                local current_rank = upgraded:experience_level()
                if current_rank < rank then cm:add_experience_to_unit(upgraded, rank - current_rank) end
            end
        end
    end
end

local function convert_owned_units()
    scheduled = false
    local faction = cm:get_faction(FACTION)
    if not eligible(faction) then return end
    local seen = {}
    local function visit(force)
        if force and not force:is_null_interface() and not seen[force:command_queue_index()] then
            seen[force:command_queue_index()] = true
            convert_force(force)
        end
    end
    local forces = faction:military_force_list()
    for i = 0, forces:num_items() - 1 do visit(forces:item_at(i)) end
    local fc = cm:model():world():caravans_system():faction_caravans(faction)
    if fc and not fc:is_null_interface() then
        for _, list in ipairs({fc:active_caravans(), fc:idle_caravans()}) do
            for i=0,list:num_items()-1 do visit(list:item_at(i):caravan_force()) end
        end
    end
    local regions = faction:region_list()
    for i = 0, regions:num_items() - 1 do
        local residence = regions:item_at(i):garrison_residence()
        if residence and not residence:is_null_interface() and residence:has_army() then
            visit(residence:military_force())
        end
    end
end

local function schedule()
    if scheduled then return end
    scheduled = true
    cm:callback(convert_owned_units, 0.5)
end

-- RoR unlock notifications refer to the private records already present in the
-- Aulorian DB pools. Never replenish, unlock or add units through this script.
cm:add_pre_first_tick_callback(function()
    if type(regiments_of_renown) ~= "table" then return end
    local original = regiments_of_renown["wh3_main_sc_cth_cathay"]
    if type(original) ~= "table" or regiments_of_renown["mc_sc_aulorians"] ~= nil then return end
    local names = {}
    for _, unit in ipairs(original) do
        if unit ~= "wh3_dlc24_cth_inf_onyx_crowmen_ror" then names[#names + 1] = MAP[unit] or unit end
    end
    regiments_of_renown["mc_sc_aulorians"] = names
end)
cm:add_first_tick_callback(schedule)
core:add_listener("mc_compact_mc_aulorian_names_turn", "FactionTurnStart", function(context)
    return eligible(context:faction())
end, schedule, true)
core:add_listener("mc_compact_mc_aulorian_names_unit", "UnitTrained", function(context)
    return eligible(context:unit():faction())
end, schedule, true)
core:add_listener("mc_compact_mc_aulorian_names_spawn", "UnitCreated", true, schedule, true)
core:add_listener("mc_compact_mc_aulorian_names_region", "RegionTurnStart", function(context)
    return eligible(context:region():owning_faction())
end, schedule, true)
core:add_listener("mc_compact_mc_aulorian_names_captured", "RegionFactionChangeEvent", function(context)
    return eligible(context:region():owning_faction())
end, schedule, true)

core:add_listener("mc_compact_mc_aulorian_names_caravan", "CaravanSpawned", function(ctx)
    local c=ctx:caravan()
    return c and not c:is_null_interface() and eligible(c:caravan_force():faction())
end, schedule, true)

--                                                            