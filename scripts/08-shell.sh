#!/usr/bin/env bash
# Step 8: install the modular zsh configuration.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Shell setup"

run mkdir -p "$CONFIG_DIR"

for module in paths aliases functions prompt completions; do
  src="$REPO_ROOT/dotfiles/zsh/$module.zsh"
  dest="$CONFIG_DIR/$module.zsh"
  [[ -f "$src" ]] || die "missing $src"
  if [[ -f "$dest" ]]; then
    backup_file "$dest"
  fi
  run cp "$src" "$dest"
  info "installed $dest"
done

# shellcheck disable=SC2016
append_block "$HOME/.zshrc" "mac-dev-setup shell" 'for f in "$HOME/.config/mac-dev-setup/"*.zsh; do
  [[ -r "$f" ]] && source "$f"
done'

brew_prefix="$(detect_brew_prefix)"
append_block "$HOME/.zprofile" "mac-dev-setup path" "eval \"\$($brew_prefix/bin/brew shellenv)\""

info ""
info "Your own ~/.zshrc and ~/.zprofile are kept. This step adds one marked block to each."
info "Verify: open a new terminal window, then run:"
info "  echo \$PATH"
info "  alias ll"
info "  type mkcd"
info ""
info "To remove the blocks: ./scripts/17-uninstall.sh"
