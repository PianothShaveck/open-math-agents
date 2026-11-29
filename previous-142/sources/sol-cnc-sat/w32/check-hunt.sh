#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
work=w32/witness/hunt
for n in 107 108 109 110 111 112; do
    if (( n < 109 )); then
        source=w32/witness/105.witness
        size=65
    else
        source="$work/$n.witness"
        size=66
    fi
    python3 -B w32/verify-witness.py "$source" "$n" "$size" > "$work/$n-check.log"
    mask=$(sed -n 's/.*; mask=//p' "$work/$n-check.log")
    grep -qx "  apply bound_of_certificate 5 $n $mask" "$work/Witnesses.lean"
done
bash w32/check-theorem.sh --root=w32/witness -o w32/build/Witness105.olean \
    w32/witness/Witness105.lean > "$work/witness-import.log" 2>&1
bash w32/check-theorem.sh "$work/Witnesses.lean" 2>&1 | tee "$work/lean-check.log"
