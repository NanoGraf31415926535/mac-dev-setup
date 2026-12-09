#!/usr/bin/env bash
# Run shellcheck on every shell script in the repository.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "shellcheck"

if ! command -v shellcheck >/dev/null 2>&1; then
  fail "shellcheck is not installed. Install it with: brew install shellcheck"
  finish
fi

files=()
while IFS= read -r file; do
  files+=("$file")
done < <(find . -name '*.sh' -not -path './.git/*' | sort)

if shellcheck -x "${files[@]}"; then
  pass "shellcheck found no problems in ${#files[@]} files"
else
  fail "shellcheck reported problems"
fi

finish
