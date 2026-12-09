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

# The script adds a block to .zshrc and keeps the old content. It does not
# replace the file, so there is no backup of it.
assert_contains "$(cat "$home/.zshrc")" "# >>> mac-dev-setup shell >>>" "the new block is in .zshrc"
assert_contains "$(cat "$home/.zshrc")" "# my own zshrc" "the old content is still in .zshrc"

# A module that is already there is copied to the backup folder first.
printf '# my own paths\n' >"$home/.config/mac-dev-setup/paths.zsh"
HOME="$home" ASSUME_YES=1 bash scripts/08-shell.sh >/dev/null 2>&1 || true

backup="$(find "$home/.mac-dev-setup-backups" -name 'paths.zsh' -type f 2>/dev/null | head -1 || true)"
if [[ -n "$backup" ]]; then
  pass "the old module was copied to the backup folder"
  assert_contains "$(cat "$backup")" "# my own paths" "the backup holds the old content"
else
  fail "no backup of paths.zsh was made"
fi

rm -rf "$home"
finish
