#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
cd "${1:?supply the path to the pinned formal-conjectures checkout}"
export PATH="$HOME/.elan/bin:$PATH"
test "$(git rev-parse HEAD)" = 9097e2f90e66d2f6244209cb1c07f7120d17ec53
lake build FormalConjectures.Wikipedia.TwinPrimes
build=$(mktemp -d)
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
export ELAN_TOOLCHAIN=leanprover/lean4:v4.33.1
cd "$build"
mkdir OMAStatements OMAReductions
for m in OMAStatements/S_oeis_a175931 OMAReductions/R_oeis_a175931_R1 SequenceBridge Infinitude Multiples Location Residues Basis Ten Local; do
  cp "$src/$m.lean" "$m.lean"
  lean -j1 -o "$m.olean" "$m.lean"
done
cat > Audit.lean <<'LEAN'
import Multiples
import Location
import Ten
import Local
#print axioms SequenceBridge.multiple_iff
#print axioms SequenceBridge.twins_iff_missing_multiples
#print axioms SequenceBridge.twin_in_multiple_window
#print axioms SequenceBridge.twin_near_nonplateau
#print axioms SequenceBridge.class_window
#print axioms SequenceBridge.recurrent_basis
#print axioms SequenceBridge.ten_recurrent_classes
#print axioms SequenceBridge.ten_attainable_modulo_35
#print axioms SequenceBridge.four_forms
LEAN
lean -j1 Audit.lean | tee audit.log
if grep -q sorryAx audit.log; then exit 1; fi
python3 "$src/bound.py"
python3 "$src/local_lifts.py"
echo "Verified modules and audit in $build"
