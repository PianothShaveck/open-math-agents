import MultiplicityConeData
import MultiplicityGeometry

namespace A271775.Geometry.Multiplicity

set_option maxHeartbeats 0
set_option maxRecDepth 32000

private def residueSeven (M : ℤ) : Prop :=
  M%7 = 0 ∨ M%7 = 3 ∨ M%7 = 5 ∨ M%7 = 6

private instance (M : ℤ) : Decidable (residueSeven M) := by
  unfold residueSeven
  infer_instance

private def residueVectors (p : ℕ) : List Vec :=
  (List.finRange p).flatMap fun a =>
    (List.finRange p).flatMap fun b =>
      (List.finRange p).map fun c => ((a.val : ℤ),(b.val : ℤ),(c.val : ℤ))

private theorem all9_select :
    freePieces.all (fun piece =>
      decide (regular 9 piece.2.1 ∧ QuadraticCover 9 3 piece.2.1 piece.1 piece.2.2.1 piece.2.2.2))
      = true := by
  decide +kernel

private theorem all7_select :
    modularPieces.all (fun piece => piece.2.all fun o =>
      decide (Gram 7 o.1 ∧ QuadraticCover 7 5 o.1 piece.1 o.2.1 o.2.2))
      = true := by
  decide +kernel

private theorem all7_legal :
    modularPieces.all (fun piece => (residueVectors 7).all fun v =>
      !decide (residueSeven (norm v)) || piece.2.any (fun o => decide (legal 7 o.1 v)))
      = true := by
  decide +kernel

private theorem red_mem_seven (v : Vec) : red 7 v ∈ residueVectors 7 := by
  let f (z : ℤ) : Fin 7 := ⟨(z%7).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val : ℤ) = z%7 := by dsimp [f]; omega
  unfold residueVectors
  refine List.mem_flatMap.mpr ⟨f v.1,by simp,List.mem_flatMap.mpr ⟨f v.2.1,by simp,?_⟩⟩
  exact List.mem_map.mpr ⟨f v.2.2,by simp,by simp [red,val]⟩

