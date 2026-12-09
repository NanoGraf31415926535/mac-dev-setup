#!/usr/bin/env bash
# Entry point for mac-dev-setup. Runs the steps you choose, in order.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export REPO_ROOT

DRY_RUN=0
ASSUME_YES=0
WITH_OPTIONAL=0
ONLY=""
ALL=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Options:
  --dry-run          Print what would happen. Change nothing.
  --all              Run every step.
  --only LIST        Run these steps only. Example: --only 1,2,3
  --with-optional    Include the optional section of the Brewfile.
  --yes              Answer yes to the questions. Use with care.
  --list             Show the steps and exit.
  -h, --help         Show this help and exit.

With no options, install.sh asks which steps to run.
Every step is safe to run twice. Existing files are backed up first.
EOF
}

STEPS=(
  "1|Prerequisites and pre flight check|01-preflight.sh"
  "2|Xcode Command Line Tools|02-xcode-clt.sh"
  "3|Homebrew and the Brewfile|03-homebrew.sh"
  "4|iTerm2 and the Nerd Font|04-iterm2.sh"
  "5|iTerm2 profiles and colours|05-iterm2-profiles.sh"
  "6|iTerm2 shell integration|06-shell-integration.sh"
  "7|iTerm2 extras|07-iterm2-extras.sh"
  "8|Shell setup|08-shell.sh"
  "9|Git setup|09-git.sh"
  "10|SSH and GitHub|10-ssh.sh"
  "11|Languages and runtimes|11-languages.sh"
  "12|Editors|12-editors.sh"
  "13|macOS defaults|13-macos-defaults.sh"
  "14|Security basics|14-security.sh"
  "15|Syncing iTerm2 settings|15-iterm2-sync.sh"
  "16|Maintenance|16-maintenance.sh"
  "17|Reset and uninstall|17-uninstall.sh"
)

list_steps() {
  local entry number name
  for entry in "${STEPS[@]}"; do
    IFS='|' read -r number name _ <<<"$entry"
    printf '%2s  %s\n' "$number" "$name"
  done
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    --all) ALL=1 ;;
    --with-optional) WITH_OPTIONAL=1 ;;
    --yes) ASSUME_YES=1 ;;
    --only)
      [[ $# -ge 2 ]] || { printf 'error: --only needs a list, for example 1,2,3\n' >&2; exit 2; }
      ONLY="$2"
      shift
      ;;
    --list) list_steps; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'error: unknown option %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

export DRY_RUN ASSUME_YES WITH_OPTIONAL

wanted() {
  local number="$1"
  [[ "$ALL" == "1" ]] && return 0
  [[ -z "$ONLY" ]] && return 0
  local item
  IFS=',' read -r -a items <<<"$ONLY"
  for item in "${items[@]}"; do
    [[ "$item" == "$number" ]] && return 0
  done
  return 1
}

if [[ "$DRY_RUN" == "1" ]]; then
  printf 'Dry run. Nothing will change.\n'
fi

printf 'mac-dev-setup\n'
printf 'Repository: %s\n' "$REPO_ROOT"
printf 'Home: %s\n' "$HOME"
printf 'Chip: %s\n' "$(uname -m)"
printf 'System: %s\n' "$(uname -s)"

if [[ -z "$ONLY" && "$ALL" == "0" ]]; then
  printf '\nSteps:\n'
  list_steps
  printf '\nRun all steps? Answer no to choose a list.\n'
  if confirm "Run all steps?"; then
    ALL=1
  else
    printf 'Enter step numbers separated by commas, for example 1,2,3: '
    read -r ONLY
    [[ -n "$ONLY" ]] || { printf 'No steps chosen. Nothing to do.\n'; exit 0; }
  fi
fi

failed=0
for entry in "${STEPS[@]}"; do
  IFS='|' read -r number name script <<<"$entry"
  wanted "$number" || continue
  printf '\n---- Step %s: %s\n' "$number" "$name"
  if ! bash "$REPO_ROOT/scripts/$script"; then
    printf 'error: step %s failed. Later steps were not run.\n' "$number" >&2
    failed=1
    break
  fi
done

if [[ "$failed" == "1" ]]; then
  printf '\nFinished with an error. Read the message above, fix it, then run the step again.\n'
  exit 1
fi

printf '\nDone. Open a new terminal window so the shell changes take effect.\n'
if [[ "$DRY_RUN" == "1" ]]; then
  printf 'This was a dry run. Run again without --dry-run to make the changes.\n'
fi
