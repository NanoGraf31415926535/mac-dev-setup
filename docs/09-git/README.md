# Step 9: git setup

## What this does and why

Git works without any configuration, but the first commit asks for a name and
an email, and some defaults are not what most people want. This step sets a
small, readable set of global settings, adds a global ignore file, and adds six
aliases.

Everything here is global, which means it applies to every repository on this
Mac. Nothing is written into a project.

The settings:

| Setting | Value | Why |
| --- | --- | --- |
| `user.name` | your name | Shown in every commit you make |
| `user.email` | your email | Shown in every commit, and used by GitHub |
| `init.defaultBranch` | `main` | New repositories start on main, not master |
| `pull.rebase` | `false` | `git pull` merges, which is easier to undo |
| `core.excludesFile` | `~/.gitignore_global` | One ignore file for every repository |
| `credential.helper` | `osxkeychain` | Tokens go to the macOS keychain, not to a file |

The aliases:

| Alias | Runs |
| --- | --- |
| `git st` | `git status` |
| `git co` | `git checkout` |
| `git br` | `git branch` |
| `git lg` | `git log --oneline --graph --decorate` |
| `git last` | `git log -1 HEAD` |
| `git unstage` | `git reset HEAD --` |

The global ignore file covers macOS files such as `.DS_Store`, editor folders,
`.env` files, Python caches and `node_modules`. It is a safety net, not a
replacement for a `.gitignore` in each project.

## Commands

```
./scripts/09-git.sh
./scripts/09-git.sh --dry-run
./install.sh --only 9
```

The script asks for your name and email only if git does not have them yet. It
does not ask again on a second run.

If you prefer to write the file yourself, copy the template:

```
cp dotfiles/git/.gitconfig.template ~/.gitconfig
```

Then replace `YOUR_NAME` and `you@example.com`. Use one route or the other, not
both, or the two files disagree.

The template uses placeholders for one reason: this repository is public. A
filled in copy holds a real name and a real email address, and that is personal
information. The same rule applies to your own dotfiles if you publish them.

## How to verify

```
git config --global --list
git config --global user.name
git config --global user.email
git lg
```

The first command prints every global setting. The next two print your name and
email. `git lg` in any repository prints a short graph of the history.

To check the ignore file:

```
git config --global core.excludesFile
ls -l ~/.gitignore_global
```

## How to undo

Remove one setting:

```
git config --global --unset alias.lg
```

Remove the ignore file setting and the file:

```
git config --global --unset core.excludesFile
rm ~/.gitignore_global
```

The name and email are the two settings you may want to keep. To remove them:

```
git config --global --unset user.name
git config --global --unset user.email
```

Step 17 does not remove git settings, because they are personal and easy to
keep. It prints the commands instead.

## Common problems

`fatal: unable to auto-detect email address`.

- `user.email` is not set. Run `git config --global user.email you@example.com`.

Commits show the wrong name.

- A repository can set its own `user.name`. Check with
  `git config --show-origin user.name` inside that repository.

`git lg` is not a git command.

- The alias was not written. Check `git config --global alias.lg`. If it is
  missing, run the step again.

A file you expect to be ignored is still tracked.

- The global ignore file only affects files that git does not track yet. For a
  file that is already tracked, run `git rm --cached <file>`.

Git asks for a password on every push.

- The credential helper is not set. Check `git config --global credential.helper`.
  It should print `osxkeychain`.
- A personal access token works as the password. GitHub does not accept an
  account password for git over HTTPS.

## Manual steps

None. The step is fully scripted, apart from typing your name and email.

The handbook has a git category page with the commands used here:

- https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/13-git/README.md
