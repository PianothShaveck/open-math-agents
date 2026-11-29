import Mathlib

open Finset

/-- If distinct primes in Q have product at least N / 2, a positive-step
    progression in [1,N] can have step divisible by at most one of them. Only
    progressions with step at least M need to be counted. -/
theorem separated_moduli_budget (N M : ℕ) (A Q : Finset ℕ)
    (hA : A ⊆ Icc 1 N) (hQ : Q.Nonempty) (hprime : ∀ m ∈ Q, m.Prime)
    (hmin : ∀ m ∈ Q, M ≤ m)
    (hsep : ∀ m ∈ Q, ∀ n ∈ Q, m ≠ n → N ≤ 2 * (m * n))
    (hpack : ∀ m ∈ Q, ∃ P : Finset (Finset ℕ),
      (∀ e ∈ P, ∃ a t : ℕ, 0 < t ∧ m ∣ t ∧ a ∈ A ∧ a+t ∈ A ∧ a+2*t ∈ A ∧
        e = {a,a+t,a+2*t}) ∧ A.card < 6 * P.card) :
    Q.card * A.card <
      6 * ((A ×ˢ Icc 1 N).filter (fun p => M ≤ p.2 ∧ p.1 + p.2 ∈ A ∧ p.1 + 2*p.2 ∈ A)).card := by
  classical
  let F := (A ×ˢ Icc 1 N).filter (fun p => M ≤ p.2 ∧ p.1 + p.2 ∈ A ∧ p.1 + 2*p.2 ∈ A)
  let G (m : ℕ) := F.filter (fun p => m ∣ p.2)
  let edge (p : ℕ × ℕ) : Finset ℕ := {p.1,p.1+p.2,p.1+2*p.2}
  have hlt (m : ℕ) (hm : m ∈ Q) : A.card < 6 * (G m).card := by
    obtain ⟨P, hP, hcard⟩ := hpack m hm
    have hsub : P ⊆ (G m).image edge := by
      intro e he
      obtain ⟨a,t,ht,hmt,ha,hat,ha2t,rfl⟩ := hP e he
      have hupper := (mem_Icc.mp (hA ha2t)).2
      refine mem_image.mpr ⟨(a,t), ?_, rfl⟩
      exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_product.mpr
        ⟨ha, mem_Icc.mpr ⟨ht, by omega⟩⟩, (hmin m hm).trans (Nat.le_of_dvd ht hmt),
        hat, ha2t⟩, hmt⟩
    exact hcard.trans_le (Nat.mul_le_mul_left 6 ((card_le_card hsub).trans card_image_le))
  have hdis : (Q : Set ℕ).PairwiseDisjoint G := by
    intro m hm n hn hne
    have hmQ : m ∈ Q := by simpa using hm
    have hnQ : n ∈ Q := by simpa using hn
    change Disjoint (G m) (G n)
    rw [Finset.disjoint_left]
    rintro ⟨a,t⟩ hgm hgn
    have hmdiv : m ∣ t := (mem_filter.mp hgm).2
    have hndiv : n ∣ t := (mem_filter.mp hgn).2
    have hmem := mem_filter.mp (mem_filter.mp hgm).1
    obtain ⟨ha,ht⟩ := mem_product.mp hmem.1
    have hpos := (mem_Icc.mp ht).1
    have ha1 := (mem_Icc.mp (hA ha)).1
    have hupper := (mem_Icc.mp (hA hmem.2.2.2)).2
    have hcop : m.Coprime n := (hprime m hmQ).coprime_iff_not_dvd.mpr (fun h =>
      hne (((Nat.dvd_prime (hprime n hnQ)).mp h).resolve_left (hprime m hmQ).ne_one))
    have hprod := Nat.le_of_dvd hpos (hcop.mul_dvd_of_dvd_of_dvd hmdiv hndiv)
    have hlarge := hsep m hmQ n hnQ hne
    omega
  have hsum : ∑ m ∈ Q, (G m).card ≤ F.card := by
    rw [← card_biUnion hdis]
    exact card_le_card (by
      intro p hp
      obtain ⟨m,_,hm⟩ := mem_biUnion.mp hp
      exact (mem_filter.mp hm).1)
  calc
    Q.card * A.card = ∑ _m ∈ Q, A.card := by simp
    _ < ∑ m ∈ Q, 6 * (G m).card := sum_lt_sum_of_nonempty hQ hlt
    _ = 6 * ∑ m ∈ Q, (G m).card := by rw [mul_sum]
    _ ≤ 6 * F.card := Nat.mul_le_mul_left 6 hsum
