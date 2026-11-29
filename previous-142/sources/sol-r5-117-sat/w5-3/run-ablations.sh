#!/usr/bin/env bash
set -eu
export PYTHONUNBUFFERED=1
bound=(prlimit --as=1843200000 --)
"${bound[@]}" python3 campaign.py controls --folder w5-3/encoding-controls > w5-3/encoding-controls.log
while read -r stage scoring leaves; do
    label="$stage-$scoring-$leaves"
    "${bound[@]}" python3 campaign.py cubing-controls --stage "$stage" --scoring "$scoring" \
        --leaves "$leaves" --folder "w5-3/control/$label" > "w5-3/control-$label.log"
    "${bound[@]}" python3 campaign.py cubes --stage "$stage" --scoring "$scoring" \
        --leaves "$leaves" --samples 6 --seconds 8 --workers 6 \
        --folder "w5-3/pilot/$label" > "w5-3/pilot-$label.log"
done <<'CASES'
full classic 32
no-global ap 64
lean ap 64
edge ap 64
base ap 64
hybrid hybrid 64
full ap 64
hybrid hybrid 128
hybrid hybrid 256
CASES
"${bound[@]}" python3 campaign.py smoke --scoring ap --leaves 64 --workers 6 --seconds 10 \
    --folder w5-3/smoke > w5-3/smoke.log
