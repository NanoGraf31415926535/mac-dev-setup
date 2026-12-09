# Small functions for zsh.
# Sourced by ~/.zshrc through the mac-dev-setup block.

# mkcd makes a folder and moves into it.
mkcd() {
  if [[ -z "${1:-}" ]]; then
    printf 'usage: mkcd <folder>\n' >&2
    return 2
  fi
  mkdir -p "$1" && cd "$1" || return 1
}

# serve starts a small web server in the current folder.
# The port is the first argument, 8000 by default.
serve() {
  local port="${1:-8000}"
  python3 -m http.server "$port"
}
