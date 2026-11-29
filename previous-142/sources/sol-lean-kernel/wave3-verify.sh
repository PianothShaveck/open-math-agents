#!/usr/bin/env bash
set -u
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
here=$PWD
export LEAN_CPU=0 LEAN_MEMORY_MB=2300
mkdir -p wave3-logs
for module; do
  logfile="wave3-logs/$module.log"
  echo "LEAN_CPU=0 LEAN_MEMORY_MB=2300 /usr/bin/time -f 'elapsed=%e s peak_rss=%M KiB exit=%x' ./verify-lean.sh -DElab.async=false -o $here/$module.olean $here/$module.lean"
  rc=0
  /usr/bin/time -f 'elapsed=%e s peak_rss=%M KiB exit=%x' \
    ./verify-lean.sh -DElab.async=false -o "$here/$module.olean" "$here/$module.lean" > "$logfile" 2>&1 || rc=$?
  cat "$logfile"
  if [ "$rc" -ne 0 ]; then
    exit "$rc"
  fi
done
