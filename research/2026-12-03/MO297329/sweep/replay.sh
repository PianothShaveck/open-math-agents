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
    python3 - "$src/weights-through-$k.json" "$build/weights-through-$k.json" <<'PY'
import json
import sys
from pathlib import Path

archived, replayed = (json.loads(Path(path).read_text()) for path in sys.argv[1:])
for key in ("bound", "prime_squarefree_odd_cores", "odd_weights_absent"):
    if archived[key] != replayed[key]:
        sys.exit(f"Mismatch in {key}")
PY
done
