#!/usr/bin/env bash

# Create a minimal, idempotent RMMFB experiment scaffold.
#
# structure.sh creates experiment structure.
# Repository-level concerns such as line-ending policy belong in
# .gitattributes rather than in this script.

set -euo pipefail

USAGE=$(cat <<'EOF_USAGE'
Usage:
  structure.sh <ROOT_DIR> <tag1> [tag2 ...]

Options:
  --with-notebook-stubs       initialize new notebooks with valid JSON
  --include-portable-profiles copy portable Bash/PowerShell profiles into each
                              experiment directory (default: off)
  --use-launcher [default|cifar|heatmap] copy lab launchers (default: off)
  --no-python-helpers         omit py_touch.py and normalize_eol.py
                              (default: include both)
  --check                    check an existing scaffold
  --help                     show this help

Environment option:
  WITH_NB_STUBS=1             also enables notebook stubs

Creates an idempotent experiment scaffold.
If WITH_NB_STUBS=1, new notebooks are initialized as valid minimal
Jupyter notebooks rather than empty placeholder files.
Existing files are not overwritten.
EOF_USAGE
)

usage() {
  printf '%s\n' "$USAGE"
} ##endof:  usage

if [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi ##endof:  if --help requested

mkd() {
  mkdir -p -- "$1"
} ##endof:  mkd

touch_safe() {
  local path="$1"

  mkd "$(dirname -- "$path")"
  [ -f "$path" ] || : > "$path"
} ##endof:  touch_safe

emit_py_touch() {
  local path="$1"
  [ -f "$path" ] && return
  cat > "$path" <<'PY_TOUCH'
'''Create empty files and parent directories, like a portable touch command.'''

import argparse
from pathlib import Path


def main() -> int:
  '''
  Create missing files and their parent directories.

  Returns
  -------
  int
    Zero after all requested paths exist.
  '''

  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument("paths", nargs="+", type=Path, help="files to create")
  args = parser.parse_args()

  for path in args.paths:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.touch(exist_ok=True)
  ##endof:  for path in args.paths

  return 0
##endof:  main


if __name__ == "__main__":
  raise SystemExit(main())
##endof:  if __name__ == "__main__"
PY_TOUCH
} ##endof:  emit_py_touch

emit_normalize_eol() {
  local path="$1"
  [ -f "$path" ] && return
  cat > "$path" <<'NORMALIZE_EOL'
'''Normalize text-file line endings without changing binary files.'''

import argparse
from pathlib import Path


def parse_map(value: str) -> dict[str, str]:
  '''
  Parse comma-separated extension-to-line-ending mappings.

  Parameters
  ----------
  value : str
    Comma-separated mappings such as ``sh=lf,ps1=crlf``.

  Returns
  -------
  dict[str, str]
    Mapping from normalized extensions to ``lf`` or ``crlf``.

  Raises
  ------
  argparse.ArgumentTypeError
    If a mapping is malformed or contains an unsupported mode.
  '''

  result: dict[str, str] = {}
  for item in value.split(","):
    if not item.strip():
      continue
    ##endof:  if item is blank

    try:
      extension, mode = item.split("=", 1)
    except ValueError as caught_error:
      request_failure = caught_error
      raise argparse.ArgumentTypeError(
          f"expected ext=lf|crlf, got {item!r}"
      ) from request_failure
    finally:
      pass
    ##endof:  try/except/finally (split mapping)

    extension = extension.strip().lower()
    mode = mode.strip().lower()
    if not extension:
      raise argparse.ArgumentTypeError("extensions cannot be empty")
    ##endof:  if extension is empty

    if not extension.startswith("."):
      extension = "." + extension
    ##endof:  if extension has no leading period

    if mode not in {"lf", "crlf"}:
      raise argparse.ArgumentTypeError(
        f"unsupported line-ending mode {mode!r}"
      )
    ##endof:  if line-ending mode is unsupported

    result[extension] = mode
  ##endof:  for item in value.split(",")

  if not result:
    raise argparse.ArgumentTypeError(
      "provide at least one ext=lf|crlf mapping"
    )
  ##endof:  if mapping is empty

  return result
##endof:  parse_map


def normalize_bytes(data: bytes, mode: str) -> bytes:
  '''
  Convert line endings in a byte string.

  Parameters
  ----------
  data : bytes
    Original file contents.
  mode : str
    Target mode, either ``lf`` or ``crlf``.

  Returns
  -------
  bytes
    Contents with the requested line endings.
  '''

  unified = data.replace(b"\r\n", b"\n").replace(b"\r", b"\n")
  if mode == "lf":
    return unified
  ##endof:  if target is lf

  return unified.replace(b"\n", b"\r\n")
##endof:  normalize_bytes


def normalize_file(
      path: Path,
      mode: str,
      dry_run: bool,
    ) -> tuple[bool, str]:
  '''
  Normalize one file unless it is binary or already normalized.

  Parameters
  ----------
  path : Path
    File to inspect and possibly rewrite.
  mode : str
    Target mode, either ``lf`` or ``crlf``.
  dry_run : bool
    Report the intended change without writing it when true.

  Returns
  -------
  tuple[bool, str]
    Whether a change was made or proposed, and a status message.
  '''

  try:
    original = path.read_bytes()
  except OSError as caught_error:
    request_failure = caught_error
    return False, f"ERROR: {path}: {request_failure}"
  finally:
    pass
  ##endof:  try/except/finally (read file)

  if b"\0" in original:
    return False, f"SKIP binary: {path}"
  ##endof:  if file is binary

  normalized = normalize_bytes(original, mode)
  if original == normalized:
    return False, f"UNCHANGED: {path}"
  ##endof:  if file is already normalized

  if not dry_run:
    try:
      path.write_bytes(normalized)
    except OSError as caught_error:
      request_failure = caught_error
      return False, f"ERROR: {path}: {request_failure}"
    finally:
      pass
    ##endof:  try/except/finally (write file)
  ##endof:  if not dry_run

  action = "WOULD CHANGE" if dry_run else "CHANGED"
  return True, f"{action} ({mode}): {path}"
##endof:  normalize_file


def main() -> int:
  '''
  Normalize explicitly listed files or selected files below a root.

  Returns
  -------
  int
    Zero if no errors occurred; one if any file could not be processed.
  '''

  parser = argparse.ArgumentParser(description=__doc__)
  modes = parser.add_mutually_exclusive_group()
  modes.add_argument(
    "--to-lf",
    action="store_true",
    help="convert listed files to LF",
  )
  modes.add_argument(
    "--to-crlf",
    action="store_true",
    help="convert listed files to CRLF",
  )
  parser.add_argument(
    "--root",
    type=Path,
    help="recursively normalize files below a directory",
  )
  parser.add_argument(
    "--map",
    type=parse_map,
    help="extension map, e.g. sh=lf,ps1=crlf,py=lf",
  )
  parser.add_argument(
    "--dry-run",
    action="store_true",
    help="show changes without writing",
  )
  parser.add_argument(
    "files",
    nargs="*",
    type=Path,
    help="files for --to-lf or --to-crlf",
  )
  args = parser.parse_args()

  if args.root is not None or args.map is not None:
    if (
        args.root is None
        or args.map is None
        or args.files
        or args.to_lf
        or args.to_crlf
      ):
      parser.error(
        "use --root DIR --map EXT=MODE,... without explicit file arguments"
      )
    ##endof:  if root/map arguments are inconsistent

    if not args.root.is_dir():
      parser.error(f"root directory does not exist: {args.root}")
    ##endof:  if root directory is missing

    jobs = []
    for path in args.root.rglob("*"):
      if not path.is_file():
        continue
      ##endof:  if path is not a file

      relative_parts = path.relative_to(args.root).parts
      if any(
          part in {".git", ".venv", "__pycache__"}
          for part in relative_parts
        ):
        continue
      ##endof:  if path is in an excluded directory

      mode = args.map.get(path.suffix.lower())
      if mode:
        jobs.append((path, mode))
      ##endof:  if extension has a requested mode
    ##endof:  for path in root tree
  elif args.to_lf or args.to_crlf:
    if not args.files:
      parser.error("--to-lf and --to-crlf require at least one file")
    ##endof:  if explicit file list is empty

    mode = "lf" if args.to_lf else "crlf"
    jobs = [(path, mode) for path in args.files]
  else:
    parser.error(
      "provide --root and --map, or --to-lf/--to-crlf with files"
    )
  ##endof:  if select normalization mode

  changed = 0
  errors = 0
  for path, mode in jobs:
    did_change, message = normalize_file(path, mode, args.dry_run)
    print(message)
    changed += int(did_change)
    errors += int(message.startswith("ERROR:"))
  ##endof:  for path/mode job

  action = "Would change" if args.dry_run else "Changed"
  print(f"{action} {changed} file(s); {errors} error(s).")
  return 1 if errors else 0
##endof:  main


if __name__ == "__main__":
  raise SystemExit(main())
##endof:  if __name__ == "__main__"
NORMALIZE_EOL
} ##endof:  emit_normalize_eol

emit_ipynb() {
  local path="$1"

  [ -f "$path" ] && return
  cat > "$path" <<'JUPYTER_NOTEBOOK'
{
 "cells": [
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "# RMMFB experiment notebook\n",
    "\n",
    "Generated by `structure.sh`. Replace or extend this stub ",
    "for the experiment.\n"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "import random\n",
    "import numpy as np\n",
    "\n",
    "SEED = 137\n",
    "random.seed(SEED)\n",
    "np.random.seed(SEED)\n"
   ]
  }
 ],
 "metadata": {
  "kernelspec": {
   "display_name": "Python 3 (ipykernel)",
   "language": "python",
   "name": "python3"
  },
  "language_info": {
   "name": "python"
  }
 },
 "nbformat": 4,
 "nbformat_minor": 5
}
JUPYTER_NOTEBOOK
} ##endof:  emit_ipynb

