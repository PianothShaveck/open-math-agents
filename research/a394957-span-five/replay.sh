#!/usr/bin/env bash
set -euo pipefail

work=$(cd -- "$(dirname -- "$0")" && pwd)
fc=${FORMAL_CONJECTURES:-"$HOME/lefttosolve/open-math-agents/.oma/formal-conjectures"}
if [[ -n ${A394957_BUILD:-} ]]; then
    mkdir -p "$A394957_BUILD"
    build=$(cd "$A394957_BUILD" && pwd)
else
    build=$(mktemp -d "${TMPDIR:-/tmp}/oma-a394957.XXXXXXXX")
    trap 'rm -rf -- "$build"' EXIT
fi

cd "$fc"
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
lean --version
for module in CollisionBounds LocalPatterns SymmetricPatterns \
    RungeCurveDef RungeCurve RungeRange RungeSmallDef RungeSmallData RungeSmall \
    RungeSieveDef RungeSieve RungeSieveData/Parameters \
    "$work"/RungeSieveData/Batch*.lean RungeSieveData \
    RungeScaled RungeApproxData RungeApprox RungePolyDef RungePoly RungeTailData \
    RungeTailEliminationDef RungeTailElimination RungeTailSeries RungeTail RungeClosure; do
    module=${module#"$work"/}
    module=${module%.lean}
    mkdir -p "$build/$(dirname "$module")"
    lean -j1 -DElab.async=false -M 1900 --root="$work" \
        -o "$build/$module.olean" "$work/$module.lean"
done
