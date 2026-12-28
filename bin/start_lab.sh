#!/usr/bin/env bash
# Launch JupyterLab in a named Conda environment.
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: start_lab.sh [options]
  --use-launcher [default|cifar|heatmap]  Select a preset (default: default)
  --launch-project cifar|heatmap         Project preset (default: cifar)
  --launch-dir DIR                      Lab working directory (default: current directory)
  --launch-env NAME                     Conda environment name
  --launch-ensure-kernel                Register the environment's Jupyter kernel
  --launch-no-browser                   Do not open a browser
  --launch-port PORT                    Jupyter port (default: 8888)
  -h, --help                            Show this help

Explicit launch options override preset defaults. A bare --use-launcher selects default.
USAGE
} ##endof: usage

launcher=default
project=
env_name=
launch_dir=.
port=8888
ensure_kernel=0
no_browser=0

while (( $# )); do
  case "$1" in
    --use-launcher)
      launcher=default
      if (( $# > 1 )) && [[ $2 != -* ]]; then
        launcher=$2
        shift
      fi ##endof: launcher value
      shift
      ;;
    --launch-project|--launch-env|--launch-dir|--launch-port)
      if (( $# < 2 )) || [[ $2 == -* || -z $2 ]]; then
        printf 'Missing value for %s\n' "$1" >&2
        exit 2
      fi ##endof: required value
      case "$1" in
        --launch-project) project=$2 ;;
        --launch-env) env_name=$2 ;;
        --launch-dir) launch_dir=$2 ;;
        --launch-port) port=$2 ;;
      esac ##endof: value option
      shift 2
      ;;
    --launch-ensure-kernel) ensure_kernel=1; shift ;;
    --launch-no-browser) no_browser=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac ##endof: option
done ##endof: arguments

case "$launcher" in
  default) project=${project:-cifar} ;;
  cifar|heatmap) project=${project:-$launcher} ;;
  *) printf 'Unknown launcher: %s\n' "$launcher" >&2; exit 2 ;;
esac ##endof: launcher preset

case "$project" in
  cifar) env_name=${env_name:-vanillacnn} ;;
  heatmap) env_name=${env_name:-imagenet-heatmaps} ;;
  *) printf 'Unknown project: %s\n' "$project" >&2; exit 2 ;;
esac ##endof: project preset

if [[ ! $port =~ ^[0-9]{1,5}$ ]] || (( 10#$port < 1 || 10#$port > 65535 )); then
  printf 'Invalid port: %s\n' "$port" >&2
  exit 2
fi ##endof: port validation
if [[ ! -d $launch_dir ]]; then
  printf 'Directory not found: %s\n' "$launch_dir" >&2
  exit 1
fi ##endof: directory validation
if ! command -v conda >/dev/null 2>&1; then
  printf 'Conda is not on PATH. Initialize Conda first.\n' >&2
  exit 1
fi ##endof: conda availability

cd -- "$launch_dir"
if (( ensure_kernel )); then
  conda run --no-capture-output -n "$env_name" python -m ipykernel install \
    --user --name "$env_name" --display-name "Python ($env_name)"
fi ##endof: kernel registration

args=(--port "$port")
if (( no_browser )); then
  args+=(--no-browser)
fi ##endof: browser option
exec conda run --no-capture-output -n "$env_name" python -m jupyterlab "${args[@]}"