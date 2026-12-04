#!/usr/bin/env bash
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
build=${CYCLOTOMIC_SWEEP_BUILD:?set CYCLOTOMIC_SWEEP_BUILD to an absolute output directory}
mkdir -p "$build"
export CYCLOTOMIC_SWEEP_BUILD
g++ -std=c++20 -O3 -Wall -Wextra -pedantic "$src/prefix.cpp" -o "$build/prefix"
for k in "$@"; do
    "$build/prefix" "$k" "$((k/2))" > "$build/candidates-$k.txt"
    python3 "$src/large.py" "$k"
    python3 "$src/exact.py" "$k" --check-newton
    diff -u "$src/weights-through-$k.json" "$build/weights-through-$k.json"
done
