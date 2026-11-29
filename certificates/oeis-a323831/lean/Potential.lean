import WindowStep

namespace A323831Bridge

open OMA.S_oeis_a323831
open OMA.R_oeis_a323831_R1

def ValidWindow (front : Bool) (w : List ℕ) : Prop :=
  w.length = 8 ∧ (∀ a ∈ w, a < 10) ∧ localPass w = w ∧
    (front = true → w.head? ≠ some 0)

def window (front : Bool) (n : ℕ) : List ℕ := (outside front n).take 8

theorem valid_window (front : Bool) {n : ℕ} (hn : 16 ≤ decimalLength n)
    (hs : fixedDigits n) : ValidWindow front (window front n) := by
  have bound : ∀ a ∈ outside front n, a < 10 := by
    cases front <;> simp only [outside, Bool.false_eq_true, if_false, if_true, List.mem_reverse]
    all_goals exact fun _ h => Nat.digits_lt_base (by decide) h
  have len : (outside front n).length = decimalLength n := by
    cases front <;> simp [outside, decimalLength]
  have fixed : localPass (outside front n) = outside front n := by
    cases front
    · exact hs
    · exact (scan_reverse none none _).trans (congrArg List.reverse hs)
  refine ⟨by simp [window, len, min_eq_left (show 8 ≤ decimalLength n by omega)], ?_,
    fixed_prefix (List.take_prefix _ _) fixed, ?_⟩
  · exact fun a h => bound a ((List.take_prefix _ _).sublist.subset h)
  · intro hf
    subst front
    have nz : n ≠ 0 := by
      intro h
      subst n
      simp [decimalLength] at hn
    have nl : Nat.digits 10 n ≠ [] := Nat.digits_ne_nil_iff_ne_zero.mpr nz
    rw [window, List.head?_take]
    simp only [show (8 : ℕ) ≠ 0 by decide, if_false, outside, if_true, List.head?_reverse]
    rw [List.getLast?_eq_some_getLast nl]
    exact fun he => Nat.getLast_digit_ne_zero 10 nz (Option.some.inj he)

/-- At each valid full window, choose a tested, nonempty prefix. For each
allowed carry and each possible surviving prefix of a local terminal, check
the score against every valid completion. The actual retained length is
measured before truncating the prefix for the lookup. -/
def PrefixCertificate (front : Bool) (factor target : ℤ) (P : List ℕ → ℤ) : Prop :=
  ∀ x, ValidWindow front x → ∃ d : Fin 8,
    ∀ c : Fin 2, (front = false → c.val = 0) →
    ∀ u s, StripTerminal (doubledWindow front c.val (x.take (d.val + 1))) u →
      s <+: u → ∀ y, ValidWindow front y → (normalizePiece front s).take 8 <+: y →
      P x ≤ factor * (((d.val + 1 : ℕ) : ℤ) - (normalizePiece front s).length) -
        target + P y

/-- The finite checks on a leaf use a lower bound on all output completions.
The input label is constant on the cylinder certified by this leaf. -/
def CheckedLeaf (front : Bool) (factor target input : ℤ)
    (lower : List ℕ → ℤ) (w : List ℕ) : Prop :=
  ∀ c : Fin 2, (front = false → c.val = 0) →
  ∀ u s, StripTerminal (doubledWindow front c.val w) u → s <+: u →
    input ≤ factor * ((w.length : ℤ) - (normalizePiece front s).length) -
      target + lower ((normalizePiece front s).take 8)

/-- An accepted leaf may cover all valid full windows extending it. -/
def CheckedCover (front : Bool) (factor target : ℤ) (P lower : List ℕ → ℤ) : Prop :=
  ∀ x, ValidWindow front x → ∃ d : Fin 8,
    CheckedLeaf front factor target (P x) lower (x.take (d.val + 1))

def CompletionLowerBound (front : Bool) (P lower : List ℕ → ℤ) : Prop :=
  ∀ y, ValidWindow front y → ∀ p, p <+: y → lower p ≤ P y

theorem prefix_certificate_of_cover {front : Bool} {factor target : ℤ} {P lower : List ℕ → ℤ}
    (cover : CheckedCover front factor target P lower)
    (lowerBound : CompletionLowerBound front P lower) :
    PrefixCertificate front factor target P := by
  intro x hx
  obtain ⟨d, leaf⟩ := cover x hx
  refine ⟨d, fun c carry u s term survivor y hy pref => ?_⟩
  have checked := leaf c carry u s term survivor
  have len : (x.take (d.val+1)).length = d.val+1 := by
    rw [List.length_take, hx.1, min_eq_left]
    have := d.isLt
    omega
  rw [len] at checked
  have h := lowerBound y hy _ pref
  omega

