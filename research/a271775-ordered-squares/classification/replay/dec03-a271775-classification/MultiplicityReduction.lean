import MultiplicityResidues
import Uniqueness

namespace A271775.Multiplicity

open OrderedFourSquares

private theorem self_le_square (x : ℕ) : x ≤ x^2 := by
  cases x with
  | zero => decide
  | succ x => nlinarith [Nat.zero_le (x*x)]

private instance finiteRep (n : ℕ) : Finite (Rep n) := by
  let bound (x : ℕ) (h : x^2 ≤ n) : Fin (n+1) :=
    ⟨x, by have := self_le_square x; omega⟩
  let encode (a : Rep n) : Fin (n+1) × Fin (n+1) × Fin (n+1) × Fin (n+1) × Fin (n+1) :=
    ⟨bound a.x (by have := a.norm_eq; omega),
     bound a.y (by have := a.norm_eq; omega),
     bound a.z (by have := a.norm_eq; omega),
     bound a.w (by have := a.norm_eq; omega),
     bound a.d (by have := a.gap_eq; have := a.norm_eq; have := self_le_square a.x; omega)⟩
  apply Finite.of_injective encode
  intro a b h
  apply Rep.ext
  · exact congrArg (fun q => q.1.val) h
  · exact congrArg (fun q => q.2.1.val) h
  · exact congrArg (fun q => q.2.2.1.val) h
  · exact congrArg (fun q => q.2.2.2.1.val) h
  · exact congrArg (fun q => q.2.2.2.2.val) h

theorem card_ge_two {n : ℕ} {a b : Rep n} (hne : a ≠ b) :
    2 ≤ Nat.card (Rep n) := by
  let f (i : Fin 2) := if i.val = 0 then a else b
  have hf : Function.Injective f := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [f] at h ⊢
    · exact (hne h).elim
    · exact (hne h.symm).elim
  simpa using Nat.card_le_card_of_injective f hf

private theorem rep_of_gap {n d : ℕ} (h : GoodWithGap n (d^2)) :
    ∃ a : Rep n, a.d = d := by
  obtain ⟨x,y,z,w,hn,hy,hzy,hzw,hgap⟩ := h
  exact ⟨⟨x,y,z,w,d,hn.symm,by omega,hzy,hzw⟩,rfl⟩

theorem two_square_gaps {n d e : ℕ} (h : d < e)
    (hd : GoodWithGap n (d^2)) (he : GoodWithGap n (e^2)) :
    2 ≤ Nat.card (Rep n) := by
  obtain ⟨a,ha⟩ := rep_of_gap hd
  obtain ⟨b,hb⟩ := rep_of_gap he
  apply card_ge_two (a := a) (b := b)
  intro eq
  exact (ne_of_lt h) (ha.symm.trans (eq ▸ hb))

private theorem double_tuple {n d : ℕ} (h : GoodWithGap n (2*d^2)) :
    GoodWithGap (4*n) ((2*d)^2) := by
  obtain ⟨x,y,z,w,hn,hy,hzy,hzw,hgap⟩ := h
  refine ⟨2*x,2*y,2*z,2*w,?_,by omega,by omega,by omega,?_⟩
  · rw [hn]; ring
  · have hh : (2*d)^2 = 4*d^2 := by ring
    omega

private theorem from_plain_gaps {n : ℕ} {gs : ℕ × ℕ}
    (h : PairValid (fun d => GoodWithGap n (1*d^2)) gs) :
    2 ≤ Nat.card (Rep n) := by
  exact two_square_gaps h.1 (by simpa using h.2.1) (by simpa using h.2.2)

private theorem from_double_gaps {n : ℕ} {gs : ℕ × ℕ}
    (h : PairValid (fun d => GoodWithGap n (2*d^2)) gs) :
    2 ≤ Nat.card (Rep (4*n)) := by
  exact two_square_gaps (by have := h.1; omega) (double_tuple h.2.1) (double_tuple h.2.2)

def oddSeeds : List ℕ := [3,11,47]
def eightCores : List ℕ := [1,3,7,15,31,47,79]
def evenSeeds : List ℕ := [8,24,46,56,120,248,376,632]

def Outcome (n : ℕ) (seed : Prop) : Prop :=
  (seed → Nat.card (Rep n) = 1) ∧ (¬seed → 2 ≤ Nat.card (Rep n))

/-- The finite complement left by the two-gap progression certificates.
    The C++ replay proves these statements by witnesses and exact counts. -/
structure FiniteComplement : Prop where
  odd : ∀ u : ℕ, Odd u → ¬oddCovered 1 u → Outcome u (u ∈ oddSeeds)
  twice : ∀ u : ℕ, Odd u → ¬evenOddCovered u → Outcome (2*u) (u = 23)
  four : ∀ u : ℕ, Odd u → ¬oddCovered 2 u → 2 ≤ Nat.card (Rep (4*u))
  eight : ∀ u : ℕ, Odd u → ¬evenDoubleCovered u → Outcome (8*u) (u ∈ eightCores)

