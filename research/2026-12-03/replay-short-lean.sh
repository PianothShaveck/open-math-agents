#!/usr/bin/env bash
set -euo pipefail

base=$(cd "$(dirname "$0")" && pwd)
build=${RESEARCH_BUILD:?set RESEARCH_BUILD to an absolute output directory}
project=${FORMAL_CONJECTURES:?set FORMAL_CONJECTURES to the pinned Lean project}
cd "$project"

check_modules() {
    local package=$1
    shift
    local output="$build/$package"
    mkdir -p "$output"
    local module
    for module; do
        lake env bash -c 'export LEAN_PATH="$1:${LEAN_PATH:-}"; lean -j2 -R "$2" -o "$1/$3.olean" "$2/$3.lean"' \
            bash "$output" "$base/$package" "$module"
    done
}

check_modules A099617 PrimeIndex Valuation
check_modules MO449289 Interpolation Exponents
check_modules MO297329/sweep Grid
check_modules divisor-multiplicity Switch
