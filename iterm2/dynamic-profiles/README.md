# Dynamic Profiles

iTerm2 reads every file in `~/Library/Application Support/iTerm2/DynamicProfiles`
when it starts, and again whenever the folder changes. The files are property
lists. JSON is the easiest form to read and to review in a pull request.

Two keys are required in every profile: `Name` and `Guid`. The `Guid` is how
iTerm2 knows that this is the same profile as last time. If you copy a profile,
change the `Guid`, or iTerm2 ignores the copy.

Files load in alphabetical order. A profile that names a parent must load after
that parent, which is why the base file starts with `00`.

## The four profiles

| File | Profile | Parent | What it sets |
| --- | --- | --- | --- |
| `00-base.json` | mac-dev-setup Base | none | Behaviour only: scrollback, bell, blur, transparency, non-ASCII font |
| `10-dark.json` | mac-dev-setup Dark | mac-dev-setup Base | The dark colour set |
| `20-light.json` | mac-dev-setup Light | mac-dev-setup Base | The light colour set |
| `30-hotkey.json` | mac-dev-setup Hotkey | mac-dev-setup Base | The dark colour set, plus the drop down window keys |

## Why each key is there

`Name` and `Guid` are required. The `Guid` values in this repository are fixed,
so a new copy of a file updates the same profile instead of adding another one.

`Tags` puts all four profiles under one tag in the profile list, so they are
easy to find and easy to remove.

`Unlimited Scrollback` keeps the whole session in memory. The trade is memory
use on very long sessions. Set `Scrollback Lines` instead if you prefer a limit.

`Silence Bell` and `Visual Bell` stop the sound and the flash that some shell
completions trigger.

`Blur` and `Transparency` are off. Both cost some graphics work, and a solid
background is easier to read. Turn them on in the settings window if you like.

`Use Non-ASCII Font` is off, so one font draws all the text. This keeps box
drawing and icons on the same grid.

`Dynamic Profile Parent Name` makes a profile inherit every key it does not set
from the named profile. The name is the one shown in the profile list.

`Hotkey Window Floats` keeps the drop down window above other windows.
`Hotkey Window AutoHides` hides it when it loses focus.

The colour keys are the full set: background, foreground, bold, cursor, cursor
text, selection, selected text, link, and ANSI 0 to 15. A full set means the
profile does not borrow colours from the default profile.

## What is deliberately not set

The font. The PostScript name of a Nerd Font changes between releases, and a
wrong name makes iTerm2 fall back to its own font without a clear message. Pick
the font once in Settings > Profiles > Text > Font. The family from the
Brewfile is MesloLG Nerd Font.

The working directory. A real path would put a user name in a public file. The
profile inherits the setting from your default profile instead.

The hotkey itself. That is a global setting, not a profile key. See
`docs/05-iterm2/hotkey-window.md`.

## Editing

Changes made in the settings window are not written back to these files. Edit
the JSON, save, and iTerm2 reloads it. If a file is malformed, iTerm2 shows an
alert and ignores every file in the folder until it is fixed. Check a file with:

```
plutil -lint iterm2/dynamic-profiles/00-base.json
```
