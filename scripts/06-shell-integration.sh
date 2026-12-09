#!/usr/bin/env bash
# Step 6: install or remove iTerm2 shell integration for zsh.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "iTerm2 shell integration"

target="$HOME/.iterm2_shell_integration.zsh"
marker="mac-dev-setup shell integration"

if [[ "${1:-}" == "--remove" ]]; then
  remove_block "$HOME/.zshrc" "$marker"
  if [[ -f "$target" ]]; then
    backup_file "$target"
    run rm -f "$target"
  fi
  info "Removed. Open a new terminal window."
  exit 0
fi

if [[ -f "$target" ]]; then
  info "Already downloaded: $target"
else
  run curl -fsSL https://iterm2.com/shell_integration/zsh -o "$target"
fi

# shellcheck disable=SC2016
append_block "$HOME/.zshrc" "$marker" 'if [[ -f "$HOME/.iterm2_shell_integration.zsh" ]]; then
  source "$HOME/.iterm2_shell_integration.zsh"
fi'

info ""
info "Verify: open a new terminal window."
info "A small blue triangle appears at the left of each prompt."
info "The return code of the last command shows when you right click the triangle."
info ""
info "Remove with: ./scripts/06-shell-integration.sh --remove"
