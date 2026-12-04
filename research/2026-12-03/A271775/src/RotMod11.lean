import RotData
namespace A271775.Geometry
set_option maxRecDepth 32000
set_option maxHeartbeats 0
private theorem row11_0 : ∀ b c : Fin 11, let v : Vec := (0,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_1 : ∀ b c : Fin 11, let v : Vec := (1,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_2 : ∀ b c : Fin 11, let v : Vec := (2,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_3 : ∀ b c : Fin 11, let v : Vec := (3,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_4 : ∀ b c : Fin 11, let v : Vec := (4,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_5 : ∀ b c : Fin 11, let v : Vec := (5,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_6 : ∀ b c : Fin 11, let v : Vec := (6,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_7 : ∀ b c : Fin 11, let v : Vec := (7,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_8 : ∀ b c : Fin 11, let v : Vec := (8,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_9 : ∀ b c : Fin 11, let v : Vec := (9,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem row11_10 : ∀ b c : Fin 11, let v : Vec := (10,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
private theorem fin11 (a : Fin 11) : ∀ b c : Fin 11, let v : Vec := ((a.val:ℤ),(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by
  fin_cases a
  · exact row11_0
  · exact row11_1
  · exact row11_2
  · exact row11_3
  · exact row11_4
  · exact row11_5
  · exact row11_6
  · exact row11_7
  · exact row11_8
  · exact row11_9
  · exact row11_10
theorem local11 (v : Vec) (hs : splitAt 11 (norm v) = true) :
    localBits matrices 11 (red 11 v) ∈ classes11 := by
  let f (z : ℤ) : Fin 11 := ⟨(z%11).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val:ℤ)=z%11 := by dsimp [f]; omega
  have hh := fin11 (f v.1) (f v.2.1) (f v.2.2)
  simp only [val] at hh
  exact List.contains_iff_mem.mp (hh (show splitAt 11 (norm (red 11 v)) from (split_red 11 v).trans hs))
end A271775.Geometry
