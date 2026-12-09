#!/usr/bin/env bash
# Step 7: the optional iTerm2 extras. This script prints the steps.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "iTerm2 extras"

info "These settings live in the iTerm2 window. They are not scripted, because"
info "they are easier to check by eye and the panels move between releases."
info ""
info "Triggers: Settings > Profiles > Advanced > Triggers."
info "  Add one at a time. Example: regex (error|failed), action Highlight Text, red."
info ""
info "Badge: Settings > Profiles > General > Badge."
info "  The text can use variables, for example \\(session.hostname)."
info ""
info "Status bar: Settings > Profiles > Session, turn on Status bar enabled,"
info "  then use Configure Status Bar to choose the components."
info ""
info "tmux integration:"
info "  tmux is in the dev section of the Brewfile."
info "  tmux -CC          opens tmux windows as native iTerm2 windows"
info "  tmux -CC attach   reattaches to a running session"
info "  Exit with the tmux detach key, by default Control+b then d."
info ""
info "Each item is on the manual check list in docs/manual-checks.md."
