-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

minetest.register_craft({
    type = "cooking",
    output = "eldoria:pyrite_crystal",
    recipe = "eldoria:pyrite_ore",
    cooktime = 10,
})


minetest.register_craft({
    output = "eldoria:pyrite_block",
    recipe = {
        {"eldoria:pyrite_crystal", "eldoria:pyrite_crystal", "eldoria:pyrite_crystal"},
        {"eldoria:pyrite_crystal", "eldoria:pyrite_crystal", "eldoria:pyrite_crystal"},
        {"eldoria:pyrite_crystal", "eldoria:pyrite_crystal", "eldoria:pyrite_crystal"},
    }
})


minetest.register_craft({
    output = "eldoria:pyrite_pickaxe",
    recipe = {
        {"eldoria:pyrite_crystal", "eldoria:pyrite_crystal", "eldoria:pyrite_crystal"},
        {"", "default:stick", ""},
        {"", "default:stick", ""},
    }
})


minetest.register_craft({
    output = "eldoria:pyrite_sword",
    recipe = {
        {"eldoria:pyrite_crystal"},
        {"eldoria:pyrite_crystal"},
        {"default:stick"},
    }
})