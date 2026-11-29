#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
build=$(mktemp -d)
echo "Replay directory: $build"
for f in check_windows check_interval audit_interval; do
  g++ -std=c++20 -O3 "$src/$f.cpp" -o "$build/$f"
done
"$build/check_windows" "$src/sparse-cert-head.txt" "$src/sparse-cert-tail.txt"
"$build/check_interval" 15 1 "$build" | tee "$build/generated.log"
"$build/audit_interval" "$build" | tee "$build/audit.log"
diff -u "$src/suffix-descent.log" "$build/generated.log"
diff -u "$src/independent.log" "$build/audit.log"