check_scaffold() {
  local root_dir="$1"
  local tag="$2"
  local include_profiles="${3:-0}"
  local include_helpers="${4:-1}"
  local tag_dir="${root_dir%/}/$tag"
  local tag_name
  tag_name="$(basename -- "$tag")"
  local missing_paths=()

  check_path() {
    local rel="$1"

    if [ ! -e "$tag_dir/$rel" ]; then
      printf 'MISSING: %s\n' "$tag_dir/$rel"
      missing_paths+=("$tag_dir/$rel")
    fi ##endof:  if path is missing
  } ##endof:  check_path

  local required_dirs=(
    "notebooks"
    "datasets"
    "models"
    "logs"
    "visualizations"
    "scripts"
    "outputs/csv_logs"
    "outputs/gradcam_images"
  )
  local d
  for d in "${required_dirs[@]}"; do
    check_path "$d"
  done ##endof:  for d in required_dirs

  check_path "README_${tag_name}.md"
  check_path "__init__.py"
  check_path "scripts/__init__.py"
  if [ "$include_helpers" -eq 1 ]; then
    check_path "scripts/py_touch.py"
    check_path "scripts/normalize_eol.py"
  fi ##endof:  if Python helpers are included

  check_path "scripts/py_build_model_${tag_name}.py"
  check_path "scripts/py_train_model_${tag_name}.py"
  check_path "scripts/py_inference_${tag_name}.py"
  check_path "scripts/py_utils_${tag_name}.py"

  check_path "notebooks/00_data_exploration_${tag_name}.ipynb"
  check_path "notebooks/01_model_build_${tag_name}.ipynb"
  check_path "notebooks/02_training_${tag_name}.ipynb"
  check_path "notebooks/03_inference_quick_explore_${tag_name}.ipynb"

  if [ "$include_profiles" -eq 1 ]; then
    check_path ".portable.bashrc"
    check_path "portable_profile.ps1"
    check_path "PortableProfile_README.md"
  fi ##endof:  if portable profiles are included

  if [ "${#missing_paths[@]}" -eq 0 ]; then
    printf 'OK: scaffold complete at %s\n' "$tag_dir"
  else
    return 1
  fi ##endof:  if scaffold is complete

  return 0
} ##endof:  check_scaffold

