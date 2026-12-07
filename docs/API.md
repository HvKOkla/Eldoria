
# Eldoria API Documentation

This document explains how other Luanti mods can interact with the internal systems of **Eldoria**.

## Global Namespace

All API functions are stored inside the global `eldoria` table.

## Shield System

Eldoria implements a custom Shield system that absorbs damage before the player's health. The shield acts as an extra layer of protection and is displayed on the custom HUD.

### `eldoria.add_shield(player, amount)`
Adds shield points to a player, up to their maximum shield limit (default is 50).
* **`player`** *(Object)*: The player object (`minetest.get_player_by_name`).
* **`amount`** *(Integer)*: The number of shield points to add.
* **Returns**: `nil`

**Example:**
```lua
-- Gives 25 shield points to the player
local player = minetest.get_player_by_name("HvK_Okla")
eldoria.add_shield(player, 25)
```

### `eldoria.remove_shield(player, amount)`
Removes shield points from a player. The shield value will not drop below 0.
* **`player`** *(Object)*: The player object.
* **`amount`** *(Integer)*: The number of shield points to remove.
* **Returns**: `nil`

**Example:**
```lua
-- Removes 10 shield points
eldoria.remove_shield(player, 10)
```

### `eldoria.get_shield(player)`
Retrieves the current shield value of a player.
* **`player`** *(Object)*: The player object.
* **Returns**: *(Integer)* The current shield points.

**Example:**
```lua
local current_shield = eldoria.get_shield(player)
minetest.chat_send_player(player:get_player_name(), "You currently have " .. current_shield .. " shield points.")
```

## 📦 Raw Data Structure

If you need to access the raw player data for advanced integrations, it is stored in the global table: 
`eldoria.players[<player_name>]`

**Structure:**
```lua
{
    shield = 0,       -- Current shield value (Integer)
    max_shield = 50,  -- Maximum shield capacity (Integer)
}
```

> ⚠️ **Note:** While you can read this table directly, it is highly recommended to use the API functions (`add_shield`, `remove_shield`) to ensure the HUD and game logic update correctly.
```