#!/usr/bin/env bash
# Check that every relative link in a markdown file points at a real file.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "links"

if ! command -v python3 >/dev/null 2>&1; then
  fail "python3 is not installed. It comes with the Xcode Command Line Tools."
  finish
fi

if python3 - <<'PY'
import os
import re
import sys

link = re.compile(r"\[[^\]]*\]\(([^)]+)\)")
problems = []
checked = 0

for root, dirs, files in os.walk("."):
    dirs[:] = [d for d in dirs if d not in {".git", "node_modules"}]
    for name in files:
        if not name.endswith(".md"):
            continue
        path = os.path.join(root, name)
        with open(path, encoding="utf-8") as handle:
            text = handle.read()
        for target in link.findall(text):
            target = target.split("#", 1)[0].strip()
            if not target or target.startswith(("http://", "https://", "mailto:")):
                continue
            checked += 1
            resolved = os.path.normpath(os.path.join(os.path.dirname(path), target))
            if not os.path.exists(resolved):
                problems.append(f"{path}: {target} does not exist")

if problems:
    for problem in problems:
        print(problem, file=sys.stderr)
    sys.exit(1)
print(f"checked {checked} relative links")
PY
then
  pass "every relative link points at a real file"
else
  fail "a relative link is broken"
fi

finish
