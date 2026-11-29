#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
n=$1
depth=${2:-3}
source w32/next-config.sh
python3 -B w32/resources.py --check-disk
python3 -B w32/provenance.py --bounds-before "$n"
mkdir -p "$work"
python3 -B w32/encode-family.py "$source" "$work/root" "$n" "$target" "${bounds[@]}"

cubing=()
if (( n == 108 )); then
    cubing=(--endpoint-cases 2 107 --initial-seconds 120 --refine-depth "$depth")
elif (( n > 108 )); then
    cubing=(--initial-seconds 120 --refine-depth 2)
fi
bash w32/build-check.sh
python3 -B w32/solve-cubes.py "$work" "$n" "$depth" "${cubing[@]}"
exec bash w32/replay-next.sh "$n"
