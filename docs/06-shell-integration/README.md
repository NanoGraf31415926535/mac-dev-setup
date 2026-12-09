# Step 6: iTerm2 shell integration

## What this does and why

Shell integration is a small script that iTerm2 provides for zsh. It tells the
terminal where your prompt starts, where the output of a command starts, and
what the return code was. The terminal can then do things that a plain shell
cannot.

With it turned on you get:

- Marks. A small blue triangle at the left of every prompt. You can jump
  between prompts with the keyboard.
- Command status. The triangle turns red when a command fails. Right click it
  to see the return code.
- Command history. Session > Open Command History shows the commands you ran,
  with the folder and the time.
- Recent directories. Session > Open Recent Directories lists the folders you
  use most, sorted by how often and how recently you used them.
- Upload and download with scp. Hold Option and drop a file into the window to
  upload it. Right click a file name in the output to download it.
- Automatic profile switching. iTerm2 can change profile when you log in to a
  host, if you set rules for it.

The script downloads one file and adds one marked block to `~/.zshrc`. It does
not change anything else.

## Commands

Run the step on its own:

```
./scripts/06-shell-integration.sh
```

See what it would do first:

```
./scripts/06-shell-integration.sh --dry-run
```

Or run it as part of the full install:

```
./install.sh --only 6
```

The script does two things:

1. Downloads `https://iterm2.com/shell_integration/zsh` to
   `~/.iterm2_shell_integration.zsh`. If the file is already there, it leaves it
   alone.
2. Adds this block to `~/.zshrc`, once:

```
# >>> mac-dev-setup shell integration >>>
if [[ -f "$HOME/.iterm2_shell_integration.zsh" ]]; then
  source "$HOME/.iterm2_shell_integration.zsh"
fi
# <<< mac-dev-setup shell integration <<<
```

The block checks that the file exists before it loads it, so a deleted file
does not break every new shell.

## How to verify

Open a new terminal window. Then check these:

- A small blue triangle appears at the left of the prompt.
- Run a command that fails, for example `ls /no-such-folder`. The triangle turns
  red.
- Right click the triangle. The menu shows the return code.
- Session > Open Command History opens a list of your commands.
- Session > Open Recent Directories opens a list of folders.

These were checked against iTerm2 3.7.9. The menu names can move between
releases.

## How to undo

```
./scripts/06-shell-integration.sh --remove
```

That removes the marked block from `~/.zshrc` and deletes
`~/.iterm2_shell_integration.zsh`. The file is copied to
`~/.mac-dev-setup-backups/<timestamp>/` first.

To undo it by hand, delete the block between the two marker lines in
`~/.zshrc`, then delete the file:

```
rm ~/.iterm2_shell_integration.zsh
```

Step 17 removes it too, together with the other changes.

## Common problems

The triangle does not appear.

- Open a new window, not a new tab in an old one. The block runs when the shell
  starts.
- Check that `~/.zshrc` holds the block: `grep -n "iterm2_shell_integration" ~/.zshrc`
- Check that the file is there: `ls -l ~/.iterm2_shell_integration.zsh`
- If your shell is bash, this step does not apply. The script is for zsh, which
  is the default shell on macOS since Catalina.

The marks appear in the wrong place, or twice.

- Some prompts and themes draw their own marks. Set `ITERM2_SQUELCH_MARK=1`
  before the integration script loads, then add the mark to your prompt
  yourself. The iTerm2 documentation explains the exact line for zsh.
- If you copied the example `dotfiles/zsh/.zshrc` over your own file and kept
  the installer block, the modules load twice. Keep one or the other.

The marks do not appear inside tmux.

- Shell integration is off inside tmux by default. Export
  `ITERM_ENABLE_SHELL_INTEGRATION_WITH_TMUX=1` before the script loads. It works
  with `tmux -CC`, not with the plain tmux interface.

The download fails.

- The script needs network access to iterm2.com. Run it again when the network
  is back. Nothing else in the step depends on the download.

## Manual steps

None for the script itself. Two things are worth knowing:

- iTerm2 also has a menu item, iTerm2 > Install Shell Integration. It does the
  same job and can install the utilities too. Use one route, not both.
- If you use a shell other than zsh, read the iTerm2 shell integration page for
  the file and the line for your shell. This repository only covers zsh.

For the commands used here, see the handbook page on the shell:
https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/10-shell/README.md
