# Step 1: Prerequisites and pre flight check

## What this does and why

This step looks at the Mac and reports what it finds. It changes nothing.

A setup that fails halfway is harder to fix than a setup that stops at the
start. The check answers five questions before anything is installed:

- Which macOS version is this? iTerm2 3.7 needs macOS 13 or later. The current
  stable release is iTerm2 3.7.9, built on 20 November 2026.
- Which chip is this? The answer decides where Homebrew lives. Apple Silicon
  uses `/opt/homebrew`. Intel uses `/usr/local`. Every script in this
  repository reads the chip and picks the right prefix.
- Is there enough disk space? The Command Line Tools are about 1 GB, and a
  full Homebrew install with the Brewfile is a few GB more. The script warns
  below 10 GB free.
- Is the network up? Homebrew, the Command Line Tools and the font all come
  from the internet.
- Are the Command Line Tools and Homebrew already here? If they are, later
  steps skip the work.

The tested versions are macOS 26 (Tahoe) on the GitHub Actions `macos-latest`
runner, Apple Silicon, and iTerm2 3.7.9. macOS 27.2.1 is the current public
release but is not tested here. Intel Macs are supported by the scripts but are
not tested in CI, because the runner is Apple Silicon.

## Commands

Run the step on its own:

```
./scripts/01-preflight.sh
```

Run it through the entry point:

```
./install.sh --only 1
```

The script runs these commands and prints the result of each:

```
sw_vers -productVersion
uname -m
df -Pk /
curl -fsS -m 8 -o /dev/null https://github.com
xcode-select -p
```

## How to verify

The output has one line per check. A healthy Mac looks like this:

```
macOS version: 26.7.3
Chip: arm64
Homebrew prefix: /opt/homebrew
Free disk space on /: 120 GB
Internet: github.com is reachable
Xcode Command Line Tools: not installed. Step 2 installs them.
Homebrew: not installed. Step 3 installs it.
```

A line that starts with `warning:` is not a failure. It is something to fix
before you go on. For example, a warning about disk space means you should free
some space first.

## How to undo

Nothing. This step only reads. It writes no file and changes no setting.

## Common problems

**The script stops with "this script runs on macOS only".**
You are on Linux or in a container. These scripts are for a Mac.

**"Less than 10 GB free".**
Empty the Trash, remove old downloads, or check large folders with
`du -sh ~/*`. The handbook has a page on disk tools:
https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/07-disk/README.md

**"github.com is not reachable".**
Check the network, a VPN, or a proxy. Homebrew cannot install without it.

**"Unknown chip type".**
The scripts know `arm64` and `x86_64`. A different answer means an unusual
machine, and the Homebrew prefix may be wrong. Stop and read
`docs/03-homebrew/README.md` before you continue.

**macOS 12 or older.**
iTerm2 3.7 will not run. Either update macOS, or install an older iTerm2
release from https://iterm2.com/downloads.html and skip step 4.

## Manual steps

None. Everything in this step is automatic and read only.

If you want to see the same facts by hand, open the Apple menu and choose
About This Mac. The window shows the macOS version and the chip.
