# Example ~/.zprofile for mac-dev-setup.
#
# ~/.zprofile runs for login shells. Homebrew belongs here, so that every
# login shell finds brew, and so that the PATH is set before ~/.zshrc runs.
#
# Change the path only if you installed Homebrew somewhere else.
# Apple Silicon: /opt/homebrew
# Intel:         /usr/local

eval "$(/opt/homebrew/bin/brew shellenv)"
