# Step 5: iTerm2 profiles and colours

## What this does and why

A profile is a set of terminal settings with a name: colours, font, scrollback,
bell, and how the window behaves. iTerm2 keeps profiles in its settings file,
which is hard to review and hard to share.

Dynamic Profiles are the same profiles, stored as files you can read, review and
put in a repository. iTerm2 reads them at start, and again whenever the folder
changes. That makes them a good fit for a public repository.

This step installs four profiles and explains the keys in each one.

## Where the files live

```
~/Library/Application Support/iTerm2/DynamicProfiles
```

iTerm2 creates the folder. The script copies four files into it:

| File | Profile | Parent |
| --- | --- | --- |
| `00-base.json` | mac-dev-setup Base | none |
| `10-dark.json` | mac-dev-setup Dark | mac-dev-setup Base |
| `20-light.json` | mac-dev-setup Light | mac-dev-setup Base |
| `30-hotkey.json` | mac-dev-setup Hotkey | mac-dev-setup Base |

The numbers at the start of each name are there for load order. Files load in
alphabetical order, and a profile that names a parent must load after that
parent.

## The keys that matter

`Name` and `Guid` are required in every profile. The `Guid` is how iTerm2 knows
that this is the same profile as last time. If you copy a profile and keep the
`Guid`, iTerm2 ignores the copy. If you change the `Guid`, iTerm2 treats it as a
new profile.

`Dynamic Profile Parent Name` makes a profile inherit every key it does not set
from the named profile. That is why the dark and light files only carry colours.

`Tags` puts all four profiles under one tag in the profile list.

`Unlimited Scrollback` keeps the whole session. `Silence Bell` and
`Visual Bell` stop the sound and the flash. `Blur` and `Transparency` are off,
because a solid background is easier to read.

`Hotkey Window Floats` and `Hotkey Window AutoHides` belong to the drop down
window. See `hotkey-window.md`.

## What is deliberately not set

The font. The PostScript name of a Nerd Font changes between releases. A wrong
name makes iTerm2 fall back to its own font without a clear message, so the font
is chosen once in Settings > Profiles > Text > Font.

The working directory. A real path would put a user name in a public file. The
profile inherits the setting from your default profile instead.

The hotkey itself. That is a global setting, not a profile key.

## Commands

Run the step on its own:

```
./scripts/05-iterm2-profiles.sh
```

Run it through the entry point:

```
./install.sh --only 5
```

Check one file by hand:

```
plutil -lint iterm2/dynamic-profiles/00-base.json
```

The script checks every file with `plutil -lint` after it copies it. A file that
fails the check stops the script with an error, so you can fix it before you
open iTerm2.

## How to verify

1. Quit iTerm2, then open it again.
2. Open Settings > Profiles.
3. Four profiles appear with the Dynamic tag: Base, Dark, Light and Hotkey.
4. Select one and look at the colours in the Colors tab.

Make one the default: Settings > Profiles > Other Actions > Set as Default.

## How to undo

Delete the four files from the DynamicProfiles folder, then quit and open
iTerm2 again:

```
rm "$HOME/Library/Application Support/iTerm2/DynamicProfiles/00-base.json"
rm "$HOME/Library/Application Support/iTerm2/DynamicProfiles/10-dark.json"
rm "$HOME/Library/Application Support/iTerm2/DynamicProfiles/20-light.json"
rm "$HOME/Library/Application Support/iTerm2/DynamicProfiles/30-hotkey.json"
```

`./scripts/17-uninstall.sh` does this for you, and copies the files to a backup
folder first.

## Common problems

**No profiles appear.**
Check the folder path. Check that iTerm2 was restarted. Then open
Scripts > Manage > Console and look for an error.

**iTerm2 shows an alert about a profile.**
One file is malformed, and iTerm2 ignores every file in the folder until it is
fixed. Run `plutil -lint` on each file to find the broken one.

**A profile is ignored.**
Its `Guid` matches another profile. Give it a new one with `uuidgen`.

**Changes in the settings window do not stick.**
That is expected. A Dynamic Profile is read from the file. Changes made in the
window are not written back, unless the profile has `"Rewritable": true`. These
files do not set it.

**The colours look wrong in the light profile.**
Check that the profile's parent is `mac-dev-setup Base`, and that the file
loaded after the base file.

## Manual steps

1. Quit iTerm2 before you run the step. iTerm2 can write its own copy of the
   settings when it quits, and that can undo the change.
2. Pick the font in Settings > Profiles > Text > Font.
3. Choose a default profile.
4. Import a colour preset if you want one, as described in `colors.md`.

The key bindings are in `keys.md`. The drop down window is in
`hotkey-window.md`.
