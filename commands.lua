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