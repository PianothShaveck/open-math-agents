#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
export LEAN_NUM_THREADS=0 LEAN_MAIN_USE_THREAD=0 LEAN_STACK_SIZE_KB=16384
export MIMALLOC_ARENA_RESERVE=64MiB TMPDIR="$PWD/w32/build"
tool=$HOME/.elan/toolchains/leanprover--lean4---v4.33.1/bin
mkdir -p w32/build
exec {leanfd}>/tmp/erdos142-lean.lock
flock "$leanfd"
if [[ -x w32/build/check ]] && cmp -s Check.lean w32/build/Check.lean; then exit 0; fi
stage=$(mktemp -d w32/build/check.XXXXXX)
trap 'rm -f "$stage/Check.lean" "$stage/Check.c" "$stage/check"; rmdir "$stage"' EXIT
cp Check.lean "$stage/Check.lean"
ulimit -v 2100000
/usr/bin/time -f '%e elapsed, %M KiB peak RSS' \
    "$tool/lean" -j1 -DElab.async=false -M 2300 -DwarningAsError=true -s 16384 -c "$stage/Check.c" "$stage/Check.lean"
"$tool/leanc" -O3 -o "$stage/check" "$stage/Check.c"
mv "$stage/check" w32/build/check
mv "$stage/Check.lean" w32/build/Check.lean
