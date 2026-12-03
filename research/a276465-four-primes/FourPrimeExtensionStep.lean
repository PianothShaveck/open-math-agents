import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

structure ExtensionCertificate (w : ℕ) (r : Span) where
  key : FourPrimeState
  rows : List Row
  checked : (windowScan (w+1) key r.lift).map (fun span => ⟨key,span⟩) = rows

theorem advance_certified {w : ℕ} {row : Row}
    {scans : List (ExtensionCertificate w row.span)}
    (hkeys : extensions w row.key = scans.map (·.key)) :
    advance w row = scans.flatMap (·.rows) := by
  rw [advance, hkeys]
  clear hkeys
  induction scans with
  | nil => rfl
  | cons cert rest ih =>
    simp only [List.map_cons, List.flatMap_cons, cert.checked]
    rw [ih]

end DivisorDecimalScreen.FourPrimeInterval
