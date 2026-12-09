#!/usr/bin/env bash
# Step 2: install the Xcode Command Line Tools.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Xcode Command Line Tools"

if xcode-select -p >/dev/null 2>&1 && pkgutil --pkg-info=com.apple.pkg.CLTools_Executables >/dev/null 2>&1; then
  info "Already installed at $(xcode-select -p). Nothing to do."
  exit 0
fi

info "The Command Line Tools give you git, make, clang and the macOS headers."
info "macOS opens a dialog. Accept it and wait for the download to finish."
info "The download is about 1 GB and can take a while on a slow connection."

if [[ "$DRY_RUN" == "1" ]]; then
  printf 'dry run: xcode-select --install\n'
  exit 0
fi

xcode-select --install || warn "The installer did not start. It may already be open, or the tools are already installed."

info ""
info "When the dialog finishes, run this step again to check the result."
info "Verify: xcode-select -p"
