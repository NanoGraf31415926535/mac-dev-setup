#!/usr/bin/env bash
# Step 12: VS Code settings and extensions.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Editors"

if ! have code; then
  if [[ "$DRY_RUN" == "1" ]]; then
    info "dry run: the code command is missing. A real run would stop here."
    exit 0
  fi
  die "the code command is missing. Install Visual Studio Code, open it once, then run: Shell Command: Install 'code' command in PATH"
fi

settings_dir="$HOME/Library/Application Support/Code/User"
run mkdir -p "$settings_dir"

src="$REPO_ROOT/dotfiles/vscode/settings.json"
[[ -f "$src" ]] || die "missing $src"
if [[ -f "$settings_dir/settings.json" ]]; then
  backup_file "$settings_dir/settings.json"
fi
run cp "$src" "$settings_dir/settings.json"

list="$REPO_ROOT/dotfiles/vscode/extensions.txt"
[[ -f "$list" ]] || die "missing $list"

while IFS= read -r ext; do
  if [[ -z "$ext" || "$ext" == \#* ]]; then
    continue
  fi
  run code --install-extension "$ext" --force
done <"$list"

info ""
info "Verify: code --list-extensions"
info "The settings file is at: $settings_dir/settings.json"
info "Your previous settings file, if there was one, is in $BACKUP_DIR."
