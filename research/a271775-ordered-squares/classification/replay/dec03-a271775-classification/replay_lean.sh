#!/usr/bin/env bash
set -euo pipefail

here=$(cd -- "$(dirname -- "$0")" && pwd)
project=${FORMAL_CONJECTURES:-"$HOME/lefttosolve/second-dec02-work/formal-conjectures"}
bridge=${A271775_BRIDGE_BUILD:-"$HOME/lefttosolve/a271775-bridge-final-build"}
build=${A271775_CLASSIFICATION_BUILD:-"$HOME/lefttosolve/a271775-classification-lean-build"}
mkdir -p "$build"
export PATH="$HOME/.elan/bin:$PATH"

cd "$project"
lake env bash -s -- "$here" "$build" "$bridge" "$@" <<'REPLAY'
set -euo pipefail
here=$1 build=$2 bridge=$3
shift 3
export LEAN_PATH="$build:$bridge:$LEAN_PATH"
compile() {
    local name=$1 source=$2
    printf 'Lean %s\n' "$name"
    lean -j1 -DElab.async=false -s 262144 -M 11000 -R "$source" -o "$build/$name.olean" "$source/$name.lean"
}
if [[ ${A271775_REBUILD_BRIDGE:-0} == 1 || ! -f "$bridge/Bridge.olean" ]]; then
    for prereq in LegendreThreeSquares Even OddTriangles; do
        compile "$prereq" "$here/../dec03-a271775-h2"
    done
    for prereq in Rotation Bridge; do
        compile "$prereq" "$here/../dec03-a271775-bridge-final"
    done
fi
if [ "$#" -eq 0 ]; then
    modules=(
        MultiplicityGeometry MultiplicityResidues MultiplicityRanges MultiplicityReduction
        MultiplicityCones MultiplicityConeData MultiplicityRotationProof MultiplicitySeedCounts
        MultiplicityEvenCheck MultiplicityTwiceWitnesses MultiplicityEightWitnesses
        MultiplicityWritten MultiplicityFinal
    )
    set -- "${modules[@]}"
fi
odd="$here/../dec03-a271775-odd"
for module in "$@"; do
    case "$module" in
        MultiplicityReduction|MultiplicitySeedCounts|MultiplicityWritten)
            if [[ ! -f "$build/Uniqueness.olean" || "$odd/Uniqueness.lean" -nt "$build/Uniqueness.olean" ]]; then
                compile Uniqueness "$odd"
            fi
            ;;
        MultiplicityCones|MultiplicityFinal)
            if [[ ! -f "$build/Geometry.olean" || "$odd/Geometry.lean" -nt "$build/Geometry.olean" ]]; then
                compile Geometry "$odd"
            fi
            ;;
    esac
done
for module in "$@"; do
    if [[ "$module" == MultiplicityFinal ]]; then
        prerequisites=(
            Masks RotData RotCross RotMod3 RotMod7 RotMod11
            RotCones SphereResult GeometryTransfer GeometryComplete
        )
        for prereq in "${prerequisites[@]}"; do
            if [[ ! -f "$build/$prereq.olean" || "$odd/$prereq.lean" -nt "$build/$prereq.olean" ]]; then
                compile "$prereq" "$odd"
            fi
        done
    fi
    compile "$module" "$here"
done
REPLAY
