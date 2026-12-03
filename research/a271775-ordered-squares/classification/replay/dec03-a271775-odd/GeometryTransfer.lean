import Masks
import Bridge

namespace A271775.Geometry

private theorem splitAt_of_split {p N : Nat} (h : A271775.SplitAt p N) :
    splitAt p (N:ℤ) := by
  obtain ⟨r,hr,he⟩ := h
  apply List.any_eq_true.mpr
  refine ⟨r.val, List.mem_range.mpr r.isLt, ?_⟩
  simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq]
  refine ⟨by omega,?_⟩
  rw [add_comm]
  exact_mod_cast he

private theorem natNorm (a b c : Nat) :
    norm ((a:ℤ),(b:ℤ),(c:ℤ)) = ((a^2+b^2+c^2:Nat):ℤ) := by
  simp [norm,dot,pow_two]

private theorem absParity (u : ℤ) : (u.natAbs:ℤ)%2 = u%2 := by
  rcases Int.natAbs_eq u with h|h <;> omega

private theorem absSq (u : ℤ) : (u.natAbs:ℤ)^2 = u^2 := by
  simp [pow_two]

private theorem absMargin (x y z : ℤ) :
    margin (x,y,z) = (x.natAbs:ℤ) - (A271775.dist y.natAbs z.natAbs:ℤ) := by
  simp only [margin,A271775.dist, Int.natCast_natAbs]
  rcases le_total y.natAbs z.natAbs with h|h
  · have hh : |y| ≤ |z| := by
      simpa only [← Int.natCast_natAbs] using (show (y.natAbs:ℤ) ≤ (z.natAbs:ℤ) by exact_mod_cast h)
    rw [abs_of_nonpos (by omega : |y|-|z| ≤ 0)]
    rw [Nat.sub_eq_zero_of_le h,zero_add,Int.natCast_sub h,Int.natCast_natAbs,Int.natCast_natAbs]
    ring
  · have hh : |z| ≤ |y| := by
      simpa only [← Int.natCast_natAbs] using (show (z.natAbs:ℤ) ≤ (y.natAbs:ℤ) by exact_mod_cast h)
    rw [abs_of_nonneg (by omega : 0 ≤ |y|-|z|)]
    rw [Nat.sub_eq_zero_of_le h,add_zero,Int.natCast_sub h,Int.natCast_natAbs,Int.natCast_natAbs]

