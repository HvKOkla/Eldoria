# Copyright 2026 HvK_Okla
# Licensed under the Apache License, Version 2.0
# See the LICENSE file in the tools/ directory for details.

import os
import re
import sys


GREEN = "\033[92m"
RED = "\033[91m"
RESET = "\033[0m"

def check_lua_files(base_path):
    print("Checking Lua files...")
    init_path = os.path.join(base_path, "init.lua")
    
    if not os.path.exists(init_path):
        print(f"{RED}ERROR: init.lua not found at the root.{RESET}")
        return False

    errors = 0
    with open(init_path, "r", encoding="utf-8") as f:
        content = f.read()
        
    # Look for all dofile(...) lines
    dofile_pattern = r'dofile\(minetest\.get_modpath\("eldoria"\)\s*\.\.\s*"([^"]+)"\)'
    matches = re.findall(dofile_pattern, content)
    
    for match in matches:
        file_path = os.path.join(base_path, match)
        if not os.path.exists(file_path):
            print(f"{RED}Missing Lua file: {match}{RESET}")
            errors += 1
        else:
            print(f"{GREEN}Found file: {match}{RESET}")
            
    return errors == 0

def check_textures(base_path):
    print("\nChecking textures...")
    textures_dir = os.path.join(base_path, "textures")
    src_dir = os.path.join(base_path, "src")
    
    if not os.path.exists(textures_dir):
        print(f"{RED}textures/ directory not found.{RESET}")
        return False

    available_textures = set(os.listdir(textures_dir))
    errors = 0

    
    for root, _, files in os.walk(src_dir):
        for file in files:
            if file.endswith(".lua"):
                with open(os.path.join(root, file), "r", encoding="utf-8") as f:
                    content = f.read()
                    # Find strings ending with .png
                    png_pattern = r'"([a-zA-Z0-9_\-]+\.png)"'
                    matches = re.findall(png_pattern, content)
                    
                    for png in matches:
                        # Ignore base textures (default_, gui_, etc.)
                        if png.startswith("default_") or png.startswith("gui_") or png.startswith("heart"):
                            continue
                            
                        if png not in available_textures:
                            print(f"{RED}❌ Missing texture in {file}: {png}{RESET}")
                            errors += 1
                        else:
                            print(f"{GREEN}✅ Found texture: {png}{RESET}")
                            
    return errors == 0

if __name__ == "__main__":
    base_path = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
    print(f"Analyzing Eldoria mod in: {base_path}\n")
    
    lua_ok = check_lua_files(base_path)
    tex_ok = check_textures(base_path)
    
    print("\n" + "="*40)
    if lua_ok and tex_ok:
        print(f"{GREEN}Everything is perfect! The mod is ready to be tested.{RESET}")
    else:
        print(f"{RED}Errors found. Please fix them before launching the game.{RESET}")