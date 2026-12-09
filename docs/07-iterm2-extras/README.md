# Step 7: iTerm2 extras

## What this does and why

iTerm2 has four features that many people use every day: triggers, badges, the
status bar, and tmux integration. They are all set in the iTerm2 window.

This step does not change any of them. The script prints the steps and stops.
There are two reasons. The panels move between iTerm2 releases, so a script
that clicks through them would break. And each one is a choice about how you
work, not a setting that suits everyone.

The step is optional. Skip it if you do not need these features.

## Commands

```
./scripts/07-iterm2-extras.sh
```

The script prints the settings paths and one example for each feature. Nothing
is written to disk.

The only package involved is tmux, which is already in the dev section of the
Brewfile. If you skipped that section:

```
brew install tmux
```

## How to verify

Each feature has its own check. Do them in the iTerm2 window.

Triggers. Settings > Profiles > Advanced > Triggers. Add a trigger with the
regular expression `(error|failed)` and the action Highlight Text, colour red.
Then run a command that prints the word error. The word is highlighted.

Badges. Settings > Profiles > General > Badge. Type `\\(session.hostname)` and
close the settings. The host name appears in large text in the top right of the
session. Use a fixed word instead if you prefer, for example LOCAL.

Status bar. Settings > Profiles > Session, turn on Status bar enabled, then use
Configure Status Bar to choose the components. The bar appears at the bottom of
the window. Components such as the current folder and the git branch need shell
integration from step 6.

tmux integration. Run `tmux -CC` in a session. tmux windows open as native
iTerm2 windows and tabs. Detach with Control+b then d, and reattach with
`tmux -CC attach`.

## How to undo

Each feature is turned off in the same panel where you turned it on:

- Triggers: select the trigger in Settings > Profiles > Advanced > Triggers and
  click the minus button.
- Badge: clear the text field in Settings > Profiles > General > Badge.
- Status bar: turn off Status bar enabled in Settings > Profiles > Session.
- tmux: exit the session with the detach key, then `tmux kill-server` if you
  want to stop the server too.

Nothing in this step is stored in this repository, so there is no file to
remove.

## Common problems

The badge shows the text but not the host name.

- The variable is written with a backslash and brackets: `\\(session.hostname)`.
  A single backslash is not enough.
- The host name comes from shell integration. Install step 6 first.

The status bar components are empty.

- Most components read data from shell integration. Install step 6 first.
- The bar belongs to the profile, so check the profile you are using.

`tmux -CC` opens a plain tmux session.

- The `-CC` flag must be on the command that starts or attaches the session.
- If tmux is not installed, the shell reports `command not found`. Install it
  with `brew install tmux`.

A trigger fires too often.

- Triggers match every line of output. Make the regular expression narrower, or
  turn on the option that limits the trigger to the command output you want.

## Manual steps

All four features are manual. They are on the manual check list in
`docs/manual-checks.md`, because they can only be checked in the iTerm2 window.

The iTerm2 documentation for each feature:

- Triggers: https://iterm2.com/documentation-triggers.html
- Badges: https://iterm2.com/documentation-badges.html
- Status bar: https://iterm2.com/documentation-status-bar.html
- tmux integration: https://iterm2.com/documentation-tmux-integration.html
