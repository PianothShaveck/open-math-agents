#!/usr/bin/env bash
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
build=${RESEARCH_BUILD:?set RESEARCH_BUILD to an absolute output directory}/A398139
project=${FORMAL_CONJECTURES:?set FORMAL_CONJECTURES to the pinned Lean project}
oma=${OMA_REPO:?set OMA_REPO to the Open Math Agents checkout with the A398139 statement}
mkdir -p "$build/OMAStatements"
cp "$oma/statements/oeis-a398139.lean" "$build/OMAStatements/S_oeis_a398139.lean"
cd "$project"
lake env lean -R "$build" -j1 -DautoImplicit=false \
    -o "$build/OMAStatements/S_oeis_a398139.olean" "$build/OMAStatements/S_oeis_a398139.lean"
lake env bash -c 'export LEAN_PATH="$1:${LEAN_PATH:-}"; lean -j1 -DautoImplicit=false "$2/Support.lean"' \
    bash "$build" "$src"
