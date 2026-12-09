# Contributing

Corrections and new pages are welcome. This repository is small on purpose, so
the rules are short.

## Before you open a pull request

1. Run `./scripts/run-all-tests.sh`. It must pass.
2. Run `./install.sh --dry-run --all` and read the output.
3. Read [docs/privacy-checklist.md](docs/privacy-checklist.md).
4. Check any new command on a real Mac, and say which macOS version and which
   iTerm2 version you used.

## Writing rules

- No emoji, in a page, a script, a comment or a commit message.
- No em dash and no en dash. Use a comma, a full stop, or the word to.
- No marketing words. Say what a thing does, not how good it is.
- Short sentences. Active voice. One idea per sentence.
- No personal information. Use `$HOME`, `~`, `YOUR_NAME` and `you@example.com`.
  Never add a real name, email, host name, user name, IP address or path.
- Do not invent a command, a flag, a cask or an iTerm2 key. If you cannot check
  it, leave it out, or mark it clearly as unverified.
- Say when something differs between Apple Silicon and Intel, between macOS
  versions, or between iTerm2 versions.

## Script rules

- `set -euo pipefail` at the top.
- Source `scripts/lib/common.sh` for output, dry run, backup and confirm.
- Use `run` for a command, so `--dry-run` works without extra code.
- Back up a file before you replace it, with `backup_file`.
- Ask before anything destructive, and explain why.
- Keep the script safe to run twice.

## Pages

Every step page has the same six sections, in this order: what this does and
why, commands, how to verify, how to undo, common problems, manual steps.

## Commits

Short, natural, imperative messages. For example: `Add iTerm2 profiles and tests`.
One change per commit where you can.
