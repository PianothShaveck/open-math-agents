#!/usr/bin/env bash
set -euo pipefail
base=$(cd "$(dirname "$0")" && pwd)
build=${A271775_BUILD:-"$base/build"}
mkdir -p "$build"
export LEAN_PATH="$build:${LEAN_PATH:-}"
while IFS= read -r name; do
    echo "$name"
    lean -j1 -M11000 -DElab.async=false -s 262144 -R "$base/src" -o "$build/$name.olean" "$base/src/$name.lean"
done < "$base/order.txt"
