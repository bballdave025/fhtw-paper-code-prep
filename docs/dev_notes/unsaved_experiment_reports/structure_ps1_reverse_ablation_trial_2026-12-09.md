# Structure PS1 reverse-ablation trial — 2026-12-09

## Purpose

Check what the minimal experiment scaffold creates, identify root-level support, and promote the small cross-platform helpers needed for the next experiment setup.

## Starting state

- Local checkout: `main`, at `b31baa4` (the local `origin/main` tracking ref matched).
- No experiment branch was created, so there was no branch to delete.
- `structure.ps1` was a local PowerShell counterpart to the minimal `main` Bash scaffold.
- The GitHub connector confirmed the current `main` README blob matched the local file. A direct `git fetch` could not refresh the SSH remote because this environment could not connect to GitHub on port 22.

## First run

The initial PowerShell run used tag `sels_01_imgnet` under a temporary output root outside the repository. It created the expected experiment directories, README and `__init__.py`, four Python placeholders, and four notebook placeholders. Its `-Check` mode reported the scaffold complete.

That tree was accurate: the original minimal `structure.ps1` and `structure.sh` did not create `py_touch.py` or `normalize_eol.py`. Older versions on `cifar10-vanilla-cnn` emitted both helpers under each experiment's `scripts` directory.

## Changes for the next run

- Both scaffold scripts now emit `py_touch.py` and `normalize_eol.py` into each experiment's `scripts` directory, and each check mode requires them.
- The helpers are embedded in the respective scaffold scripts, so a clone has both Bash and PowerShell generators without depending on another template file.
- `validate_env.py` is now a local-only metadata report. It uses only Python standard-library metadata and environment inspection; it imports no third-party packages and makes no network or hardware probes.
- `.portable.bashrc` and `portable_profile.ps1` remain optional shell conveniences. They are not installed or sourced automatically by either scaffold.

## Verification

- PowerShell parser reported zero syntax errors.
- PowerShell created and checked a fresh `sels_01_imgnet` scaffold successfully.
- Cygwin Bash parsed `structure.sh`, created a fresh scaffold using a login shell, and passed `--check`.
- The emitted helper files from PowerShell and Cygwin were byte-identical by SHA-256.
- `py_touch.py` created a nested file. `normalize_eol.py` converted line endings to CRLF, reported the reverse conversion in dry-run mode, then converted the file back to LF.
- The local-only environment checker ran under Python 3.10.18 and reported installed package metadata. It confirmed no third-party imports, network requests, or hardware probes were performed.

Cygwin's non-login shell lacked the `/usr/bin` tools on `PATH`, so direct shebang execution failed. Running it as a login shell supplied the expected Cygwin path. That first login also created the standard starter dotfiles under Cygwin's configured home directory.

## Environment-file status

No minimal Conda YAML or minimal `requirements.txt` has been added yet. The current `main` README still refers to environment filenames that are absent from tracked `main`; choose the MVP dependency set before revising those setup instructions. Keep exact resolved environment captures with experiment records rather than the shared starter scaffold.

## Reverse-ablation finding

The first run established the minimal structure behavior. The follow-up run now includes the small cross-platform file helpers and a safe local environment report. Portable shell profiles remain opt-in because they customize the user's shell rather than the experiment itself.
