#!/usr/bin/env bash
# Step 17: remove what this repository installed.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Reset and uninstall"

info "This removes the files and settings that this repository added."
info "It does not remove Homebrew, and it does not remove packages for you."
info "Everything it removes is copied to $BACKUP_ROOT first."

confirm "Continue?" || die "stopped. Nothing changed."

require_iterm_quit

for name in 00-base.json 10-dark.json 20-light.json 30-hotkey.json; do
  target="$ITERM_PROFILES/$name"
  if [[ -f "$target" ]]; then
    backup_file "$target"
    run rm -f "$target"
    info "removed $target"
  fi
done

remove_block "$HOME/.zshrc" "mac-dev-setup shell integration"
remove_block "$HOME/.zshrc" "mac-dev-setup shell"
remove_block "$HOME/.zprofile" "mac-dev-setup path"

if [[ -f "$HOME/.iterm2_shell_integration.zsh" ]]; then
  backup_file "$HOME/.iterm2_shell_integration.zsh"
  run rm -f "$HOME/.iterm2_shell_integration.zsh"
  info "removed the shell integration file"
fi

if [[ -d "$CONFIG_DIR" ]]; then
  backup_file "$CONFIG_DIR"
  run rm -rf "$CONFIG_DIR"
  info "removed $CONFIG_DIR"
fi

info ""
info "Still on this Mac, remove them by hand if you want:"
info "  git config --global --unset <key>     for each git setting from step 9"
info "  brew uninstall --cask iterm2"
info "  brew uninstall --cask font-meslo-lg-nerd-font"
info "  brew uninstall <formula>              for each package you no longer want"
info "  defaults delete <domain> <key>        for each setting from step 13"
info ""
info "Backups from this run: $BACKUP_DIR"
