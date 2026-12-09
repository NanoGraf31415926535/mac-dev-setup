#!/usr/bin/env bash
# Step 16: updates, cleanup and a dotfile backup.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Maintenance"

brew_path="$(brew_bin)"
[[ -x "$brew_path" ]] || die "Homebrew is missing. Run step 3 first."

run "$brew_path" update

if confirm "Upgrade all Homebrew packages now?"; then
  run "$brew_path" upgrade
fi

run "$brew_path" cleanup --prune=all

info ""
info "Outdated packages: brew outdated"
info "macOS updates: softwareupdate --list"
info "iTerm2 updates: iTerm2 > Check for Updates, or brew upgrade --cask iterm2"

targets=()
for path in "$HOME/.zshrc" "$HOME/.zprofile" "$HOME/.gitconfig" "$HOME/.gitignore_global" "$CONFIG_DIR" "$HOME/.ssh/config"; do
  if [[ -e "$path" ]]; then
    targets+=("$path")
  fi
done

if (( ${#targets[@]} == 0 )); then
  warn "No dotfiles found to back up."
  exit 0
fi

archive="$BACKUP_DIR/dotfiles-$RUN_ID.tar.gz"
if [[ "$DRY_RUN" == "1" ]]; then
  printf 'dry run: would write %s\n' "$archive"
  exit 0
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$archive" "${targets[@]}"
info ""
info "Backed up dotfiles to $archive"
info "Restore one file: tar -xzf \"$archive\" -C \"$HOME\""
