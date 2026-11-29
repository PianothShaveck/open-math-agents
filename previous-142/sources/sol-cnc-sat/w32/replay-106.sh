#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
bash w32/build-check.sh
cmp w32/n106/root.cnf w25/next106.cnf
cmp w32/n106/cube-8.cnf w25/next106-2.cnf
cmp w32/n106/cube-9.cnf w25/next106-3.cnf
bash w32/control-cover.sh w32/n106
bash w32/control-family.sh w32/n106 w25/next106 106 > w32/n106/ap-controls.log 2>&1
python3 -B w32/provenance.py w32/n106/root --cubes --controls > w32/n106/provenance.log
bash w32/final-cubes.sh w32/n106 2>&1 | tee w32/n106/final-check.log
