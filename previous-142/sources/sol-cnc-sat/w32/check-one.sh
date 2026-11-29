#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$PATH"
export LEAN_NUM_THREADS=0 LEAN_MAIN_USE_THREAD=0 LEAN_STACK_SIZE_KB=8192
export MIMALLOC_ARENA_RESERVE=64MiB
ulimit -v 6000000
status=0
mode=--exclusive
if [[ "${W32_LEAF_CHECK:-0}" == 1 ]]; then mode=--shared; fi
flock "$mode" /tmp/erdos142-w32-check.lock python3 -B w32/check-rss.py w32/build/check "$@" || status=$?
printf 'exit=%s\n' "$status"
exit "$status"
