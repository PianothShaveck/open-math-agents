module

public import Window

@[expose] public section

/-! Explicit 5-AP-free witnesses for the first three attempted cascade bounds. -/

namespace Erdos142Kernel

private theorem lower_of_mask (n m mask : ℕ) (size : (points n mask).card = m)
    (check : ∀ a : Fin (n + 1), ∀ d : Fin (n / 4 + 1), 0 < (d : ℕ) →
      ¬ ∀ i : Fin 5, mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true) :
    m ≤ Set.IsAPOfLengthFree.maxCard 5 n := by
  rw [← size]
  exact card_le_r_of_subset (Finset.filter_subset _ _) (free_of_mask n mask check)

theorem r5_64_ge_44 : 44 ≤ Set.IsAPOfLengthFree.maxCard 5 64 :=
  lower_of_mask 64 44 35702320095340493790 (by decide +kernel) (by decide +kernel)

theorem r5_65_ge_44 : 44 ≤ Set.IsAPOfLengthFree.maxCard 5 65 :=
  lower_of_mask 65 44 54743557479522090478 (by decide +kernel) (by decide +kernel)

theorem r5_70_ge_48 : 48 ≤ Set.IsAPOfLengthFree.maxCard 5 70 :=
  lower_of_mask 70 48 1751844012260800839150 (by decide +kernel) (by decide +kernel)

end Erdos142Kernel

#print axioms Erdos142Kernel.r5_64_ge_44
#print axioms Erdos142Kernel.r5_65_ge_44
#print axioms Erdos142Kernel.r5_70_ge_48
