# Step 10: SSH and GitHub

## What this does and why

An SSH key lets you push to GitHub without typing a password. This step creates
one key, writes a small SSH client configuration, adds the key to the macOS
keychain, and shows how to test the connection.

The key is ed25519. It is shorter than RSA and it is the type GitHub recommends
for new keys. The private key stays on this Mac. Only the public key, the file
that ends in `.pub`, goes to GitHub.

The step does three things:

1. Creates `~/.ssh/id_ed25519` and `~/.ssh/id_ed25519.pub`, if the key does not
   exist. An existing key is never replaced.
2. Copies `dotfiles/ssh/config.template` to `~/.ssh/config` and sets the
   permissions to 600. An existing config is backed up, not replaced.
3. Adds the key to the SSH agent and to the keychain with
   `ssh-add --apple-use-keychain`.

The config file sets four things for github.com: the host name, the user `git`,
the key to use, and `AddKeysToAgent` with `UseKeychain`. Together they mean the
key is loaded once and then remembered.

## Commands

```
./scripts/10-ssh.sh
./scripts/10-ssh.sh --dry-run
./install.sh --only 10
```

The script creates the key with no passphrase, so that the rest of the setup
does not stop at a prompt. A key with a passphrase is safer. If you want one,
create the key yourself before you run the step:

```
ssh-keygen -t ed25519 -C "you@example.com"
```

Then run the step. It sees the key and leaves it alone.

Add the public key to GitHub:

```
pbcopy < ~/.ssh/id_ed25519.pub
```

Then open GitHub, go to Settings, then SSH and GPG keys, then New SSH key.
Paste, give it a name such as the Mac model, and save.

## How to verify

```
ssh -T git@github.com
```

A correct answer starts with:

```
Hi YOUR_NAME! You've successfully authenticated, but GitHub does not provide shell access.
```

The exit code is 1 even when the test works, because GitHub does not offer a
shell. Read the message, not the exit code.

Check the key is loaded:

```
ssh-add -l
```

Check the file permissions:

```
ls -l ~/.ssh/id_ed25519 ~/.ssh/config
```

The private key must be readable by you only. The config must be 600.

## How to undo

Remove the key from GitHub first, in Settings, then SSH and GPG keys. Then
remove it from this Mac:

```
ssh-add --apple-use-keychain -d ~/.ssh/id_ed25519
rm ~/.ssh/id_ed25519 ~/.ssh/id_ed25519.pub
```

The config file is yours. If the step created it, remove it:

```
rm ~/.ssh/config
```

If the step backed up an older config, it is in
`~/.mac-dev-setup-backups/<timestamp>/.ssh/config`. Copy it back if you need it.

Step 17 does not remove SSH keys. A key is a credential, and deleting one
without a clear decision is a bad default. The commands above are the way to do
it.

## Common problems

`Permission denied (publickey)`.

- The public key is not on GitHub. Copy it again with `pbcopy` and check the
  paste.
- The key is not loaded. Run `ssh-add --apple-use-keychain ~/.ssh/id_ed25519`.
- The config points at a different key file. Check `IdentityFile` in
  `~/.ssh/config`.

`Bad permissions` or `UNPROTECTED PRIVATE KEY FILE`.

- SSH refuses a key that other users can read. Run
  `chmod 600 ~/.ssh/id_ed25519`.

The passphrase is asked again after a restart.

- `UseKeychain yes` and `AddKeysToAgent yes` must both be in the config for
  github.com, and the key must be added with `--apple-use-keychain`.

`ssh -T git@github.com` says `Hi` with a different name than you expect.

- The name comes from the GitHub account that owns the key. If you have two
  accounts, check which key you added.

The key was created with the comment `you@example.com`.

- The script uses your git email. If git had no email at that point, it used the
  placeholder. The comment is only a label. Change it with
  `ssh-keygen -c -C "you@example.com" -f ~/.ssh/id_ed25519` if you like.

## Manual steps

Two steps cannot be scripted:

- Adding the public key to GitHub. It needs your GitHub sign in.
- Deciding whether the key has a passphrase. The script creates one without a
  passphrase, and the docs say why.

The handbook has a page on SSH keys with more detail on key types and on
`known_hosts`:

- https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/11-security/ssh-keys.md

The scripts are tested on macOS 26 in CI. The `--apple-use-keychain` flag needs
macOS 12 or later. Older macOS versions use `-K` instead.
