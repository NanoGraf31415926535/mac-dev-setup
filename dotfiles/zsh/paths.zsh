# PATH and tool setup for zsh.
# Sourced by ~/.zshrc through the mac-dev-setup block.

# Homebrew is added in ~/.zprofile, so it is on PATH for login shells.
# This file adds the tools that keep a path of their own.

# PostgreSQL 18 is keg only, so its bin folder is not on PATH by default.
if command -v brew >/dev/null 2>&1; then
  _pg_prefix="$(brew --prefix postgresql@18 2>/dev/null)"
  if [[ -n "$_pg_prefix" && -d "$_pg_prefix/bin" ]]; then
    export PATH="$_pg_prefix/bin:$PATH"
  fi
  unset _pg_prefix
fi

# fnm adds the Node versions it manages, and switches on cd.
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

# uv puts command line tools in ~/.local/bin.
if [[ -d "$HOME/.local/bin" ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi
