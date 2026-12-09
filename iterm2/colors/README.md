# Colour presets

Two `.itermcolors` files. The format is a property list of colour dictionaries,
the same format iTerm2 writes when you export a preset.

| File | Base | Use |
| --- | --- | --- |
| `mac-dev-setup-dark.itermcolors` | Tomorrow Night | Dark rooms, long sessions |
| `mac-dev-setup-light.itermcolors` | Tomorrow | Bright rooms, projectors |

Both palettes come from the Tomorrow themes by Chris Kempson, which are
published under the MIT licence. The values are listed in
`docs/05-iterm2/colors.md` so you can check them without opening the file.

## Import

1. Open iTerm2.
2. Settings > Profiles > Colors.
3. Open the Color Presets menu, then Import.
4. Choose one of the two files.
5. Pick the preset from the same menu.

The preset is stored in the iTerm2 settings, not in this repository. The
Dynamic Profiles already carry the same colours, so importing is only needed if
you want to apply the palette to a profile of your own.

## Check a file

```
plutil -lint iterm2/colors/mac-dev-setup-dark.itermcolors
```

## Contrast

The light preset uses `#d6d6d6` for ANSI 7, not white, so that text in that
colour stays visible on the white background. ANSI 15 is white, which is meant
for bold text and for use on a dark background.
