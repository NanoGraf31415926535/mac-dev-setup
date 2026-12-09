#!/usr/bin/env bash
# Check that no personal information or secret is in the repository.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/test-helpers.sh
source tests/lib/test-helpers.sh

test_start "privacy"

if ! command -v python3 >/dev/null 2>&1; then
  fail "python3 is not installed. It comes with the Xcode Command Line Tools."
  finish
fi

if python3 - <<'PY'
import os
import re
import sys

skip_dirs = {".git", "node_modules"}
text_extensions = {
    ".md", ".sh", ".json", ".yml", ".yaml", ".txt", ".zsh",
    ".template", ".itermcolors", ".example", "",
}

email = re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}")
ipv4 = re.compile(r"\b(?:\d{1,3}\.){3}\d{1,3}\b")

allowed_emails = {"you@example.com", "git@github.com", "noreply@github.com"}
allowed_ips = {"127.0.0.1", "0.0.0.0"}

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
            if "/Users/" in line and "/Users/YOUR_NAME" not in line:
                problems.append(f"{path}:{number}: absolute home path")
            for found in email.findall(line):
                if found not in allowed_emails and not found.endswith("@example.com"):
                    problems.append(f"{path}:{number}: email address {found}")
            for found in ipv4.findall(line):
                if found not in allowed_ips:
                    problems.append(f"{path}:{number}: IP address {found}")
            if "NanoGraf31415926535" in line and "github.com/NanoGraf31415926535" not in line:
                problems.append(f"{path}:{number}: account name outside a link")
            if re.search(r"[A-Za-z0-9-]+\.local\b", line):
                problems.append(f"{path}:{number}: possible host name")

if problems:
    for problem in problems:
        print(problem, file=sys.stderr)
    sys.exit(1)
PY
then
  pass "no home paths, emails, IP addresses or account names"
else
  fail "the privacy scan found problems"
fi

if command -v gitleaks >/dev/null 2>&1; then
  if gitleaks detect --source . --redact --no-banner >/dev/null 2>&1; then
    pass "gitleaks found no secrets"
  else
    fail "gitleaks found a possible secret"
  fi
else
  printf 'skip: gitleaks is not installed here. CI runs it on every push.\n'
fi

finish
