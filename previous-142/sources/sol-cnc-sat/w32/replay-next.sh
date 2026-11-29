#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
n=$1
source w32/next-config.sh
python3 -B w32/resources.py --check-disk
certificate="$work"
if [[ -s "$work/refined/cubes.units" ]]; then certificate="$work/refined"; fi

bash w32/build-check.sh
endpoints=(1 "$n")
if (( n == 108 )); then
    endpoints+=(--cubes "$certificate/cubes.units" --inner-endpoints 2 107 --size "$target")
fi
python3 -B w32/check-endpoints.py "$work/root.cnf" "${endpoints[@]}" > "$work/endpoint-check.log"
bash w32/control-cover.sh "$certificate"
CONTROL_K=$((target-1)) CONTROL_WITNESS="$control_witness" \
    bash w32/control-family.sh "$work" "$source" "$n" "${bounds[@]}" > "$work/ap-controls.log" 2>&1
{
    python3 -B w32/encode-family.py "$source" "$work/root" "$n" "$target" "${bounds[@]}"
    python3 -B w32/provenance.py "$work/root" --cubes --cube-dir "$certificate" --controls
} > "$work/provenance.pending.log"
mv "$work/provenance.pending.log" "$work/provenance.log"
if (( n == 108 )); then
    flock /tmp/erdos142-w32-check.lock bash w32/check-theorem.sh --run Check.lean --cover \
        "$certificate/root.cnf" "$certificate/cubes.units" "$certificate/cover.lrat" \
        > "$work/check-run-cover.log" 2>&1
    export W32_FRESH_REPLAY=1
fi
bash w32/final-cubes.sh "$certificate" 2>&1 | tee "$work/final-check.pending.log"
mv "$work/final-check.pending.log" "$work/final-check.log"
