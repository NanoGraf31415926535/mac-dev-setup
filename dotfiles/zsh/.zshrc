# Example ~/.zshrc for mac-dev-setup.
#
# The installer does not replace your ~/.zshrc. It adds one marked block that
# sources the modules in ~/.config/mac-dev-setup. This file shows the same
# thing written out, for people who prefer to start from a whole file.
#
# If you use this file, copy it to ~/.zshrc and remove the marked block that
# the installer added, or the modules load twice.

# History.
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_VERIFY
setopt SHARE_HISTORY

# Small comforts.
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

# The modules from this repository.
for f in "$HOME/.config/mac-dev-setup/"*.zsh; do
  [[ -r "$f" ]] && source "$f"
done
