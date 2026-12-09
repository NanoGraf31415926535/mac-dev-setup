# shellcheck shell=bash
# Shared helpers for every script in this repository.
# Source this file, do not run it.

if [[ -z "${MAC_DEV_SETUP_LIB_LOADED:-}" ]]; then
MAC_DEV_SETUP_LIB_LOADED=1

DRY_RUN="${DRY_RUN:-0}"
ASSUME_YES="${ASSUME_YES:-0}"
WITH_OPTIONAL="${WITH_OPTIONAL:-0}"

REPO_ROOT="${REPO_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
export REPO_ROOT

BACKUP_ROOT="${BACKUP_ROOT:-$HOME/.mac-dev-setup-backups}"
RUN_ID="${RUN_ID:-$(date +%Y%m%d-%H%M%S)}"
BACKUP_DIR="$BACKUP_ROOT/$RUN_ID"

export CONFIG_DIR="$HOME/.config/mac-dev-setup"
export ITERM_SUPPORT="$HOME/Library/Application Support/iTerm2"
export ITERM_PROFILES="$ITERM_SUPPORT/DynamicProfiles"

info() { printf '%s\n' "$*"; }
step() { printf '\n== %s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

have() { command -v "$1" >/dev/null 2>&1; }

is_macos() { [[ "$(uname -s)" == "Darwin" ]]; }

require_macos() {
  is_macos || die "this script runs on macOS only. This system is $(uname -s)."
}

# run prints the command in dry run mode, and runs it otherwise.
run() {
  if [[ "$DRY_RUN" == "1" ]]; then
    printf 'dry run: %s\n' "$*"
    return 0
  fi
  "$@"
}

# run_shell is for pipelines and redirections.
run_shell() {
  if [[ "$DRY_RUN" == "1" ]]; then
    printf 'dry run: %s\n' "$*"
    return 0
  fi
  bash -c "$*"
}

# confirm asks a yes or no question. It returns 1 when the answer is no,
# when the input is not a terminal, or when the user presses Enter.
confirm() {
  local prompt="$1"
  if [[ "$DRY_RUN" == "1" ]]; then
    info "dry run: would ask: $prompt"
    return 0
  fi
  if [[ "$ASSUME_YES" == "1" ]]; then
    info "$prompt yes (--yes)"
    return 0
  fi
  if [[ ! -t 0 ]]; then
    warn "$prompt no answer possible, not a terminal. Skipping."
    return 1
  fi
  local reply
  read -r -p "$prompt [y/N] " reply
  [[ "$reply" == "y" || "$reply" == "Y" ]]
}

# detect_brew_prefix prints the Homebrew prefix for this Mac.
detect_brew_prefix() {
  if [[ "$(uname -m)" == "arm64" ]]; then
    printf '/opt/homebrew'
  else
    printf '/usr/local'
  fi
}

brew_bin() { printf '%s/bin/brew' "$(detect_brew_prefix)"; }

# backup_file copies a file or folder into the timestamped backup folder.
backup_file() {
  local target="$1"
  [[ -e "$target" ]] || return 0
  if [[ "$DRY_RUN" == "1" ]]; then
    printf 'dry run: would back up %s to %s\n' "$target" "$BACKUP_DIR"
    return 0
  fi
  mkdir -p "$BACKUP_DIR"
  local dest="$BACKUP_DIR/${target#"$HOME"/}"
  mkdir -p "$(dirname "$dest")"
  cp -R "$target" "$dest"
  info "backed up $target to $dest"
}

iterm_running() { pgrep -x iTerm2 >/dev/null 2>&1; }

# require_iterm_quit stops when iTerm2 is open, because iTerm2 can write its
# own copy of the settings when it quits and undo the change.
require_iterm_quit() {
  if iterm_running; then
    warn "iTerm2 is running. Quit iTerm2 first, or it may overwrite this change when it quits."
    confirm "Continue anyway?" || die "stopped. Quit iTerm2 and run this script again."
  fi
}

# append_block adds a marked block to a file, once.
append_block() {
  local file="$1" marker="$2" content="$3"
  if [[ -f "$file" ]] && grep -qF "# >>> $marker >>>" "$file"; then
    info "block $marker is already in $file"
    return 0
  fi
  if [[ "$DRY_RUN" == "1" ]]; then
    printf 'dry run: would add block %s to %s\n' "$marker" "$file"
    return 0
  fi
  mkdir -p "$(dirname "$file")"
  {
    printf '\n# >>> %s >>>\n' "$marker"
    printf '%s\n' "$content"
    printf '# <<< %s <<<\n' "$marker"
  } >> "$file"
  info "added block $marker to $file"
}

# remove_block removes a marked block from a file, if it is there.
remove_block() {
  local file="$1" marker="$2"
  [[ -f "$file" ]] || return 0
  grep -qF "# >>> $marker >>>" "$file" || return 0
  if [[ "$DRY_RUN" == "1" ]]; then
    printf 'dry run: would remove block %s from %s\n' "$marker" "$file"
    return 0
  fi
  local tmp
  tmp="$(mktemp)"
  awk -v m="$marker" '
    $0 == "# >>> " m " >>>" { skip = 1; next }
    $0 == "# <<< " m " <<<" { skip = 0; next }
    !skip { print }
  ' "$file" >"$tmp"
  mv "$tmp" "$file"
  info "removed block $marker from $file"
}

# brewfile_section prints one section of the Brewfile.
brewfile_section() {
  local name="$1" file="${2:-$REPO_ROOT/Brewfile}"
  awk -v want="$name" '
    /^# (core|dev|apps|optional)$/ { section = $2; next }
    section == want && NF { print }
  ' "$file"
}

fi
