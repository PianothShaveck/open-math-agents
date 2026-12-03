#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
project=${1:-"$HOME/lefttosolve/second-dec02-work/formal-conjectures"}
scratch=$(mktemp -d)
trap 'rm -f -- "$scratch/"*.olean; rmdir -- "$scratch"' EXIT

cd -- "$project"
export LEAN_PATH="$scratch${LEAN_PATH:+:$LEAN_PATH}"
{
    lake env lean --version
    printf 'Mathlib commit: '
    git -C .lake/packages/mathlib rev-parse HEAD
    for module in LegendreThreeSquares Even OddTriangles Rotation Certificate Finite H2Cases; do
        printf '\nChecking %s.lean\n' "$module"
        lake env lean -DwarningAsError=true --root="$root" \
            -o "$scratch/$module.olean" "$root/$module.lean"
    done
} 2>&1 | tee "$root/lean.log"