MODE="create"
POSITIONAL=()
INCLUDE_PORTABLE_PROFILES=0
LAUNCHER=""
INCLUDE_PYTHON_HELPERS=1
WITH_NB_STUBS="${WITH_NB_STUBS:-0}"

while (( $# )); do
  argument=$1
  shift
  case "$argument" in
    --help)
      usage
      exit 0
      ;;
    --check)
      MODE="check"
      ;;
    --use-launcher)
      LAUNCHER=default
      if (( $# )) && [[ $1 != -* ]]; then
        LAUNCHER=$1
        shift
      fi ##endof: launcher value
      ;;
    --include-portable-profiles)
      INCLUDE_PORTABLE_PROFILES=1
      ;;
    --no-python-helpers)
      INCLUDE_PYTHON_HELPERS=0
      ;;
    --with-notebook-stubs)
      WITH_NB_STUBS=1
      ;;
    *)
      POSITIONAL+=("$argument")
      ;;
  esac
 done ##endof:  for argument in command line

LAUNCHER_FILES=()
case "$LAUNCHER" in
  "") ;;
  default) LAUNCHER_FILES=(start_lab.sh start_lab.ps1) ;;
  cifar|heatmap)
    LAUNCHER_FILES=(start_lab.sh start_lab.ps1 "start_${LAUNCHER}_lab.sh" "start_${LAUNCHER}_lab.ps1")
    ;;
  *) printf 'Unknown launcher: %s\n' "$LAUNCHER" >&2; exit 2 ;;
esac ##endof: launcher selection

