#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
cd "$here/../../formal-conjectures"
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
export LEAN_PATH="$here:$here/pinned:$here/../sol-asymptotic-wave3:$here/../sol-asymptotic-wave4"
export LEAN_NUM_THREADS=1
args=()
for arg in "$@"; do
  case "$arg" in
    /*|-*) args+=("$arg") ;;
    *) args+=("$here/$arg") ;;
  esac
done
ulimit -c 0
lean_command=(/usr/bin/time -f 'elapsed_s=%e peak_RSS_KiB=%M' \
  python3 "$here/guard.py" lake env lean -j1 -DElab.async=false -M 2300 -DwarningAsError=true --root="${MODULE_ROOT:-$here}" "${args[@]}")
if [[ ${ERDOS142_LEAN_LOCK_FD:-} = 9 && /proc/$$/fd/9 -ef /tmp/erdos142-lean.lock ]]; then
  flock -x 9
  exec "${lean_command[@]}"
fi
exec flock /tmp/erdos142-lean.lock "${lean_command[@]}"
