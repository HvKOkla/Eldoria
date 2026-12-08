-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

eldoria = eldoria or {}
eldoria.players = eldoria.players or {}


minetest.register_on_joinplayer(function(player)
    local name = player:get_player_name()
    if not eldoria.players[name] then
        eldoria.players[name] = {
            shield = 0,
            max_shield = 50,
        }
    end
end)


minetest.register_on_leaveplayer(function(player)
    local name = player:get_player_name()
    eldoria.players[name] = nil
end)

-- 3. FONCTION API : Ajouter du bouclier
function eldoria.add_shield(player, amount)
    local name = player:get_player_name()
    if not eldoria.players[name] then return end
    
    local p_data = eldoria.players[name]
    p_data.shield = math.min(p_data.shield + amount, p_data.max_shield)
end


function eldoria.remove_shield(player, amount)
    local name = player:get_player_name()
    if not eldoria.players[name] then return end
    
    local p_data = eldoria.players[name]
    p_data.shield = math.max(p_data.shield - amount, 0)
end


function eldoria.get_shield(player)
    local name = player:get_player_name()
    if not eldoria.players[name] then return 0 end
    return eldoria.players[name].shield
end


minetest.register_on_punchplayer(function(player, hitter, time_from_last_punch, tool_capabilities, dir, damage)
    local name = player:get_player_name()
    if not eldoria.players[name] then return end
    
    local p_data = eldoria.players[name]
    
    if p_data.shield > 0 then
        local damage_absorbed = math.min(p_data.shield, damage)
        eldoria.remove_shield(player, damage_absorbed)
        
        
        player:set_hp(player:get_hp() + damage) 
        
        
        local remaining_damage = damage - damage_absorbed
        if remaining_damage > 0 then
            player:set_hp(player:get_hp() - remaining_damage)
        end
        
        return true 
    end
end)