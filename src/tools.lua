-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

minetest.register_craftitem("eldoria:pyrite_crystal", {
    description = "Pyrite Crystal",
    inventory_image = "default_mese_crystal.png^[colorize:#FFD700:200",
})

minetest.register_tool("eldoria:pyrite_pickaxe", {
    description = "Pyrite Pickaxe",
    inventory_image = "default_tool_mesepick.png^[colorize:#FFD700:200",
    tool_capabilities = {
        full_punch_interval = 0.5,
        max_drop_level = 3,
        groupcaps = {
            cracky = {times = {[1] = 0.8, [2] = 0.4, [3] = 0.2}, uses = 500, maxlevel = 3},
        },
    },
})

minetest.register_tool("eldoria:pyrite_sword", {
    description = "Pyrite Sword",
    inventory_image = "default_tool_mesepick.png^[colorize:#FFD700:200", 
    tool_capabilities = {
        full_punch_interval = 0.8,
        max_drop_level = 1,
        groupcaps = {
            fleshy = {times = {[1] = 0.5, [2] = 0.2, [3] = 0.1}, uses = 500, maxlevel = 3},
        },
        damage_groups = {fleshy = 6}, 
    },
})