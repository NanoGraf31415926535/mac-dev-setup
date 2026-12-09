#!/usr/bin/env bash
# Validate the Dynamic Profiles and the colour presets.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "Dynamic Profiles and colour presets"

if ! command -v python3 >/dev/null 2>&1; then
  fail "python3 is not installed. It comes with the Xcode Command Line Tools."
  finish
fi

if python3 - <<'PY'
import glob
import json
import plistlib
import sys

problems = []
guids = {}
names = set()

for path in sorted(glob.glob("iterm2/dynamic-profiles/*.json")):
    with open(path, encoding="utf-8") as handle:
        data = json.load(handle)
    if "Profiles" not in data or not data["Profiles"]:
        problems.append(f"{path}: no Profiles list")
        continue
    for profile in data["Profiles"]:
        for key in ("Name", "Guid"):
            if not profile.get(key):
                problems.append(f"{path}: missing {key}")
        guid = profile.get("Guid")
        if guid in guids:
            problems.append(f"{path}: Guid {guid} is also in {guids[guid]}")
        guids[guid] = path
        names.add(profile.get("Name"))

for path in sorted(glob.glob("iterm2/dynamic-profiles/*.json")):
    with open(path, encoding="utf-8") as handle:
        data = json.load(handle)
    for profile in data.get("Profiles", []):
        parent = profile.get("Dynamic Profile Parent Name")
        if parent and parent not in names:
            problems.append(f"{path}: parent {parent} does not exist")

for path in sorted(glob.glob("iterm2/colors/*.itermcolors")):
    with open(path, "rb") as handle:
        data = plistlib.load(handle)
    for key in ("Background Color", "Foreground Color", "Ansi 0 Color", "Ansi 15 Color"):
        if key not in data:
            problems.append(f"{path}: missing {key}")
    for key, value in data.items():
        for part in ("Red Component", "Green Component", "Blue Component"):
            if part not in value:
                problems.append(f"{path}: {key} has no {part}")

if problems:
    for problem in problems:
        print(problem, file=sys.stderr)
    sys.exit(1)
PY
then
  pass "every profile and preset is valid"
else
  fail "a profile or preset is not valid"
fi

# plutil -lint reads property lists only. The profiles are JSON, and the
# python check above already reads them, so plutil checks the presets.
if [[ "$(uname -s)" == "Darwin" ]]; then
  for file in iterm2/colors/*.itermcolors; do
    if plutil -lint "$file" >/dev/null; then
      pass "plutil accepts $file"
    else
      fail "plutil rejects $file"
    fi
  done
else
  printf 'skip: plutil is macOS only. CI runs this check on macos-latest.\n'
fi

finish
