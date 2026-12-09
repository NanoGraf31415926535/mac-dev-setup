# Step 4: iTerm2 and the Nerd Font

## What this does and why

This step installs two things:

- iTerm2, the terminal this repository is built around.
- Meslo LG Nerd Font, a font with the extra symbols that prompts and file
  listings use.

The font matters. Without a Nerd Font, a prompt that uses a branch symbol or a
folder icon shows a box or a question mark instead. The font is a normal font
once it is installed, so other apps can use it too.

The tested version is iTerm2 3.7.9, built on 20 November 2026, on macOS 26
(Tahoe), Apple Silicon. iTerm2 3.7 needs macOS 13 or later. macOS 27.2.1 is not
tested here.

## Commands

Run the step on its own:

```
./scripts/04-iterm2.sh
```

Run it through the entry point:

```
./install.sh --only 4
```

The script runs these two commands:

```
brew install --cask iterm2
brew install --cask font-meslo-lg-nerd-font
```

Both are safe to run twice. Homebrew reports that the item is already installed
and changes nothing.

## Updates

iTerm2 can update itself, and Homebrew can update it too. Pick one route and
stay with it, so the two do not disagree about the version.

In the app:

```
iTerm2 > Check for Updates
```

With Homebrew:

```
brew upgrade --cask iterm2
```

The Homebrew route is the one this repository uses, because the Brewfile already
lists the cask.

## How to verify

```
ls -d /Applications/iTerm.app
system_profiler SPFontsDataType | grep -i meslo
```

The first prints the app path. The second prints the font records. Then open
iTerm2 and check the version in the About window.

## How to undo

```
brew uninstall --cask iterm2
brew uninstall --cask font-meslo-lg-nerd-font
```

Removing the app does not remove its settings. Those live in
`~/Library/Preferences/com.googlecode.iterm2.plist` and in
`~/Library/Application Support/iTerm2`. Step 15 explains what is in them.

## Common problems

**"Cask iterm2 is already installed".**
Nothing to do. The app is there.

**The font is installed but the terminal still shows boxes.**
The font is installed, but the profile is not using it. Open Settings >
Profiles > Text, then choose MesloLG Nerd Font. This is a manual step, because
the PostScript name of the font changes between Nerd Fonts releases and a wrong
name makes iTerm2 fall back to its own font without a clear message.

**The app will not open.**
macOS may block an app that was downloaded outside the App Store. Open System
Settings > Privacy & Security and read the message. Do not turn Gatekeeper off.

**Two copies of iTerm2.**
If you installed iTerm2 by hand before, remove the copy in `/Applications` that
Homebrew did not install, then run `brew install --cask iterm2` again.

## Manual steps

1. Open iTerm2 once, so macOS finishes its first run checks.
2. Choose the font: Settings > Profiles > Text > Font, then MesloLG Nerd Font.
3. Choose the version route you want, in the app or with Homebrew.

The font choice is on the manual check list in `docs/manual-checks.md`, because
it can only be checked by eye.
