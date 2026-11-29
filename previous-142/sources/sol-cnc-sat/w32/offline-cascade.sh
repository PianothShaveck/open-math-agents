#!/bin/bash
set -euo pipefail
shopt -s nullglob
cd -- "$(dirname -- "$0")/.."

toolchain="$HOME/.elan/toolchains/leanprover--lean4---v4.33.1/bin"
min_disk=$((50 * 1024**3))
lean_lock=/tmp/erdos142-lean.lock

preflight() {
    local tool
    for tool in python3 flock timeout nice df tee prlimit; do command -v "$tool" >/dev/null; done
    for tool in "$toolchain"/{cadical,lean,leanc} ./cube ./trim w32/witness/search /usr/bin/time; do
        if [[ ! -x "$tool" ]]; then printf 'Missing local executable %s\n' "$tool" >&2; return 1; fi
    done
    test -d ../../formal-conjectures/.lake/build/lib/lean
}

available_bytes() {
    local d_free h_free c_free
    if ! mountpoint -q /mnt/d; then
        printf '0\n'
        return
    fi
    d_free=$(df -B1 --output=avail /mnt/d | awk 'NR == 2 {print $1}')
    h_free=$(df -B1 --output=avail /home | awk 'NR == 2 {print $1}')
    c_free=$(df -B1 --output=avail /mnt/c | awk 'NR == 2 {print $1}')
    if (( h_free < 30 * 1024**3 )) || (( c_free < 30 * 1024**3 )); then
        printf '0\n'
        return
    fi
    printf '%s\n' "$d_free"
}

disk_ok() {
    [[ "$1" =~ ^[0-9]+$ ]] && (( $1 >= min_disk ))
}

replayed() {
    local stage=$1 log="w32/n$1/final-check.log"
    [[ -s "$log" ]] &&
        grep -Eq "^w32/n$stage/(refined/)?root\.cnf: verified UNSAT using [0-9]+ disjoint covering cubes$" "$log" &&
        [[ "$(tail -n 1 "$log")" == exit=0 ]] &&
        grep -q 'published=false' "w32/n$stage/provenance.log"
}

witnessed_109() {
    local work=w32/n109
    [[ -s "$work/witness" && -s "$work/witness-lean.log" && -s "$work/one-step-check.log" ]] &&
        grep -Fxq "'Erdos142W32.offline_lower_109' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/witness-lean.log" &&
        grep -Fxq "'Erdos142W32.exact_109_of_upper_108' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/one-step-check.log" &&
        [[ "$(tail -n 1 "$work/witness-lean.log")" == exit=0 &&
           "$(tail -n 1 "$work/one-step-check.log")" == exit=0 ]]
}

if [[ "${1:-}" == --check && $# == 1 ]]; then
    preflight
    free=$(available_bytes)
    disk_ok "$free"
    if disk_ok "$((min_disk - 1))" || ! disk_ok "$min_disk"; then
        printf 'Disk guard boundary check failed\n' >&2
        exit 1
    fi
    printf '/mnt/d disk guard passed (%s bytes free); 50 GiB /mnt/d (+ 30 GiB /home & 30 GiB /mnt/c floor) boundary passed\n' "$free"
    status=0
    flock -n -E 75 "$lean_lock" bash -c '
        status=0
        flock -n -E 75 "$1" true || status=$?
        test "$status" -eq 75
    ' _ "$lean_lock" || status=$?
    case "$status" in
        0) printf 'Lean flock rejects a competing acquisition\n' ;;
        75) printf 'Lean flock is already held and rejects a competing acquisition\n' ;;
        *) exit "$status" ;;
    esac
    if replayed 107; then printf 'n107 already verified; cascade skips it\n'
    else printf 'n107 replay pending; normal execution will require it\n'; fi
    printf 'Local tools available; no solvers launched\n'
    exit 0
elif (( $# != 0 )); then
    printf 'Usage: %s [--check]\n' "$0" >&2
    exit 2
fi

exec 9>w32/pipeline.lock
if ! flock -n 9; then printf 'The w32 proof pipeline is already running\n' >&2; exit 1; fi
exec 3>&1
exec >>w32/offline-cascade.log 2>&1

progress() {
    local line
    printf -v line '[%(%FT%T%z)T] %s' -1 "$*"
    printf '%s\n' "$line"
    printf '%s\n' "$line" >&3 || true
    printf '%s\n' "$line" > w32/offline-status.pending.txt
    mv w32/offline-status.pending.txt w32/offline-status.txt
}

n=107
trap 'status=$?; if (( status != 0 )); then progress "Stopped at n$n (exit=$status)."; fi' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

search_109() {
    local work=w32/n109 status=0
    local seeds=(w32/witness/105.witness)
    mkdir -p "$work"
    if [[ -s "$work/witness" ]]; then return 0; fi
    if [[ -s w32/witness/hunt/109.witness ]]; then seeds=(w32/witness/hunt/109.witness); fi
    timeout -k 10s 120s nice -n 10 w32/witness/search 109 66 109 300000 "${seeds[@]}" \
        > "$work/witness.pending" 2> "$work/witness-search.log" || status=$?
    case "$status" in
        0)
            python3 -B w32/verify-witness.py "$work/witness.pending" 109 66 || return 2
            mv "$work/witness.pending" "$work/witness" || return 2
            ;;
        1|124|137) return 1 ;;
        *) return 2 ;;
    esac
}

recover_109_sat_model() {
    local work=w32/n109 log
    for log in "$work"/{,branches/}cube-*.solve.log; do
        if ! grep -qx 's SATISFIABLE' "$log"; then continue; fi
        awk '$1 == "v" {for (i=2; i<=NF; i++) if ($i > 0 && $i <= 109) print $i}' \
            "$log" > "$work/witness.pending"
        python3 -B w32/verify-witness.py "$work/witness.pending" 109 66 || return 1
        mv "$work/witness.pending" "$work/witness"
        return 0
    done
    return 1
}

preflight
if ! replayed 107; then
    progress 'n107 needs a successful replay before the offline cascade can start.'
    exit 1
fi
progress 'n107 already verified; starting at n108.'

for n in 108 109 110 111 112; do
    free=$(available_bytes)
    if ! disk_ok "$free"; then
        progress "Paused before n$n. Disk guard requires /mnt/d>=50GiB, /home>=30GiB, /mnt/c>=30GiB."
        exit 0
    fi
    if replayed "$n" || { (( n == 109 )) && witnessed_109; }; then
        progress "n$n already verified; skipping."
        continue
    fi
    if (( n == 109 )); then
        progress 'n109 bounded local search for a 66-point witness.'
        if search_109; then
            progress 'n109 rechecking the witness independently and compiling its Lean certificate.'
            bash w32/replay-109.sh w32/n109/witness
            progress 'n109 verified exactly 66.'
            continue
        else
            status=$?
            if (( status != 1 )); then exit "$status"; fi
        fi
    fi
    progress "n$n running cube-and-conquer and Lean replay."
    if bash w32/prove-next.sh "$n"; then
        replayed "$n"
        if (( n <= 109 )); then cap=65; else cap=66; fi
        progress "n$n verified upper bound $cap."
    else
        status=$?
        if (( n != 109 )) || ! recover_109_sat_model; then exit "$status"; fi
        bash w32/replay-109.sh w32/n109/witness
        progress 'n109 verified exactly 66 using a witness from a cube.'
    fi
done
progress 'Cascade complete through n112.'
