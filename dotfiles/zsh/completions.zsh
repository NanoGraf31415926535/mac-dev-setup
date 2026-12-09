# Completions for zsh.
# Sourced by ~/.zshrc through the mac-dev-setup block.

if command -v brew >/dev/null 2>&1; then
  brew_prefix="$(brew --prefix)"

  # Completions that Homebrew installs for other tools.
  if [[ -d "$brew_prefix/share/zsh-completions" ]]; then
    FPATH="$brew_prefix/share/zsh-completions:$FPATH"
  fi
  if [[ -d "$brew_prefix/share/zsh/site-functions" ]]; then
    FPATH="$brew_prefix/share/zsh/site-functions:$FPATH"
  fi

  autoload -Uz compinit
  compinit

  # Suggestions from history, shown in grey as you type.
  if [[ -f "$brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
    source "$brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  fi

  # Syntax highlighting must load last.
  if [[ -f "$brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
    source "$brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  fi

  unset brew_prefix
fi
