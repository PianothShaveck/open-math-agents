#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
cd "$here/../../formal-conjectures"
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
export LEAN_PATH="$here"
export LEAN_NUM_THREADS=1
args=()
for arg; do
  case "$arg" in
    /*|-*) args+=("$arg") ;;
    *) args+=("$here/$arg") ;;
  esac
done
ulimit -c 0
exec flock "$here/.lean.lock" /usr/bin/time -f 'elapsed_s=%e peak_RSS_KiB=%M' \
  lake env lean --root="$here" -j1 -DElab.async=false -M 2300 -DwarningAsError=true "${args[@]}"
