#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
work=w32/n105
witness=w32/witness/105.witness
bash w32/build-check.sh
cmp "$work/root.cnf" w25/proved105.cnf
bash w32/check-one.sh "$work/root.cnf" w25/proved105.lrat > "$work/upper-check.log" 2>&1
python3 -B w32/verify-witness.py "$witness" 105 65 > w32/witness/witness-check.log
mask=$(sed -n 's/.*; mask=//p' w32/witness/witness-check.log)
grep -qx "  apply bound_of_certificate 5 105 $mask" w32/witness/Witness105.lean
bash w32/check-theorem.sh w32/witness/Witness105.lean > w32/witness/lean-check.log 2>&1
for control in ap-negative duplicate; do
    status=0
    python3 -B w32/verify-witness.py "w32/witness/$control.witness" 105 65 \
        > "w32/witness/$control-check.log" 2>&1 || status=$?
    test "$status" = 1
done
grep -q 'contains 5-AP' w32/witness/ap-negative-check.log
grep -q 'expected 65 distinct points' w32/witness/duplicate-check.log
CONTROL_K=65 CONTROL_WITNESS="$witness" bash w32/control-family.sh "$work" w25/proved105 105 \
    > "$work/ap-controls.log" 2>&1
python3 -B w32/provenance.py "$work/root" --controls > "$work/provenance.log"
bash w32/control-search105.sh
cat "$work/upper-check.log" w32/witness/witness-check.log w32/witness/lean-check.log
