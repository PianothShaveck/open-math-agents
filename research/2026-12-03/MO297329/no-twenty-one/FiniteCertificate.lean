import Lean

namespace CyclotomicSupportCertificate

def primes : Array Nat := #[3, 5, 7, 11, 13, 17, 19]

def primeSubset (mask : Nat) : List Nat :=
  ((List.range primes.size).filter (Nat.testBit mask)).map
    (fun j => primes[j]!)

def signedDivisors : List Nat → List (Nat × Bool)
  | [] => [(1, true)]
  | p :: ps =>
    let ds := signedDivisors ps
    ds.map (fun (d, positive) => (d, !positive)) ++
      ds.map (fun (d, positive) => (d * p, positive))

def coefficientsModTwo (ps : List Nat) (cutoff : Nat) : Nat := Id.run do
  let mask := (1 <<< (cutoff+1)) - 1
  let mut a := 1
  for (d, positive) in signedDivisors ps do
    if d ≤ cutoff then
      if positive then
        a := (a ^^^ (a <<< d)) &&& mask
      else
        for j in [:7] do
          let e := d <<< j
          if e ≤ cutoff then
            a := (a ^^^ (a <<< e)) &&& mask
  return a

def halfDegree (ps : List Nat) : Nat := ((ps.map (fun p => p-1)).prod / 2)

def certified (mask : Nat) : Bool :=
  if mask == 0 then true else
    let ps := primeSubset mask
    let half := halfDegree ps
    let cutoff := min 64 half
    let a := coefficientsModTwo ps cutoff
    let count := ((List.range (cutoff+1)).filter (Nat.testBit a)).length
    let whole := cutoff == half
    let supportLowerBound := 2 * count - (if whole && Nat.testBit a cutoff then 1 else 0)
    if 21 < supportLowerBound then true
    else ps.length ≤ 2 && whole && supportLowerBound != 21

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem finite_certificate : (List.range 128).all certified = true := by
  decide +kernel

#print axioms finite_certificate

end CyclotomicSupportCertificate

