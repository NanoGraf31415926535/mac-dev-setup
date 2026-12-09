# Step 17: reset and uninstall

## What this does and why

This step removes the files and settings that this repository added. It is here
so that nobody has to guess what changed. Everything it removes is copied to a
backup folder first.

The script is careful on purpose. It asks once before it starts. If iTerm2 is
open, it warns and asks again, because iTerm2 can write its own copy of the
settings when it quits.

## Commands

See what would happen, without changing anything:

```
./install.sh --dry-run --only 17
```

Remove what this repository added:

```
./scripts/17-uninstall.sh
```

## What the script removes

- The four Dynamic Profile files in
  `~/Library/Application Support/iTerm2/DynamicProfiles`:
  `00-base.json`, `10-dark.json`, `20-light.json`, `30-hotkey.json`.
- The marked block `mac-dev-setup shell integration` from `~/.zshrc`.
- The marked block `mac-dev-setup shell` from `~/.zshrc`.
- The marked block `mac-dev-setup path` from `~/.zprofile`.
- `~/.iterm2_shell_integration.zsh`.
- The folder `~/.config/mac-dev-setup`.

Each item is copied to `~/.mac-dev-setup-backups/<timestamp>/` before it is
removed. The script prints the folder at the end.

## What the script leaves

- Homebrew itself.
- Every package and cask that Homebrew installed.
- Your git settings, your global ignore file and your SSH key.
- The macOS defaults from step 13.
- The VS Code settings and extensions from step 12.
- The iTerm2 settings database and any colour preset you imported.
- The backups folder.

These are left because they are either shared with other tools or personal to
you. The next section shows how to remove them by hand.

## Remove the rest by hand

Git settings from step 9, one key at a time:

```
git config --global --unset alias.lg
git config --global --unset credential.helper
```

List what is set before you remove anything:

```
git config --global --list
```

The global ignore file:

```
rm "$HOME/.gitignore_global"
```

iTerm2 and the font:

```
brew uninstall --cask iterm2
brew uninstall --cask font-meslo-lg-nerd-font
```

Packages from the Brewfile, one at a time:

```
brew uninstall <formula>
```

The macOS defaults from step 13, all at once:

```
./scripts/13-macos-defaults.sh --revert
```

One setting at a time:

```
defaults delete <domain> <key>
```

The SSH key, after you remove it from GitHub:

```
rm "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_ed25519.pub"
```

VS Code settings:

```
rm "$HOME/Library/Application Support/Code/User/settings.json"
```

Homebrew itself, if you want it gone:

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
```

The Command Line Tools, if you want them gone:

```
sudo rm -rf /Library/Developer/CommandLineTools
```

## How to verify

```
ls "$HOME/Library/Application Support/iTerm2/DynamicProfiles"
grep -n "mac-dev-setup" "$HOME/.zshrc" "$HOME/.zprofile"
ls "$HOME/.config/mac-dev-setup"
```

The first command should not list the four profile files. The second should find
nothing. The third should report that the folder does not exist.

Then open a new terminal window and check that the shell still works.

## How to undo

The removal is undone by copying files back from the backup folder:

```
ls "$HOME/.mac-dev-setup-backups"
cp -R "$HOME/.mac-dev-setup-backups/<timestamp>/." "$HOME/"
```

Read the folder before you copy. It holds the files as they were just before
removal, in the same relative places.

## Common problems

The script stops because iTerm2 is running. Quit iTerm2 and run it again. This
is on purpose: a running iTerm2 can write the settings back when it quits.

The script says there is nothing to remove. The files were already gone, or the
steps were never run. Nothing is wrong.

A block is still in `~/.zshrc`. Check the marker lines. The script removes a
block only when both the start and the end marker are present and unchanged.

The shell reports an error after removal. Open a new window. If the error stays,
check `~/.zshrc` for a line that sources a file you deleted.

## Manual steps

- Remove the SSH key from GitHub before you delete it from the Mac.
- Sign out of any account that the removed apps held.
- Decide whether to keep the backups folder. It holds your old dotfiles.

## Versions

The tests run on macOS 26, Apple Silicon. The removal itself is not run in CI,
because it changes the home folder. It is on the manual check list. macOS
27.2.1 and Intel Macs are not tested.
