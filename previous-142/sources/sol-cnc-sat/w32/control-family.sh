#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
work=$1
source=$2
n=$3
k=${CONTROL_K:-64}
witness=${CONTROL_WITNESS:-w25/n100-64.witness}
shift 3
positive="$work/positive"
negative="$work/ap-negative"
python3 -B w32/encode-family.py "$source" "$positive" "$n" "$k" "$@" \
    --witness "$witness"
python3 -B audit.py --pin "$positive"
status=0
bash w32/solve.sh 10 "$positive.pinned" --sat || status=$?
test "$status" = 10
grep -x 's SATISFIABLE' "$positive.pinned.solve.log"
python3 -B w32/control-ap.py "$positive.cnf" "$negative"
bash w32/check-one.sh "$negative.cnf" "$negative.lrat"
