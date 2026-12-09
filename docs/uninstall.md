# Uninstall

The full page is [docs/17-reset/README.md](17-reset/README.md). It explains what
the script removes, what it leaves, and where the backups go.

Short version:

```
./scripts/17-uninstall.sh
```

## One line per step

| Step | Command |
| --- | --- |
| 1 Prerequisites | Nothing to undo. The step only reads. |
| 2 Command Line Tools | `sudo rm -rf /Library/Developer/CommandLineTools` |
| 3 Homebrew | `brew uninstall <formula>` for each package, or run the Homebrew uninstall script |
| 4 iTerm2 and font | `brew uninstall --cask iterm2` and `brew uninstall --cask font-meslo-lg-nerd-font` |
| 5 Profiles | `./scripts/17-uninstall.sh` |
| 6 Shell integration | `./scripts/06-shell-integration.sh --remove` |
| 7 Extras | Turn the settings off in the iTerm2 window. |
| 8 Shell | `./scripts/17-uninstall.sh` removes the blocks and the config folder |
| 9 Git | `git config --global --unset <key>` and `rm "$HOME/.gitignore_global"` |
| 10 SSH | `rm "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_ed25519.pub"` |
| 11 Languages | `brew uninstall uv fnm postgresql@18` |
| 12 Editors | `rm "$HOME/Library/Application Support/Code/User/settings.json"` |
| 13 macOS defaults | `./scripts/13-macos-defaults.sh --revert` |
| 14 Security | Nothing to undo. The step only reads. |
| 15 Sync | Turn off Load settings from a custom folder in iTerm2. |
| 16 Maintenance | Delete the backup folder if you no longer want it. |
| 17 Reset | The script itself. |

Remove the SSH key from GitHub before you delete it from the Mac. The key page
is GitHub > Settings > SSH and GPG keys.

## Check the result

```
ls "$HOME/Library/Application Support/iTerm2/DynamicProfiles"
grep -n "mac-dev-setup" "$HOME/.zshrc" "$HOME/.zprofile"
```

Neither command should show anything from this repository. Open a new terminal
window after the change.
