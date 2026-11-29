#!/usr/bin/env bash
set -euo pipefail
export OMP_NUM_THREADS=1 OMP_THREAD_LIMIT=1 OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 TMPDIR="$PWD"
ulimit -v 2500000
cadical=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical
py=../solver-env/bin/python
for spec in "6 13" "7 12"; do
    read -r sparse first <<< "$spec"
    profile=("$first" 17 17 16 "$sparse")
    ../mod5-audit/fast_fiber 69 4 "$sparse" "${profile[@]}" >"reference-$sparse.log"
    ./residue_v3 117 69 4 "$sparse" plain --profile "${profile[@]}" >"plain-avx-$sparse.log"
    ./residue_v3 117 69 4 "$sparse" plain --matching --profile "${profile[@]}" >"plain-matching-$sparse.log"
    "$py" verify.py cnf 117 69 plain "bdd-$sparse.cnf" --bdd-min 15 --profile "${profile[@]}"
    code=0
    /usr/bin/time -v "$cadical" --lrat -t 28 "bdd-$sparse.cnf" "bdd-$sparse.lrat" >"bdd-$sparse.sat.log" 2>&1 || code=$?
    echo "bdd-$sparse status $code"
done
for n in 116 117; do
    if [[ "$n" == 116 ]]; then
        p=(16 17 16 16 3)
        known=../witness116.txt
    else
        p=(16 16 16 16 4)
        known=../sym117-68.txt
    fi
    python3 verify.py witness "$n" 68 windows "$known" --profile "${p[@]}"
    for backend in base matching; do
        args=()
        if [[ "$backend" == matching ]]; then args=(--matching); fi
        log="v3-positive-$n-$backend.log"
        /usr/bin/time -v ./residue_v3 "$n" 68 4 "${p[4]}" windows --find --profile "${p[@]}" "${args[@]}" >"$log" 2>&1
        python3 verify.py witness "$n" 68 windows "$log" --format cpp --profile "${p[@]}"
    done
done
