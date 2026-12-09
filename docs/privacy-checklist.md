# Privacy checklist

Run this list before every push. The repository is public, and a file that is
committed once stays in the history after it is deleted.

The automated checks cover part of this list. They cannot cover all of it,
because they do not know your name or your machine.

## Before you commit

1. No real name. Use `YOUR_NAME` in examples and templates.
2. No real email address. Use `you@example.com`.
3. No user name, host name or machine name. Use `$HOME` and `~` instead of a
   full path.
4. No IP address. Use `127.0.0.1` or `0.0.0.0` in examples.
5. No employer, client or project name that is not already public.
6. No token, API key, password, private key or `.env` file.
7. No screenshot with a window title, a path or a user name in it.

## Check the files you changed

```
git status
git diff
```

Read the diff, not just the file. A path or a name is easy to miss in a long
file.

Search the whole repository for the common shapes:

```
grep -rn "YOUR_NAME" .
grep -rn "@" . --include="*.md"
```

The second command is noisy on purpose. Look for an address that is not
`you@example.com`.

## Check the iTerm2 files

The iTerm2 settings file can hold window titles, working folders, host names and
command history. The Dynamic Profiles and colour presets in this repository are
hand written and safe. A file exported from the app is not safe until you read
it.

Before you commit anything from iTerm2:

1. Open the file in a text editor.
2. Search for your user name, your host names and any path under your home
   folder.
3. Remove or replace each one.
4. Check the file again after the edit.

## Check the history, not only the working tree

A secret that was committed and then deleted is still in the history:

```
git log --oneline
git log -p -- .env
```

If a secret did reach a commit, treat it as leaked. Change the secret first,
then rewrite the history. Changing the history alone is not enough.

## Run the checks

```
./scripts/run-all-tests.sh
gitleaks detect --source . --redact --no-banner
```

The test suite includes a privacy scan and a style scan. gitleaks looks for
tokens and keys. CI runs both on every push and pull request.

## If a check fails

Fix the cause. Do not add an exception to the scan for your own file. If a
pattern is a false positive, change the text so that it no longer looks like
personal data, for example by using a placeholder.

## Related pages

- [The macOS Terminal Handbook: defaults](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/09-macos-tools/defaults.md)
- [The macOS Terminal Handbook: manual checks](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/manual-checks.md)
