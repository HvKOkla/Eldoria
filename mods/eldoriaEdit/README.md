# 🛠️ eldoriaEdit

A lightweight, custom in-game map editor and schematic saver, bundled with the Eldoria modpack.

## Overview

`eldoriaEdit` is a minimalist alternative to heavy map editors like WorldEdit. It is designed specifically for building and saving structures (villages, arenas, custom POIs) to `.mts` schematic files.

It is included directly inside the `mods/` folder of Eldoria to ensure a seamless, plug-and-play experience for server owners and map makers.

## Commands

The commands are kept intentionally short to speed up the map-making process.

| Command | Description |
| :--- | :--- |
| `/1` | Sets **Position 1** to the block you are currently looking at. |
| `/2` | Sets **Position 2** to the block you are currently looking at. |
| `/s <name>` | Saves the selected area as `schematics/<name>.mts`. |
| `/p <name>` | Pastes the schematic `<name>.mts` at your current location. |

*Note: All commands require the `server` privilege.*

## 📂 How it works

1. Look at a block and type `/1`.
2. Look at another block (the opposite corner of your build) and type `/2`.
3. Type `/s my_awesome_house`.
4. The mod saves a file named `my_awesome_house.mts` in the `eldoria/schematics/` folder.
5. You can then use `/p my_awesome_house` to instantly paste it anywhere in the world.

## License

This tool is part of the Eldoria project and is licensed under the **GNU GPLv3**. See the root LICENSE file for more information.