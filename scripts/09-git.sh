#!/usr/bin/env bash
# Step 9: git settings, a global ignore file and aliases.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Git setup"

have git || die "git is missing. Run step 2 and step 3 first."

name="$(git config --global user.name || true)"
email="$(git config --global user.email || true)"

if [[ -z "$name" || -z "$email" ]]; then
  info "Git needs a name and an email for commits. Use the email on your GitHub account."
  if [[ "$ASSUME_YES" == "1" || ! -t 0 ]]; then
    warn "No name or email given. Those two settings are skipped."
  else
    read -r -p "Your name: " name
    read -r -p "Your email: " email
    if [[ -n "$name" ]]; then
      run git config --global user.name "$name"
    fi
    if [[ -n "$email" ]]; then
      run git config --global user.email "$email"
    fi
  fi
fi

run git config --global init.defaultBranch main
run git config --global pull.rebase false
run git config --global core.excludesFile "$HOME/.gitignore_global"
run git config --global credential.helper osxkeychain

run git config --global alias.st status
run git config --global alias.co checkout
run git config --global alias.br branch
run git config --global alias.lg "log --oneline --graph --decorate"
run git config --global alias.last "log -1 HEAD"
run git config --global alias.unstage "reset HEAD --"

src="$REPO_ROOT/dotfiles/git/.gitignore_global"
[[ -f "$src" ]] || die "missing $src"
if [[ -f "$HOME/.gitignore_global" ]]; then
  backup_file "$HOME/.gitignore_global"
fi
run cp "$src" "$HOME/.gitignore_global"

info ""
info "Verify: git config --global --list"
info "Verify an alias: git lg"
info "The credential helper osxkeychain stores tokens in the macOS keychain."
