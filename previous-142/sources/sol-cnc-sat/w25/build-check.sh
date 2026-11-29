#!/bin/bash
set -eu
tool=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin
export LEAN_NUM_THREADS=0 LEAN_MAIN_USE_THREAD=0 LEAN_STACK_SIZE_KB=16384
export MIMALLOC_ARENA_RESERVE=64MiB TMPDIR="$PWD/w25"
/usr/bin/time -f '%e elapsed, %M KiB peak RSS' "$tool/lean" -j1 -s 16384 -M 1850 -c w25/Check.c Check.lean
"$tool/leanc" -O3 -o w25/check w25/Check.c
