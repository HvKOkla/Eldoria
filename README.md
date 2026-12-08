
**Eldoria** is an evolving mod for [Luanti](https://www.luanti.org/) (formerly Minetest) that blends the classic blocky survival of *Minecraft* with the fast-paced, modern action of *Fortnite*.

> ⚠️ **Status: Alpha (v0.2.0)**
> This mod is currently in active development. The core systems (API, HUD, Shield) are functional, but textures are placeholders and features are subject to change.

## Current Features

* **Pyrite Ore**: A rare ore that generates deep underground.
* **Pyrite Crystal**: Obtained by smelting the ore. It serves as the core crafting material.
* **Pyrite Block**: A decorative, light-emitting block for your builds.
* **Pyrite Combat & Tools**:
  * *Pickaxe*: Extremely fast, built for quick resource gathering.
  * *Sword*: A high-damage weapon designed for rapid strikes.
* **Modern HUD**: A custom Heads-Up Display featuring a dynamic Health bar and a Fortnite-style Shield system. 
* **Developer API**: A clean Lua API allowing other mods to interact with the Eldoria systems. See [API.md](API.md) for more details.
* **Instant Kits**: Drop into the action quickly with the `/kit_pyrite` command!
* **Built-in Map Editor (`eldoriaEdit`)**: A lightweight, custom in-game tool (included in `mods/`) to easily select, save, and paste structures (`.mts` schematics) for map making.

## 🚧 Planned Features (Roadmap)

Here is what is coming next to Eldoria:
- [ ] **Custom Textures**: Unique 16x16 pixel art for ores, tools, and blocks (replacing the default colored textures).
- [ ] **HUD Textures**: Custom UI images for the health and shield bars.
- [ ] **Minimap**: A custom minimap integrated into the HUD.
- [ ] **Armor Set**: A full Pyrite armor set with unique properties.

## Installation

1. Download the contents of this repository.
2. Extract the folder and ensure it is named `eldoria`.
3. Place this folder into the `mods` directory of your Luanti installation.
4. Launch the game, select your world, go to "Select Mods", and enable **Eldoria**.

## 📜 Crafting Recipes

* **Pyrite Crystal**: Cook Pyrite Ore in a furnace.
* **Pyrite Block**: 9 Pyrite Crystals.
* **Pyrite Pickaxe**: 3 Pyrite Crystals + 2 Sticks.
* **Pyrite Sword**: 2 Pyrite Crystals + 1 Stick.

## 💻 Commands

* `/kit_pyrite` : Instantly receive the complete Pyrite starter kit (Sword, Pickaxe, and Blocks). 
* `/shield` : Gives the player 50 shield points (for testing purposes).
* `/clear_shield` : Removes all shield points (for testing purposes).

## 📚 Documentation

* [Developer API](API.md) — Learn how to interact with Eldoria's shield system.

## 📄 License

This project uses a dual-licensing model:
*   **Source Code:** Licensed under the **GNU GPLv3** (see [LICENSE](LICENSE)).
*   **Assets (Textures/Sounds):** Licensed under **CC BY-NC-SA 4.0** for the Luanti community. Commercial use requires a paid license. See [ASSETS_LICENSE.md](ASSETS_LICENSE.md) for details.
*   ** The Python scripts in this directory are licensed under the Apache License 2.0.

Please also read our [AI Policy](AI_POLICY.md) regarding the use of this code for AI training.

## Author

Created by **HvK Okla**.