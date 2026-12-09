#!/usr/bin/env bash
# Step 4: install iTerm2 and the Nerd Font.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "iTerm2 and the Nerd Font"

brew_path="$(brew_bin)"
[[ -x "$brew_path" ]] || die "Homebrew is missing. Run step 3 first."

if [[ -d /Applications/iTerm.app ]]; then
  info "iTerm2 is installed."
else
  run "$brew_path" install --cask iterm2
fi

run "$brew_path" install --cask font-meslo-lg-nerd-font

info ""
info "Updates:"
info "  In the app: iTerm2 > Check for Updates."
info "  With Homebrew: brew upgrade --cask iterm2"
info ""
info "Verify:"
info "  ls -d /Applications/iTerm.app"
info "  system_profiler SPFontsDataType | grep -i meslo"
info ""
info "The font is installed, but iTerm2 does not use it until you pick it."
info "Settings > Profiles > Text > Font, then choose MesloLG Nerd Font."
info "Step 5 installs the profiles. The font choice is on the manual check list,"
info "because the PostScript name differs between Nerd Fonts releases."
