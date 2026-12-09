# Step 2: Xcode Command Line Tools

## What this does and why

The Command Line Tools are a small part of Xcode, without the editor. They give
you the compiler, the macOS headers, `make`, and `git`.

You need them for two reasons:

- Homebrew builds or checks some packages with the compiler.
- `git` comes from this package on a new Mac. Without it, you cannot clone a
  repository, and some Homebrew steps fail with a confusing message.

The download is about 1 GB. On a slow connection it can take a while.

The tested version is macOS 26 (Tahoe) on the GitHub Actions `macos-latest`
runner, Apple Silicon. macOS 27.2.1 is not tested here.

## Commands

Run the step on its own:

```
./scripts/02-xcode-clt.sh
```

Run it through the entry point:

```
./install.sh --only 2
```

The script checks for the tools first:

```
xcode-select -p
pkgutil --pkg-info=com.apple.pkg.CLTools_Executables
```

If both fail, it runs:

```
xcode-select --install
```

That command opens a macOS dialog. The script cannot click the dialog for you.

## How to verify

Run the check again, or run these two commands:

```
xcode-select -p
pkgutil --pkg-info=com.apple.pkg.CLTools_Executables
```

The first prints a path, usually
`/Library/Developer/CommandLineTools`. The second prints a package record with
a version and a location. Then check git:

```
git --version
```

## How to undo

Removing the tools is rarely useful, because Homebrew and git need them. If you
really want to remove them:

```
sudo rm -rf /Library/Developer/CommandLineTools
```

This needs `sudo` and it removes files that other tools use. Read the warning
first, and expect Homebrew to stop working until you install the tools again.

## Common problems

**The dialog does not appear.**
It may be behind other windows, or a previous install is still running. Check
the menu bar for a progress item. If nothing happens, run
`xcode-select --install` in Terminal by hand.

**"xcode-select: error: command line tools are already installed".**
That is not a problem. The tools are there. The script treats this as done.

**The download stops at the end.**
Open System Settings > General > Software Update. A pending Command Line Tools
update sometimes shows there.

**`git` still points at a stub.**
On a new Mac, `git --version` can ask you to install the tools. Accept, then run
the check again.

## Manual steps

1. Accept the macOS dialog when it appears.
2. Wait for the download to finish. Do not close the dialog.
3. Run `./scripts/02-xcode-clt.sh` again to confirm the result.

The handbook page for the command is here:
https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/08-packages/xcode-select.md
