import SequenceBridge
import FormalConjectures.Wikipedia.TwinPrimes

/-! Infinitude of twin primes and the complement of the plateau sequence. -/

namespace SequenceBridge
open Finset OMA.S_oeis_a175931
abbrev TwinInf := type_of% @TwinPrimes.twin_primes

/-- The diagonal is the only term that survives modulo two in the middle count. -/
theorem parity_middle {m : ℕ} (hm : 2 ≤ m) :
    A129363 (3*m) % 2 = if Even m ∧ Center (m/2) then 1 else 0 := by
  classical
  have split : pairs m = strict m ∪ ((pairs m).filter fun u => 2*u=m) := by
    ext u
    simp only [strict,mem_union,mem_filter]
    constructor
    · intro hu
      have ht : 2*u ≤ m := (mem_filter.mp hu).2.1
      by_cases h : 2*u < m
      · exact Or.inl ⟨hu,h⟩
      · exact Or.inr ⟨hu,by omega⟩
    · rintro (⟨h,_⟩|⟨h,_⟩) <;> exact h
  have dis : Disjoint (strict m) ((pairs m).filter fun u => 2*u=m) := by
    rw [Finset.disjoint_left]
    intro u hu hv
    have hlt := (mem_filter.mp (show u ∈ (pairs m).filter (fun u => 2*u < m) from hu)).2
    have heq := (mem_filter.mp hv).2
    omega
  have diag : ((pairs m).filter fun u => 2*u=m) =
        if Even m ∧ Center (m/2) then {m/2} else ∅ := by
    ext u
    simp only [pairs,mem_filter,mem_range]
    split
    · rename_i h
      obtain ⟨⟨k,hk⟩,hc⟩ := h
      simp only [mem_singleton]
      constructor
      · rintro ⟨_,h⟩; omega
      · rintro rfl
        exact ⟨⟨by omega,by omega,hc,by simpa only [show m-m/2=m/2 by omega] using hc⟩,by omega⟩
    · rename_i h
      simp only [notMem_empty,iff_false]
      rintro ⟨⟨_,_,hc,_⟩,eq⟩
      exact h ⟨⟨u,by omega⟩,by simpa only [show m/2=u by omega] using hc⟩
  have hcard := Finset.card_union_of_disjoint dis
  rw [← split, diag] at hcard
  have A := (counts m hm).2.1
  unfold P D at A
  split at hcard <;> rename_i cond <;> simp [cond] at hcard ⊢ <;> omega

/-- The three edges between 6u and 6u+3 cannot all be flat if u is a center. -/
theorem local_nonplateau {u : ℕ} (hc : Center u) :
    6*u+1 ∉ S ∨ 6*u+2 ∉ S := by
  have hu := hc.1
  have a := parity_middle (m:=2*u) (by omega)
  have b := parity_middle (m:=2*u+1) (by omega)
  have e : Even (2*u) := ⟨u,by omega⟩
  have o : ¬ Even (2*u+1) := by rintro ⟨w,hw⟩; omega
  simp only [e,Nat.mul_div_cancel_left _ (by decide : 0<2),hc,and_self,if_true] at a
  simp only [o,false_and,if_false] at b
  by_contra! h
  have ⟨_,h1,h2⟩ := h.1
  have ⟨_,_,h3⟩ := h.2
  have eq : A129363 (3*(2*u)) = A129363 (3*(2*u+1)) := by
    convert h1.trans (h2.trans h3) using 1 <;> congr 1 <;> omega
  rw [eq] at a
  omega

private theorem twin_center_of_large {p : ℕ} (hp : 3 < p)
    (h : p.Prime ∧ (p+2).Prime) : ∃ u, Center u ∧ p=6*u-1 := by
  have small {q : ℕ} (hq : q.Prime) {d : ℕ} (hd : d ≠ 1) (dvd : d ∣ q) : q=d :=
    ((Nat.dvd_prime hq).mp dvd |>.resolve_left hd).symm
  have n2 : ¬ 2 ∣ p := by intro hh; have := small h.1 (by decide) hh; omega
  have n3 : ¬ 3 ∣ p := by intro hh; have := small h.1 (by decide) hh; omega
  have n3' : ¬ 3 ∣ p+2 := by intro hh; have := small h.2 (by decide) hh; omega
  have hr : p%6=5 := by
    have hdiv := Nat.mod_add_div p 6
    have bound := Nat.mod_lt p (by decide : 0 < 6)
    interval_cases he : p%6 <;> omega
  have e : 6*(p/6+1)-1=p := by omega
  have f : 6*(p/6+1)+1=p+2 := by omega
  exact ⟨p/6+1,⟨by omega,e.symm ▸ h.1,f.symm ▸ h.2⟩,e.symm⟩

theorem centers_unbounded_iff_twins :
    (∀ x : ℕ, ∃ u, x < u ∧ Center u) ↔ TwinInf := by
  change _ ↔ ({p : ℕ | Prime p ∧ Prime (p+2)} : Set ℕ).Infinite
  rw [Set.infinite_iff_exists_gt]
  constructor
  · intro h x
    obtain ⟨u,hu,hc⟩ := h x
    refine ⟨6*u-1,⟨Nat.prime_iff.mp hc.2.1,?_⟩,by omega⟩
    rw [show 6*u-1+2=6*u+1 by omega]
    exact Nat.prime_iff.mp hc.2.2
  · intro h x
    obtain ⟨p,hp,lt⟩ := h (6*x+3)
    obtain ⟨u,hu,eq⟩ := twin_center_of_large (by omega : 3<p)
      ⟨Nat.prime_iff.mpr hp.1,Nat.prime_iff.mpr hp.2⟩
    exact ⟨u,by omega,hu⟩

private theorem val_zero_after {B : ℕ} (hc : ∀ u, B < u → ¬ Center u)
    {n : ℕ} (hn : 6*B+10 < n) : A129363 n = 0 := by
  let m := (n+1)/3
  have hm : 2*B+2 < m := by dsimp [m]; omega
  have pe : pairs m = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro u hu
    simp only [pairs,mem_filter,mem_range] at hu
    exact hc (m-u) (by omega) hu.2.2.2
  have c1 : ¬ Center (m-1) := hc _ (by omega)
  have c2 : ¬ Center m := hc _ (by omega)
  obtain ⟨a,b,c⟩ := counts m (by omega)
  simp [P,D,strict,pe,indicator,c1,c2] at a b c
  have cases : n=3*m-1 ∨ n=3*m ∨ n=3*m+1 := by dsimp [m]; omega
  rcases cases with eq | eq | eq <;> first | exact eq ▸ a | exact eq ▸ b | exact eq ▸ c

theorem twins_iff_infinitely_many_nonplateaus :
    TwinInf ↔ (Sᶜ : Set ℕ).Infinite := by
  rw [← centers_unbounded_iff_twins,Set.infinite_iff_exists_gt]
  constructor
  · intro h x
    obtain ⟨u,lt,hc⟩ := h x
    rcases local_nonplateau hc with h1|h2
    · exact ⟨_,h1,by omega⟩
    · exact ⟨_,h2,by omega⟩
  · intro h
    by_contra! bounded
    obtain ⟨B,hB⟩ := bounded
    obtain ⟨n,hn,lt⟩ := h (6*B+20)
    have z := @val_zero_after B hB
    exact hn ⟨by omega,(z (by omega)).trans (z (by omega)).symm,
      (z (by omega)).trans (z (by omega)).symm⟩

end SequenceBridge
#print axioms SequenceBridge.twins_iff_infinitely_many_nonplateaus