if [ "$MODE" = "check" ]; then
  if [ "${#POSITIONAL[@]}" -ne 2 ]; then
    usage >&2
    exit 2
  fi ##endof:  if check arguments are invalid

  if check_scaffold \
      "${POSITIONAL[0]}" \
      "${POSITIONAL[1]}" \
      "$INCLUDE_PORTABLE_PROFILES" \
      "$INCLUDE_PYTHON_HELPERS"; then
    for launcher_file in "${LAUNCHER_FILES[@]}"; do
      if [ ! -f "${POSITIONAL[0]%/}/${POSITIONAL[1]}/bin/$launcher_file" ]; then
        printf 'MISSING: %s\n' "$launcher_file" >&2
        exit 1
      fi ##endof: missing launcher
    done ##endof: launcher files
    exit 0
  else
    exit 1
  fi ##endof:  if scaffold check passes
fi ##endof:  if check mode is selected

if [ "${#POSITIONAL[@]}" -lt 2 ]; then
  usage >&2
  exit 2
fi ##endof:  if create arguments are missing

ROOT_DIR="${POSITIONAL[0]}"
TAGS=("${POSITIONAL[@]:1}")
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

for launcher_file in "${LAUNCHER_FILES[@]}"; do
  if [ ! -f "$SCRIPT_DIR/bin/$launcher_file" ]; then
    printf 'Missing launcher source: %s\n' "$launcher_file" >&2
    exit 1
  fi ##endof: missing launcher source
done ##endof: launcher sources

if [ "$INCLUDE_PORTABLE_PROFILES" -eq 1 ]; then
  for profile_name in \
      .portable.bashrc \
      portable_profile.ps1 \
      PortableProfile_README.md; do
    if [ ! -f "$SCRIPT_DIR/$profile_name" ]; then
      printf 'ERROR: required profile source is missing: %s\n' \
        "$SCRIPT_DIR/$profile_name" >&2
      exit 1
    fi ##endof:  if profile source is missing
  done ##endof:  for profile source
fi ##endof:  if portable profiles are requested

NB_FILES=(
  "00_data_exploration"
  "01_model_build"
  "02_training"
  "03_inference_quick_explore"
)

PY_FILES=(
  "py_build_model"
  "py_train_model"
  "py_inference"
  "py_utils"
)

DIRS=(
  "notebooks"
  "datasets"
  "models"
  "logs"
  "visualizations"
  "scripts"
  "outputs/csv_logs"
  "outputs/gradcam_images"
)

mkd "$ROOT_DIR"

for tag in "${TAGS[@]}"; do
  TAG_DIR="${ROOT_DIR%/}/$tag"
  TAG_NAME="$(basename -- "$tag")"

  for d in "${DIRS[@]}"; do
    mkd "$TAG_DIR/$d"
  done ##endof:  for required directory

  for launcher_file in "${LAUNCHER_FILES[@]}"; do
    mkd "$TAG_DIR/bin"
    if [ ! -e "$TAG_DIR/bin/$launcher_file" ]; then
      cp -p -- "$SCRIPT_DIR/bin/$launcher_file" "$TAG_DIR/bin/$launcher_file"
    fi ##endof: launcher not yet copied
  done ##endof: launcher files

  touch_safe "$TAG_DIR/README_${TAG_NAME}.md"
  touch_safe "$TAG_DIR/__init__.py"
  touch_safe "$TAG_DIR/scripts/__init__.py"
  if [ "$INCLUDE_PYTHON_HELPERS" -eq 1 ]; then
    emit_py_touch "$TAG_DIR/scripts/py_touch.py"
    emit_normalize_eol "$TAG_DIR/scripts/normalize_eol.py"
  fi ##endof:  if Python helpers are included

  if [ "$INCLUDE_PORTABLE_PROFILES" -eq 1 ]; then
    for profile_name in \
      .portable.bashrc \
      portable_profile.ps1 \
      PortableProfile_README.md; do
      if [ ! -e "$TAG_DIR/$profile_name" ]; then
        cp -- "$SCRIPT_DIR/$profile_name" "$TAG_DIR/$profile_name"
      fi ##endof:  if profile has not been copied
    done ##endof:  for profile source
  fi ##endof:  if portable profiles are included

  for stem in "${NB_FILES[@]}"; do
    dst="$TAG_DIR/notebooks/${stem}_${TAG_NAME}.ipynb"

    if [ ! -f "$dst" ]; then
      if [ "$WITH_NB_STUBS" = "1" ]; then
        emit_ipynb "$dst"
      else
        touch_safe "$dst"
      fi
    fi ##endof:  if notebook is missing
  done ##endof:  for notebook stem

  for stem in "${PY_FILES[@]}"; do
    touch_safe "$TAG_DIR/scripts/${stem}_${TAG_NAME}.py"
  done ##endof:  for Python stem

  printf 'OK: scaffold created or verified at %s\n' "$TAG_DIR"
done ##endof:  for requested experiment tag
