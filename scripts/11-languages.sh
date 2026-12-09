#!/usr/bin/env bash
# Step 11: Python, Node and PostgreSQL.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Languages and runtimes"

brew_path="$(brew_bin)"
[[ -x "$brew_path" ]] || die "Homebrew is missing. Run step 3 first."

for formula in uv fnm postgresql@18; do
  if "$brew_path" list --formula "$formula" >/dev/null 2>&1; then
    info "$formula is installed"
  else
    run "$brew_path" install "$formula"
  fi
done

info ""
info "PostgreSQL 18 is keg only, so its bin folder is added to PATH by"
info "the paths module in the mac-dev-setup config folder, not by Homebrew."
info "The database server starts only when you ask it to."

if confirm "Start the PostgreSQL service now?"; then
  run "$brew_path" services start postgresql@18
fi

info ""
info "Verify:"
info "  uv --version"
info "  fnm --version"
info "  psql --version"
info "  brew services list"
info ""
info "A first Python project:"
info "  mkdir demo && cd demo"
info "  uv init"
info "  uv add django"
info "  uv run django-admin startproject config ."
info ""
info "A first database:"
info "  createdb demo"
info "  psql demo"
