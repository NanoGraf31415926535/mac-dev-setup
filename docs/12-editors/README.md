# Step 12: editors

## What this does and why

This step sets up Visual Studio Code with a small settings file and a list of
extensions.

The settings file is `dotfiles/vscode/settings.json`. It sets four things that
matter for this repository:

- format on save, with ruff as the Python formatter
- a ruler at 88 columns, the width ruff uses by default
- spaces, not tabs, and a final newline in every file
- zsh as the terminal inside VS Code

The extension list is `dotfiles/vscode/extensions.txt`, one id per line. The
script installs each one with `code --install-extension`.

The settings file is copied over the one in VS Code. If a settings file is
already there, the script copies it to `~/.mac-dev-setup-backups/<timestamp>/`
first and prints the path. Nothing is deleted without a copy.

## Commands

Run the step on its own:

```sh
./scripts/12-editors.sh
```

The commands the script runs:

```sh
code --install-extension <id> --force
```

The `--force` flag updates an extension that is already installed, so a second
run gives the same result.

To install one extension by hand:

```sh
code --install-extension ms-python.python
```

To see what is installed:

```sh
code --list-extensions
```

The settings file lives here:

```
~/Library/Application Support/Code/User/settings.json
```

## How to verify

```sh
code --list-extensions
```

The list should hold the eight ids from `dotfiles/vscode/extensions.txt`.

Open VS Code, then Settings, then search for `format on save`. The switch is on.
Open any file and check the ruler at column 88.

Check the settings file directly:

```sh
cat "$HOME/Library/Application Support/Code/User/settings.json"
```

## How to undo

Restore your old settings file from the backup folder the script printed:

```sh
cp "$HOME/.mac-dev-setup-backups/<timestamp>/Library/Application Support/Code/User/settings.json" \
  "$HOME/Library/Application Support/Code/User/settings.json"
```

Remove an extension:

```sh
code --uninstall-extension <id>
```

If you had no settings file before, delete the one the script wrote:

```sh
rm "$HOME/Library/Application Support/Code/User/settings.json"
```

## Common problems

`code: command not found`. The command line tool is not installed. Open VS Code,
press Command+Shift+P, type `Shell Command: Install 'code' command in PATH`, and
run it. Then open a new terminal window.

An extension fails to install. Check the network, then run the same
`code --install-extension` command again. A failed install does not stop the
others, because the script runs one command per line.

Your settings change back after a restart. Settings Sync is on and it overwrites
the local file. Turn Sync off for settings, or add these values to the synced
set.

The Python formatter does nothing. The ruff extension is installed, but the
Python extension must be active for the file. Check the language mode in the
bottom right corner of the window.

## Manual steps

- Sign in to Settings Sync if you want the same settings on several Macs.
- Choose a colour theme. The settings file does not set one.
- Add your own keys to the settings file. The script replaces the file, so keep
  your changes in the repository copy or in a separate profile.
- Read the handbook page on
  [defaults](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/09-macos-tools/defaults.md)
  if you want to know how macOS stores app settings.

The scripts are checked on macOS 26 (Tahoe) on the GitHub Actions `macos-latest`
runner, Apple Silicon. macOS 27.2.1 and Intel Macs are not tested. The `code` command is not
installed on the runner, so the automated test checks the dry run only. The
extension install is on the manual check list.
