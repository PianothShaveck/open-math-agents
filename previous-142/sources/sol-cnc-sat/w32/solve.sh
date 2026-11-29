#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
seconds=$1
tag=$2
shift 2
cadical=/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical
job_lock=$(python3 -B w32/resources.py --tag-lock "$tag")
lock_dir=${job_lock%/*}
exec {jobfd}>"$job_lock"
flock "$jobfd"

seal() {
    if [[ "${tag##*/}" =~ ^cube-[0-9]+(-[0-9]+)*$ ]]; then
        exec {jobfd}>&-
        exec bash w32/trim-one.sh "$tag" >> "$tag.trim.log" 2>&1
    fi
}
if [[ -s "$tag.lrat" || -s "$tag.trim.lrat" ]]; then
    seal
    exit 0
fi
if [[ "${W32_COLD_SOLVE:-0}" != 1 && "${W32_REFINE_TIMEOUTS:-0}" == 1 ]] &&
    grep -qx 'exit=0' "$tag.solve.log" 2>/dev/null &&
    grep -qx 'c UNKNOWN' "$tag.solve.log"; then exit 0; fi

while :; do
    python3 -B w32/resources.py --check-disk
    for slot in {0..7}; do
        exec {fd}>"$lock_dir/cadical-$slot.lock"
        if flock -n "$fd"; then break 2; fi
        exec {fd}>&-
    done
    sleep 0.2
done
python3 -B w32/resources.py --check-disk

input="$tag.cnf"
trace="$tag.next.pending.lrat"
warm="$tag.warm"
parent="$tag"
if [[ ! -s "$tag.pending.lrat" && "${tag##*/}" =~ ^cube-[0-9]+-[0-9]+ ]]; then
    parent="${tag%-*}"
    if [[ ! -f "$parent.cnf" && "$tag" == */branches/* ]]; then
        parent="${tag%/branches/*}/${parent##*/}"
    fi
fi
rm -f -- "$trace" "$tag.composed.pending.lrat" "$warm.prefix.lrat"
trap 'rm -f -- "$tag.next.pending.lrat" "$tag.composed.pending.lrat" "$warm.prefix.lrat"' EXIT
trap 'exit 143' TERM
trap 'exit 130' INT
if [[ "${W32_COLD_SOLVE:-0}" != 1 && "${tag##*/}" =~ ^cube-[0-9]+ &&
      -x w32/build/warm-lrat && -s "$parent.pending.lrat" ]]; then
    if flock "$lock_dir/warm.lock" nice -n 10 w32/build/warm-lrat prepare \
        "$parent.cnf" "$input" "$parent.pending.lrat" \
        "$warm.cnf" "$warm.prefix.lrat" "$warm.map" 8000 > "$warm.log" 2>&1; then
        input="$warm.cnf"
    fi
fi

status=0
(
    ulimit -v 220000
    /usr/bin/time -f '%e elapsed, %M KiB peak RSS' \
        nice -n 10 "$cadical" -t "$seconds" --lrat=true --binary=true "$@" "$input" "$trace"
) > "$tag.solve.log" 2>&1 || status=$?
exec {fd}>&-
if [[ "$input" == "$warm.cnf" && ( "$status" == 20 || "$status" == 0 ) ]]; then
    flock "$lock_dir/warm.lock" nice -n 10 w32/build/warm-lrat compose \
        "$warm.prefix.lrat" "$warm.map" "$trace" "$tag.composed.pending.lrat" >> "$warm.log" 2>&1
    trace="$tag.composed.pending.lrat"
fi
if [[ "$status" == 20 ]]; then
    test -s "$trace"
    mv -- "$trace" "$tag.lrat"
elif [[ "$status" == 10 ]]; then
    rm -f -- "$tag.pending.lrat"
elif [[ -s "$trace" ]]; then
    mv -- "$trace" "$tag.pending.lrat"
fi
printf 'exit=%s\n' "$status" >> "$tag.solve.log"
if [[ "$status" == 20 ]]; then
    rm -f -- "$tag.next.pending.lrat" "$tag.composed.pending.lrat" "$warm.prefix.lrat"
    trap - EXIT
    seal
    exit 0
fi
exit "$status"
