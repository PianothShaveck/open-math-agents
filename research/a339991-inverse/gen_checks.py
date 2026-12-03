"""Reproduce the exhaustive kernel check and its proof of coverage."""
from pathlib import Path

root = Path(__file__).resolve().parent
blocks = 250
parts = ["""import Weights
namespace A339991Basin

def passBlock (q : Nat) : Bool :=
  (List.range 1024).all fun i => decide (period ≤ 1024*q+i) || localBound (1024*q+i)

private theorem extend {q : Nat} (previous : ∀ k < q, passBlock k = true)
    (last : passBlock q = true) : ∀ k < q+1, passBlock k = true := by
  intro k hk
  by_cases h : k = q
  · simpa only [h] using last
  · exact previous k (by omega)

private theorem checked0 : ∀ k < 0, passBlock k = true := by omega
"""]
for index in range(blocks):
    parts.append(f"""set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked{index+1} : ∀ k < {index+1}, passBlock k = true :=
  extend checked{index} (by decide +kernel)
""")
parts.append("""set_option maxRecDepth 20000 in
theorem weight_inequality (r : Nat) (hr : r < period) :
    4*weight r ≤ step (step (step weight)) r := by
  have hr' : r < 255255 := hr
  have hblock := checked250 (r/1024) (by omega)
  unfold passBlock at hblock
  have h := List.all_eq_true.mp hblock
    (r%1024) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : 1024*(r/1024) + r%1024 = r := by omega
  simp only [he, decide_eq_false (by omega : ¬period ≤ r), Bool.false_or] at h
  exact of_decide_eq_true h

#print axioms weight_inequality
end A339991Basin
""")
(root / "WeightCheck.lean").write_text("\n".join(parts), encoding="utf-8")
