# Aliases for zsh.
# Sourced by ~/.zshrc through the mac-dev-setup block.

# Listing. The G flag adds colour on macOS.
alias l='ls -G'
alias ll='ls -lhG'
alias la='ls -lahG'

# Moving around.
alias ..='cd ..'
alias ...='cd ../..'

# Git.
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate'
alias gc='git commit'
alias gp='git push'

# Network.
alias ports='lsof -nP -iTCP -sTCP:LISTEN'

# Shell.
alias reload='exec zsh -l'
