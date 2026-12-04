import IntegerRows

namespace CyclotomicIntegerCertificate

def possibleIndices : List Nat → List Nat
  | [] => [1]
  | p :: ps =>
    let sub := possibleIndices ps
    sub ++ sub.map (fun v => p*v)

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem indices_agree :
    rows.toList.map Row.index = possibleIndices primes.reverse := by
  decide +kernel

theorem rows_size : rows.size = 128 := by decide +kernel

#print axioms indices_agree
#print axioms rows_size

end CyclotomicIntegerCertificate
