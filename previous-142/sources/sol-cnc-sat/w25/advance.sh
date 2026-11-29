#!/bin/bash
set -eu
bounds=()
while IFS=$'\t' read -r n cap rest; do
    [[ "$n" =~ ^[0-9]+$ ]] && bounds+=(--bound "$n:$cap")
done < w25/sweep.tsv
common=( --bound 102:64 --bound 103:64 --bound 104:64 --lex "${bounds[@]}" )
grep -qx 'boot/strong104.cnf: verified UNSAT using 7 disjoint covering cubes' w25/refined/check-104.log
grep -qx 'exit=0' w25/refined/check-104.log
python3 -B encode.py 105 66 w25/proved105 "${common[@]}" --prefix-only
bash w25/solve.sh 15 w25/proved105
grep -qx 'exit=20' w25/proved105.log
if [[ ! -s w25/proved105.lrat ]]; then
    # CaDiCaL emits no steps when DIMACS contains an initial empty clause.
    # Re-add it as an explicit one-step RUP certificate for Lean.
    awk 'NR == 1 { clauses=$4 } /^0$/ { print clauses+1, 0, NR-1, 0; found=1; exit }
         END { if (!found) exit 1 }' w25/proved105.cnf > w25/proved105.lrat
fi
bash w25/check-one.sh w25/proved105.cnf w25/proved105.lrat > w25/proved105-check.log 2>&1
for n in 106 107 108; do
    python3 -B encode.py "$n" 66 "w25/next$n" "${common[@]}" --bound 105:65 \
      --strides 2 3 5 --stride-windows
done
./cube w25/next106.cnf 106 2 > w25/next106.units
python3 -B split.py w25/next106 w25/next106 w25/next106.units
python3 -B w25/cover.py w25/next106.cnf w25/next106.units w25/next106-cover.cnf
bash w25/solve.sh 10 w25/next106-cover
bash w25/check-one.sh --cover w25/next106.cnf w25/next106.units w25/next106-cover.lrat \
     > w25/next106-cover-check.log 2>&1
head -n -1 w25/next106.units > w25/next106-missing.units
status=0
bash w25/check-one.sh --cover w25/next106.cnf w25/next106-missing.units w25/next106-cover.lrat \
     > w25/next106-cover-negative.log 2>&1 || status=$?
test "$status" = 1
bash w25/solve.sh 240 w25/next106-{0,1,2,3} w25/next107 w25/next108
