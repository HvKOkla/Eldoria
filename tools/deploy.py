# Copyright 2026 HvK_Okla
# Licensed under the Apache License, Version 2.0
# See the LICENSE file in the tools/ directory for details.

import subprocess
import sys
import os


GREEN = "\033[92m"
RED = "\033[91m"
YELLOW = "\033[93m"
RESET = "\033[0m"

def run_command(command, cwd=None):
    try:
        result = subprocess.run(command, cwd=cwd, shell=True, check=True, text=True, capture_output=True)
        return True, result.stdout
    except subprocess.CalledProcessError as e:
        return False, e.stderr

def main():
    base_path = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
    print(f"Starting deployment process for Eldoria...\n")

    
    print("--- STEP 1: Verifying mod integrity ---")
    check_script = os.path.join(base_path, "tools", "check_mod.py")
    if os.path.exists(check_script):
        success, output = run_command(f"py {check_script}", cwd=base_path)
        print(output)
        if not success:
            print(f"{RED}[ERROR] Deployment aborted: Check script found errors.{RESET}")
            sys.exit(1)
    else:
        print(f"{YELLOW}[WARNING] check_mod.py not found. Skipping verification.{RESET}")

    
    print("\n--- STEP 2: Git Commit ---")
    commit_msg = input(f"{YELLOW}Enter your commit message (or press Enter for default): {RESET}")
    if not commit_msg.strip():
        commit_msg = "chore: auto-deploy update"

 
    print(f"\nStaging and committing files...")
    run_command("git add .", cwd=base_path)
    success, output = run_command(f'git commit -m "{commit_msg}"', cwd=base_path)
    
    if not success:
        if "nothing to commit" in output:
            print(f"{YELLOW}[WARNING] Nothing new to commit. Working tree clean.{RESET}")
        else:
            print(f"{RED}[ERROR] Commit failed:\n{output}{RESET}")
            sys.exit(1)
    else:
        print(f"{GREEN}[SUCCESS] Commit successful.{RESET}")

    
    print(f"\nPushing to Codeberg (origin)...")
    success, output = run_command("git push origin main", cwd=base_path)
    
    
    if not success and "Credentials are incorrect" in output:
        print(f"{YELLOW}[WARNING] Codeberg auth bug detected. Retrying...{RESET}")
        success, output = run_command("git push origin main", cwd=base_path)
        
    if not success:
        print(f"{RED}[ERROR] Push to Codeberg failed:\n{output}{RESET}")
        sys.exit(1)
    print(f"{GREEN}[SUCCESS] Successfully pushed to Codeberg.{RESET}")

    
    print(f"\nUpdating GitHub mirror...")
    mirror_path = os.path.join(os.path.expanduser("~"), "Projets", "Eldoria.git")
    
    if os.path.exists(mirror_path):
        run_command("git fetch -p origin", cwd=mirror_path)
        success, output = run_command("git push --mirror", cwd=mirror_path)
        if not success:
            print(f"{RED}[ERROR] Mirror push failed:\n{output}{RESET}")
            sys.exit(1)
        print(f"{GREEN}[SUCCESS] GitHub mirror updated successfully.{RESET}")
    else:
        print(f"{YELLOW}[WARNING] Mirror repository not found at {mirror_path}. Skipping.{RESET}")

    print(f"\n{GREEN}[SUCCESS] Deployment complete! Eldoria is up to date everywhere.{RESET}")

if __name__ == "__main__":
    main()