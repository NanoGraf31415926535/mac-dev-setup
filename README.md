# mac-dev-setup

Scripts and documentation that take a fresh Mac, or a freshly wiped one, to a
clean terminal and development environment. iTerm2 is the terminal. Everything
is a script you can read before you run it, with a page that explains what it
does, how to check it, and how to undo it.

It is for two readers: someone who has just bought a Mac and wants a working
setup without guessing, and a working developer who wants the same setup again
on a new machine, with the reasons written down.

This repository is a companion to
[The macOS Terminal Handbook](https://github.com/NanoGraf31415926535/mac-terminal-handbook),
which explains the commands themselves. Where a step uses a command from the
handbook, the page links to it.

## Quick start

```
git clone https://github.com/NanoGraf31415926535/mac-dev-setup.git
cd mac-dev-setup
./install.sh --dry-run --all
./install.sh --all
```

The dry run prints every command and changes nothing. Read the output, then run
the second command. To choose steps, run `./install.sh` with no options and
answer the question, or use `--only 1,2,3`.

Every script is safe to run twice. Existing files are copied to
`~/.mac-dev-setup-backups/<timestamp>/` before they change, and the script says
where.

## What this changes on your Mac

Read this before the first real run.

- Installs Homebrew packages and casks from the `Brewfile`. The optional section
  is installed only with `--with-optional`.
- Adds one marked block to `~/.zshrc` and one to `~/.zprofile`. Your own lines
  stay where they are.
- Writes five small files to `~/.config/mac-dev-setup/`.
- Writes four Dynamic Profiles to
  `~/Library/Application Support/iTerm2/DynamicProfiles/`.
- Downloads the iTerm2 shell integration script to `~/.iterm2_shell_integration.zsh`.
- Sets global git settings: name and email if you give them, the default branch,
  the pull setting, the credential helper, six aliases, and a global ignore file.
- Creates an SSH key if you do not have one, and writes `~/.ssh/config` if it
  does not exist.
- Replaces the VS Code user settings file, after a backup, and installs the
  extensions in `dotfiles/vscode/extensions.txt`.
- Writes nine macOS defaults. Each one is listed with its undo command in
  [step 13](docs/13-macos-defaults/README.md).
- Reads the security settings. It changes none of them.

It does not change your shell to zsh, does not touch your password manager, and
does not remove anything it did not install.

## Table of contents

1. [Prerequisites and pre flight check](docs/01-prerequisites/README.md)
2. [Xcode Command Line Tools](docs/02-xcode-clt/README.md)
3. [Homebrew and the Brewfile](docs/03-homebrew/README.md)
4. [iTerm2 and the Nerd Font](docs/04-iterm2-install/README.md)
5. [iTerm2 profiles, colours and keys](docs/05-iterm2/README.md)
6. [iTerm2 shell integration](docs/06-shell-integration/README.md)
7. [iTerm2 extras](docs/07-iterm2-extras/README.md)
8. [Shell setup](docs/08-shell/README.md)
9. [Git setup](docs/09-git/README.md)
10. [SSH and GitHub](docs/10-ssh/README.md)
11. [Languages and runtimes](docs/11-languages/README.md)
12. [Editors](docs/12-editors/README.md)
13. [macOS defaults](docs/13-macos-defaults/README.md)
14. [Security basics](docs/14-security/README.md)
15. [Syncing iTerm2 settings](docs/15-iterm2-sync/README.md)
16. [Maintenance](docs/16-maintenance/README.md)
17. [Reset and uninstall](docs/17-reset/README.md)

Reference pages:

- [Manual checks](docs/manual-checks.md), everything that cannot run in CI
- [Troubleshooting](docs/troubleshooting.md)
- [Privacy checklist](docs/privacy-checklist.md), run it before every push
- [Uninstall](docs/uninstall.md)

## How to run the tests

```
./scripts/run-all-tests.sh
```

The tests run in a temporary home folder, never in yours. They cover the dry
run, idempotency, dotfile backups, the JSON and plist files, the Brewfile, the
writing rules, the privacy rules, the relative links, and shellcheck.

CI runs the same command on `macos-latest` on every push and pull request, and
runs gitleaks in a second job.

## Tested versions

- macOS 26 (Tahoe) on the GitHub Actions `macos-latest` runner, Apple Silicon.
- iTerm2 3.7.9, the stable release built on 20 November 2026.

macOS 27.2.1 is the current public release. The scripts are written to work on
it, but the tests have not run there. Intel Macs are handled by the scripts,
including the `/usr/local` Homebrew prefix, but CI runs on Apple Silicon only.
Both are on the [manual check list](docs/manual-checks.md).

## Known limitations

- The iTerm2 window cannot be tested in CI. Colours, the font, the hotkey
  window and the key bindings are checked by hand, and the list is in
  [manual checks](docs/manual-checks.md).
- The key bindings are documented, not scripted. The reason is in
  `iterm2/keybindings/README.md`.
- The font is chosen in the iTerm2 window, because the PostScript name of a
  Nerd Font changes between releases.
- The uninstall script removes the files and settings this repository added. It
  prints the commands for Homebrew packages and git settings instead of running
  them, so you decide what leaves your Mac.
- The scripts do not run on Linux. They stop with a clear message.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md). The short version: no emoji, no long
dashes, check every command on a real Mac, and run the tests.

## Licence

MIT. See [LICENSE](LICENSE).
