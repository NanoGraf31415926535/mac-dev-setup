# Troubleshooting

The problems people hit most, with the check and the fix for each.

## Homebrew is not on PATH

Check:

```
brew --version
```

If the shell says `command not found`, Homebrew is installed but the shell does
not know where it is.

Fix, for Apple Silicon:

```
eval "$(/opt/homebrew/bin/brew shellenv)"
```

Fix, for Intel:

```
eval "$(/usr/local/bin/brew shellenv)"
```

To keep it, step 8 adds that line to `~/.zprofile`. Open a new terminal window
after the change.

## The brew prefix is wrong for this Mac

Check:

```
uname -m
which brew
```

`arm64` means Apple Silicon, and the prefix is `/opt/homebrew`. `x86_64` means
Intel, and the prefix is `/usr/local`. A Mac with the wrong prefix in a dotfile
finds one Homebrew and not the other.

Fix: use the line from step 8 for your chip, then open a new window.

## iTerm2 overwrote the settings when it quit

iTerm2 keeps its settings in memory and writes them when it quits. A change made
while it runs can be lost.

Fix: quit iTerm2, then run the step again. The scripts check whether iTerm2 is
running and stop when it is.

## A malformed Dynamic Profile makes iTerm2 ignore the whole folder

iTerm2 loads every file in the folder, and if one file is malformed it processes
none of them. It shows an alert with a View Log button.

Check one file:

```
plutil -lint "$HOME/Library/Application Support/iTerm2/DynamicProfiles/00-base.json"
```

Fix: correct the file, or remove it, then start iTerm2 again. A missing comma is
the usual cause. The error log is in Scripts > Manage > Console.

## The font does not show

Check that the font is installed:

```
system_profiler SPFontsDataType | grep -i meslo
```

Fix: pick the font in Settings > Profiles > Text > Font. The family from the
Brewfile is MesloLG Nerd Font. The PostScript name differs between Nerd Fonts
releases, which is why the profile does not set it.

If the font is missing, install it again:

```
brew install --cask font-meslo-lg-nerd-font
```

## Permission denied on ~/.ssh

Check:

```
ls -ld "$HOME/.ssh"
ls -l "$HOME/.ssh"
```

The folder should be `700` and the files should be `600`. SSH refuses keys that
other users can read.

Fix:

```
chmod 700 "$HOME/.ssh"
chmod 600 "$HOME/.ssh/config"
chmod 600 "$HOME/.ssh/id_ed25519"
```

## The code command is missing

Check:

```
code --version
```

Fix: open Visual Studio Code, press Command+Shift+P, run
`Shell Command: Install 'code' command in PATH`, then open a new terminal
window.

## PostgreSQL is not on PATH

Check:

```
psql --version
```

PostgreSQL 18 is keg only, so Homebrew does not link it into the main prefix.

Fix, for one window:

```
export PATH="$(brew --prefix postgresql@18)/bin:$PATH"
```

Step 8 adds the same line to `~/.config/mac-dev-setup/paths.zsh`, so a new
window has it.

If the server is not running:

```
brew services list
brew services start postgresql@18
```

## A step stopped halfway

The installer stops at the first step that fails and does not run the rest. The
message names the step.

Fix:

1. Read the message. Most failures are a missing tool or a missing password.
2. Run that step alone:

```
./install.sh --only 5
```

3. Run the rest when it passes.

Every step is safe to run twice. Files that already exist are copied to
`~/.mac-dev-setup-backups/<timestamp>/` before they are replaced.

## A test fails in CI but passes on this Mac

CI runs on `macos-latest`, which is macOS 26 on Apple Silicon. A test that needs
a GUI, a password, the App Store or Intel hardware cannot run there, and it is
on the manual check list in `docs/manual-checks.md`.

Check the job log first. If the failure is a missing tool, install it with
Homebrew and run the test again.

## Related pages

- [The macOS Terminal Handbook: brew](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/08-packages/brew.md)
- [The macOS Terminal Handbook: plutil](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/09-macos-tools/plutil.md)
- [The macOS Terminal Handbook: ssh keys](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/11-security/ssh-keys.md)
