#!/usr/bin/env bash
set -euo pipefail
export OMP_NUM_THREADS=1 OMP_THREAD_LIMIT=1 OPENBLAS_NUM_THREADS=1 TMPDIR="$PWD"
ulimit -v 2500000
cadical=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical
run_sat() {
    local base="$1" code=0
    shift
    python3 verify.py cnf 117 69 "$@" "$base.cnf"
    /usr/bin/time -v "$cadical" --lrat -t 85 "$base.cnf" "$base.lrat" >"$base.sat.log" 2>&1 || code=$?
    echo "$base status $code"
}
run_sat stronger-certified plain --profile 12 17 17 16 7
run_sat harder-profile windows --profile 15 16 16 15 7
run_sat sparse-4-7 windows --sparse 4 7
run_sat balanced-prefix windows --profile 14 14 14 14 13 --bisect 34
