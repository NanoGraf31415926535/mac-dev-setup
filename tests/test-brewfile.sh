#!/usr/bin/env bash
# Check the Brewfile: sections, duplicates, and real package names.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh
# shellcheck source=../scripts/lib/common.sh
source scripts/lib/common.sh

test_start "Brewfile"

for section in core dev apps optional; do
  count="$(brewfile_section "$section" | wc -l | tr -d ' ')"
  if (( count > 0 )); then
    pass "section $section has $count entries"
  else
    fail "section $section is empty"
  fi
done

duplicates="$(grep -E '^(brew|cask) ' Brewfile | sort | uniq -d)"
assert_eq "$duplicates" "" "no duplicate entries"

if ! command -v brew >/dev/null 2>&1; then
  printf 'skip: brew is not installed here. CI checks every token with brew info.\n'
  finish
fi

while IFS= read -r line; do
  kind="${line%% *}"
  token="${line#* }"
  token="${token//\"/}"
  if [[ "$kind" == "brew" ]]; then
    if brew info --json=v2 "$token" >/dev/null 2>&1; then
      pass "formula $token exists"
    else
      fail "formula $token does not exist"
    fi
  elif [[ "$kind" == "cask" ]]; then
    if brew info --cask --json=v2 "$token" >/dev/null 2>&1; then
      pass "cask $token exists"
    else
      fail "cask $token does not exist"
    fi
  fi
done < <(grep -E '^(brew|cask) ' Brewfile)

finish
