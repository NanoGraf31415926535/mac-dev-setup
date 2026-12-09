# Step 16: maintenance

## What this does and why

A Mac collects old package versions, old downloads and old caches. This step
updates Homebrew, offers to upgrade the packages, removes what is no longer
needed, and writes a backup of your dotfiles.

The backup matters more than the cleanup. A dotfile change that goes wrong is
easy to undo when you have yesterday's copy.

## Commands

Run the step:

```
./scripts/16-maintenance.sh
```

The script runs these commands:

```
brew update
brew upgrade
brew cleanup --prune=all
```

`brew update` refreshes the list of packages. `brew upgrade` installs newer
versions of what you already have. `brew cleanup --prune=all` removes old
versions and old downloads, including files older than the prune age.

The script asks before `brew upgrade`, because an upgrade can change how a tool
behaves. It does not ask before `brew cleanup`, because cleanup only removes
files that are no longer in use.

Then it writes an archive of these files, if they exist:

- `~/.zshrc`
- `~/.zprofile`
- `~/.gitconfig`
- `~/.gitignore_global`
- `~/.config/mac-dev-setup`
- `~/.ssh/config`

The archive goes to `~/.mac-dev-setup-backups/<timestamp>/dotfiles-<timestamp>.tar.gz`.

Check what is out of date without changing anything:

```
brew outdated
softwareupdate --list
```

`softwareupdate --list` can take a minute. It asks Apple for the list of macOS
updates.

Update iTerm2 in the app with iTerm2 > Check for Updates, or with:

```
brew upgrade --cask iterm2
```

## How to verify

```
brew --version
brew list --versions | wc -l
ls -la "$HOME/.mac-dev-setup-backups"
```

The last command shows one folder per run. Open the newest one and check that
the archive is there and is not empty:

```
tar -tzf "$HOME/.mac-dev-setup-backups/<timestamp>/dotfiles-<timestamp>.tar.gz"
```

## How to restore a dotfile

The script prints the exact command. It looks like this:

```
tar -xzf "$HOME/.mac-dev-setup-backups/<timestamp>/dotfiles-<timestamp>.tar.gz" -C "$HOME"
```

Replace `<timestamp>` with the folder name you want. The files go back to the
places they came from. If a file already exists, tar replaces it, so copy the
current one first if you are not sure.

## How to undo

`brew cleanup` cannot be undone. It removes old versions and downloads, and
Homebrew downloads them again when they are needed. This is why the script does
not ask: nothing in use is removed.

`brew upgrade` can be reversed for one package by installing the older version
again, if Homebrew still has it:

```
brew install <formula>@<version>
```

The dotfile backup is a normal archive. Delete it when you no longer want it:

```
rm -rf "$HOME/.mac-dev-setup-backups/<timestamp>"
```

## Common problems

`brew upgrade` stops on one package. Read the message. A common cause is a
package that needs a newer macOS, or a cask that needs a password. Upgrade that
package on its own to see the full message.

`brew cleanup` reports that it skipped a package. Some packages are linked and
in use. Homebrew leaves them alone. This is normal.

The archive is missing a file. The script only adds files that exist. If
`~/.ssh/config` is missing, for example, it is not in the archive.

`softwareupdate --list` finds nothing. The Mac may be up to date, or the check
may need a network connection. Run it again later.

## Manual steps

- Read the list from `brew outdated` before you upgrade, so you know what
  changed.
- Install macOS updates from System Settings > General > Software Update. The
  script only lists them.
- Keep one backup outside the Mac, for example in a private repository or on an
  external disk. A backup on the same disk does not help if the disk fails.

## Versions

Checked with Homebrew on macOS 26, Apple Silicon. The commands are the same on
Intel, but the prefix is `/usr/local` instead of `/opt/homebrew`. macOS 27.2.1
is not tested.