private theorem convert (a b c k : Nat) (x y z : ℤ)
    (hn : norm (x,y,z) = (k:ℤ)^2 * norm ((a:ℤ),(b:ℤ),(c:ℤ)))
    (hx : x%2=(a:ℤ)%2) (hy : y%2=(b:ℤ)%2) (hz : z%2=(c:ℤ)%2)
    (hm : (k:ℤ)*height ((a:ℤ),(b:ℤ),(c:ℤ)) ≤ 5*margin (x,y,z)) :
    ∃ A B C : Nat, A^2+B^2+C^2 = k^2*(a^2+b^2+c^2) ∧
      A271775.PreservesParity a b c A B C ∧ k*max a b ≤ 5*(A-A271775.dist B C) := by
  refine ⟨x.natAbs,y.natAbs,z.natAbs,?_,?_,?_⟩
  · rw [natNorm] at hn
    change x*x+y*y+z*z = _ at hn
    exact_mod_cast (show (x.natAbs:ℤ)^2+(y.natAbs:ℤ)^2+(z.natAbs:ℤ)^2 =
        (k:ℤ)^2*((a:ℤ)^2+(b:ℤ)^2+(c:ℤ)^2) by
      rw [absSq,absSq,absSq]; push_cast at hn; nlinarith only [hn])
  · refine ⟨?_,?_,?_⟩
    · exact_mod_cast (absParity x).trans hx
    · exact_mod_cast (absParity y).trans hy
    · exact_mod_cast (absParity z).trans hz
  · rw [absMargin] at hm
    have hheight : height ((a:ℤ),(b:ℤ),(c:ℤ)) = (max a b : Nat) := by simp [height]
    rw [hheight] at hm
    have hzle : ((A271775.dist y.natAbs z.natAbs):ℤ) ≤ (x.natAbs:ℤ) := by
      have hnon : 0 ≤ (k:ℤ)*(max a b:Nat) := by positivity
      omega
    have hzle' : A271775.dist y.natAbs z.natAbs ≤ x.natAbs := by exact_mod_cast hzle
    rw [← Int.natCast_sub hzle'] at hm
    exact_mod_cast hm

def Select231 : Prop := ∀ (a b c : ℤ), 0 ≤ a → 0 ≤ c → c ≤ b →
    splitAt 3 (norm (a,b,c)) → splitAt 7 (norm (a,b,c)) → splitAt 11 (norm (a,b,c)) →
    ∃ m : Mat, regular 231 m ∧ legal 231 m (a,b,c) ∧
      231*height (a,b,c) ≤ 5*margin (act m (a,b,c))

def Select9 : Prop := ∀ (a b c : ℤ), 0 ≤ a → 0 ≤ c → c ≤ b →
    ∃ m : Mat, regular 9 m ∧ 9*height (a,b,c) ≤ 5*margin (act m (a,b,c))

theorem modular_of_selection (sel : Select231) : A271775.ModularGeometry := by
  intro a b c hcb tests
  let v : Vec := ((a:ℤ),(b:ℤ),(c:ℤ))
  obtain ⟨h3,h7,h11⟩ := tests
  have hs p (h : A271775.SplitAt p (a^2+b^2+c^2)) : splitAt p (norm v) := by
    rw [show norm v = _ from natNorm a b c]; exact splitAt_of_split h
  obtain ⟨m,hr,hl,hm⟩ := sel a b c (by positivity) (by positivity) (by exact_mod_cast hcb)
    (hs _ h3) (hs _ h7) (hs _ h11)
  let u := act m v
  let x := u.1/231
  let y := u.2.1/231
  let z := u.2.2/231
  obtain ⟨hl1,hl2,hl3⟩ := hl
  change u.1%231=0 at hl1
  change u.2.1%231=0 at hl2
  change u.2.2%231=0 at hl3
  have hx : u.1=231*x := by dsimp [x]; omega
  have hy : u.2.1=231*y := by dsimp [y]; omega
  have hz : u.2.2=231*z := by dsimp [z]; omega
  have hnorm := regular_norm hr v
  change u.1*u.1+u.2.1*u.2.1+u.2.2*u.2.2=231^2*norm v at hnorm
  rw [hx,hy,hz] at hnorm
  have ⟨h1,h2,h3'⟩ := regular_parity hr v
  change u.1%2=(a:ℤ)%2 at h1
  change u.2.1%2=(b:ℤ)%2 at h2
  change u.2.2%2=(c:ℤ)%2 at h3'
  change 231*height v ≤ 5*(|u.1|-abs (|u.2.1|-|u.2.2|)) at hm
  rw [hx,hy,hz,abs_mul,abs_mul,abs_mul,← mul_sub,abs_mul] at hm
  norm_num only [abs_of_nonneg,Int.reduceAbs] at hm
  have res := convert a b c 1 x y z
    (by change x*x+y*y+z*z=1^2*norm v; linarith only [hnorm])
    (by omega) (by omega) (by omega)
    (by change 1*height v ≤ 5*(|x|-abs (|y|-|z|)); linarith only [hm])
  simpa only [one_pow,one_mul] using res

theorem scaled_of_selection (sel : Select9) : A271775.ScaledGeometry := by
  intro a b c hcb
  let v : Vec := ((a:ℤ),(b:ℤ),(c:ℤ))
  obtain ⟨m,hr,hm⟩ := sel a b c (by positivity) (by positivity) (by exact_mod_cast hcb)
  have ⟨hx,hy,hz⟩ := regular_parity hr v
  exact convert a b c 9 _ _ _ (regular_norm hr v) hx hy hz hm

end A271775.Geometry
