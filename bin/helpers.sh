#!/usr/bin/env bash
# Source this file to use elapsed in the current shell.
elapsed() {
  local state_file="${ELAPSED_STATE_FILE:-${TMPDIR:-/tmp}/.elapsed_timer}"
  local start now seconds days hours minutes remainder
  case "${1:---help}" in
    -s|--start)
      if [[ -e $state_file ]]; then
        printf 'Timer already started: %s\n' "$state_file" >&2
        return 1
      fi ##endof: existing timer
      ( set -o noclobber; date +%s > "$state_file" ) || return 1
      printf 'Started\n'
      ;;
    -c|--check|--status|-p|--stop)
      if [[ ! -f $state_file ]]; then
        printf 'No timer running\n' >&2
        return 1
      fi ##endof: missing timer
      read -r start < "$state_file"
      if [[ ! $start =~ ^[0-9]+$ ]]; then
        printf 'Invalid timer state: %s\n' "$state_file" >&2
        return 1
      fi ##endof: invalid state
      now=$(date +%s)
      seconds=$((now - start))
      if (( seconds < 0 )); then
        printf 'Clock moved backwards\n' >&2
        return 1
      fi ##endof: clock validation
      days=$((seconds / 86400))
      hours=$((seconds % 86400 / 3600))
      minutes=$((seconds % 3600 / 60))
      remainder=$((seconds % 60))
      printf '%d (%dd %02d:%02d:%02d)\n' "$seconds" "$days" "$hours" "$minutes" "$remainder"
      if [[ $1 == -p || $1 == --stop ]]; then
        rm -- "$state_file"
      fi ##endof: stop timer
      ;;
    -h|--help)
      printf 'Usage: elapsed --start|--check|--stop|--help\n'
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; return 2 ;;
  esac ##endof: elapsed action
} ##endof: elapsed