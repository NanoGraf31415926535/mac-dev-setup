# Step 14: security basics

## What this does and why

This step reads four security settings and tells you their state. It changes
nothing. The decisions are yours, and they are listed under Manual steps.

The four settings:

- FileVault encrypts the disk. Without it, anyone who takes the Mac can read the
  files by starting it in target disk mode or by removing the drive.
- The firewall blocks incoming connections that no app asked for.
- Gatekeeper checks an app the first time it starts, and blocks apps that are
  not signed and not notarised unless you allow them.
- A password manager keeps the passwords and the keys out of your dotfiles and
  out of your browser.

## Commands

Run the step on its own:

```sh
./scripts/14-security.sh
```

The commands the script runs to read the state:

```sh
fdesetup status
/usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate
spctl --status
```

The script also looks for `1Password.app`, `Bitwarden.app` and `KeePassXC.app`
in `/Applications`.

## How to verify

Run the script and read the four lines it prints.

`fdesetup status` prints `FileVault is On.` or `FileVault is Off.`.

`spctl --status` prints `assessments enabled` when Gatekeeper is on.

The firewall command prints one of these:

```
Firewall is enabled. (State = 1)
Firewall is disabled. (State = 0)
```

## How to undo

Nothing to undo. The script only reads.

If you change a setting by hand and want it back, the settings window is the
place to change it again. FileVault cannot be turned off without decrypting the
disk, which takes time and needs your password.

## Common problems

`fdesetup status` prints `FileVault is Off.` on a Mac that was set up with a
managed account. A management profile can control FileVault. Ask the person who
manages the Mac.

The firewall line says `State = 0` after you turned it on. Some VPN apps and
some virtual machine apps add their own rules. Check the Firewall options list
in System Settings.

`spctl --status` prints `assessments disabled`. Gatekeeper is off. Turn it back
on in System Settings > Privacy & Security. Do not leave it off to make one app
start. Allow that app once instead.

A password manager is installed but the script does not list it. The script
looks for three names only. Other managers are fine, and the script does not
need to know about them.

## Manual steps

1. Turn on FileVault in System Settings > Privacy & Security > FileVault. Keep
   the recovery key somewhere other than this Mac.
2. Turn on the firewall in System Settings > Network > Firewall. Open Firewall
   Options and leave the default settings unless you need a service that the
   firewall blocks.
3. Leave Gatekeeper on. When an app is blocked, open System Settings >
   Privacy & Security and allow that one app.
4. Install a password manager and move the passwords out of notes and dotfiles.
   The optional section of the Brewfile has the 1Password cask.
5. Check that no secret is in a tracked file. Read
   `docs/privacy-checklist.md` before you push.

The handbook has more on these tools:

- [spctl](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/09-macos-tools/spctl.md)
- [security](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/11-security/README.md)

The scripts are checked on macOS 26 (Tahoe) on the GitHub Actions `macos-latest`
runner, Apple Silicon. macOS 27.2.1 and Intel Macs are not tested. The runner has no FileVault
and no logged in user, so the automated test checks that the script exits
without an error and prints the four lines. The real state is on the manual
check list.
