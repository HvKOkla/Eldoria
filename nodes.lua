
minetest.register_node("eldoria:echo_ore", {
    description = "Echo Ore",
    tiles = {"default_stone.png^[colorize:#00FFFF:150"},
    groups = {cracky = 2, stone = 1},
    drop = "eldoria:echo_crystal",
})


minetest.register_node("eldoria:echo_block", {
    description = "Echo Crystal Block",
    tiles = {"default_mese_block.png^[colorize:#00FFFF:200"},
    groups = {cracky = 1, stone = 2},
    light_source = 10,
})


minetest.register_ore({
    ore_type = "scatter",
    ore = "eldoria:echo_ore",
    wherein = "default:stone",
    clustermin = 3,
    clustermax = 6,
    chance = 50,
    minheight = -31000,
    maxheight = -100,
})