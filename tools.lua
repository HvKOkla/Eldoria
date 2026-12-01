
minetest.register_craftitem("eldoria:echo_crystal", {
    description = "Echo Crystal",
    inventory_image = "default_mese_crystal.png^[colorize:#00FFFF:200",
})


minetest.register_tool("eldoria:echo_pickaxe", {
    description = "Echo Pickaxe",
    inventory_image = "default_tool_mesepick.png^[colorize:#00FFFF:200",
    tool_capabilities = {
        full_punch_interval = 0.5,
        max_drop_level = 1,
        groupcaps = {
            cracky = {times = {[1] = 0.8, [2] = 0.4, [3] = 0.2}, uses = 500, maxlevel = 3},
        },
    },
})


minetest.register_tool("eldoria:echo_sword", {
    description = "Echo Sword",
    inventory_image = "default_tool_mesepick.png^[colorize:#00FFFF:200",
    tool_capabilities = {
        full_punch_interval = 0.8,
        max_drop_level = 1,
        groupcaps = {
            snappy = {times = {[1] = 0.5, [2] = 0.2, [3] = 0.1}, uses = 100, maxlevel = 1},
        },
        damage_groups = {fleshy = 4},
    },
})