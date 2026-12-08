-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

local hud_ids = {}

local function update_hud(player)
    local name = player:get_player_name()
    
    
    local max_hp = eldoria.config.max_health
    local max_shield = eldoria.config.max_shield
    
    local hp = player:get_hp()
    local health_ratio = math.max(0, hp / max_hp)
    
    local shield = eldoria.get_shield(player)
    local shield_ratio = math.max(0, shield / max_shield)

    if not hud_ids[name] then
        hud_ids[name] = {}
        
        
        hud_ids[name].bg_hp = player:hud_add({
            hud_elem_type = "image",
            position = {x = 0.0, y = 1.0}, 
            offset = {x = 30, y = -50}, -- Un peu plus haut
            text = eldoria.config.hud_health_bg, -- Utilise la config
            scale = {x = 1, y = 0.5}, 
            alignment = {x = 1, y = 0},
            z_index = 1,
        })
        
        hud_ids[name].fill_hp = player:hud_add({
            hud_elem_type = "image",
            position = {x = 0.0, y = 1.0},
            offset = {x = 30, y = -50},
            text = eldoria.config.hud_health_fill, -- Utilise la config
            scale = {x = 1 * health_ratio, y = 0.5},
            alignment = {x = 1, y = 0},
            z_index = 2,
        })
        
        hud_ids[name].text_hp = player:hud_add({
            hud_elem_type = "text",
            position = {x = 0.0, y = 1.0},
            offset = {x = 50, y = -55},
            text = tostring(math.floor(hp)),
            number = 0xFFFFFF, 
            alignment = {x = 1, y = 0},
            z_index = 4,
        })
        
        
        hud_ids[name].bg_sh = player:hud_add({
            hud_elem_type = "image",
            position = {x = 0.0, y = 1.0},
            offset = {x = 140, y = -50}, 
            text = eldoria.config.hud_shield_bg, 
            scale = {x = 0.7, y = 0.5},
            alignment = {x = 1, y = 0},
            z_index = 1,
        })
        
        hud_ids[name].fill_sh = player:hud_add({
            hud_elem_type = "image",
            position = {x = 0.0, y = 1.0},
            offset = {x = 140, y = -50},
            text = eldoria.config.hud_shield_fill, -- Utilise la config
            scale = {x = 0.7 * shield_ratio, y = 0.5},
            alignment = {x = 1, y = 0},
            z_index = 2,
        })
        
        hud_ids[name].text_sh = player:hud_add({
            hud_elem_type = "text",
            position = {x = 0.0, y = 1.0},
            offset = {x = 160, y = -55},
            text = tostring(shield),
            number = 0xFFFFFF,
            alignment = {x = 1, y = 0},
            z_index = 4,
        })
    else
        
        player:hud_change(hud_ids[name].fill_hp, "scale", {x = 1 * health_ratio, y = 0.5})
        player:hud_change(hud_ids[name].text_hp, "text", tostring(math.floor(hp)))
        
        player:hud_change(hud_ids[name].fill_sh, "scale", {x = 0.7 * shield_ratio, y = 0.5})
        player:hud_change(hud_ids[name].text_sh, "text", tostring(shield))
    end
end

minetest.register_globalstep(function(dtime)
    for _, player in ipairs(minetest.get_connected_players()) do
        update_hud(player)
    end
end)