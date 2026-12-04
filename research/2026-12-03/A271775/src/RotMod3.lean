import RotData
namespace A271775.Geometry
set_option maxRecDepth 32000
set_option maxHeartbeats 0
private theorem row3_0 : ∀ b c : Fin 3, let v : Vec := (0,(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by decide +kernel
private theorem row3_1 : ∀ b c : Fin 3, let v : Vec := (1,(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by decide +kernel
private theorem row3_2 : ∀ b c : Fin 3, let v : Vec := (2,(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by decide +kernel
private theorem fin3 (a : Fin 3) : ∀ b c : Fin 3, let v : Vec := ((a.val:ℤ),(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by
  fin_cases a
  · exact row3_0
  · exact row3_1
  · exact row3_2
theorem local3 (v : Vec) (hs : splitAt 3 (norm v) = true) :
    localBits matrices 3 (red 3 v) ∈ classes3 := by
  let f (z : ℤ) : Fin 3 := ⟨(z%3).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val:ℤ)=z%3 := by dsimp [f]; omega
  have hh := fin3 (f v.1) (f v.2.1) (f v.2.2)
  simp only [val] at hh
  exact List.contains_iff_mem.mp (hh (show splitAt 3 (norm (red 3 v)) from (split_red 3 v).trans hs))
end A271775.Geometry
