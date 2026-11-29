#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
exec >> w2-4-backend-switch.log 2>&1
old=$1
valid_old_runner() {
    [[ -r /proc/$old/cmdline && "$(readlink "/proc/$old/cwd")" == "$PWD" ]] &&
        tr '\0' ' ' < "/proc/$old/cmdline" | grep -qx 'python3 w2_4_campaign.py run '
}
while valid_old_runner && ! awk '$1 == 28 { found=1 } END { exit !found }' w2-4-exhaustion.tsv; do
    sleep 1
done
while pgrep -f '^/home/miste/.elan/.*/cadical .*w2-4-parity/117-69-even-exactly-(31|37)\.cnf' > /dev/null; do
    sleep 1
done
if valid_old_runner; then
    kill -STOP "$old"
    timer=$(pgrep -P "$old" -x time || true)
    if [[ -n "$timer" ]]; then
        child=$(pgrep -P "$timer" -f '/sol-mod5-avx/residue_v3 117 69' || true)
        if [[ -n "$child" ]]; then kill -TERM "$child" || true; fi
    fi
    kill -TERM "$old"
    kill -CONT "$old"
    while kill -0 "$old" 2>/dev/null; do sleep 0.1; done
fi
printf 'Switched at %s with %s completed records\n' "$(date -Is)" "$(($(wc -l < w2-4-exhaustion.tsv) - 1))"
exec bash ./w2-4-run.sh
