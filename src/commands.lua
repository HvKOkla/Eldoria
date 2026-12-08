-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

minetest.register_chatcommand("kit_pyrite", {
    description = "Get the Pyrite starter kit",
    func = function(name)
        local player = minetest.get_player_by_name(name)
        if not player then return end
        
        local inv = player:get_inventory()
        
        inv:add_item("main", "eldoria:pyrite_pickaxe")
        inv:add_item("main", "eldoria:pyrite_sword")
        inv:add_item("main", "eldoria:pyrite_block 10")
        
        minetest.sound_play("default_item_smoke", {to_player = name, gain = 1.0})
        
        return true, "✨ Pyrite kit added to your inventory!"
    end,
})

minetest.register_chatcommand("shield", {
    description = "Give yourself a 50 point shield (for testing)",
    func = function(name)
        local player = minetest.get_player_by_name(name)
        if not player then return end
        
        -- On utilise l'API qu'on a créée !
        eldoria.add_shield(player, 50)
        
        minetest.sound_play("default_item_smoke", {to_player = name, gain = 1.0})
        return true, "🛡️ Shield activated! (50 points)"
    end,
})

minetest.register_chatcommand("clear_shield", {
    description = "Remove all your shield (for testing)",
    func = function(name)
        local player = minetest.get_player_by_name(name)
        if not player then return end
        
        
        eldoria.remove_shield(player, 50)
        
        return true, "Shield cleared."
    end,
})