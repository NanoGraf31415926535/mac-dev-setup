#!/usr/bin/env bash
# Step 3: install Homebrew, then the packages from the Brewfile.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Homebrew and the Brewfile"

prefix="$(detect_brew_prefix)"
brew_path="$(brew_bin)"

if [[ -x "$brew_path" ]]; then
  info "Homebrew is installed at $prefix."
else
  info "Homebrew is not installed."
  info "The installer asks for your password, because it creates $prefix."
  confirm "Install Homebrew now?" || die "stopped. Nothing changed."
  # shellcheck disable=SC2016
  run_shell 'NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
fi

if [[ "$DRY_RUN" == "1" ]]; then
  info "dry run: would install these packages:"
  brewfile_section core
  brewfile_section dev
  brewfile_section apps
  if [[ "$WITH_OPTIONAL" == "1" ]]; then
    brewfile_section optional
  fi
  exit 0
fi

[[ -x "$brew_path" ]] || die "Homebrew is still missing at $brew_path. Install it, then run this step again."

tmp_brewfile="$(mktemp)"
trap 'rm -f "$tmp_brewfile"' EXIT
{
  brewfile_section core
  brewfile_section dev
  brewfile_section apps
  if [[ "$WITH_OPTIONAL" == "1" ]]; then
    brewfile_section optional
  fi
} >"$tmp_brewfile"

info "Installing packages. This can take a while on a new Mac."
"$brew_path" bundle install --file "$tmp_brewfile"

info ""
info "Verify: brew list --formula | wc -l"
info "Verify one package: brew list --versions git"
info "The optional section is installed only with --with-optional."
