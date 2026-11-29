#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
work=$1
readarray -t cubes < "$work/cubes.units"
proofs=()
if [[ -f "$work/proofs.paths" ]]; then
    readarray -t paths < "$work/proofs.paths"
    test "${#paths[@]}" -eq "${#cubes[@]}"
    for path in "${paths[@]}"; do
        test -s "$work/$path"
        proofs+=("$work/$path")
    done
else
    for i in "${!cubes[@]}"; do
        tag="$work/cube-$i"
        if [[ -s "$tag.lrat" || ! -s "$tag.trim.lrat" ]]; then
            bash w32/trim-one.sh "$tag" >> "$tag.trim.log" 2>&1
        fi
        proofs+=("$tag.trim.lrat")
    done
fi
if (( ${#proofs[@]} > 10 )); then
    exec python3 -B w32/check-cube-batch.py "$work" "${proofs[@]}"
fi
bash w32/check-one.sh --cubes "$work/root.cnf" "$work/cubes.units" \
    "$work/cover.lrat" "${proofs[@]}"
