# Key bindings

These bindings make the keys that work in most macOS text fields work in the
terminal too. They send the control sequences that zsh already understands,
so nothing extra is needed in the shell.

| Keys | Action in iTerm2 | Value | What it does |
| --- | --- | --- | --- |
| Option+Left | Send Escape Sequence | `b` | Move back one word |
| Option+Right | Send Escape Sequence | `f` | Move forward one word |
| Option+Delete | Send Hex Code | `0x17` | Delete the word before the cursor |
| Cmd+Left | Send Hex Code | `0x01` | Move to the start of the line |
| Cmd+Right | Send Hex Code | `0x05` | Move to the end of the line |
| Cmd+Delete | Send Hex Code | `0x15` | Delete to the start of the line |

## How to add one

1. Open iTerm2.
2. Settings > Profiles > Keys.
3. In Key Mappings, click the plus button.
4. In the Keyboard Shortcut field, press the key combination.
5. In the Action list, choose Send Escape Sequence or Send Hex Code.
6. Type the value from the table, without the backticks.
7. Click OK, then try it in a terminal window.

Repeat for each row. The mappings belong to the profile that is selected in the
Profiles list, so add them to the profile you use.

## Notes

Option+Left and Option+Right may already do this if your profile has the
"Natural Text Editing" preset applied. Check before you add a duplicate.

Cmd+Left and Cmd+Right are also used by some window managers. If another app
takes the key first, pick a different binding.

These bindings are on the manual check list in `docs/manual-checks.md`, because
they can only be checked in the iTerm2 window.
