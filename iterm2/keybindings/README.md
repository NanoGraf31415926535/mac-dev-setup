# Key bindings

The bindings are in `keymap.md`. They are set in the iTerm2 window, not by a
file in this repository.

## Why they are not a JSON file

A profile can hold a `Key Map`, and a Dynamic Profile can set it. The entries
use internal action numbers, for example the number for "send this text" or
"send these bytes". Those numbers are part of the iTerm2 source, they are not
documented as a public interface, and they can change between releases.

Writing them into a public repository would mean shipping numbers that may be
wrong on the next iTerm2 release, with no error message when they are. The
bindings are short, they are set once, and the settings window shows the result
straight away. So they are documented here and checked by hand.

If you want to script them anyway, the safe route is to set them once in the
window, then use Settings > Profiles > Other Actions > Save Profile as JSON and
copy the `Key Map` block into your own profile file. Check the result on your
iTerm2 version before you rely on it.