def twoEndPotential (ph pc : List ℕ → ℤ) (n : ℕ) : ℤ :=
  150 * (decimalLength n : ℤ) - 6 * ph (window true n) - 25 * pc (window false n)

theorem twoEndPotential_descent {ph pc : List ℕ → ℤ}
    (headCert : PrefixCertificate true 25 (-4) ph)
    (tailCert : PrefixCertificate false 6 1 pc) {n : ℕ}
    (stable : fixedDigits n) (large : 16 ≤ decimalLength n)
    (large' : 16 ≤ decimalLength (T n)) :
    twoEndPotential ph pc (T n) < twoEndPotential ph pc n := by
  have stable' := T_fixedDigits n
  obtain ⟨a, certH⟩ := headCert _ (valid_window true large stable)
  obtain ⟨b, certC⟩ := tailCert _ (valid_window false large stable)
  have ha : a.val + 1 ≤ 8 := by have := a.isLt; omega
  have hb : b.val + 1 ≤ 8 := by have := b.isLt; omega
  obtain ⟨c, hc, u, v, s, r, hu, hv, hs, hr, outH, outC, len⟩ :=
    actual_window_step n (a.val+1) (b.val+1) ha hb large large'
  have inputH : (window true n).take (a.val+1) = (outside true n).take (a.val+1) := by
    simp [window, List.take_take]
  have inputC : (window false n).take (b.val+1) = (outside false n).take (b.val+1) := by
    simp [window, List.take_take]
  rw [← inputH] at hu
  rw [← inputC] at hv
  have h := certH ⟨c, by omega⟩ (by simp) u s hu hs _
    (valid_window true large' stable') outH
  have k := certC 0 (by simp) v r hv hr _ (valid_window false large' stable') outC
  change ph (window true n) ≤ 25 * (((a.val+1 : ℕ) : ℤ) - (trimLeading s).length) -
    (-4) + ph (window true (T n)) at h
  change pc (window false n) ≤ 6 * (((b.val+1 : ℕ) : ℤ) - r.length) -
    1 + pc (window false (T n)) at k
  unfold twoEndPotential
  omega

/-- Finite window checks imply entry into the interval below 10^15 and
boundedness for the ordinary orbit and for the sampled orbit of R1. -/
theorem prefix_certificates_sound {ph pc : List ℕ → ℤ} {M : ℤ}
    (nonneg : 0 ≤ M)
    (headRange : ∀ x, ValidWindow true x → -M ≤ ph x ∧ ph x ≤ M)
    (tailRange : ∀ x, ValidWindow false x → -M ≤ pc x ∧ pc x ≤ M)
    (headCert : PrefixCertificate true 25 (-4) ph)
    (tailCert : PrefixCertificate false 6 1 pc) :
    (∀ n, ∃ k, T^[k] n < 10^15) ∧ (∀ n, ∃ B, ∀ i, T^[i] n ≤ B) ∧ H2 := by
  let V := twoEndPotential ph pc
  have range (n : ℕ) (stable : fixedDigits n) (large : 16 ≤ decimalLength n) :
      150 * (decimalLength n : ℤ) - 31 * M ≤ V n ∧
        V n ≤ 150 * (decimalLength n : ℤ) + 31 * M := by
    obtain ⟨h₁,h₂⟩ := headRange _ (valid_window true large stable)
    obtain ⟨c₁,c₂⟩ := tailRange _ (valid_window false large stable)
    change _ ≤ twoEndPotential ph pc n ∧ twoEndPotential ph pc n ≤ _
    unfold twoEndPotential
    omega
  have excursion (n : ℕ) :
      (∃ i, decimalLength (T^[i] (T n)) < 16) ∧
      ∃ L : ℕ, ∀ i, decimalLength (T^[i] (T n)) ≤ L := by
    let x (i : ℕ) := T^[i] (T n)
    have next (i : ℕ) : x (i+1) = T (x i) := Function.iterate_succ_apply' _ _ _
    have stable (i : ℕ) : fixedDigits (x i) := by
      cases i with
      | zero => exact T_fixedDigits _
      | succ i => rw [next]; exact T_fixedDigits _
    have desc (i : ℕ) (hi : 16 ≤ decimalLength (x i))
        (hj : 16 ≤ decimalLength (x (i+1))) : V (x (i+1)) < V (x i) := by
      rw [next] at hj ⊢
      exact twoEndPotential_descent headCert tailCert (stable i) hi hj
    constructor
    · by_contra! allLarge
      have drops (i : ℕ) : V (x i) + (i : ℤ) ≤ V (x 0) := by
        induction i with
        | zero => simp
        | succ i ih =>
          have := desc i (allLarge i) (allLarge (i+1))
          omega
      let i := (V (x 0) + 31*M + 1).toNat
      have d := drops i
      have low := (range _ (stable i) (allLarge i)).1
      omega
    · let B := max (V (x 0)) (2400 + 31*M)
      have vb (i : ℕ) : 16 ≤ decimalLength (x i) → V (x i) ≤ B := by
        induction i with
        | zero => intro _; exact le_max_left _ _
        | succ i ih =>
          intro large
          by_cases prev : 16 ≤ decimalLength (x i)
          · exact (desc i prev large).le.trans (ih prev)
          · have grow := T_length_grows (x i)
            rw [← next] at grow
            have top := (range _ (stable (i+1)) large).2
            apply le_trans _ (le_max_right (V (x 0)) _)
            omega
      refine ⟨(B + 31*M + 16).toNat, fun i => ?_⟩
      change decimalLength (x i) ≤ _
      have floor : 2400 + 31*M ≤ B := le_max_right _ _
      by_cases large : 16 ≤ decimalLength (x i)
      · have low := (range _ (stable i) large).1
        have high := vb i large
        omega
      · omega
  have bounded (n : ℕ) : ∃ B, ∀ i, T^[i] n ≤ B := by
    obtain ⟨L, lim⟩ := (excursion n).2
    let bound := max L (decimalLength n)
    refine ⟨10^bound, fun i => Nat.le_of_lt ?_⟩
    apply (Nat.digits_length_le_iff (by decide : 1 < 10) _).mp
    cases i with
    | zero => exact le_max_right _ _
    | succ i =>
      rw [Function.iterate_succ_apply]
      exact (lim i).trans (le_max_left _ _)
  refine ⟨?_, bounded, bounded_implies_H2 bounded⟩
  intro n
  obtain ⟨i, hi⟩ := (excursion n).1
  refine ⟨i+1, ?_⟩
  rw [Function.iterate_succ_apply]
  exact (Nat.digits_length_le_iff (by decide : 1 < 10) _).mp (Nat.le_of_lt_succ hi)

/-- The assumptions concern finite lists and table values. No assumptions
about orbits are needed to deduce the reduction to the remaining interval. -/
theorem checked_covers_sound {ph pc lh lc : List ℕ → ℤ} {M : ℤ}
    (nonneg : 0 ≤ M)
    (headRange : ∀ x, ValidWindow true x → -M ≤ ph x ∧ ph x ≤ M)
    (tailRange : ∀ x, ValidWindow false x → -M ≤ pc x ∧ pc x ≤ M)
    (headCover : CheckedCover true 25 (-4) ph lh)
    (tailCover : CheckedCover false 6 1 pc lc)
    (headLower : CompletionLowerBound true ph lh)
    (tailLower : CompletionLowerBound false pc lc) :
    (∀ n, ∃ k, T^[k] n < 10^15) ∧ (∀ n, ∃ B, ∀ i, T^[i] n ≤ B) ∧ H2 :=
  prefix_certificates_sound nonneg headRange tailRange
    (prefix_certificate_of_cover headCover headLower)
    (prefix_certificate_of_cover tailCover tailLower)

/-- Complete the conjecture by proving the finite-window checks and
convergence from the remaining finite set. -/
theorem convergence_of_checked_covers {ph pc lh lc : List ℕ → ℤ} {M : ℤ}
    (nonneg : 0 ≤ M)
    (headRange : ∀ x, ValidWindow true x → -M ≤ ph x ∧ ph x ≤ M)
    (tailRange : ∀ x, ValidWindow false x → -M ≤ pc x ∧ pc x ≤ M)
    (headCover : CheckedCover true 25 (-4) ph lh)
    (tailCover : CheckedCover false 6 1 pc lc)
    (headLower : CompletionLowerBound true ph lh)
    (tailLower : CompletionLowerBound false pc lc)
    (small : ∀ n < 10^15, ∃ k, T^[k] n = 0 ∨ T^[k] n = 1 ∨ T^[k] n = 5) :
    ∀ n, ∃ k, T^[k] n = 0 ∨ T^[k] n = 1 ∨ T^[k] n = 5 :=
  convergence_of_finite_interval
    (checked_covers_sound nonneg headRange tailRange headCover tailCover headLower tailLower).1
    small

end A323831Bridge
