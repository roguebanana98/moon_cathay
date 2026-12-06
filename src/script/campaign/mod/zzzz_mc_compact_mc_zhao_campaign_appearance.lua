local function mc_qa_character(ctx,label)
    out("[MC_QA_CHARACTER] "..label)
    return ctx:character()
end
-- Bind existing and newly created Moon Zhao characters to their approved art set.
-- Native art-set ancillary junctions retain foot/horse/Longma uniforms.
-- No character creation, inventory, skill, stat or CB registration operations.
local FACTION = "mixer_emp_vaults_gigasdongo"
local SUBTYPE = "mc_mooncourt_lord"
local ART = "mc_mooncourt_lord_art"
local ART_MALE = "mc_mooncourt_lord_art_male"
local applied, pending = {}, {}

local function valid(value) return value and not value:is_null_interface() end
local function supported()
    local key = cm:get_campaign_name()
    return key == "main_warhammer" or key == "cr_combi_expanded"
end
local function eligible(character)
    return supported() and valid(character) and character:character_subtype(SUBTYPE)
        and not character:is_wounded() and valid(character:faction())
        and character:faction():name() == FACTION
end
local function bind(character, refresh)
    if not eligible(character) then return end
    local cqi = character:command_queue_index()
    if applied[cqi] and not refresh then return end
    local art=character:is_male() and ART_MALE or ART
    cm:add_character_model_override(character, art)
    applied[cqi] = true
    out("[mc_zhao_appearance] Bound " .. tostring(cqi) .. " to " .. art)
end
local function scan(faction)
    if not supported() or not valid(faction) or faction:name() ~= FACTION then return end
    local characters = faction:character_list()
    for i = 0, characters:num_items() - 1 do bind(characters:item_at(i), false) end
end
cm:add_first_tick_callback(function()
    if not supported() then return end
    -- After the existing v36 skill/mount refresh; no new-game-only guard.
    cm:callback(function() scan(cm:get_faction(FACTION)) end, 1.5)
end)
core:add_listener("mc_compact_mc_zhao_appearance_turn", "FactionTurnStart", true,
    function(context) scan(context:faction()) end, true)
for _, event in ipairs({"CharacterCreated", "CharacterRecruited",
    "CharacterFactionChangeEvent", "CharacterConvalescedOrKilled"                     }) do
    core:add_listener("mc_compact_mc_zhao_appearance_" .. event, event,
        function(context) return eligible(mc_qa_character(context,"zzzz_mc_compact_mc_zhao_campaign_appearance.lua:44")) end,
        function(context)
            local cqi = mc_qa_character(context,"zzzz_mc_compact_mc_zhao_campaign_appearance.lua:46"):command_queue_index()
            if pending[cqi] then return end
            pending[cqi] = true
            cm:callback(function()
                pending[cqi] = nil
                bind(cm:get_character_by_cqi(cqi), true)
            end, 0.2)
        end, true)
end
