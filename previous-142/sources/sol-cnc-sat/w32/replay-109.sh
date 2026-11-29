#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
work=w32/n109
witness_only=false
if [[ "${1:-}" == --witness-only ]]; then
    witness_only=true
    shift
fi
if ! "$witness_only"; then python3 -B w32/provenance.py --bounds-before 109; fi
candidate=${1:-w32/witness/hunt/109.witness}
mkdir -p "$work"
python3 -B w32/verify-witness.py "$candidate" 109 66 | tee "$work/witness-check.pending.log"
mask=$(sed -n 's/.*; mask=//p' "$work/witness-check.pending.log")
cat > "$work/Witness109.pending.lean" <<LEAN
import Witness105

namespace Erdos142W32

theorem offline_lower_109 : 66 ≤ Set.IsAPOfLengthFree.maxCard 5 109 := by
  apply bound_of_certificate 5 109 $mask
  all_goals decide +kernel

end Erdos142W32

#print axioms Erdos142W32.offline_lower_109
LEAN
mv "$work/Witness109.pending.lean" "$work/Witness109.lean"
mv "$work/witness-check.pending.log" "$work/witness-check.log"
bash w32/check-theorem.sh --root=w32/witness -o w32/build/Witness105.pending.olean \
    w32/witness/Witness105.lean 2>&1 | tee "$work/witness-import.log"
mv w32/build/Witness105.pending.olean w32/build/Witness105.olean
bash w32/check-theorem.sh --root="$work" -o "$work/Witness109.pending.olean" \
    "$work/Witness109.lean" 2>&1 | tee "$work/witness-lean.pending.log"
grep -Fxq "'Erdos142W32.offline_lower_109' depends on axioms: [propext, Classical.choice, Quot.sound]" \
    "$work/witness-lean.pending.log"
mv "$work/Witness109.pending.olean" "$work/Witness109.olean"
mv "$work/witness-lean.pending.log" "$work/witness-lean.log"
if ! "$witness_only"; then
    LEAN_PATH="$PWD/$work" bash w32/check-theorem.sh w32/OneStep.lean 2>&1 |
        tee "$work/one-step-check.pending.log"
    grep -Fxq "'Erdos142W32.exact_108_of_upper_108' depends on axioms: [propext, Classical.choice, Quot.sound]" \
        "$work/one-step-check.pending.log"
    grep -Fxq "'Erdos142W32.exact_109_of_upper_108' depends on axioms: [propext, Classical.choice, Quot.sound]" \
        "$work/one-step-check.pending.log"
    mv "$work/one-step-check.pending.log" "$work/one-step-check.log"
    printf '%s\n' 'r_5(109) = 66 from the checked 108 upper bound and the 66-point witness.'
fi
