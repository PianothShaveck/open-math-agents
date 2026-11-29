#!/bin/bash
set -u
seconds=$1
shift
cadical=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical
for tag; do
  (
    ulimit -v 288000
    ulimit -f 800000
    /usr/bin/time -f '%e elapsed, %M KiB peak RSS' \
      "$cadical" -t "$seconds" --unsat --lrat=true --binary=true "$tag.cnf" "$tag.tmp.lrat" \
      > "$tag.log" 2>&1
    code=$?
    echo "exit=$code" >> "$tag.log"
    if [ "$code" = 20 ]; then mv "$tag.tmp.lrat" "$tag.lrat"; fi
  ) &
done
wait
