#!/usr/bin/env bash
# Step 5: install the Dynamic Profiles.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "iTerm2 profiles and colours"

require_iterm_quit

src="$REPO_ROOT/iterm2/dynamic-profiles"
[[ -d "$src" ]] || die "missing folder $src"

run mkdir -p "$ITERM_PROFILES"

for file in "$src"/*.json; do
  name="$(basename "$file")"
  target="$ITERM_PROFILES/$name"
  if [[ -f "$target" ]]; then
    backup_file "$target"
  fi
  run cp "$file" "$target"
  if [[ "$DRY_RUN" != "1" ]]; then
    plutil -lint "$target" >/dev/null || die "$name is not a valid property list"
  fi
  info "installed $name"
done

info ""
info "Verify: open iTerm2, then Settings > Profiles."
info "Four profiles appear with the Dynamic tag:"
info "  mac-dev-setup Base, mac-dev-setup Dark, mac-dev-setup Light, mac-dev-setup Hotkey"
info ""
info "Make one the default: Settings > Profiles > Other Actions > Set as Default."
info "Colour presets are in iterm2/colors. Import them with"
info "Settings > Profiles > Colors > Color Presets > Import."
