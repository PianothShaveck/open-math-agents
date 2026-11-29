#!/bin/bash
set -eu
tool=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin
for tag; do
  python3 -B audit.py --pin "$tag"
  status=0
  "$tool/cadical" --quiet "$tag.pinned.cnf" > "$tag.sat.log" || status=$?
  test "$status" = 10
  grep -m1 '^s SATISFIABLE' "$tag.sat.log"
done
