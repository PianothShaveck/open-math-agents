#!/usr/bin/env bash
set -euo pipefail
export OMP_NUM_THREADS=6 OMP_THREAD_LIMIT=6 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 TMPDIR="$PWD"
ulimit -v 2500000
for mode in windows plain; do
    for spec in 4:7 0:7 1:9 4:8 0:8 1:10; do
        r=${spec%:*}
        k=${spec#*:}
        /usr/bin/time -v ./residue 117 69 "$r" "$k" "$mode" >"$mode-$r-$k.log" 2>&1
    done
done
