#!/usr/bin/env bash
# Step 1: look at the Mac before anything changes.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Prerequisites and pre flight check"

os_version="$(sw_vers -productVersion)"
os_major="${os_version%%.*}"
info "macOS version: $os_version"
if (( os_major < 13 )); then
  warn "iTerm2 3.7 needs macOS 13 or later. This Mac has $os_version."
fi

arch="$(uname -m)"
info "Chip: $arch"
case "$arch" in
  arm64) info "Homebrew prefix: /opt/homebrew" ;;
  x86_64) info "Homebrew prefix: /usr/local" ;;
  *) warn "Unknown chip type: $arch. The scripts assume arm64 or x86_64." ;;
esac

free_gb="$(df -Pk / | awk 'NR==2 { printf "%d", $4 / 1024 / 1024 }')"
info "Free disk space on /: ${free_gb} GB"
if (( free_gb < 10 )); then
  warn "Less than 10 GB free. Homebrew and the Command Line Tools need space."
fi

if curl -fsS -m 8 -o /dev/null https://github.com; then
  info "Internet: github.com is reachable"
else
  warn "Internet: github.com is not reachable. Check the network before you continue."
fi

if xcode-select -p >/dev/null 2>&1; then
  info "Xcode Command Line Tools: installed at $(xcode-select -p)"
else
  info "Xcode Command Line Tools: not installed. Step 2 installs them."
fi

if [[ -x "$(brew_bin)" ]]; then
  info "Homebrew: installed at $(detect_brew_prefix)"
else
  info "Homebrew: not installed. Step 3 installs it."
fi

info ""
info "This step changes nothing."
