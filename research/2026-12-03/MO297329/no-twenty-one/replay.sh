#!/usr/bin/env bash
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
project=${FORMAL_CONJECTURES:?set FORMAL_CONJECTURES to the pinned Lean project}
build=${CYCLOTOMIC_BUILD:-"$root/build/cyclotomic-support"}
scratch=${CYCLOTOMIC_TMP:-"$root/tmp/cyclotomic-support"}

mkdir -p "$build" "$scratch"
build=$(cd "$build" && pwd)
export TMPDIR="$scratch"
export LEAN_PATH="$build${LEAN_PATH:+:$LEAN_PATH}"

cd "$project"
lake env lean --version
for module in PrimeBound Radical IntegerRows PackedProof IntegerProof RowsIndices RowsChecks NoTwentyOne FiniteCertificate; do
    printf '\n%s\n' "$module"
    /usr/bin/time -f '%e seconds, %M KiB peak RSS' \
        lake env lean -R "$here" -j1 -M4096 -s65536 \
        -o "$build/$module.olean" "$here/$module.lean"
done
