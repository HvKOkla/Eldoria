
minetest.register_craft({
    type = "cooking",
    output = "eldoria:echo_crystal",
    recipe = "eldoria:echo_ore",
    cooktime = 10,
})


minetest.register_craft({
    output = "eldoria:echo_block",
    recipe = {
        {"eldoria:echo_crystal", "eldoria:echo_crystal", "eldoria:echo_crystal"},
        {"eldoria:echo_crystal", "eldoria:echo_crystal", "eldoria:echo_crystal"},
        {"eldoria:echo_crystal", "eldoria:echo_crystal", "eldoria:echo_crystal"},
    }
})


minetest.register_craft({
    output = "eldoria:echo_pickaxe",
    recipe = {
        {"eldoria:echo_crystal", "eldoria:echo_crystal", "eldoria:echo_crystal"},
        {"", "default:stick", ""},
        {"", "default:stick", ""},
    }
})


minetest.register_craft({
    output = "eldoria:echo_sword",
    recipe = {
        {"eldoria:echo_crystal"},
        {"eldoria:echo_crystal"},
        {"default:stick"},
    }
})