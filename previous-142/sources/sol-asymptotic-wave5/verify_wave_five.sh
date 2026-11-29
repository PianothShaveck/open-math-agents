#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
exec 9>>/tmp/erdos142-lean.lock
flock -x 9
export ERDOS142_LEAN_LOCK_FD=9
if (($# == 0)); then
  printf '%s\n' 'Global lock /tmp/erdos142-lean.lock' \
    'lake env lean -j1 -DElab.async=false -M 2300 -DwarningAsError=true' \
    'Lake project ../../formal-conjectures. Read-only imports ../sol-asymptotic-wave3 and ../sol-asymptotic-wave4.'
  ./lean_one.sh --version
  set -- WaveFiveQuadraticBlock WaveFiveEnergy WaveFiveInterval WaveFiveQuadratic WaveFiveFinite WaveFiveBounds WaveFiveAxioms
fi
for module in "$@"; do
  printf '\n[%s]\n' "$module"
  ./lean_one.sh -o "$module.olean" "$module.lean"
done
