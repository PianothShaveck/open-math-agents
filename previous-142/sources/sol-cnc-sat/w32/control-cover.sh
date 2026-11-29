#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
work=$1
python3 -B w25/cover.py "$work/root.cnf" "$work/cubes.units" "$work/cover.cnf"
if [[ ! -s "$work/cover.lrat" ]]; then
    bash w32/solve.sh 10 "$work/cover" --unsat
fi
bash w32/check-one.sh --cover "$work/root.cnf" "$work/cubes.units" "$work/cover.lrat" > "$work/cover-check.log" 2>&1
head -n -1 "$work/cubes.units" > "$work/missing.units"
cat "$work/cubes.units" > "$work/duplicate.units"
head -n 1 "$work/cubes.units" >> "$work/duplicate.units"
for problem in missing duplicate; do
    status=0
    bash w32/check-one.sh --cover "$work/root.cnf" "$work/$problem.units" "$work/cover.lrat" \
        > "$work/$problem-cover-check.log" 2>&1 || status=$?
    test "$status" = 1
done
grep -q 'check=false' "$work/missing-cover-check.log"
grep -q 'cubes overlap' "$work/duplicate-cover-check.log"
