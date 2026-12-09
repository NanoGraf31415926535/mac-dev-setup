# Step 3: Homebrew and the Brewfile

## What this does and why

Homebrew installs the command line tools and the apps that the rest of this
repository uses. It keeps them in one place, and it can list, update and remove
them again.

On Apple Silicon, Homebrew lives in `/opt/homebrew`. On Intel, it lives in
`/usr/local`. The scripts read the chip and use the right path, so you do not
have to remember which one you have.

The installer asks for your password because it creates that folder and changes
its owner. That is the only part of this repository that needs `sudo`, and the
Homebrew installer asks for it itself.

## The four sections of the Brewfile

`Brewfile` is one file with four sections. Each section starts with a comment
line on its own, for example `# core`.

| Section | What is in it | When it is installed |
| --- | --- | --- |
| core | git, gh, jq, tree, wget, coreutils, gnu-sed, ripgrep, fd, bat, fzf, zoxide, starship, the zsh completion packages, watch | Always |
| dev | uv, fnm, postgresql@18, tmux, shellcheck, shfmt, gitleaks | Always |
| apps | iTerm2, Visual Studio Code, Meslo LG Nerd Font | Always |
| optional | pyenv, nvm, Docker, Rectangle, Raycast, 1Password, Firefox, Google Chrome, Stats, AppCleaner | Only with `--with-optional` |

The optional section is separate on purpose. Docker and the browsers are large,
and not everyone wants them.

## How install.sh builds a temporary Brewfile

`brew bundle install` reads one file. It does not know about sections. So
`install.sh` and `scripts/03-homebrew.sh` copy the sections you chose into a
temporary file, then run `brew bundle install --file` on that file. The
temporary file is deleted when the script exits.

The result is that the optional section is never installed by accident. To
include it:

```
./install.sh --only 3 --with-optional
```

## Commands

Run the step on its own:

```
./scripts/03-homebrew.sh
```

Run it through the entry point:

```
./install.sh --only 3
```

Install Homebrew by hand, if you prefer:

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Install everything in the Brewfile, including the optional section:

```
brew bundle install --file Brewfile
```

## How to verify

```
brew --version
brew list --formula | wc -l
brew list --versions git
```

The first prints the Homebrew version and its prefix. The second prints how many
formulae are installed. The third prints the git version that Homebrew sees.

Homebrew is on your PATH only after step 8 adds it to `~/.zprofile`. Until then,
use the full path, for example `/opt/homebrew/bin/brew`.

## How to undo

Remove one package:

```
brew uninstall <formula>
brew uninstall --cask <cask>
```

Remove Homebrew itself:

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"
```

The uninstall script lists what it will remove and asks before it removes
anything. Packages you installed with Homebrew go with it.

## Common problems

**"brew: command not found" after a correct install.**
Homebrew is installed but not on PATH. Step 8 adds the line to `~/.zprofile`.
Until then, run `/opt/homebrew/bin/brew` on Apple Silicon, or
`/usr/local/bin/brew` on Intel.

**A cask asks for your password.**
Some apps install files outside your home folder. Homebrew asks for `sudo` for
those. Read the prompt before you type your password.

**"Another active Homebrew process is already in use".**
Two installs are running at once. Wait for the other one to finish, then run the
step again.

**A package is missing after the install.**
Check the name in the Brewfile, then run `brew info <name>`. If Homebrew does not
know the name, the Brewfile has a typo. Report it as an issue.

**The optional section did not install.**
That is the default. Add `--with-optional`.

## Manual steps

None for the core, dev and apps sections. The Homebrew installer asks for your
password once, and the script waits for it.

To add a package later, add a line to the right section of `Brewfile`, then run
`./scripts/03-homebrew.sh` again. To remove one, delete the line and run
`brew uninstall <name>`.

The handbook page for Homebrew is here:
https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/08-packages/brew.md
