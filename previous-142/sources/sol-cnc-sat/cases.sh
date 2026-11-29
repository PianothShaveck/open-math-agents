#!/bin/bash
set -eu
tight=(--published --lex --strides 2 3 5)
for mid in 0 1; do
  if [ "$mid" = 0 ]; then zs=(1 3 5); else zs=(12 14); fi
  for z in "${zs[@]}"; do
    python3 -B encode.py 117 69 "cases/m${mid}z$z" "${tight[@]}" --mid "$mid" --zexact "$z"
  done
  for n0 in 2 3; do
    python3 -B encode.py 117 69 "cases/m${mid}n$n0" "${tight[@]}" --mid "$mid" --empty "$n0"
  done
done
python3 -B encode.py 117 69 cases/odd39 "${tight[@]}" --odd 39
python3 -B encode.py 117 69 cases/even38 "${tight[@]}" --even 38
