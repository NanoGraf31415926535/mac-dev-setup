#!/usr/bin/env bash
# Step 13: a small set of macOS defaults. Each one can be undone.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "macOS defaults"

revert=0
if [[ "${1:-}" == "--revert" ]]; then
  revert=1
fi

apply() {
  local domain="$1" key="$2" type="$3" value="$4" label="$5"
  info "  $label"
  if [[ "$revert" == "1" ]]; then
    run defaults delete "$domain" "$key" 2>/dev/null || true
  else
    run defaults write "$domain" "$key" "-$type" "$value"
  fi
}

if [[ "$revert" == "1" ]]; then
  info "Removing these keys, which returns each setting to the macOS default:"
else
  info "Setting these keys:"
fi

apply NSGlobalDomain AppleShowAllExtensions bool true "show all file extensions"
apply NSGlobalDomain KeyRepeat int 2 "faster key repeat"
apply NSGlobalDomain InitialKeyRepeat int 15 "shorter delay before key repeat"
apply com.apple.finder AppleShowAllFiles bool true "show hidden files in Finder"
apply com.apple.finder ShowPathbar bool true "show the path bar in Finder"
apply com.apple.finder FXPreferredViewStyle string Nlsv "use list view in Finder"
apply com.apple.dock autohide bool true "hide the Dock until you point at it"
apply com.apple.screencapture location string "$HOME/Desktop" "save screenshots to the Desktop"
apply com.apple.screencapture type string png "save screenshots as PNG"

info ""
info "Undo one setting: defaults delete <domain> <key>"
info "Undo all of them: ./scripts/13-macos-defaults.sh --revert"

if confirm "Restart Finder, Dock and the menu bar so the changes show?"; then
  run killall Finder || true
  run killall Dock || true
  run killall SystemUIServer || true
fi
