# Key bindings

## What this does and why

The keys that move by word and jump to the start of a line work in most macOS
text fields. In a terminal they do nothing by default, because the terminal
sends the keys to the shell and the shell has its own idea of editing.

iTerm2 can translate a key press into a control sequence before the shell sees
it. zsh already understands those sequences, so the bindings need nothing extra
in the shell.

These bindings are set in the iTerm2 window, not by a file in this repository.
The reason is in `iterm2/keybindings/README.md`: the action numbers in a profile
key map are internal to iTerm2 and can change between releases.

## The bindings

| Keys | Action in iTerm2 | Value | What it does |
| --- | --- | --- | --- |
| Option+Left | Send Escape Sequence | `b` | Move back one word |
| Option+Right | Send Escape Sequence | `f` | Move forward one word |
| Option+Delete | Send Hex Code | `0x17` | Delete the word before the cursor |
| Cmd+Left | Send Hex Code | `0x01` | Move to the start of the line |
| Cmd+Right | Send Hex Code | `0x05` | Move to the end of the line |
| Cmd+Delete | Send Hex Code | `0x15` | Delete to the start of the line |

## Commands

There is no script for this. Use the settings window.

1. Open iTerm2.
2. Settings > Profiles > Keys.
3. In Key Mappings, click the plus button.
4. In the Keyboard Shortcut field, press the key combination.
5. In the Action list, choose Send Escape Sequence or Send Hex Code.
6. Type the value from the table, without the backticks.
7. Click OK.

Repeat for each row. The mappings belong to the profile selected in the Profiles
list, so add them to the profile you use.

## How to verify

Open a new terminal window and type a long command without pressing Enter. Then:

- Option+Left and Option+Right move the cursor by word.
- Cmd+Left and Cmd+Right move to the start and the end of the line.
- Option+Delete removes the word before the cursor.
- Cmd+Delete removes everything from the cursor to the start of the line.

If a key does nothing, the mapping is on a different profile, or another app
took the key first.

## How to undo

Settings > Profiles > Keys, select the mapping in Key Mappings, then click the
minus button. Repeat for each one.

## Common problems

**Option+Left already works.**
Your profile may have the Natural Text Editing preset applied. Check before you
add a duplicate. Two mappings for one key can send two sequences.

**A key does nothing at all.**
Another app may own the key. macOS input sources use Control+Space, and some
window managers use Cmd+Left and Cmd+Right. Pick a different binding.

**The cursor moves by word but the word boundary is wrong.**
zsh decides where a word starts. The binding only sends the sequence. Check
`WORDCHARS` in your zsh settings if you want a different rule.

**The mapping works in one tab and not another.**
The tab uses a different profile. Add the mapping to that profile too.

## Manual steps

All of it. The bindings are on the manual check list in
`docs/manual-checks.md`, because they can only be checked in the iTerm2 window.

The handbook has a page on zsh and its editing keys:
https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/10-shell/README.md
