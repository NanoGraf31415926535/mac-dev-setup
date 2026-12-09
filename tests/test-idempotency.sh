#!/usr/bin/env bash
# Run a script twice in a temporary home and compare the result.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "idempotency"

if [[ "$(uname -s)" != "Darwin" ]]; then
  printf 'skip: these scripts run on macOS only. CI runs this test on macos-latest.\n'
  finish
fi

manifest() {
  local home="$1"
  (
    cd "$home" || exit 1
    find . -type f -not -path './.mac-dev-setup-backups/*' | sort | while IFS= read -r file; do
      printf '%s %s\n' "$file" "$(shasum -a 256 "$file" | cut -d' ' -f1)"
    done
  )
}

run_twice() {
  local script="$1"
  local home
  home="$(new_home)"
  HOME="$home" ASSUME_YES=1 bash "scripts/$script" >/dev/null 2>&1 || true
  local first
  first="$(manifest "$home")"
  HOME="$home" ASSUME_YES=1 bash "scripts/$script" >/dev/null 2>&1 || true
  local second
  second="$(manifest "$home")"
  assert_eq "$second" "$first" "$script gives the same result on a second run"
  rm -rf "$home"
}

run_twice 05-iterm2-profiles.sh
run_twice 08-shell.sh
run_twice 09-git.sh

finish