private theorem oddSeeds_below {u : ℕ} (h : u ∈ oddSeeds) : ¬oddCovered 1 u := by
  simp [oddSeeds] at h
  rcases h with rfl|rfl|rfl <;> unfold oddCovered <;> decide +kernel

private theorem twiceSeed_below : ¬evenOddCovered 23 := by unfold evenOddCovered; decide +kernel

private theorem eightCores_below {u : ℕ} (h : u ∈ eightCores) : ¬evenDoubleCovered u := by
  simp [eightCores] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> unfold evenDoubleCovered <;> decide +kernel

theorem odd_outcome (modular : ModularGeometry) (scaled : ScaleNine)
    (finite : FiniteComplement) {u : ℕ} (hu : Odd u) : Outcome u (u ∈ oddSeeds) := by
  by_cases h : oddCovered 1 u
  · exact ⟨fun hm => (oddSeeds_below hm h).elim, fun _ =>
      from_plain_gaps (odd_two_gaps modular scaled (Or.inl rfl) hu h)⟩
  · exact finite.odd u hu h

theorem twice_outcome (seven : RotateSeven) (finite : FiniteComplement) {u : ℕ}
    (hu : Odd u) : Outcome (2*u) (u = 23) := by
  by_cases h : evenOddCovered u
  · refine ⟨fun hm => (twiceSeed_below (hm ▸ h)).elim, fun _ => ?_⟩
    have hp := even_odd_two_gaps seven hu h
    exact two_square_gaps hp.1 hp.2.1 hp.2.2
  · exact finite.twice u hu h

theorem four_outcome (modular : ModularGeometry) (scaled : ScaleNine)
    (finite : FiniteComplement) {u : ℕ} (hu : Odd u) : 2 ≤ Nat.card (Rep (4*u)) := by
  by_cases h : oddCovered 2 u
  · exact from_double_gaps (odd_two_gaps modular scaled (Or.inr rfl) hu h)
  · exact finite.four u hu h

theorem eight_outcome (seven : RotateSeven) (finite : FiniteComplement) {u : ℕ}
    (hu : Odd u) : Outcome (8*u) (u ∈ eightCores) := by
  by_cases h : evenDoubleCovered u
  · refine ⟨fun hm => (eightCores_below hm h).elim, fun _ => ?_⟩
    have hb := from_double_gaps (even_double_two_gaps seven hu h)
    simpa [← Nat.mul_assoc] using hb
  · exact finite.eight u hu h

private theorem sixteen_odd_cases {u : ℕ} (h : u ∈ oddSeeds) : 2 ≤ Nat.card (Rep (16*u)) := by
  simp [oddSeeds] at h
  rcases h with rfl|rfl|rfl
  · exact two_square_gaps (by decide : 0 < 2)
      ⟨2,2,2,6,by decide,by decide,by decide,by decide,by decide⟩
      ⟨6,2,2,2,by decide,by decide,by decide,by decide,by decide⟩
  · exact two_square_gaps (by decide : 0 < 2)
      ⟨4,4,0,12,by decide,by decide,by decide,by decide,by decide⟩
      ⟨10,6,2,6,by decide,by decide,by decide,by decide,by decide⟩
  · exact two_square_gaps (by decide : 0 < 2)
      ⟨6,6,2,26,by decide,by decide,by decide,by decide,by decide⟩
      ⟨18,14,6,14,by decide,by decide,by decide,by decide,by decide⟩

theorem sixteen_outcome (modular : ModularGeometry) (scaled : ScaleNine)
    (finite : FiniteComplement) {u : ℕ} (hu : Odd u) : 2 ≤ Nat.card (Rep (16*u)) := by
  by_cases h : u ∈ oddSeeds
  · exact sixteen_odd_cases h
  · exact ((odd_outcome modular scaled finite hu).2 h).trans
      (Nat.card_le_card_of_injective scale scale_injective)

theorem count_zero : Nat.card (Rep 0) = 1 := by
  apply Nat.card_eq_one_iff_unique.mpr
  refine ⟨⟨?_⟩,⟨⟨0,0,0,0,0,by decide,by decide,by decide,by decide⟩⟩⟩
  intro a b
  have ha := a.norm_eq
  have hb := b.norm_eq
  have hga := a.gap_eq
  have hgb := b.gap_eq
  apply Rep.ext
  · have := self_le_square a.x; have := self_le_square b.x; omega
  · have := self_le_square a.y; have := self_le_square b.y; omega
  · have := self_le_square a.z; have := self_le_square b.z; omega
  · have := self_le_square a.w; have := self_le_square b.w; omega
  · have := self_le_square a.x; have := self_le_square b.x
    have := self_le_square a.d; have := self_le_square b.d; omega

