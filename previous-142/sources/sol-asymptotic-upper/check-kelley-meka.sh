#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
fc=$(cd -- "$here/../../formal-conjectures" && pwd)
work="$here/.kelley-meka"
mkdir -p "$work/oleans" "$work/logs"
export LEAN_NUM_THREADS=1
cd "$fc"
lean_path=$(env -u LEAN_PATH lake env printenv LEAN_PATH)
lean_bin=$(elan which lean)
export LEAN_PATH="$work/oleans${LEAN_PATH:+:$LEAN_PATH}:$lean_path"
cd "$here"

previous_output=
compile() {
  local root=$1 module=$2 output log
  output="$work/oleans/${module%.lean}.olean"
  log="$work/logs/${module//\//-}.log"
  if [[ -f "$log" && "$output" -nt "$root/$module" &&
        ( -z "$previous_output" || "$output" -nt "$previous_output" ) ]]; then
    previous_output=$output
    return
  fi
  mkdir -p -- "$(dirname -- "$output")"
  printf '%s\n' "$module"
  if ! /usr/bin/time -f 'Elapsed %e s; peak RSS %M KiB' "$lean_bin" -j1 -M 2500 -DwarningAsError=true \
      --root="$root" -o "$output" "$root/$module" > "$log" 2>&1 ||
      grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|declaration uses .sorry.' "$log"; then
    rm -f -- "$output"
    tail -45 "$log"
    exit 1
  fi
  previous_output=$output
}

while IFS= read -r module; do
  compile "$work/src" "$module"
done < "$work/modules.txt"
for module in Behrend142.lean OMAReductions/R_Erdos142_erdos_142_variants_lower_R1.lean \
    OMAReductions/R_Erdos142_erdos_142_variants_lower_R3.lean Window142.lean KelleyMeka142.lean; do
  compile "$here" "$module"
done
axioms_log="$work/logs/KelleyMeka142.lean.log"
cat "$axioms_log"
for theorem in Erdos140.erdos_140 Erdos142.r_three_le_div_log_sq Erdos142.lower_r1_h1 \
    Erdos142.r_three_littleO Erdos142.lower_r3_h1; do
  if ! grep -Fxq "'$theorem' depends on axioms: [propext, Classical.choice, Quot.sound]" "$axioms_log"; then
    printf 'Unexpected axiom report for %s\n' "$theorem" >&2
    exit 1
  fi
done
