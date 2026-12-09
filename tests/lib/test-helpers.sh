# shellcheck shell=bash
# Helpers for the test scripts. Source this file, do not run it.

TESTS_RUN=0
TESTS_FAILED=0
FAILED_NAMES=()

test_start() {
  TESTS_RUN=$((TESTS_RUN + 1))
  printf '\n-- %s\n' "$1"
}

pass() { printf 'ok: %s\n' "$1"; }

fail() {
  TESTS_FAILED=$((TESTS_FAILED + 1))
  FAILED_NAMES+=("$1")
  printf 'FAIL: %s\n' "$1" >&2
}

assert_eq() {
  if [[ "$1" == "$2" ]]; then
    pass "$3"
  else
    fail "$3 (expected [$2], got [$1])"
  fi
}

assert_contains() {
  if printf '%s' "$1" | grep -qF -- "$2"; then
    pass "$3"
  else
    fail "$3 (missing [$2])"
  fi
}

assert_file() {
  if [[ -e "$1" ]]; then
    pass "$2"
  else
    fail "$2 (missing $1)"
  fi
}

assert_no_file() {
  if [[ ! -e "$1" ]]; then
    pass "$2"
  else
    fail "$2 (found $1)"
  fi
}

new_home() { mktemp -d; }

finish() {
  printf '\n%s checks, %s failed\n' "$TESTS_RUN" "$TESTS_FAILED"
  if (( TESTS_FAILED > 0 )); then
    printf 'failed: %s\n' "${FAILED_NAMES[*]}" >&2
    exit 1
  fi
  exit 0
}
