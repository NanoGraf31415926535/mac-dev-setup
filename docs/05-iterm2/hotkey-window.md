# The hotkey window

## What this does and why

A hotkey window is a terminal window that opens and hides with one key press,
from any app. It is useful for a quick command without leaving what you are
doing.

iTerm2 calls this a dedicated hotkey window. The window belongs to a profile,
and the key is a global setting, so it works while another app is in front.

This repository ships the profile, `mac-dev-setup Hotkey`, with two keys set:

| Key | Value | Why |
| --- | --- | --- |
| `Hotkey Window Floats` | true | The window stays above other windows |
| `Hotkey Window AutoHides` | true | The window hides when it loses focus |

The profile also sets the dark colours, so the drop down matches the dark
profile.

## The proposed key

Option+Space.

Some input methods use Control+Space to switch languages, so Option+Space is
less likely to clash. If another app already uses it, pick a different key. The
key is yours to choose.

## Commands

There is no script for the hotkey. Use the settings window.

1. Open iTerm2.
2. Settings > Keys.
3. Click Create a Dedicated Hotkey Window.
4. iTerm2 creates a profile called Hotkey Window and opens its settings.
5. In the Hotkey field, press Option+Space.
6. Choose the profile `mac-dev-setup Hotkey` if you want the shipped colours and
   the float and auto hide settings.
7. Close the settings window.

If a hotkey window already exists, the button is called Configure Hotkey Window
instead. It is in Settings > Profiles > Keys for the profile that owns it.

## Why the hotkey is a manual step

The hotkey is stored as a global setting, not as a profile key. Writing it from
a script means writing into the iTerm2 settings file while iTerm2 may be
running, and iTerm2 can write its own copy when it quits. The result is a
setting that sometimes does not stick, with no clear error.

The settings window writes the value in the way iTerm2 expects, and it shows the
result straight away. So the profile is installed by the script, and the key is
set by hand once.

## How to verify

1. Open another app, for example Finder.
2. Press Option+Space.
3. The terminal window appears.
4. Press Option+Space again. The window hides.

Then click another window while the hotkey window is open. With auto hide on,
the hotkey window hides too.

## How to undo

Settings > Keys, find the hotkey window entry, and remove the key from the
Hotkey field. To remove the profile as well, delete
`30-hotkey.json` from the DynamicProfiles folder and restart iTerm2.

`./scripts/17-uninstall.sh` removes the profile file for you.

## Common problems

**The key does nothing.**
Another app may own it. Check the keyboard shortcuts in System Settings >
Keyboard > Keyboard Shortcuts. Then pick a different key.

**The window opens but does not hide.**
Auto hide may be off. Check `Hotkey Window AutoHides` in the profile, or the
setting in the hotkey window configuration.

**The window opens on the wrong screen.**
iTerm2 opens the hotkey window on the screen with the pointer, or on the screen
where it was last used, depending on the window type. Change the window type in
the hotkey window configuration.

**The window covers the menu bar.**
That is the window type. Choose a different type, for example a floating window,
in the hotkey window configuration.

**The colours are not the shipped ones.**
The hotkey window is using a different profile. Set the profile to
`mac-dev-setup Hotkey` in the hotkey window configuration.

## Manual steps

All of it. The hotkey window is on the manual check list in
`docs/manual-checks.md`, because it can only be checked in the iTerm2 window.
