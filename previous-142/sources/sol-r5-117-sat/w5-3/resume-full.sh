#!/usr/bin/env bash
set -u
export PYTHONUNBUFFERED=1
dest=w5-3/profile0-hybrid64
base=/sys/fs/cgroup
scope=$(cut -d: -f3 /proc/self/cgroup)
finish() {
    status=$?
    cat "$base$scope/memory.peak" > "$dest/memory-peak-bytes.txt"
    cat "$base$scope/memory.events" > "$dest/memory-events.txt"
    printf '%s\n' "$status" > "$dest/campaign.exit"
}
trap finish EXIT
python3 campaign.py cubes --profile 0 --stage hybrid --scoring hybrid --leaves 64 \
    --seconds 120 --workers 6 --resume-budget --folder "$dest" >> "$dest.log" 2>&1
