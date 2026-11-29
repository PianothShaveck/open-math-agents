#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
export LEAN_NUM_THREADS=0 LEAN_MAIN_USE_THREAD=0 LEAN_STACK_SIZE_KB=16384
export MIMALLOC_ARENA_RESERVE=64MiB TMPDIR="$PWD/w32/build"
project=$(realpath ../../formal-conjectures)
export LEAN_PATH="$PWD/w32/build:$project/.lake/build/lib/lean${LEAN_PATH:+:$LEAN_PATH}"
for pkg in "$project"/.lake/packages/*/.lake/build/lib/lean; do
    LEAN_PATH="$LEAN_PATH:$pkg"
done
tool=$HOME/.elan/toolchains/leanprover--lean4---v4.33.1/bin
mkdir -p w32/build
status=0
flock /tmp/erdos142-lean.lock /usr/bin/time -f '%e elapsed, %M KiB peak RSS' \
    "$tool/lean" -j1 -DElab.async=false -M 2300 -DwarningAsError=true -s 16384 "$@" || status=$?
printf 'exit=%s\n' "$status"
exit "$status"
