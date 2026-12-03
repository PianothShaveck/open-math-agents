import Orbit
import WeightCheck

namespace A339991Basin
open A339991.Cycle (p)

/-- Exponentially many distinct counterexamples in each explicit block. -/
theorem many (k : ℕ) :
    ∃ xs : List ℕ, xs.Nodup ∧ 152*4^k ≤ 255*xs.length ∧
      ∀ n ∈ xs, 8^k*p ≤ n ∧ n < 8^k*(p+1) ∧ AvoidsOne n :=
  many_of_weight_certificate weight_inequality k

end A339991Basin
#print axioms A339991Basin.many
