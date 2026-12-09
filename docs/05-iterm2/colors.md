# Colour presets

## What this does and why

iTerm2 stores colours per profile. A colour preset is a named set of colours
that you can apply to any profile, and a `.itermcolors` file is that preset
written to disk.

This repository ships two presets, one dark and one light. The Dynamic Profiles
already carry the same colours, so the presets are mainly useful when you want
the palette on a profile of your own.

Both palettes come from the Tomorrow themes by Chris Kempson, published under
the MIT licence. The values are the published ones, not a new scheme.

## The dark preset

| Key | Hex |
| --- | --- |
| Background | `#1d1f21` |
| Foreground | `#c5c8c6` |
| Bold | `#c5c8c6` |
| Cursor | `#c5c8c6` |
| Cursor text | `#1d1f21` |
| Selection | `#373b41` |
| Selected text | `#c5c8c6` |
| Link | `#81a2be` |
| ANSI 0 to 7 | `#1d1f21` `#cc6666` `#b5bd68` `#f0c674` `#81a2be` `#b294bb` `#8abeb7` `#c5c8c6` |
| ANSI 8 to 15 | `#969896` `#cc6666` `#b5bd68` `#f0c674` `#81a2be` `#b294bb` `#8abeb7` `#ffffff` |

## The light preset

| Key | Hex |
| --- | --- |
| Background | `#ffffff` |
| Foreground | `#4d4d4c` |
| Bold | `#4d4d4c` |
| Cursor | `#4d4d4c` |
| Cursor text | `#ffffff` |
| Selection | `#d6d6d6` |
| Selected text | `#4d4d4c` |
| Link | `#4271ae` |
| ANSI 0 to 7 | `#000000` `#c82829` `#718c00` `#eab700` `#4271ae` `#8959a8` `#3e999f` `#d6d6d6` |
| ANSI 8 to 15 | `#000000` `#c82829` `#718c00` `#eab700` `#4271ae` `#8959a8` `#3e999f` `#ffffff` |

ANSI 7 in the light preset is `#d6d6d6`, not white, so that text in that colour
stays visible on the white background. ANSI 15 is white, which is meant for bold
text and for dark backgrounds.

## Commands

Import in the app:

1. Open iTerm2.
2. Settings > Profiles > Colors.
3. Open the Color Presets menu, then Import.
4. Choose `iterm2/colors/mac-dev-setup-dark.itermcolors` or the light file.
5. Pick the preset from the same menu.

Check a file without importing it:

```
plutil -lint iterm2/colors/mac-dev-setup-dark.itermcolors
```

## How to verify

After the import, the Colors tab shows the new background and foreground. Open a
file with `bat` or run `ls -G` to see the ANSI colours.

The preset list shows the name of the file. If the name is there but the colours
did not change, the preset was imported but not applied.

## How to undo

Settings > Profiles > Colors, open the Color Presets menu, and choose a
different preset. The imported preset stays in the list until you remove it with
the same menu.

## Common problems

**The import does nothing.**
The file may be malformed. Run `plutil -lint` on it. A file that fails the check
is not a valid property list.

**The colours look washed out.**
Check the profile's transparency and blur settings. Both change how the colours
look on screen.

**Text is hard to read in the light preset.**
Some programs assume a dark background and print light text. Use the dark preset
for those programs, or change the program's own colour setting.

**The preset is in the list but the profile ignores it.**
A Dynamic Profile sets its own colour keys, and those win. Change the JSON file,
not the preset, for those profiles.

## Manual steps

The import and the visual check are manual. They are on the manual check list in
`docs/manual-checks.md`, because they can only be checked by eye.
