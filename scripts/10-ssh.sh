#!/usr/bin/env bash
# Step 10: SSH key, ssh config and the GitHub connection test.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "SSH and GitHub"

key="$HOME/.ssh/id_ed25519"

run mkdir -p "$HOME/.ssh"
run chmod 700 "$HOME/.ssh"

if [[ -f "$key" ]]; then
  info "A key already exists at $key. It is not changed."
else
  email="$(git config --global user.email || true)"
  if [[ -z "$email" ]]; then
    email="you@example.com"
    warn "No git email found. The key comment is you@example.com. Change it later if you like."
  fi
  info "Creating an ed25519 key with no passphrase. The key stays on this Mac."
  run ssh-keygen -t ed25519 -C "$email" -f "$key" -N ""
fi

src="$REPO_ROOT/dotfiles/ssh/config.template"
[[ -f "$src" ]] || die "missing $src"
if [[ -f "$HOME/.ssh/config" ]]; then
  backup_file "$HOME/.ssh/config"
else
  run cp "$src" "$HOME/.ssh/config"
  run chmod 600 "$HOME/.ssh/config"
fi

run ssh-add --apple-use-keychain "$key"

info ""
info "Next, add the public key to GitHub:"
info "  pbcopy < $key.pub"
info "  GitHub > Settings > SSH and GPG keys > New SSH key, then paste."
info ""
info "Verify: ssh -T git@github.com"
info "A correct answer starts with: Hi YOUR_NAME! You've successfully authenticated"
info ""
info "The key is added to the macOS keychain, so you do not type the passphrase again."
