#!/usr/bin/env bash
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
project=${FORMAL_CONJECTURES:-"$HOME/lefttosolve/second-dec02-work/formal-conjectures"}
build=${FOUR_PRIME_BUILD:-"$HOME/lefttosolve/a276465-four-kernel-build"}
mkdir -p "$build"
build=$(cd "$build" && pwd)
cd "$project"

statement=OMAStatements/S_oeis_a276465.lean
statement_olean=.lake/build/lib/lean/OMAStatements/S_oeis_a276465.olean
if [[ ! -f "$statement_olean" || "$statement" -nt "$statement_olean" ]]; then
    lake build OMAStatements.S_oeis_a276465
fi

lake env bash -s -- "$here" "$build" "$@" <<'REPLAY'
set -euo pipefail
here=$1 build=$2
shift 2
export LEAN_PATH="$build:$LEAN_PATH"
declare -A results=()
compile() {
    local module=$1 dependency failed=0 stale=0
    if [[ ! "$module" =~ ^[A-Za-z0-9]+$ ]]; then
        printf 'Invalid Lean module: %s\n' "$module" >&2
        return 1
    fi
    local source="$here/$module.lean" target="$build/$module.olean" scratch
    if [[ -v results[$module] ]]; then return "${results[$module]}"; fi
    if [[ "$module" == DivisorDecimalScreen ]]; then
        source="$here/../dec03-sol-ricerca/$module.lean"
        if [[ .lake/build/lib/lean/OMAStatements/S_oeis_a276465.olean -nt "$target" ]]; then stale=1; fi
    fi
    if [[ ! -f "$source" ]]; then
        printf 'Missing Lean source: %s\n' "$source" >&2
        results[$module]=1
        return 1
    fi
    while read -r dependency; do
        if ! compile "$dependency"; then
            failed=1
            if [[ ${FOUR_PRIME_CONTINUE:-0} != 1 ]]; then break; fi
            continue
        fi
        if [[ "$build/$dependency.olean" -nt "$target" ]]; then stale=1; fi
    done < <(awk '$1 == "import" && $2 ~ /^[A-Za-z0-9]+\r?$/ { sub(/\r$/, "", $2); print $2 }' "$source")
    if ((failed)); then
        results[$module]=1
        return 1
    fi
    if [[ ! -f "$target" || "$source" -nt "$target" || "$stale" == 1 ]]; then
        printf '%s\n' "$(basename "$source")"
        scratch=$(mktemp "$build/$module.XXXXXX.olean") || return 1
        if ! /usr/bin/time -f '%e s, %M KiB' "${FOUR_PRIME_LEAN:-lean}" -j1 -s131072 \
            "-M${FOUR_PRIME_MEMORY_MIB:-9500}" -R "$(dirname "$source")" -o "$scratch" "$source" \
            || ! mv -f -- "$scratch" "$target"; then
            rm -f -- "$scratch"
            results[$module]=1
            if [[ -n ${FOUR_PRIME_FAILURES:-} ]]; then printf '%s\n' "$module" >> "$FOUR_PRIME_FAILURES"; fi
            return 1
        fi
    fi
    results[$module]=0
}
if (($# == 0)); then set -- FourPrimeCoverage; fi
status=0
for module in "$@"; do
    if [[ ${FOUR_PRIME_CONTINUE:-0} == 1 ]]; then
        compile "$module" || status=1
    else
        compile "$module"
    fi
done
exit "$status"
REPLAY
