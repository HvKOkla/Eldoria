-- Eldoria - Copyright (C) 2026 HvK_Okla
-- This file is part of Eldoria, licensed under the GNU GPLv3.
-- See the LICENSE file for more information.

local modpath = minetest.get_modpath("eldoria")
local config = dofile(modpath .. "/src/config.lua")

eldoria = eldoria or {}
eldoria.config = config

dofile(modpath .. "/src/api.lua")
dofile(modpath .. "/src/nodes.lua")
dofile(modpath .. "/src/tools.lua")
dofile(modpath .. "/src/crafting.lua")
dofile(modpath .. "/src/commands.lua")
dofile(modpath .. "/src/hud.lua")