
local zones = {}
minetest.register_chatcommand("1", {
    description = "Set position 1",
    privs = {server = true},
    func = function(name)
        local player = minetest.get_player_by_name(name)
        local pos = minetest.get_pointed_thing_position(player:get_look_dir(), 10)
        if not zones[name] then zones[name] = {} end
        zones[name].p1 = pos
        return true, "Pos 1 set: " .. minetest.pos_to_string(pos)
    end,
})

minetest.register_chatcommand("2", {
    description = "Set position 2",
    privs = {server = true},
    func = function(name)
        local player = minetest.get_player_by_name(name)
        local pos = minetest.get_pointed_thing_position(player:get_look_dir(), 10)
        if not zones[name] then zones[name] = {} end
        zones[name].p2 = pos
        return true, "Pos 2 set: " .. minetest.pos_to_string(pos)
    end,
})


minetest.register_chatcommand("s", {
    description = "Save area to an mts file",
    privs = {server = true},
    func = function(name, param)
        if not zones[name] or not zones[name].p1 or not zones[name].p2 then
            return false, "Set /1 and /2 first"
        end
        
        if param == "" then
            return false, "Provide a name: /s village"
        end
        
        local filepath = minetest.get_modpath("eldoria") .. "/schematics/" .. param .. ".mts"
        minetest.create_schematic(zones[name].p1, zones[name].p2, nil, filepath)
        
        return true, "Saved: schematics/" .. param .. ".mts"
    end,
})


minetest.register_chatcommand("p", {
    description = "Paste saved schematic",
    privs = {server = true},
    func = function(name, param)
        if param == "" then
            return false, "Provide a name: /p village"
        end
        
        local player = minetest.get_player_by_name(name)
        local pos = player:get_pos()
        local filepath = minetest.get_modpath("eldoria") .. "/schematics/" .. param .. ".mts"
        
        if minetest.place_schematic(pos, filepath) then
            return true, "Pasted!"
        else
            return false, "File not found"
        end
    end,
})