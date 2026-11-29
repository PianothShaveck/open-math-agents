#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0

here=$(cd -- "$(dirname -- "$0")" && pwd)
cd -- "$here/../../formal-conjectures"
export LEAN_PATH="$here"
export LEAN_NUM_THREADS=1

check() {
  local module=$1 log=$2
  shift 2
  /usr/bin/time -f 'peak_RSS_KiB=%M' -o "$here/$log.rss" \
    taskset -c 1 lake env lean --root="$here" -j1 -M 2300 \
    -DwarningAsError=true -DElab.async=false "$@" "$here/$module.lean" > "$here/$log" 2>&1
  cat "$here/$log"
}

taskset -c 1 lake env lean --version
check AsymptoticBounds affine-block-lean.log -o "$here/AsymptoticBounds.olean"
check AffineLowerBound affine-lower-lean.log -o "$here/AffineLowerBound.olean"
check AffineAsymptotic affine-asymptotic-lean.log -o "$here/AffineAsymptotic.olean"
check QuadraticLift13_48 quadratic-lift-lean.log
check QuadraticSeven seven-term-lean.log
check QuadraticEight eight-term-lean.log
check CubicLift7_48 cubic-lean.log
