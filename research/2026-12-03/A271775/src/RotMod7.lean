import RotData
namespace A271775.Geometry
set_option maxRecDepth 32000
set_option maxHeartbeats 0
private theorem row7_0 : ∀ b c : Fin 7, let v : Vec := (0,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem row7_1 : ∀ b c : Fin 7, let v : Vec := (1,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem row7_2 : ∀ b c : Fin 7, let v : Vec := (2,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem row7_3 : ∀ b c : Fin 7, let v : Vec := (3,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem row7_4 : ∀ b c : Fin 7, let v : Vec := (4,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem row7_5 : ∀ b c : Fin 7, let v : Vec := (5,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem row7_6 : ∀ b c : Fin 7, let v : Vec := (6,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
private theorem fin7 (a : Fin 7) : ∀ b c : Fin 7, let v : Vec := ((a.val:ℤ),(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by
  fin_cases a
  · exact row7_0
  · exact row7_1
  · exact row7_2
  · exact row7_3
  · exact row7_4
  · exact row7_5
  · exact row7_6
theorem local7 (v : Vec) (hs : splitAt 7 (norm v) = true) :
    localBits matrices 7 (red 7 v) ∈ classes7 := by
  let f (z : ℤ) : Fin 7 := ⟨(z%7).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val:ℤ)=z%7 := by dsimp [f]; omega
  have hh := fin7 (f v.1) (f v.2.1) (f v.2.2)
  simp only [val] at hh
  exact List.contains_iff_mem.mp (hh (show splitAt 7 (norm (red 7 v)) from (split_red 7 v).trans hs))
end A271775.Geometry
