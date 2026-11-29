#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
work=w32/witness
cp "$work/search105.cnf" "$work/root.cnf"
cp "$work/search105.json" "$work/root.json"
printf '1 0\n-1 0\n' > "$work/cubes.units"
python3 -B split.py "$work/root" "$work/cube" "$work/cubes.units"
bash w32/control-cover.sh "$work"
CONTROL_K=65 CONTROL_WITNESS="$work/105.witness" \
    bash w32/control-family.sh "$work" w25/next106 105 > "$work/ap-controls.log" 2>&1
cmp "$work/root.cnf" "$work/positive.cnf"
python3 -B w32/provenance.py "$work/root" --cubes --controls > "$work/provenance.log"
