# Step 15: syncing iTerm2 settings

## What this does and why

iTerm2 can keep its settings in a folder that you choose, instead of only in the
macOS settings database. If that folder is in iCloud Drive or in a private git
repository, a second Mac can load the same settings.

This step does not change anything. It explains the feature, what the folder
holds, and what must stay out of a public repository. The script prints the same
text as this page.

The repository ships only the Dynamic Profiles and the colour presets, because
those files are safe to publish. The main settings file is not safe to publish
without a check.

## Commands

Print the steps:

```
./scripts/15-iterm2-sync.sh
```

Turn the feature on in the iTerm2 window:

1. Open iTerm2.
2. Settings > General.
3. In Settings, turn on Load settings from a custom folder or URL.
4. Choose an empty folder.
5. Quit iTerm2. It writes its settings to the folder.

Turn on Save changes to folder when iTerm2 quits if you want the folder to stay
up to date.

## What the folder holds

- `com.googlecode.iterm2.plist`, the main settings file.
- `DynamicProfiles`, the profiles from step 5.
- Snippets, notes and session icon settings, if you use them.

## What must stay out of a public repository

The plist can hold window titles, working folders, host names and command
history. Any of those can identify a person or a machine. Read
`docs/privacy-checklist.md` before you commit the folder anywhere.

Never commit the folder if it holds a token, a key or a `.env` file. The
`.gitignore` in this repository blocks the common cases, but it cannot know
about a file you add later.

## How to verify

1. Settings > General shows the folder path you chose.
2. Quit iTerm2, then list the folder:

```
ls -la "$HOME/Library/Application Support/iTerm2"
```

3. The plist appears in the folder after the first quit.

## How to undo

1. Settings > General.
2. Turn off Load settings from a custom folder or URL.
3. Quit iTerm2.

iTerm2 goes back to the settings in the macOS settings database. The folder and
its files stay where they are. Delete the folder yourself if you no longer want
it.

## Common problems

iTerm2 asks a question every time it quits. Save changes to folder when iTerm2
quits is on. Turn it off if you only want to load settings, not write them.

Two Macs changed the same setting. iTerm2 asks how to resolve the conflict the
next time it loads the folder. Pick the version you want, then quit the other
Mac before you change that setting again.

The folder is in iCloud Drive and the files are not downloaded yet. Open the
folder in Finder and wait for the download, then start iTerm2.

The settings did not change after an edit. iTerm2 reads the folder when it
starts. Quit it and open it again.

## Manual steps

- Choose the folder. The script cannot pick one for you.
- Sign in to iCloud Drive, if you use it for the folder.
- Decide whether the folder is public or private. A private repository is the
  safer choice for the plist.
- Check the folder against `docs/privacy-checklist.md` before the first commit.

## Versions

Checked against iTerm2 3.7.9 on macOS 26. The panel names can move between
iTerm2 releases. macOS 27.2.1 and Intel Macs are not tested.
