# Step 13: macOS defaults

## What this does and why

macOS keeps many settings in a database that the `defaults` command can read
and write. This step changes nine of them. Each one is small, each one is easy
to see, and each one has an undo command.

These settings are optional. Skip this step if you like the Mac as it is. Run
it with `--only 13` to run it alone.

The script writes a key, then offers to restart Finder, Dock and the menu bar so
the change shows at once. Without the restart, most changes appear the next time
the app starts.

## Commands

Run the step on its own:

```sh
./scripts/13-macos-defaults.sh
```

Undo every key in the table:

```sh
./scripts/13-macos-defaults.sh --revert
```

The table lists what the script writes. The undo command is the same for every
row: `defaults delete` removes the key, and macOS then uses its own default
value again.

| Setting | Domain and key | Value | Undo |
| --- | --- | --- | --- |
| Show all file extensions | `NSGlobalDomain AppleShowAllExtensions` | `true` | `defaults delete NSGlobalDomain AppleShowAllExtensions` |
| Faster key repeat | `NSGlobalDomain KeyRepeat` | `2` | `defaults delete NSGlobalDomain KeyRepeat` |
| Shorter delay before key repeat | `NSGlobalDomain InitialKeyRepeat` | `15` | `defaults delete NSGlobalDomain InitialKeyRepeat` |
| Show hidden files in Finder | `com.apple.finder AppleShowAllFiles` | `true` | `defaults delete com.apple.finder AppleShowAllFiles` |
| Show the path bar in Finder | `com.apple.finder ShowPathbar` | `true` | `defaults delete com.apple.finder ShowPathbar` |
| Use list view in Finder | `com.apple.finder FXPreferredViewStyle` | `Nlsv` | `defaults delete com.apple.finder FXPreferredViewStyle` |
| Hide the Dock until you point at it | `com.apple.dock autohide` | `true` | `defaults delete com.apple.dock autohide` |
| Save screenshots to the Desktop | `com.apple.screencapture location` | `$HOME/Desktop` | `defaults delete com.apple.screencapture location` |
| Save screenshots as PNG | `com.apple.screencapture type` | `png` | `defaults delete com.apple.screencapture type` |

After an undo, restart the app that owns the setting:

```sh
killall Finder
killall Dock
killall SystemUIServer
```

## How to verify

Read one key back:

```sh
defaults read com.apple.finder AppleShowAllFiles
```

The answer is `1` for true. For a key that is not set, the command prints an
error and the app uses the macOS default.

Check the visible result:

- Finder shows hidden files, and the path bar is at the bottom of the window.
- Finder opens in list view.
- The Dock hides until you move the pointer to the bottom edge.
- A screenshot with Command+Shift+4 lands on the Desktop as a PNG.
- Holding a letter key repeats it quickly.

## How to undo

Every row in the table has its own undo command. To undo all nine at once:

```sh
./scripts/13-macos-defaults.sh --revert
```

`defaults delete` on a key that was never set prints an error. The script
ignores that error, because the result is the same: the key is not there and
macOS uses its default.

## Common problems

The change does not show. Restart the app that owns the setting. Finder, Dock
and the menu bar are the three that matter here.

`defaults delete` prints `Domain ... does not exist`. The key was never set on
this Mac. Nothing is wrong.

A setting comes back after a macOS update. Some settings are reset by a major
update. Run the step again.

Hidden files stay hidden in open Finder windows. Each window keeps its own view
until you close and open it again.

The screenshot location is wrong. Check the value with
`defaults read com.apple.screencapture location`. If you moved the Desktop to
iCloud Drive, the path is still `$HOME/Desktop`.

## Manual steps

- Look at each change in the Finder and the Dock, and undo the ones you do not
  want.
- Decide about the key repeat values. `2` and `15` are fast. Raise them if the
  keyboard feels too sensitive.
- Read the handbook page on
  [defaults](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/09-macos-tools/defaults.md)
  for the general form of the command and for the other domains.

The scripts are checked on macOS 26 (Tahoe) on the GitHub Actions `macos-latest`
runner, Apple Silicon. The defaults themselves are not applied in CI, because
the runner has no Finder and no Dock to look at. The visible result is on the
manual check list. macOS 27.2.1 and Intel Macs are not tested.
