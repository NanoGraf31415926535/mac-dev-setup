#!/usr/bin/env bash
# Check that a dry run changes nothing, and that the scripts stop on other systems.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "dry run"

tmp="$(new_home)"
out="$tmp/out.txt"

set +e
HOME="$tmp" ./install.sh --dry-run --all >"$out" 2>&1
status=$?
set -e

if [[ "$(uname -s)" == "Darwin" ]]; then
  assert_eq "$status" "0" "install.sh --dry-run --all exits 0"
  assert_contains "$(cat "$out")" "Dry run. Nothing will change." "the dry run says what it does"
  assert_no_file "$tmp/.zshrc" "the dry run does not write .zshrc"
  assert_no_file "$tmp/.zprofile" "the dry run does not write .zprofile"
  assert_no_file "$tmp/.config/mac-dev-setup" "the dry run does not write the config folder"
  assert_no_file "$tmp/.gitconfig" "the dry run does not write .gitconfig"
else
  assert_eq "$status" "1" "install.sh stops on a system that is not macOS"
  assert_contains "$(cat "$out")" "runs on macOS only" "the message says macOS is needed"
fi

rm -rf "$tmp"
finish
