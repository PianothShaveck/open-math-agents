#!/usr/bin/env bash
set -euo pipefail
export OMP_NUM_THREADS=1 OMP_THREAD_LIMIT=1 OPENBLAS_NUM_THREADS=1 TMPDIR="$PWD"
ulimit -v 2500000
cadical=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical
run_sat() {
    local expected="$1" base="$2" code=0
    "$cadical" --lrat --binary=false -t 40 "$base.cnf" "$base.lrat" >"$base.sat.log" || code=$?
    if [[ "$code" != "$expected" ]]; then
        echo "$base: unexpected status $code"
        return 1
    fi
}
for n in 117 116; do
    if [[ "$n" == 117 ]]; then
        profile=(16 16 16 16 4)
        known=../sym117-68.txt
    else
        profile=(16 17 16 16 3)
        known=../witness116.txt
    fi
    for mode in windows plain; do
        python3 verify.py witness "$n" 68 "$mode" "$known" --profile "${profile[@]}"
        for impl in avx scalar; do
            args=()
            if [[ "$impl" == scalar ]]; then args=(--scalar); fi
            log="positive-$n-$mode-$impl.log"
            /usr/bin/time -v ./residue "$n" 68 4 "${profile[4]}" "$mode" --find --profile "${profile[@]}" "${args[@]}" >"$log" 2>&1
            python3 verify.py witness "$n" 68 "$mode" "$log" --format cpp --profile "${profile[@]}"
        done
    done
    base="control-$n"
    python3 verify.py cnf "$n" 68 windows "$base.cnf" --profile "${profile[@]}"
    run_sat 10 "$base"
    python3 verify.py witness "$n" 68 windows "$base.sat.log" --format sat --profile "${profile[@]}"
done
# The earlier boundary profile independently checked below.
OMP_NUM_THREADS=1 ../mod5-audit/fast_fiber 69 4 6 13 17 17 16 6 > reference-boundary.log
./residue 117 69 4 6 plain --profile 13 17 17 16 6 > avx-boundary.log
./residue 117 69 4 6 plain --scalar --profile 13 17 17 16 6 > scalar-boundary.log
python3 verify.py cnf 117 69 plain boundary.cnf --profile 13 17 17 16 6
run_sat 20 boundary
