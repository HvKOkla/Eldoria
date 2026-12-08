-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

minetest.register_node("eldoria:pyrite_ore", {
    description = "Pyrite Ore",
    tiles = {"default_stone.png^[colorize:#FFD700:150"},
    groups = {cracky = 2, stone = 1},
    drop = "eldoria:pyrite_crystal",
})

minetest.register_node("eldoria:pyrite_block", {
    description = "Pyrite Block",
    tiles = {"default_mese_block.png^[colorize:#FFD700:200"},
    groups = {cracky = 2, stone = 2},
    light_source = 10,
})

minetest.register_ore({
    ore_type = "scatter",
    ore = "eldoria:pyrite_ore",
    wherein = "default:stone",
    clustermin = 2,         
    clustermax = 4,
    chance = 500,         
    minheight = -31000,     
    maxheight = -500,       
    biomes = {"underground"}, 
})