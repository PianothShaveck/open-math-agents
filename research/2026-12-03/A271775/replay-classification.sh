#!/usr/bin/env bash
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
build=${A271775_BUILD:?set A271775_BUILD to an absolute output directory}
mkdir -p "$build"
python3 "$src/geometry.py"
"${CXX:-c++}" -std=c++20 -O3 -Wall -Wextra -Wpedantic "$src/classify.cpp" -o "$build/classify"
"$build/classify"
