#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
export LEAN_PATH="$here${LEAN_PATH:+:$LEAN_PATH}"
cd "$here/../../formal-conjectures"
exec taskset -c "${LEAN_CPU:-0}" lake env lean --root="$here" -j1 -M "${LEAN_MEMORY_MB:-2300}" -DwarningAsError=true "$@"