private theorem select9_strong (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ m : Mat, regular 9 m ∧ 0 ≤ margin (act m (a,b,c)) ∧
      81 * norm (a,b,c) ≤ (3 * margin (act m (a,b,c)))^2 := by
  obtain ⟨piece,hpiece,hcone⟩ := cone_freePieces a b c ha hc hcb
  obtain ⟨hreg,hcover⟩ := of_decide_eq_true (List.all_eq_true.mp all9_select piece hpiece)
  exact ⟨piece.2.1,hreg,quadraticCover_sound (by decide : 0 < (3 : ℤ)) hcone hcover⟩

private theorem select7_strong (a b c : ℤ) (hc : 0 ≤ c) (hcb : c ≤ b) (hba : b ≤ a)
    (hs : residueSeven (norm (a,b,c))) :
    ∃ m : Mat, Gram 7 m ∧ legal 7 m (a,b,c) ∧ 0 ≤ margin (act m (a,b,c)) ∧
      49 * norm (a,b,c) ≤ (5 * margin (act m (a,b,c)))^2 := by
  let v : Vec := (a,b,c)
  obtain ⟨piece,hpiece,hcone⟩ := cone_modularPieces a b c hc hcb hba
  have hs' : residueSeven (norm (red 7 v)) := by unfold residueSeven at *; rw [norm_red]; exact hs
  have candidate := List.all_eq_true.mp (List.all_eq_true.mp all7_legal piece hpiece)
    (red 7 v) (red_mem_seven v)
  have found : piece.2.any (fun o => decide (legal 7 o.1 (red 7 v))) = true := by
    simpa [hs'] using candidate
  obtain ⟨o,ho,hlegal⟩ := List.any_eq_true.mp found
  obtain ⟨hgram,hcover⟩ := of_decide_eq_true
    (List.all_eq_true.mp (List.all_eq_true.mp all7_select piece hpiece) o ho)
  exact ⟨o.1,hgram,legal_red.mp (of_decide_eq_true hlegal),
    quadraticCover_sound (by decide : 0 < (5 : ℤ)) hcone hcover⟩

private theorem norm_nat (a b c : ℕ) :
    norm ((a:ℤ),(b:ℤ),(c:ℤ)) = ((a^2+b^2+c^2:ℕ):ℤ) := by
  simp [norm,dot,pow_two]

private theorem abs_parity (x : ℤ) : (x.natAbs : ℤ)%2 = x%2 := by
  rcases Int.natAbs_eq x with h|h <;> omega

private theorem abs_sq (x : ℤ) : (x.natAbs : ℤ)^2 = x^2 := by simp [pow_two]

private theorem norm_abs (v : Vec) :
    ((v.1.natAbs^2+v.2.1.natAbs^2+v.2.2.natAbs^2 : ℕ):ℤ) = norm v := by
  push_cast
  have h (x : ℤ) : |x|^2 = x^2 := by simpa only [Int.natCast_natAbs] using abs_sq x
  rw [h,h,h]
  simp [norm,dot,pow_two]

private theorem margin_abs (v : Vec) :
    margin v = (v.1.natAbs : ℤ) - (dist v.2.1.natAbs v.2.2.natAbs : ℤ) := by
  simp only [margin,dist,Int.natCast_natAbs]
  rcases le_total v.2.1.natAbs v.2.2.natAbs with h|h
  · have hh : |v.2.1| ≤ |v.2.2| := by simpa only [← Int.natCast_natAbs] using (show
        (v.2.1.natAbs : ℤ) ≤ (v.2.2.natAbs : ℤ) by exact_mod_cast h)
    rw [abs_of_nonpos (by omega : |v.2.1|-|v.2.2| ≤ 0)]
    rw [Nat.sub_eq_zero_of_le h,zero_add,Int.natCast_sub h,Int.natCast_natAbs,Int.natCast_natAbs]
    ring
  · have hh : |v.2.2| ≤ |v.2.1| := by simpa only [← Int.natCast_natAbs] using (show
        (v.2.2.natAbs : ℤ) ≤ (v.2.1.natAbs : ℤ) by exact_mod_cast h)
    rw [abs_of_nonneg (by omega : 0 ≤ |v.2.1|-|v.2.2|)]
    rw [Nat.sub_eq_zero_of_le h,add_zero,Int.natCast_sub h,Int.natCast_natAbs,Int.natCast_natAbs]

private theorem margin_nat {v : Vec} (h : 0 ≤ margin v) :
    margin v = ((v.1.natAbs - dist v.2.1.natAbs v.2.2.natAbs : ℕ):ℤ) := by
  rw [margin_abs] at h ⊢
  have hle : (dist v.2.1.natAbs v.2.2.natAbs : ℤ) ≤ (v.1.natAbs : ℤ) := by omega
  rw [Int.natCast_sub (by exact_mod_cast hle)]

private theorem norm_scale (q : ℤ) (v : Vec) : norm (scale q v) = q^2 * norm v := by
  simp [norm,dot,scale]; ring

private theorem margin_scale {q : ℤ} (hq : 0 ≤ q) (v : Vec) :
    margin (scale q v) = q * margin v := by
  dsimp [scale,margin]
  rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg hq, ← mul_sub, abs_mul, abs_of_nonneg hq, ← mul_sub]

theorem scaleNine : A271775.Multiplicity.ScaleNine := by
  intro a b c hcb
  let v : Vec := ((a:ℤ),(b:ℤ),(c:ℤ))
  obtain ⟨m,hreg,hpos,hmargin⟩ := select9_strong v.1 v.2.1 v.2.2
    (by dsimp [v]; positivity) (by dsimp [v]; positivity) (by dsimp [v]; exact_mod_cast hcb)
  let w := act m v
  have hn : norm w = 9^2*norm v := regular_norm hreg v
  have hv : norm v = ((a^2+b^2+c^2:ℕ):ℤ) := norm_nat a b c
  obtain ⟨h1,h2,h3⟩ := regular_parity hreg v
  change w.1%2 = (a:ℤ)%2 at h1
  change w.2.1%2 = (b:ℤ)%2 at h2
  change w.2.2%2 = (c:ℤ)%2 at h3
  refine ⟨w.1.natAbs,w.2.1.natAbs,w.2.2.natAbs,?_,⟨?_,?_,?_⟩,?_⟩
  · rw [hv] at hn
    exact_mod_cast (norm_abs w).trans hn
  · exact_mod_cast (abs_parity w.1).trans h1
  · exact_mod_cast (abs_parity w.2.1).trans h2
  · exact_mod_cast (abs_parity w.2.2).trans h3
  · change 81 * norm v ≤ (3 * margin w)^2 at hmargin
    rw [hv,margin_nat hpos] at hmargin
    rw [mul_pow] at hmargin
    exact_mod_cast hmargin

private theorem sort_three {M : ℕ} (h : ∃ a b c : ℕ, a^2+b^2+c^2 = M) :
    ∃ a b c : ℕ, a^2+b^2+c^2 = M ∧ c ≤ b ∧ b ≤ a := by
  obtain ⟨a,b,c,he⟩ := h
  rcases le_total a b with hab|hab <;> rcases le_total a c with hac|hac <;>
    rcases le_total b c with hbc|hbc
  all_goals first
    | exact ⟨a,b,c,he,by omega,by omega⟩
    | exact ⟨a,c,b,by linarith only [he],by omega,by omega⟩
    | exact ⟨b,a,c,by linarith only [he],by omega,by omega⟩
    | exact ⟨b,c,a,by linarith only [he],by omega,by omega⟩
    | exact ⟨c,a,b,by linarith only [he],by omega,by omega⟩
    | exact ⟨c,b,a,by linarith only [he],by omega,by omega⟩

theorem rotateSeven : A271775.Multiplicity.RotateSeven := by
  intro M hM h
  obtain ⟨a,b,c,he,hcb,hba⟩ := sort_three h
  let v : Vec := ((a:ℤ),(b:ℤ),(c:ℤ))
  have hv : norm v = (M : ℤ) := by rw [show norm v = _ from norm_nat a b c,he]
  have hs : residueSeven (norm v) := by
    rw [hv]
    unfold residueSeven
    unfold A271775.Multiplicity.sevenTest at hM
    exact_mod_cast hM
  obtain ⟨m,hgram,hlegal,hpos,hmargin⟩ := select7_strong v.1 v.2.1 v.2.2
    (by dsimp [v]; positivity) (by dsimp [v]; exact_mod_cast hcb)
    (by dsimp [v]; exact_mod_cast hba) hs
  let w := act m v
  let t : Vec := (w.1/7,w.2.1/7,w.2.2/7)
  obtain ⟨h1,h2,h3⟩ := hlegal
  change w.1%7 = 0 at h1
  change w.2.1%7 = 0 at h2
  change w.2.2%7 = 0 at h3
  have ht : w = scale 7 t := by ext <;> dsimp [scale,t] <;> omega
  have hn := gram_norm hgram v
  change norm w = 7^2*norm v at hn
  rw [ht, norm_scale] at hn
  have hnorm : norm t = (M:ℤ) := by rw [hv] at hn; omega
  change 0 ≤ margin w at hpos
  change 49*norm v ≤ (5*margin w)^2 at hmargin
  rw [ht, margin_scale (by decide : 0 ≤ (7 : ℤ))] at hpos hmargin
  have hpos' : 0 ≤ margin t := by omega
  have hscale : (5*(7*margin t))^2 = 49*(25*(margin t)^2) := by ring
  rw [hscale,hv] at hmargin
  have hfinal : (M : ℤ) ≤ 25*(margin t)^2 := le_of_mul_le_mul_left hmargin (by decide)
  rw [margin_nat hpos'] at hfinal
  exact ⟨t.1.natAbs,t.2.1.natAbs,t.2.2.natAbs,by exact_mod_cast (norm_abs t).trans hnorm,
    by exact_mod_cast hfinal⟩

#print axioms scaleNine
#print axioms rotateSeven

end A271775.Geometry.Multiplicity
