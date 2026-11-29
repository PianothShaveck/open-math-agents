#!/bin/bash
set -u
seconds=$1
shift
cadical=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical
if (($# > 8)); then
  echo 'Pass at most eight cube jobs per invocation.' >&2
  exit 2
fi
for tag; do
  (
    # The eight shared lock slots cap concurrent CaDiCaL processes across runs.
    while true; do
      for slot in {0..7}; do
        exec 9> "w25/cadical-$slot.lock"
        if flock -n 9; then break 2; fi
      done
      sleep 0.1
    done
    ulimit -v 205000
    ulimit -f 1600000
    /usr/bin/time -f '%e elapsed, %M KiB peak RSS' \
      "$cadical" -t "$seconds" --unsat --lrat=true --binary=true "$tag.cnf" "$tag.tmp.lrat" \
      > "$tag.log" 2>&1
    code=$?
    echo "exit=$code" >> "$tag.log"
    if [ "$code" = 20 ]; then mv "$tag.tmp.lrat" "$tag.lrat"; fi
  ) &
done
wait
