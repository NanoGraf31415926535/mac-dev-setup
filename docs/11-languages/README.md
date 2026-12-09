# Step 11: languages and runtimes

## What this does and why

This step installs one tool for each language, and one database.

- uv manages Python. It installs Python versions, creates virtual
  environments, and installs packages. One tool does the work that pyenv,
  venv and pip do separately.
- fnm manages Node versions. It switches version when you enter a folder that
  has a `.node-version` or `.nvmrc` file.
- PostgreSQL 18 is the database. It is the current stable line in Homebrew.

The script installs `uv`, `fnm` and `postgresql@18` with Homebrew, then asks
whether to start the database service. It does not create a database for you.

PostgreSQL 18 is keg only. Homebrew installs versioned formulae into their own
folder and does not link them into the main prefix, so `psql` is not on your
PATH after the install. `~/.config/mac-dev-setup/paths.zsh` adds the folder:

```zsh
if command -v brew >/dev/null 2>&1; then
  _pg_prefix="$(brew --prefix postgresql@18 2>/dev/null)"
  if [[ -n "$_pg_prefix" && -d "$_pg_prefix/bin" ]]; then
    export PATH="$_pg_prefix/bin:$PATH"
  fi
  unset _pg_prefix
fi
```

The same file starts fnm for each shell, and adds `~/.local/bin` for tools that
uv installs.

## Commands

Run the step on its own:

```sh
./scripts/11-languages.sh
```

The commands the script runs:

```sh
brew install uv
brew install fnm
brew install postgresql@18
brew services start postgresql@18
```

A first Python project with Django:

```sh
mkdir demo && cd demo
uv init
uv add django
uv run django-admin startproject config .
```

A first database:

```sh
createdb demo
psql demo
```

To use PostgreSQL from Django, add the driver and the connection settings:

```sh
uv add "psycopg[binary]"
```

```python
DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": "demo",
        "USER": "YOUR_NAME",
        "HOST": "localhost",
        "PORT": "5432",
    }
}
```

`YOUR_NAME` is the database role that Homebrew created for your macOS account.
Run `psql -l` to see the databases and `\du` inside `psql` to see the roles.

## How to verify

```sh
uv --version
fnm --version
psql --version
brew services list
```

`brew services list` shows `postgresql@18` with the state `started` after the
service starts.

For Node, install a version and check it:

```sh
fnm install --lts
fnm list
fnm default <version>
node --version
```

For Python, check that a virtual environment is created inside the project:

```sh
uv venv
ls .venv
```

## How to undo

```sh
brew services stop postgresql@18
brew uninstall postgresql@18
brew uninstall fnm
brew uninstall uv
```

Remove the databases you created first, if you want the data gone:

```sh
dropdb demo
```

The PATH lines live in `~/.config/mac-dev-setup/paths.zsh`. Delete that file, or
run `./scripts/17-uninstall.sh`, to remove them. Each line checks that the tool
exists before it runs, so a missing tool does not break the shell.

## Common problems

`psql: command not found`. The keg only folder is not on PATH. Open a new
terminal window, then run `echo $PATH` and look for the `postgresql@18` folder.
If it is missing, check that `~/.zshrc` sources the mac-dev-setup block.

`fnm: command not found` after `brew install fnm`. The shell has not loaded the
new PATH. Open a new window, or run `exec zsh -l`.

`node` shows an old version. fnm switches on `cd` only when the folder has a
`.node-version` or `.nvmrc` file, or after `fnm use`. Run `fnm list` to see what
is installed.

`could not connect to server`. The service is not running. Run
`brew services start postgresql@18` and check `brew services list`.

`port 5432 already in use`. Another PostgreSQL is running, for example one from
Postgres.app. Stop one of them before you start the other.

`Error: psycopg[binary]` during install. Check that you are inside the project
folder and that `uv` created `.venv`. Run `uv add "psycopg[binary]"` again.

## Manual steps

- Choose the Python version for a project with `uv python pin <version>`. This
  writes `.python-version`.
- Choose the Node version for a project with `fnm use <version>` and then
  `node --version > .node-version`.
- Decide whether PostgreSQL should start at login. `brew services start` does
  that. Use `brew services run postgresql@18` to start it once instead.
- Read the handbook pages on
  [python3 -m venv](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/08-packages/python3-venv.md)
  and [npm](https://github.com/NanoGraf31415926535/mac-terminal-handbook/blob/main/docs/08-packages/npm.md)
  if you want the older tools as well.

The scripts are checked on macOS 26 (Tahoe) on the GitHub Actions `macos-latest`
runner, Apple Silicon. macOS 27.2.1 and Intel Macs are not tested. On Intel the Homebrew
prefix is `/usr/local`, and the scripts read the prefix from `brew` instead of
assuming a path.
