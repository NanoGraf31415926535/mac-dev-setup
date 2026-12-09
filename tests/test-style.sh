#!/usr/bin/env bash
# Check the writing rules: no emoji, no em or en dashes, no marketing words.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "style"

if ! command -v python3 >/dev/null 2>&1; then
  fail "python3 is not installed. It comes with the Xcode Command Line Tools."
  finish
fi

if python3 - <<'PY'
import os
import sys

# The banned words are built from parts so that this file does not contain them.
banned = [
    "power" + "ful",
    "seam" + "less",
    "super" + "charge",
    "dive " + "into",
    "game " + "changer",
    "best in " + "class",
    "cutting " + "edge",
    "effort" + "less",
    "blazing " + "fast",
    "un" + "leash",
    "revolution" + "ary",
]

emoji_ranges = [
    (0x1F000, 0x1FAFF),
    (0x2600, 0x27BF),
    (0x2B00, 0x2BFF),
    (0xFE0F, 0xFE0F),
]

skip_dirs = {".git", "node_modules"}
text_extensions = {
    ".md", ".sh", ".json", ".yml", ".yaml", ".txt", ".zsh",
    ".template", ".itermcolors", ".example", "",
}

problems = []

for root, dirs, files in os.walk("."):
    dirs[:] = [d for d in dirs if d not in skip_dirs]
    for name in files:
        path = os.path.join(root, name)
        if os.path.splitext(name)[1] not in text_extensions:
            continue
        try:
            with open(path, encoding="utf-8") as handle:
                text = handle.read()
        except (UnicodeDecodeError, OSError):
            continue
        for number, line in enumerate(text.splitlines(), start=1):
            if "\u2014" in line:
                problems.append(f"{path}:{number}: em dash")
            if "\u2013" in line:
                problems.append(f"{path}:{number}: en dash")
            for char in line:
                code = ord(char)
                for low, high in emoji_ranges:
                    if low <= code <= high:
                        problems.append(f"{path}:{number}: emoji or symbol U+{code:04X}")
                        break
            lowered = line.lower()
            for word in banned:
                if word in lowered:
                    problems.append(f"{path}:{number}: banned word {word}")

if problems:
    for problem in problems:
        print(problem, file=sys.stderr)
    sys.exit(1)
PY
then
  pass "no emoji, no long dashes, no banned words"
else
  fail "the style scan found problems"
fi

finish
