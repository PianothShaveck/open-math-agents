#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
build_dir=$(mktemp -d)
trap 'rm -f -- "$build_dir/classify"; rmdir -- "$build_dir"' EXIT

python3 geometry.py
"${CXX:-c++}" -std=c++20 -O3 -Wall -Wextra -Wpedantic classify.cpp -o "$build_dir/classify"
"$build_dir/classify"
