#!/usr/bin/env bash
# Step 15: syncing iTerm2 settings between Macs. This script prints the steps.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Syncing iTerm2 settings"

info "iTerm2 can load its settings from a folder you choose, for example a"
info "folder in iCloud Drive or a private git repository."
info ""
info "To turn it on:"
info "  Settings > General > Settings, then Load settings from a custom folder or URL."
info "  Choose an empty folder. iTerm2 writes its settings there when it quits."
info ""
info "What the folder holds:"
info "  com.googlecode.iterm2.plist, the main settings file"
info "  DynamicProfiles, the profiles from step 5"
info "  Snippets, notes and session icon settings, if you use them"
info ""
info "What must stay out of a public repository:"
info "  The plist can hold window titles, working folders, host names and"
info "  command history. Read docs/privacy-checklist.md before you commit it."
info "  Never commit the folder if it holds a token, a key or a .env file."
info ""
info "This repository does not sync the folder for you. It only ships the"
info "Dynamic Profiles and colour presets, which are safe to publish."
