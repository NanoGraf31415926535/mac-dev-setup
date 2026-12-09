# Prompt for zsh.
# Sourced by ~/.zshrc through the mac-dev-setup block.

# starship draws the prompt. It reads its settings from ~/.config/starship.toml.
# Without starship, zsh keeps its own prompt.
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi
