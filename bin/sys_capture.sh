#!/usr/bin/env bash
# Capture run metadata locally. Review snapshots before sharing.
set -euo pipefail
project=.
out_root=
note=
conda_env=
conda_exe=
python_exe=
use_path_python=0

usage() {
  cat <<'USAGE'
Usage: sys_capture.sh [--project DIR] [--out-root DIR] [--note TEXT]
       [--conda-env NAME [--conda-exe PATH] | --python-exe PATH | --use-path-python]

Capture Git, Python and available environment metadata in a new log directory.
The default uses an active venv or Conda prefix. Without one, Python is skipped.
Use --conda-env to capture a named environment without activating it.
Use --conda-exe to locate Conda when it is not on PATH.
Use -h or --help to show this message.
USAGE
} ##endof: usage

while (( $# )); do
  case "$1" in
    --project|--out-root|--note|--conda-env|--conda-exe|--python-exe)
      if (( $# < 2 )); then
        printf 'Missing value for %s\n' "$1" >&2
        exit 2
      fi
      case "$1" in
        --project) project=$2 ;;
        --out-root) out_root=$2 ;;
        --note) note=$2 ;;
        --conda-env) conda_env=$2 ;;
        --conda-exe) conda_exe=$2 ;;
        --python-exe) python_exe=$2 ;;
      esac ##endof: value option
      shift 2
      ;;
    --use-path-python) use_path_python=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac ##endof: option
done ##endof: arguments

selection_count=0
if [[ -n $conda_env ]]; then (( selection_count += 1 )); fi
if [[ -n $python_exe ]]; then (( selection_count += 1 )); fi
if (( use_path_python )); then (( selection_count += 1 )); fi
if (( selection_count > 1 )); then
  printf 'Choose only one of --conda-env, --python-exe or --use-path-python.\n' >&2
  exit 2
fi
if [[ ! -d $project ]]; then
  printf 'Directory not found: %s\n' "$project" >&2
  exit 1
fi
project=$(cd -- "$project" && pwd)
conda_cmd=$conda_exe
if [[ -z $conda_cmd && -n ${CONDA_EXE:-} ]]; then
  conda_cmd=$CONDA_EXE
  if command -v cygpath >/dev/null 2>&1; then
    conda_cmd=$(cygpath -u "$conda_cmd")
  fi
fi
if [[ -z $conda_cmd ]] && command -v conda >/dev/null 2>&1; then
  conda_cmd=conda
fi
if [[ -n $conda_exe ]] && ! command -v "$conda_cmd" >/dev/null 2>&1; then
  printf 'Conda executable not found: %s\n' "$conda_cmd" >&2
  exit 1
fi
if [[ -n $conda_env ]] && { [[ -z $conda_cmd ]] || ! command -v "$conda_cmd" >/dev/null 2>&1; }; then
  printf 'Conda executable not found. Supply --conda-exe.\n' >&2
  exit 1
fi

python_cmd=
python_args=()
if [[ -n $conda_env ]]; then
  python_cmd=$conda_cmd
  python_args=(run --no-capture-output -n "$conda_env" python -s)
elif [[ -n $python_exe ]]; then
  if [[ ! -f $python_exe || ! -x $python_exe ]]; then
    printf 'Python executable not found: %s\n' "$python_exe" >&2
    exit 1
  fi
  python_cmd=$python_exe
  python_args=(-s)
elif (( use_path_python )); then
  python_cmd=python
  python_args=(-s)
elif [[ -n ${VIRTUAL_ENV:-} ]]; then
  python_cmd="$VIRTUAL_ENV/bin/python"
  if [[ ! -x $python_cmd && -x $VIRTUAL_ENV/Scripts/python.exe ]]; then
    python_cmd="$VIRTUAL_ENV/Scripts/python.exe"
  fi
  python_args=(-s)
elif [[ -n ${CONDA_PREFIX:-} ]]; then
  python_cmd="$CONDA_PREFIX/bin/python"
  if [[ ! -x $python_cmd && -x $CONDA_PREFIX/python.exe ]]; then
    python_cmd="$CONDA_PREFIX/python.exe"
  fi
  python_args=(-s)
fi

out_root=${out_root:-"$project/logs"}
mkdir -p -- "$out_root"
out=$(mktemp -d "$out_root/system_$(date +%Y%m%dT%H%M%S)_XXXXXX")

# Preserve failures alongside successful captures and continue with other probes.
capture() {
  local name=$1
  shift
  local code
  if "$@" > "$out/.capture.stdout" 2> "$out/.capture.stderr"; then
    mv -- "$out/.capture.stdout" "$out/$name"
    if [[ -s $out/.capture.stderr ]]; then
      mv -- "$out/.capture.stderr" "$out/$name.stderr.txt"
    else
      rm -- "$out/.capture.stderr"
    fi
    return 0
  else
    code=$?
    {
      printf 'Exit code: %s\n' "$code"
      cat -- "$out/.capture.stdout" "$out/.capture.stderr"
    } > "$out/$name.error.txt"
    rm -- "$out/.capture.stdout" "$out/.capture.stderr"
    return 1
  fi
} ##endof: capture

printf '%s' "$note" > "$out/note.txt"
uname -a > "$out/uname.txt"
if command -v git >/dev/null 2>&1; then
  if capture git_commit.txt git -C "$project" rev-parse HEAD; then
    capture git_status.txt git -C "$project" status --porcelain=v1 || true
  fi
fi

if [[ -z $python_cmd ]]; then
  printf 'No active Python environment. Supply --conda-env, --python-exe or --use-path-python.\n' \
    > "$out/python_version.txt.error.txt"
elif capture python_version.txt "$python_cmd" "${python_args[@]}" --version; then
  capture requirements.txt "$python_cmd" "${python_args[@]}" -m pip freeze || true
  python_probe=$(cat <<'PY'
import json
import os
import platform
import sys

print(json.dumps({
    "python": sys.version,
    "executable": sys.executable,
    "platform": platform.platform(),
    "prefix": sys.prefix,
    "conda_prefix": os.getenv("CONDA_PREFIX"),
    "virtual_env": os.getenv("VIRTUAL_ENV"),
}, indent=2))
PY
)
  capture system_info.json "$python_cmd" "${python_args[@]}" -c "$python_probe" || true
fi

if [[ -n $conda_env ]]; then
  capture environment.yml "$conda_cmd" env export -n "$conda_env" --from-history || true
  capture conda-explicit.lock "$conda_cmd" list -n "$conda_env" --explicit || true
elif [[ -n ${CONDA_PREFIX:-} && -z $python_exe ]] && (( ! use_path_python )) && [[ -z ${VIRTUAL_ENV:-} ]]; then
  if [[ -n $conda_cmd ]]; then
    capture environment.yml "$conda_cmd" env export -p "$CONDA_PREFIX" --from-history || true
    capture conda-explicit.lock "$conda_cmd" list -p "$CONDA_PREFIX" --explicit || true
  else
    printf 'Conda executable not found. Supply --conda-exe.\n' > "$out/conda.error.txt"
  fi
fi
if command -v nvidia-smi >/dev/null 2>&1; then
  capture nvidia_smi.txt nvidia-smi || true
fi
printf 'Capture saved to %s\n' "$out"
