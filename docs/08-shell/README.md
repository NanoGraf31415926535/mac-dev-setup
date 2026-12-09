# Step 8: shell setup

## What this does and why

A shell configuration file grows over the years. One long `~/.zshrc` becomes
hard to read, and hard to undo. This step splits the configuration into small
files with one job each, and keeps your own files in place.

The modules live in `~/.config/mac-dev-setup/`:

| File | What it holds |
| --- | --- |
| `paths.zsh` | PATH entries for PostgreSQL, fnm and uv |
| `aliases.zsh` | Short names for common commands |
| `functions.zsh` | `mkcd` and `serve` |
| `prompt.zsh` | The starship prompt, if starship is installed |
| `completions.zsh` | Completions, autosuggestions and syntax highlighting |

The installer does not replace `~/.zshrc`. It adds one marked block that loads
the modules, and one marked block in `~/.zprofile` that adds Homebrew to PATH.
Your own settings stay where they are, above or below the block.

The block in `~/.zshrc`:

```
# >>> mac-dev-setup shell >>>
for f in "$HOME/.config/mac-dev-setup/"*.zsh; do
  [[ -r "$f" ]] && source "$f"
done
# <<< mac-dev-setup shell <<<
```

The block in `~/.zprofile`:

```
# >>> mac-dev-setup path >>>
eval "$(/opt/homebrew/bin/brew shellenv)"
# <<< mac-dev-setup path <<<
```

The Homebrew line differs by chip. The script writes `/opt/homebrew` on Apple
Silicon and `/usr/local` on Intel. Both are correct for a standard Homebrew
install.

## Commands

```
./scripts/08-shell.sh
./scripts/08-shell.sh --dry-run
./install.sh --only 8
```

The script copies the five modules into `~/.config/mac-dev-setup/`, then adds
the two blocks. If a module is already there, the old copy goes to
`~/.mac-dev-setup-backups/<timestamp>/` first.

Two example files show the same setup written out as whole files:

- `dotfiles/zsh/.zshrc` adds history settings and loads the modules.
- `dotfiles/zsh/.zprofile` adds Homebrew to PATH.

Use them if you prefer to start from a complete file. If you copy the example
`.zshrc` over your own, remove the installer block first, or the modules load
twice.

## How to verify

Open a new terminal window. Then run:

```
echo $PATH
alias ll
type mkcd
```

`echo $PATH` should list `/opt/homebrew/bin` on Apple Silicon, or
`/usr/local/bin` on Intel, near the front. `alias ll` should print
`ll='ls -lhG'`. `type mkcd` should say that mkcd is a shell function.

To check the prompt, look at the window. With starship installed, the prompt
shows the folder and the git branch. Without starship, zsh keeps its own prompt
and nothing breaks.

To check completions, type `git ch` and press Tab. You should see `checkout`
and `cherry-pick` in the list.

## How to undo

Remove the two blocks and the folder:

```
./scripts/17-uninstall.sh
```

That copies `~/.config/mac-dev-setup` to the backup folder, removes it, and
removes both marked blocks. Your own `~/.zshrc` and `~/.zprofile` stay.

To undo it by hand, delete the lines between the two marker lines in each file,
then remove the folder:

```
rm -rf ~/.config/mac-dev-setup
```

## Common problems

`brew: command not found` in a new window.

- The block in `~/.zprofile` did not run. `~/.zprofile` is read by login shells.
  Open a new window, or run `exec zsh -l`.
- Check the path in the block. On Intel it must be `/usr/local/bin/brew`.

The aliases work in one window but not another.

- The block is in `~/.zshrc`, which runs for interactive shells. A script that
  runs with `zsh script.sh` does not read it. That is normal.

The prompt looks wrong after the change.

- Remove or rename `~/.config/mac-dev-setup/prompt.zsh`, then open a new window.
  The other modules keep working.
- If you use your own prompt, keep it in `~/.zshrc` after the block, so it wins.

Completions are slow on the first Tab.

- `compinit` builds a cache the first time. Later tabs are faster.

`mkcd` says `usage: mkcd <folder>`.

- The function needs one argument: `mkcd projects`.

## Manual steps

None. The step is fully scripted.

For the shell itself, the handbook has a category page and a page on the
difference between bash and zsh:

- https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/10-shell/README.md
- https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/bash-vs-zsh.md

The scripts are tested on macOS 26 on Apple Silicon in CI. The Intel path is
written from the Homebrew prefix rule and is not tested in CI.
