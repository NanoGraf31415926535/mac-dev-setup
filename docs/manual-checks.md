# Manual checks

Some things cannot run in CI. CI has no screen, no password, no App Store
account and no Intel hardware. This page lists every check that a person has to
do, so that nothing is skipped without a note.

CI runs on `macos-latest`, which is macOS 26 on Apple Silicon. The iTerm2 checks
below were written against iTerm2 3.7.9 and are done by hand. macOS 27.2.1 and
Intel Macs are not tested.

Run the checks after a change to the iTerm2 files, the shell files or the
defaults, and before a release.

## iTerm2

| Check | What to look at | Expected result |
| --- | --- | --- |
| Profiles load | Settings > Profiles | Four profiles appear, each with the Dynamic tag: Base, Dark, Light, Hotkey |
| Colours, dark | Set mac-dev-setup Dark as the default, open a window | Background is near black, text is light grey, no colour looks wrong |
| Colours, light | Set mac-dev-setup Light as the default | Background is white, text is dark grey, ANSI 7 text is still readable |
| Colour preset import | Settings > Profiles > Colors > Color Presets > Import | The file imports without an error and appears in the menu |
| Font | Settings > Profiles > Text | MesloLG Nerd Font is selected, and box drawing lines join up |
| Hotkey window | Press the hotkey from another app | The window opens over the current app, and hides when it loses focus |
| Key bindings | Option+Left, Option+Right, Option+Delete, Cmd+Left, Cmd+Right, Cmd+Delete | Each one moves or deletes as the table in `iterm2/keybindings/keymap.md` says |
| Shell integration marks | Open a new window | A small blue triangle appears at the left of the prompt |
| Shell integration status | Run a command that fails | The mark turns red, and the return code shows on right click |
| Triggers | Settings > Profiles > Advanced > Triggers | A test trigger highlights the matching text |
| Badge | Settings > Profiles > General > Badge | The badge text shows in the top right of the session |
| Status bar | Settings > Profiles > Session | The bar shows the components you chose |
| tmux integration | `tmux -CC` in a window | tmux windows open as native iTerm2 windows, and detach works |
| Splits | Cmd+D and Cmd+Shift+D | A vertical and a horizontal split open |

## macOS

| Check | What to look at | Expected result |
| --- | --- | --- |
| App Store sign in | App Store > Account | You are signed in, or you know that you are not |
| Full Disk Access | System Settings > Privacy & Security > Full Disk Access | The terminal app is in the list only if you added it on purpose |
| FileVault | System Settings > Privacy & Security > FileVault | FileVault is on, and the recovery key is stored somewhere safe |
| Firewall | System Settings > Network > Firewall | The firewall is on |
| Gatekeeper | `spctl --status` | The answer is `assessments enabled` |
| sudo prompts | Run step 2 and step 3 | The password prompt appears once, and the reason is clear |
| Defaults | Finder, Dock, screenshots | Each change from step 13 is visible after the apps restart |
| Defaults undo | `./scripts/13-macos-defaults.sh --revert` | Each setting returns to the macOS default |
| Uninstall | `./scripts/17-uninstall.sh` | The four profiles are gone, `~/.zshrc` has no mac-dev-setup block, and the backups folder holds the old files |

## Hardware and versions

| Check | What to look at | Expected result |
| --- | --- | --- |
| Intel Mac | Run steps 1 to 4 on an Intel Mac | Homebrew uses `/usr/local`, and every step passes |
| macOS 27 | Run steps 1 to 5 on macOS 27.2.1 | No step fails, and the profiles load |
| Older iTerm2 | Open the profiles in iTerm2 3.6 | The profiles load, or the difference is written down |

## How to record a check

Write the date, the macOS version, the iTerm2 version and the chip type next to
the check. A check without those four facts cannot be compared with a later run.

```
sw_vers
uname -m
```

For the iTerm2 version, open iTerm2 and choose iTerm2 > About iTerm2.

## Related pages

- [The macOS Terminal Handbook: manual checks](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/manual-checks.md)
- [The macOS Terminal Handbook: defaults](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/09-macos-tools/defaults.md)
