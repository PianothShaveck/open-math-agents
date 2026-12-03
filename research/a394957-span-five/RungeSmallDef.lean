import RungeCurveDef

namespace PascalSpanFive
namespace Small

def cutOK (h cut : ℤ) : Prop :=
  2*h ≤ cut ∧ curve h cut < 0 ∧ 0 < curve h (cut+1)

instance (h cut : ℤ) : Decidable (cutOK h cut) := by
  unfold cutOK
  infer_instance

def checkCuts (start : ℤ) : List ℤ → Bool
  | [] => true
  | cut :: cuts => decide (cutOK start cut) && checkCuts (start+1) cuts

def oneCheck : Bool :=
  (List.range 81).all fun i => decide (curve 1 ((i : ℤ)+1) ≠ 0)

end Small
end PascalSpanFive
