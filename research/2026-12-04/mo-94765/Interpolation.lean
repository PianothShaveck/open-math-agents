import ShiftWindow
namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_block ds_split ds_succ_le)

private theorem flat_bound (u v : ℕ) (uv : u≤v) :
    digitSum v + u ≤ digitSum u + v := by
  induction v, uv using Nat.le_induction with
  | base => omega
  | succ k hk ih => have := ds_succ_le k;omega

private theorem fall (z u v : ℕ) (uv : u≤v) (up : v≤u+2)
    (lo : 2≤z%10) (hi : z%10≤8) :
    (z+v)/10 = (z+u)/10 + if profile z v < profile z u then 1 else 0 := by
  have a:=ds_split (z+u)
  have b:=ds_split (z+v)
  by_cases same : (z+u)/10=(z+v)/10
  · rw [same] at a
    have := flat_bound u v uv
    have no : ¬profile z v < profile z u := by unfold profile;omega
    simp [no,same]
  · have eq : u/10=v/10 := by omega
    have next : (z+u)/10+1=(z+v)/10 := by omega
    have h:=ds_succ_le ((z+u)/10)
    rw [next] at h
    have c:=ds_split u
    rw [eq] at c
    have e:=ds_split v
    have yes : profile z v<profile z u := by unfold profile;omega
    simp [yes,next]

private theorem cell (x u v : ℕ) (base : u/10=v/10)
    (shift : (x%10+u)/10=(x%10+v)/10) : profile x u=profile x v := by
  have a:=ds_split u
  have b:=ds_split v
  have c:=ds_split (x+u)
  have d:=ds_split (x+v)
  rw [base] at a
  rw [show (x+u)/10=(x+v)/10 by omega] at c
  unfold profile;omega

/-- Sampling two increasing grids with steps at most two recovers every
translated profile between the samples, for matching middle units digits. -/
theorem interpolate (a b T : ℕ) (A B : ℕ → ℕ)
    (start : A 0=0 ∧ B 0=0) (lo : 2≤a%10) (hi : a%10≤8) (eq : a%10=b%10)
    (sa : ∀ t, t<T → A t≤A (t+1) ∧ A (t+1)≤A t+2)
    (sb : ∀ t, t<T → B t≤B (t+1) ∧ B (t+1)≤B t+2)
    (obs : ∀ t, t≤T → profile a (A t)=profile b (B t)) :
    ∀ u, u≤B T → profile a u=profile b u := by
  have sample (t : ℕ) (ht : t≤T) :
      A t/10=B t/10 ∧ (a%10+A t)/10=(b%10+B t)/10 := by
    induction t with
    | zero => simp [start.1,start.2,eq]
    | succ t ih =>
      have ⟨av,aw⟩:=sa t (by omega)
      have ⟨bv,bw⟩:=sb t (by omega)
      have ⟨ra,rb⟩:=ih (by omega)
      have o:=obs t (by omega)
      have o':=obs (t+1) ht
      have j:=jump a _ _ 2 av aw lo (by omega)
      have j':=jump b _ _ 2 bv bw (by omega) (by omega)
      have f:=fall a _ _ av aw lo hi
      have f':=fall b _ _ bv bw (by omega) (by omega)
      rw [o,o'] at j f
      constructor <;> omega
  have ends (t : ℕ) (ht : t≤T) : profile a (B t)=profile b (B t) := by
    have ⟨h,h'⟩:=sample t ht
    rw [←cell a (A t) (B t) h (by simpa only [eq] using h'),obs t ht]
  have sweep (t : ℕ) (ht : t≤T) : ∀ u, u≤B t → profile a u=profile b u := by
    induction t with
    | zero =>
      intro u hu
      rw [start.2] at hu
      simpa [show u=0 by omega,start.2] using ends 0 (by omega)
    | succ t ih =>
      intro u hu
      by_cases old : u≤B t
      · exact ih (by omega) _ old
      have ⟨_,step⟩:=sb t (by omega)
      have choice : (u/10=B t/10 ∧ (a%10+u)/10=(a%10+B t)/10) ∨
          (u/10=B (t+1)/10 ∧ (a%10+u)/10=(a%10+B (t+1))/10) := by omega
      rcases choice with ⟨j,l⟩|⟨j,l⟩
      · rw [cell a _ _ j l, cell b _ _ j (by rwa [←eq]),ends t (by omega)]
      · rw [cell a _ _ j l, cell b _ _ j (by rwa [←eq]),ends (t+1) ht]
  exact sweep T (le_refl _)

#print axioms interpolate
end DecimalForward