private theorem even_core {n : ℕ} (he : Even n) (hnt : ¬32 ∣ n) :
    ∃ u : ℕ, Odd u ∧ (n = 2*u ∨ n = 4*u ∨ n = 8*u ∨ n = 16*u) := by
  have hnd : n%32 ≠ 0 := by intro hz; exact hnt (Nat.dvd_of_mod_eq_zero hz)
  obtain ⟨m, hm⟩ := he
  have hcases : n%4 = 2 ∨ n%8 = 4 ∨ n%16 = 8 ∨ n%32 = 16 := by omega
  rcases hcases with h2|h4|h8|h16
  · exact ⟨n/2, ⟨n/4,by omega⟩,Or.inl (by omega)⟩
  · exact ⟨n/4, ⟨n/8,by omega⟩,Or.inr (Or.inl (by omega))⟩
  · exact ⟨n/8, ⟨n/16,by omega⟩,Or.inr (Or.inr (Or.inl (by omega)))⟩
  · exact ⟨n/16, ⟨n/32,by omega⟩,Or.inr (Or.inr (Or.inr (by omega)))⟩

private theorem even_reduce (n : ℕ) (hpos : 0 < n) (he : Even n) :
    ∃ k s : ℕ, n=16^k*s ∧ Even s ∧ ¬32 ∣ s := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : 32 ∣ n
    · obtain ⟨t,ht⟩ := h
      obtain ⟨k,s,hs,hE,hD⟩ := ih (2*t) (by omega) (by omega) ⟨t,by omega⟩
      refine ⟨k+1,s,?_,hE,hD⟩
      rw [pow_succ', mul_assoc, ← hs]
      omega
    · exact ⟨0,n,by simp,he,h⟩

theorem count_power_16 {s : ℕ} (he : Even s) (k : ℕ) :
    Nat.card (Rep (16^k*s)) = Nat.card (Rep s) := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', mul_assoc, count_period (he.mul_left _), ih]

private theorem even_outcome (modular : ModularGeometry) (scaled : ScaleNine)
    (seven : RotateSeven) (finite : FiniteComplement) {n : ℕ} (he : Even n) (hnt : ¬32 ∣ n) :
    Outcome n (n ∈ evenSeeds) := by
  obtain ⟨u,hu,rfl|rfl|rfl|rfl⟩ := even_core he hnt
  · have heq : 2*u ∈ evenSeeds ↔ u = 23 := by
      simp [evenSeeds]
      obtain ⟨t,ht⟩ := hu
      omega
    rw [heq]
    exact twice_outcome seven finite hu
  · have hn : 4*u ∉ evenSeeds := by
      simp [evenSeeds]
      obtain ⟨t,ht⟩ := hu
      omega
    exact ⟨fun h => (hn h).elim,fun _ => four_outcome modular scaled finite hu⟩
  · have heq : 8*u ∈ evenSeeds ↔ u ∈ eightCores := by simp [evenSeeds,eightCores]; omega
    rw [heq]
    exact eight_outcome seven finite hu
  · have hn : 16*u ∉ evenSeeds := by simp [evenSeeds]; omega
    exact ⟨fun h => (hn h).elim,fun _ => sixteen_outcome modular scaled finite hu⟩

theorem seed_even {n : ℕ} (h : n ∈ evenSeeds) : Even n ∧ ¬32 ∣ n := by
  simp [evenSeeds] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem classify (modular : ModularGeometry) (scaled : ScaleNine)
    (seven : RotateSeven) (finite : FiniteComplement) (n : ℕ) :
    Nat.card (Rep n) = 1 ↔ n = 0 ∨ n ∈ oddSeeds ∨
      ∃ k s : ℕ, s ∈ evenSeeds ∧ n = 16^k*s := by
  constructor
  · intro hn
    by_cases hz : n = 0
    · exact Or.inl hz
    rcases Nat.even_or_odd n with he|ho
    · obtain ⟨k,s,hs,hE,hD⟩ := even_reduce n (by omega) he
      refine Or.inr (Or.inr ⟨k,s,?_,hs⟩)
      rw [hs, count_power_16 hE] at hn
      by_contra h
      have ht := (even_outcome modular scaled seven finite hE hD).2 h
      omega
    · refine Or.inr (Or.inl ?_)
      by_contra h
      have ht := (odd_outcome modular scaled finite ho).2 h
      omega
  · rintro (rfl|ho|⟨k,s,hseed,rfl⟩)
    · exact count_zero
    · have hp : Odd n := by simp [oddSeeds] at ho; rcases ho with rfl|rfl|rfl <;> decide
      exact (odd_outcome modular scaled finite hp).1 ho
    · obtain ⟨he,hD⟩ := seed_even hseed
      rw [count_power_16 he]
      exact (even_outcome modular scaled seven finite he hD).1 hseed

#print axioms classify

end A271775.Multiplicity
