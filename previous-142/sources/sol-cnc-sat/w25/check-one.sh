#!/bin/bash
set -u
export LEAN_NUM_THREADS=0 LEAN_STACK_SIZE_KB=8192 LEAN_MAIN_USE_THREAD=0 MIMALLOC_ARENA_RESERVE=64MiB
(
    ulimit -v 1850000
    flock w25/lean.lock /usr/bin/time -f '%e elapsed, %M KiB peak RSS' w25/check "$@"
    rc=$?
    echo "exit=$rc"
    exit "$rc"
)
