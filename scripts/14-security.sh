#!/usr/bin/env bash
# Step 14: read the security settings. This script changes nothing.
set -euo pipefail
# shellcheck source=lib/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

require_macos
step "Security basics"

info "This step only reads settings. It changes nothing."

if fdesetup status 2>/dev/null | grep -q "FileVault is On"; then
  info "FileVault: on"
else
  warn "FileVault: off. Turn it on in System Settings > Privacy & Security > FileVault."
fi

firewall="$(/usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate 2>/dev/null || true)"
info "Firewall: ${firewall:-unknown}"

gatekeeper="$(spctl --status 2>/dev/null || true)"
info "Gatekeeper: ${gatekeeper:-unknown}"

for app in 1Password Bitwarden KeePassXC; do
  if [[ -d "/Applications/$app.app" ]]; then
    info "Password manager: $app is installed"
  fi
done

info ""
info "Manual steps, from docs/14-security/README.md:"
info "  Turn on FileVault and keep the recovery key somewhere safe."
info "  Turn on the firewall in System Settings > Network > Firewall."
info "  Leave Gatekeeper on. It checks apps before the first start."
info "  Use a password manager. Do not keep secrets in dotfiles."
