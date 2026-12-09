#!/usr/bin/env bash
# Run every test and print a summary.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

total=0
failed=0

for test in tests/test-*.sh; do
  total=$((total + 1))
  printf '\n==== %s\n' "$test"
  if bash "$test"; then
    :
  else
    failed=$((failed + 1))
  fi
done

printf '\n==== summary\n'
printf '%s test files, %s failed\n' "$total" "$failed"

if (( failed > 0 )); then
  printf 'Result: FAIL\n'
  exit 1
fi

printf 'Result: PASS\n'
