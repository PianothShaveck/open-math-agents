#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
export MODULE_ROOT="$PWD/pinned"
for f in "$@"; do
  ./lean_one.sh -o "pinned/$f.olean" "pinned/$f.lean" >"pinned/$f.log" 2>&1 || { cat "pinned/$f.log"; exit 1; }
  tail -1 "pinned/$f.log"
done
