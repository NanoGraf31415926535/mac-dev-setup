#!/usr/bin/env bash
# Check that an existing dotfile is copied to the backup folder before it changes.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "dotfile backup"

if [[ "$(uname -s)" != "Darwin" ]]; then
  printf 'skip: these scripts run on macOS only. CI runs this test on macos-latest.\n'
  finish
fi

home="$(new_home)"
printf '# my own zshrc\n' >"$home/.zshrc"

HOME="$home" ASSUME_YES=1 bash scripts/08-shell.sh >/dev/null 2>&1 || true

backup="$(find "$home/.mac-dev-setup-backups" -name '.zshrc' -type f 2>/dev/null | head -1)"
if [[ -n "$backup" ]]; then
  pass "the old .zshrc was copied to the backup folder"
  assert_contains "$(cat "$backup")" "# my own zshrc" "the backup holds the old content"
else
  fail "no backup of .zshrc was made"
fi

assert_contains "$(cat "$home/.zshrc")" "# >>> mac-dev-setup shell >>>" "the new block is in .zshrc"
assert_contains "$(cat "$home/.zshrc")" "# my own zshrc" "the old content is still in .zshrc"

rm -rf "$home"
finish
