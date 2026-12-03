import OMAReductions.R_oeis_a113459_R2
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum.Prime

/-! A modular length obstruction for an anchored equal-signature progression.
The underlying least-prime-factor test was observed in OMA Desk note 609220. -/

namespace A113459Gaps
open OMA.S_oeis_a113459

theorem exponent_bound {s n d E p : ℕ} (hs : 0 < s) (hp : p.Prime) (hps : p ∣ s)
    (hd : Nat.Coprime s d) (maximal : ∀ a ∈ s.primeFactors, s.factorization a ≤ E)
    (equal : ∀ i < n, signature (s+i*d) = signature s) : n < p^(E+1) := by
  let M := p^(E+1)
  let _ : NeZero M := ⟨pow_ne_zero _ hp.ne_zero⟩
  have hcop := (hd.of_dvd_left hps).symm.pow_right (E+1)
  let u := ZMod.unitOfCoprime d hcop
  let z : ZMod M := -(s : ZMod M) * (↑u⁻¹ : ZMod M)
  let i := z.val
  have hi : i < M := ZMod.val_lt z
  by_contra! hlen
  have hin : i < n := by change M ≤ n at hlen; omega
  have hx : 0 < s+i*d := by omega
  have hmod : M ∣ s+i*d := by
    apply (ZMod.natCast_eq_zero_iff _ _).mp
    push_cast
    rw [show (i : ZMod M) = z from ZMod.natCast_zmod_val z]
    have hu : (d : ZMod M) = ↑u := (ZMod.coe_unitOfCoprime d hcop).symm
    rw [hu]
    simp [z,mul_assoc]
  have high := (hp.pow_dvd_iff_le_factorization hx.ne').mp hmod
  have memp : p ∈ (s+i*d).primeFactors :=
    Nat.mem_primeFactors.mpr ⟨hp,(dvd_pow_self p (Nat.succ_ne_zero E)).trans hmod,hx.ne'⟩
  have mem : (s+i*d).factorization p ∈ signature (s+i*d) :=
    Multiset.mem_map.mpr ⟨p,memp,rfl⟩
  rw [equal i hin] at mem
  obtain ⟨a,ha,hae⟩ := Multiset.mem_map.mp mem
  have bound := maximal a ha
  omega

end A113459Gaps
#print axioms A113459Gaps.exponent_bound

namespace A113459Gaps

/-- Legendre's conjecture, with strict endpoints and positive index. -/
def SquareGap : Prop := ∀ j : ℕ, 0 < j → ∃ q : ℕ, q.Prime ∧ j^2 < q ∧ q < (j+1)^2

private def witness : ℕ → ℕ → {q : ℕ // q.Prime}
  | 2, 2 => ⟨11,by norm_num⟩ | 2, 3 => ⟨17,by norm_num⟩ | 2, 4 => ⟨37,by norm_num⟩ | 2, 5 => ⟨67,by norm_num⟩ | 2, 6 => ⟨131,by norm_num⟩
  | 3, 2 => ⟨29,by norm_num⟩ | 3, 3 => ⟨83,by norm_num⟩ | 3, 4 => ⟨251,by norm_num⟩ | 5, 2 => ⟨127,by norm_num⟩ | 5, 3 => ⟨631,by norm_num⟩
  | 7, 2 => ⟨347,by norm_num⟩ | 11, 2 => ⟨1361,by norm_num⟩ | 13, 2 => ⟨2203,by norm_num⟩ | 17, 2 => ⟨4919,by norm_num⟩
  | 19, 2 => ⟨6863,by norm_num⟩ | 23, 2 => ⟨12197,by norm_num⟩ | 29, 2 => ⟨24391,by norm_num⟩ | 31, 2 => ⟨29803,by norm_num⟩
  | _, _ => ⟨2,by norm_num⟩

set_option maxRecDepth 100000 in
private theorem finite_gaps : ∀ p : Fin 36, ∀ e : Fin 7, p.val.Prime → 2 ≤ e.val →
    p.val^(e.val-1) < 36 → let q := (witness p.val e.val).val
    p.val^(e.val+1) ≤ q ∧ q ≤ p.val^e.val*(p.val+1) := by decide +kernel

/-- A prime in the necessary interval for exponent at least two.
Only the elementary interval `[p^(e+1),p^(e+1)+p^e]` is used. -/
theorem power_gap (legendre : SquareGap) {p e : ℕ} (hp : p.Prime) (he : 2 ≤ e) :
    ∃ q : ℕ, q.Prime ∧ p^(e+1) ≤ q ∧ q ≤ p^e*(p+1) := by
  have hp2 := hp.two_le
  by_cases large : 36 ≤ p^(e-1)
  · let N := p^(e+1)
    let A := p^e
    let r := N.sqrt
    have hr : r^2 ≤ N := Nat.sqrt_le' _
    have hr' : N < (r+1)^2 := Nat.lt_succ_sqrt' _
    have hpow : A^2 = N*p^(e-1) := by
      dsimp [A,N]
      rw [← pow_mul,← pow_add]
      congr 1
      omega
    have hN : 4 ≤ N := by
      have h := Nat.pow_le_pow_right hp.pos (show 2 ≤ e+1 by omega)
      dsimp [N]
      nlinarith [Nat.pow_le_pow_left hp2 2]
    have hr2 : 2 ≤ r := by
      apply Nat.le_sqrt.mpr
      exact hN
    have hmul := Nat.mul_le_mul_right N large
    have h6 : 6*r ≤ A := by
      by_contra! h
      have hh := Nat.mul_self_lt_mul_self h
      nlinarith
    obtain ⟨q,hq,hl,hu⟩ := legendre (r+1) (by omega)
    refine ⟨q,hq,by omega,?_⟩
    change q ≤ A*(p+1)
    have hn : N = A*p := pow_succ _ _
    nlinarith
  · have hsmall : p^(e-1) < 36 := by omega
    have hp35 : p < 36 := by
      have h := Nat.pow_le_pow_right hp.pos (show 1 ≤ e-1 by omega)
      simpa using h.trans_lt hsmall
    have he7 : e < 7 := by
      by_contra! hh
      have h₁ := Nat.pow_le_pow_right hp.pos (show 6 ≤ e-1 by omega)
      have h₂ := Nat.pow_le_pow_left hp2 6
      omega
    exact ⟨_,(witness p e).property,finite_gaps ⟨p,hp35⟩ ⟨e,he7⟩ hp he hsmall⟩

end A113459Gaps
#print axioms A113459Gaps.power_gap

namespace A113459Gaps
open OMA.S_oeis_a113459
open OMA.R_oeis_a113459_R2 (H1 H2)

private theorem size_bound {p a b e c : ℕ} (he : 0 < e) (ha : p ≤ a) (hb : p ≤ b)
    (larger : p+c ≤ a ∨ p+c ≤ b) : p^e*(p+c) ≤ a^e*b := by
  obtain h|h := larger
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero he.ne'
    calc
      p^(k+1)*(p+c) = p^k*p*(p+c) := by rw [pow_succ]
      _ ≤ a^k*b*a := Nat.mul_le_mul (Nat.mul_le_mul (Nat.pow_le_pow_left ha _) hb) h
      _ = a^(k+1)*b := by ring
  · exact Nat.mul_le_mul (Nat.pow_le_pow_left ha e) h

private theorem prime_witness (legendre : SquareGap) {p a b e s : ℕ}
    (hp : p.Prime) (ha : a.Prime) (hb : b.Prime) (distinct : a ≠ b)
    (pa : p ≤ a) (pb : p ≤ b) (he : 0 < e) (size : a^e*b ≤ s) :
    ∃ q, q.Prime ∧ p^(e+1) ≤ q ∧ q ≤ s := by
  have h₁ : p+1 ≤ a ∨ p+1 ≤ b := by omega
  have hsize := (size_bound he pa pb h₁).trans size
  by_cases ee : e = 1
  · subst e
    by_cases small : p = 2
    · subst p
      exact ⟨5,by decide,by decide,by norm_num at hsize; omega⟩
    · have hp2 := hp.two_le
      have oa := ha.odd_of_ne_two (by omega)
      have ob := hb.odd_of_ne_two (by omega)
      have op := hp.odd_of_ne_two small
      have h₂ : p+2 ≤ a ∨ p+2 ≤ b := by
        obtain ⟨x,hx⟩ := oa
        obtain ⟨y,hy⟩ := ob
        obtain ⟨z,hz⟩ := op
        omega
      have hh := (size_bound (e := 1) (by decide) pa pb h₂).trans size
      obtain ⟨q,hq,hl,hu⟩ := legendre p hp.pos
      exact ⟨q,hq,hl.le,by nlinarith⟩
  · obtain ⟨q,hq,hl,hu⟩ := power_gap legendre hp (by omega : 2 ≤ e)
    exact ⟨q,hq,hl,hu.trans hsize⟩

/-- Legendre's prime-between-squares conjecture suffices for the composite obstruction. -/
theorem squareGap_implies_H2 (legendre : SquareGap) : H2 := by
  intro n s d hn hns hleast hpp _ hcop
  by_contra! hequal
  let p := s.minFac
  have hs : 1 < s := by omega
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have hps : p ∣ s := Nat.minFac_dvd _
  have memp : p ∈ s.primeFactors := Nat.mem_primeFactors.mpr ⟨hp,hps,by omega⟩
  obtain ⟨a,ma,hm⟩ := s.primeFactors.exists_max_image (fun z => s.factorization z) ⟨p,memp⟩
  let e := s.factorization a
  obtain ⟨ha,has,_⟩ := Nat.mem_primeFactors.mp ma
  have he : 0 < e := ha.factorization_pos_of_dvd (by omega) has
  have oth : ∃ b ∈ s.primeFactors, a ≠ b := by
    by_contra! hh
    have eq : s.primeFactors = {a} := by
      ext z
      simp only [Finset.mem_singleton]
      exact ⟨fun hz => (hh z hz).symm,fun hz => hz ▸ ma⟩
    exact hpp (isPrimePow_iff_card_primeFactors_eq_one.mpr (by simp [eq]))
  obtain ⟨b,mb,hab⟩ := oth
  obtain ⟨hb,hbs,_⟩ := Nat.mem_primeFactors.mp mb
  have hdiv := ((Nat.coprime_primes ha hb).mpr hab).pow_left e
  have hsdiv := hdiv.mul_dvd_of_dvd_of_dvd ((ha.pow_dvd_iff_le_factorization (by omega : s ≠ 0)).mpr (le_refl e)) hbs
  obtain ⟨q,hq,hlo,hhi⟩ := prime_witness legendre hp ha hb hab
    (Nat.minFac_le_of_dvd ha.two_le has) (Nat.minFac_le_of_dvd hb.two_le hbs)
    he (Nat.le_of_dvd (by omega) hsdiv)
  have hbound := exponent_bound (by omega : 0 < s) hp hps hcop hm hequal
  change n < p^(e+1) at hbound
  have nq : n ≤ q := hbound.le.trans hlo
  have hge : leastPrimeGe n ≤ q := Nat.sInf_le (s := {u : ℕ | u.Prime ∧ n ≤ u}) ⟨hq,nq⟩
  omega

theorem progression_and_squareGap (h1 : H1) (legendre : SquareGap) :
    type_of% OMA.S_oeis_a113459.main :=
  OMA.R_oeis_a113459_R2.main h1 (squareGap_implies_H2 legendre)

end A113459Gaps
#print axioms A113459Gaps.squareGap_implies_H2
#print axioms A113459Gaps.progression_and_squareGap

namespace A113459Gaps

/-- Dickson's conjecture for admissible positive linear forms over the naturals. -/
def Dickson : Prop := ∀ k : ℕ, ∀ a b : Fin k → ℕ,
  (∀ i, 0 < a i) → (∀ i, 0 < b i) →
  (∀ q : ℕ, q.Prime → ∃ t : ℕ, ∀ i, ¬ q ∣ a i * t + b i) →
  ∀ lo : ℕ, ∃ t > lo, ∀ i, (a i * t + b i).Prime

/-- For q different from p take d divisible by q. For q=p use d=1. -/
theorem dickson_implies_H1 (hd : Dickson) : OMA.R_oeis_a113459_R2.H1 := by
  intro p hp
  let a := fun i : Fin (p-1) => i.val+1
  let b := fun i : Fin (p-1) => p+(i.val+1)
  have localOK : ∀ q : ℕ, q.Prime → ∃ t : ℕ, ∀ i, ¬ q ∣ a i*t + b i := by
    intro q hq
    by_cases eq : q = p
    · subst q
      refine ⟨0,fun i h => ?_⟩
      have h' : p ∣ p+(i.val+1) := by simpa [a,b] using h
      have hi := Nat.le_of_dvd (by omega : 0 < i.val+1) ((Nat.dvd_add_right (dvd_refl p)).mp h')
      have := i.isLt
      omega
    · refine ⟨q-1,fun i h => ?_⟩
      have hqpos := hq.pos
      have eqn : a i*(q-1)+b i = p+(i.val+1)*q := by
        dsimp [a,b]
        obtain ⟨c,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hqpos.ne'
        simp only [Nat.succ_sub_one, Nat.succ_eq_add_one]
        ring
      rw [eqn] at h
      have qp := (Nat.dvd_add_left (dvd_mul_left q (i.val+1))).mp h
      exact eq ((Nat.prime_dvd_prime_iff_eq hq hp).mp qp)
  obtain ⟨t,_,ht⟩ := hd _ a b (fun _ => by dsimp [a]; omega)
    (fun _ => by dsimp [b]; omega) localOK 0
  refine ⟨t+1,by omega,fun j hj => ?_⟩
  cases j with
  | zero => simpa using hp
  | succ j =>
    have h := ht ⟨j,by omega⟩
    simpa [a,b,Nat.mul_add,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using h

theorem wasserman_of_dickson_legendre (hd : Dickson) (hl : SquareGap) :
    type_of% OMA.S_oeis_a113459.main :=
  progression_and_squareGap (dickson_implies_H1 hd) hl

end A113459Gaps
#print axioms A113459Gaps.wasserman_of_dickson_legendre

namespace A113459Gaps
open OMA.S_oeis_a113459

/-- Every non-prime-power exceptional start has just two prime factors.
One of these two primes occurs only to the first power. -/
theorem exceptional_shape {n s d : ℕ} (hn : 1 < n) (hns : n ≤ s)
    (hgap : s < leastPrimeGe n) (hnpow : ¬IsPrimePow s) (hcop : s.Coprime d)
    (equal : ∀ i < n, signature (s+i*d) = signature s) :
    ∃ a b E : ℕ, a.Prime ∧ b.Prime ∧ a ≠ b ∧ 0 < E ∧
      s = a^E*b ∧ n < s.minFac^(E+1) ∧ s < 2*n := by
  obtain ⟨q,hq,hnq,huq⟩ := Nat.exists_prime_lt_and_le_two_mul n (by omega)
  have hl := Nat.sInf_le (s := {z : ℕ | z.Prime ∧ n ≤ z}) (m := q) ⟨hq,hnq.le⟩
  change leastPrimeGe n ≤ q at hl
  have half : s < 2*n := by omega
  let p := s.minFac
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have hps : p ∣ s := Nat.minFac_dvd _
  have mp : p ∈ s.primeFactors := Nat.mem_primeFactors.mpr ⟨hp,hps,by omega⟩
  obtain ⟨a,ma,hm⟩ := s.primeFactors.exists_max_image (fun z => s.factorization z) ⟨p,mp⟩
  let E := s.factorization a
  obtain ⟨ha,has,_⟩ := Nat.mem_primeFactors.mp ma
  have he : 0 < E := ha.factorization_pos_of_dvd (by omega) has
  have oth : ∃ b ∈ s.primeFactors, a ≠ b := by
    by_contra! h
    have eq : s.primeFactors = {a} := by
      ext z
      simp only [Finset.mem_singleton]
      exact ⟨fun hz => (h z hz).symm,fun hz => hz ▸ ma⟩
    exact hnpow (isPrimePow_iff_card_primeFactors_eq_one.mpr (by simp [eq]))
  obtain ⟨b,mb,hab⟩ := oth
  obtain ⟨hb,hbs,_⟩ := Nat.mem_primeFactors.mp mb
  have cop := ((Nat.coprime_primes ha hb).mpr hab).pow_left E
  have div := cop.mul_dvd_of_dvd_of_dvd
    ((ha.pow_dvd_iff_le_factorization (by omega : s ≠ 0)).mpr (le_refl E)) hbs
  obtain ⟨c,hc⟩ := div
  have len : n < p^(E+1) := exponent_bound (by omega) hp hps hcop hm equal
  refine ⟨a,b,E,ha,hb,hab,he,?_,len,half⟩
  have pos : c ≠ 0 := by rintro rfl; simp at hc; omega
  by_cases one : c = 1
  · simpa [one] using hc
  · have pc : p ≤ c := Nat.minFac_le_of_dvd (by omega) (hc ▸ dvd_mul_left c (a^E*b))
    have pa := Nat.minFac_le_of_dvd ha.two_le has
    have pb := Nat.minFac_le_of_dvd hb.two_le hbs
    have prod : p^(E+1)*p ≤ s := by
      rw [hc,pow_succ]
      exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.pow_le_pow_left pa E) pb) pc
    have hp2 := hp.two_le
    nlinarith

theorem pair_signature {a b E : ℕ} (ha : a.Prime) (hb : b.Prime)
    (hne : a ≠ b) (he : 0 < E) : signature (a^E*b) = {E,1} := by
  have hba : b ≠ a := hne.symm
  simp [signature, Nat.primeFactors_mul, ha.ne_zero,hb.ne_zero, Nat.primeFactors_pow,
    he.ne',ha.primeFactors,hb.primeFactors,Nat.factorization_mul,ha.factorization_pow,
    hb.factorization,Finsupp.single_apply,hne,hba]

/-- Once both fixed primes divide a term, only the two assignments of the
exponents are possible. -/
private theorem permuted_pair {a b E m : ℕ} (hm : 0 < m) (ha : a.Prime)
    (hb : b.Prime) (hne : a ≠ b) (da : a ∣ m) (db : b ∣ m)
    (hs : signature m = {E,1}) : m = a^E*b ∨ m = b^E*a := by
  have ma := Nat.mem_primeFactors.mpr ⟨ha,da,hm.ne'⟩
  have mb := Nat.mem_primeFactors.mpr ⟨hb,db,hm.ne'⟩
  have card : m.primeFactors.card = 2 := by
    have h := congrArg Multiset.card hs
    simpa [signature] using h
  have supp : ({a,b} : Finset ℕ) = m.primeFactors := by
    apply Finset.eq_of_subset_of_card_le
    · intro z hz
      rcases Finset.mem_insert.mp hz with rfl|hz
      · exact ma
      · exact (Finset.mem_singleton.mp hz) ▸ mb
    · simp [card,hne]
  have hmprod := Nat.prod_primeFactors_pow_factorization hm.ne'
  rw [←supp] at hmprod
  simp [hne] at hmprod
  unfold signature at hs
  rw [←supp] at hs
  simp [hne] at hs
  have sm := congrArg Multiset.sum hs
  simp at sm
  have mem : m.factorization a ∈ E ::ₘ ({1} : Multiset ℕ) := by
    rw [← hs]
    exact Multiset.mem_cons_self _ _
  simp only [Multiset.mem_cons,Multiset.mem_singleton] at mem
  rcases mem with h|h
  · left
    have h' : m.factorization b = 1 := by omega
    simpa [h,h'] using hmprod
  · right
    have h' : m.factorization b = E := by omega
    simpa [h,h',mul_comm] using hmprod

private theorem width_at_radical {n d a b E : ℕ} (ha : a.Prime) (hb : b.Prime)
    (hne : a ≠ b) (he : 0 < E) (hd : 0 < d)
    (equal : ∀ i < n, signature (a^E*b+i*d) = signature (a^E*b)) :
    n ≤ 2*(a*b) := by
  by_contra! h
  have da := dvd_pow_self a he.ne'
  have da' : a ∣ a^E*b := dvd_mul_of_dvd_left da b
  have db' : b ∣ a^E*b := dvd_mul_left b _
  have ab := Nat.mul_pos ha.pos hb.pos
  have alt : ∀ k : ℕ, 0 < k → k*(a*b) < n →
      a^E*b+k*(a*b)*d = b^E*a := by
    intro k hk hkn
    have sig := (equal _ hkn).trans (pair_signature ha hb hne he)
    have dprod : a*b ∣ k*(a*b)*d := dvd_mul_of_dvd_left (dvd_mul_left _ _) d
    have ha' := dvd_add da' ((dvd_mul_right a b).trans dprod)
    have hb' := dvd_add db' ((dvd_mul_left b a).trans dprod)
    have hkpos := Nat.mul_pos (Nat.mul_pos hk ab) hd
    exact (permuted_pair (by omega) ha hb hne ha' hb' sig).resolve_left (by omega)
  have h₁ := alt 1 (by decide) (by omega)
  have h₂ := alt 2 (by decide) h
  simp only [one_mul] at h₁
  have pos := Nat.mul_pos ab hd
  nlinarith

/-- Every counterexample to R2.H2 must begin at a product of two distinct
primes. This is unconditional, including all small possibilities. -/
theorem exceptional_semiprime {n s d : ℕ} (hn : 1 < n) (hns : n ≤ s)
    (hgap : s < leastPrimeGe n) (hnpow : ¬IsPrimePow s) (hd : 0 < d)
    (hcop : s.Coprime d) (equal : ∀ i < n, signature (s+i*d) = signature s) :
    ∃ a b : ℕ, a.Prime ∧ b.Prime ∧ a ≠ b ∧ s = a*b := by
  obtain ⟨a,b,E,ha,hb,hne,he,hs,hlen,half⟩ :=
    exceptional_shape hn hns hgap hnpow hcop equal
  have w := width_at_radical ha hb hne he hd (hs ▸ equal)
  have ha2 := ha.two_le
  have hb2 := hb.two_le
  by_cases e1 : E = 1
  · exact ⟨a,b,ha,hb,hne,by simpa [e1] using hs⟩
  have e2 : 2 ≤ E := by omega
  have sprod : s = a^(E-1)*(a*b) := by
    rw [hs,←mul_assoc,←pow_succ]
    congr 2
    omega
  have ab := Nat.mul_pos ha.pos hb.pos
  have small : a^(E-1) < 4 := by
    by_contra! h
    have h' := Nat.mul_le_mul_right (a*b) h
    omega
  have ee : E = 2 := by
    by_contra! h
    have h₁ := Nat.pow_le_pow_right ha.pos (show 2 ≤ E-1 by omega)
    have h₂ := Nat.pow_le_pow_left ha2 2
    omega
  subst E
  norm_num at small
  change n < s.minFac^3 at hlen
  have pa : s.minFac ≤ a := Nat.minFac_le_of_dvd ha2 (hs ▸ dvd_mul_of_dvd_left
    (dvd_pow_self a (by decide : 2 ≠ 0)) b)
  have pb : s.minFac ≤ b := Nat.minFac_le_of_dvd hb2 (hs ▸ dvd_mul_left b _)
  have qbound : ∀ q : ℕ, q.Prime → n ≤ q → s < q := by
    intro q hq hqn
    exact hgap.trans_le (Nat.sInf_le (s := {q : ℕ | q.Prime ∧ n ≤ q}) ⟨hq,hqn⟩)
  have ha3 : a = 2 ∨ a = 3 := by omega
  rcases ha3 with rfl|rfl
  · have := Nat.pow_le_pow_left pa 3
    have := qbound 7 (by decide) (by omega)
    norm_num at hs
    omega
  · have := Nat.pow_le_pow_left pa 3
    have h29 := qbound 29 (by decide) (by omega)
    norm_num at hs
    have b2 : b = 2 := by omega
    subst b
    have := Nat.pow_le_pow_left pb 3
    have := qbound 7 (by decide) (by omega)
    omega

end A113459Gaps
#print axioms A113459Gaps.exceptional_shape
#print axioms A113459Gaps.exceptional_semiprime

namespace A113459Gaps
open OMA.S_oeis_a113459

/-- Invert a unit coefficient to solve one affine congruence. -/
theorem solve_linear {m A : ℕ} (hm : 0 < m) (cop : A.Coprime m)
    (B y : ℕ) : ∃ t : ℕ, B+A*t ≡ y [MOD m] := by
  let _ : NeZero m := ⟨hm.ne'⟩
  let u := ZMod.unitOfCoprime A cop
  let z : ZMod m := (↑u⁻¹ : ZMod m)*((y:ZMod m)-B)
  refine ⟨z.val,(ZMod.natCast_eq_natCast_iff _ _ _).mp ?_⟩
  push_cast
  rw [ZMod.natCast_zmod_val]
  have hu : (A:ZMod m) = ↑u := (ZMod.coe_unitOfCoprime A cop).symm
  rw [hu]
  simp [z, ← mul_assoc]

/-- The prescribed divisor of each linear form has multiplicity exactly one.
At each prime in the finite set we require this compatibility simultaneously. -/
def LocalFactors {k : ℕ} (s : ℕ) (I C : Fin k → ℕ) (p d : ℕ) : Prop :=
  ∀ j, (p ∣ s+I j*d ↔ p = C j) ∧ ¬ p^2 ∣ s+I j*d

/-- Dickson's conjecture allows a prescribed prime divisor in each nonconstant
term, provided all local divisibility constraints are consistent. -/
theorem anchored_semiprimes {k s : ℕ} (hs : 0 < s) (I C : Fin k → ℕ)
    (hi : ∀ j, 0 < I j) (hc : ∀ j, (C j).Prime) (hd : Dickson)
    (localOK : ∀ p : ℕ, p.Prime → ∃ d : ℕ, LocalFactors s I C p d)
    (lo : ℕ) : ∃ d > lo, ∀ j, ∃ q : ℕ, q.Prime ∧ C j < q ∧ s+I j*d = C j*q := by
  classical
  let S := (Finset.univ.image C) ∪ s.primeFactors
  have cmem (j : Fin k) : C j ∈ S := Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
  have prime (p : ℕ) (hp : p ∈ S) : p.Prime := by
    rcases Finset.mem_union.mp hp with h|h
    · obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp h
      exact hc j
    · exact (Nat.mem_primeFactors.mp h).1
  let residue (p : ℕ) := if hp : p.Prime then (localOK p hp).choose else 0
  have spec (p : ℕ) (hp : p ∈ S) : LocalFactors s I C p (residue p) := by
    simpa [residue,prime p hp] using (localOK p (prime p hp)).choose_spec
  let mods := fun p : ℕ => p^2
  let crt := Nat.chineseRemainderOfFinset residue mods S
    (fun p hp => pow_ne_zero _ (prime p hp).ne_zero)
    (fun p hp q hq hne => (((Nat.coprime_primes (prime p hp) (prime q hq)).mpr hne).pow_left 2).pow_right 2)
  let D := crt.val
  let T := ∏ p ∈ S, mods p
  have tpos : 0 < T := Finset.prod_pos fun p hp => pow_pos (prime p hp).pos _
  have cok (p : ℕ) (hp : p ∈ S) : LocalFactors s I C p D := by
    intro j
    have eq := ((crt.property p hp).mul_left (I j)).add_left s
    have one := eq.dvd_iff (dvd_pow_self p (by decide : 2 ≠ 0))
    have two := eq.dvd_iff (dvd_refl (p^2))
    exact ⟨one.trans ((spec p hp) j).1,fun h => ((spec p hp) j).2 (two.mp h)⟩
  have cd1 (j : Fin k) : C j ∣ s+I j*D := ((cok _ (cmem j) j).1).mpr rfl
  have cd2 (j : Fin k) : C j ∣ I j*T := dvd_mul_of_dvd_right
    ((dvd_pow_self (C j) (by decide : 2 ≠ 0)).trans (Finset.dvd_prod_of_mem mods (cmem j))) _
  let A := fun j => I j*T/C j
  let B := fun j => (s+I j*D)/C j
  have aeq (j : Fin k) : C j*A j = I j*T := Nat.mul_div_cancel' (cd2 j)
  have beq (j : Fin k) : C j*B j = s+I j*D := Nat.mul_div_cancel' (cd1 j)
  have apos (j : Fin k) : 0 < A j := by
    have h := aeq j
    have h' := Nat.mul_pos (hi j) tpos
    by_contra! h0
    rw [show A j=0 by omega,mul_zero] at h
    omega
  have bpos (j : Fin k) : 0 < B j := by
    have h := beq j
    by_contra! h0
    rw [show B j=0 by omega,mul_zero] at h
    omega
  have value (j : Fin k) (t : ℕ) : C j*(A j*t+B j) = s+I j*(D+T*t) := by
    rw [mul_add,←mul_assoc,aeq,beq]
    ring
  have admissible : ∀ p : ℕ, p.Prime → ∃ t : ℕ, ∀ j, ¬p ∣ A j*t+B j := by
    intro p hp
    by_cases inS : p ∈ S
    · refine ⟨0,fun j h => ?_⟩
      simp only [mul_zero,zero_add] at h
      have h' : p ∣ s+I j*D := beq j ▸ dvd_mul_of_dvd_right h (C j)
      have he := ((cok p inS j).1).mp h'
      apply (cok p inS j).2
      rw [←beq j,pow_two,he]
      exact Nat.mul_dvd_mul_left _ (he ▸ h)
    · have cop : T.Coprime p := by
        apply Nat.Coprime.symm
        apply Nat.coprime_prod_right_iff.mpr
        intro q hq
        exact ((Nat.coprime_primes hp (prime q hq)).mpr (by rintro rfl; contradiction)).pow_right 2
      obtain ⟨t,ht⟩ := solve_linear hp.pos cop D 0
      refine ⟨t,fun j hj => ?_⟩
      have dh := dvd_mul_of_dvd_right hj (C j)
      rw [value] at dh
      have add := dvd_mul_of_dvd_right (Nat.modEq_zero_iff_dvd.mp ht) (I j)
      exact inS (Finset.mem_union_right _ (Nat.mem_primeFactors.mpr ⟨hp,(Nat.dvd_add_left add).mp dh,hs.ne'⟩))
  obtain ⟨t,ht,htp⟩ := hd _ A B apos bpos admissible (lo+Finset.univ.sup C)
  refine ⟨D+T*t,?_,fun j => ⟨_,htp j,?_,(value j t).symm⟩⟩
  · nlinarith
  · have := Finset.le_sup (f := C) (Finset.mem_univ j)
    have := apos j
    nlinarith

end A113459Gaps
#print axioms A113459Gaps.anchored_semiprimes

namespace A113459Gaps
open OMA.S_oeis_a113459

private theorem anchor_local {p q i : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hne : p ≠ q) (hi : i < p*(p-1)) :
    (p ∣ p*q+i*q ↔ p ∣ i) ∧ ¬p^2 ∣ p*q+i*q := by
  have cop := (Nat.coprime_primes hp hq).mpr hne
  rw [←add_mul]
  refine ⟨?_,fun h => ?_⟩
  · constructor
    · intro h
      exact (Nat.dvd_add_right (dvd_refl _)).mp (cop.dvd_of_dvd_mul_right h)
    · exact fun h => dvd_mul_of_dvd_left (dvd_add (dvd_refl _) h) _
  · have h' := (cop.pow_left 2).dvd_of_dvd_mul_right h
    have bound := Nat.le_of_dvd (by have := hp.pos; omega) h'
    have he : p*(p-1)+p = p^2 := by
      rw [←Nat.mul_succ,Nat.succ_eq_add_one,Nat.sub_one_add_one_eq_of_pos hp.pos,pow_two]
    omega

private theorem same_index {p s i j d : ℕ} (hp : p.Prime) (hs : ¬p ∣ s)
    (hi : i < p) (hj : j < p) (fi : p ∣ s+i*d) (fj : p ∣ s+j*d) : i=j := by
  have cp := hp.coprime_iff_not_dvd.mpr (show ¬p ∣ d by
    intro hd
    exact hs ((Nat.dvd_add_left (dvd_mul_of_dvd_right hd i)).mp fi))
  have both := (Nat.modEq_zero_iff_dvd.mpr fi).trans (Nat.modEq_zero_iff_dvd.mpr fj).symm
  exact (Nat.ModEq.cancel_right_of_coprime cp (Nat.ModEq.add_left_cancel' s both)).eq_of_lt_of_lt hi hj

private theorem assign_factors {k p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hlt : p < q)
    (I : Fin k → ℕ) (hI : Function.Injective I) (ipos : ∀ j, 0 < I j)
    (ibound : ∀ j, I j < p*(p-1)) :
    ∃ C : Fin k → ℕ, (∀ j, (C j).Prime) ∧
      (∀ j, ¬p ∣ I j → ¬q ∣ I j → p*q < C j) ∧
      ∀ r : ℕ, r.Prime → ∃ d : ℕ, LocalFactors (p*q) I C r d := by
  classical
  let R := fun j : Fin k => Nat.nth Nat.Prime (p*q+j.val)
  let C := fun j => if p ∣ I j then p else if q ∣ I j then q else R j
  have rp (j : Fin k) : (R j).Prime := Nat.prime_nth_prime _
  have rb (j : Fin k) : p*q < R j := by
    have := Nat.add_two_le_nth_prime (p*q+j.val)
    dsimp [R]; omega
  have inj : Function.Injective R := by
    intro i j h
    exact Fin.ext (by have := (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective h; omega)
  have sp := Nat.mul_pos hp.pos hq.pos
  have ps := Nat.le_mul_of_pos_right p hq.pos
  have qs := Nat.le_mul_of_pos_left q hp.pos
  have width : p*(p-1) ≤ p*q := Nat.mul_le_mul_left _ (by omega)
  have widthq : p*(p-1) ≤ q*(q-1) := Nat.mul_le_mul hlt.le (by omega)
  have disjoint (j : Fin k) (pp : p ∣ I j) (qq : q ∣ I j) : False := by
    have hh := Nat.le_of_dvd (ipos j) (((Nat.coprime_primes hp hq).mpr hlt.ne).mul_dvd_of_dvd_of_dvd pp qq)
    have := ibound j
    omega
  have cp (j : Fin k) : p=C j ↔ p ∣ I j := by
    have hh := rb j
    by_cases h : p ∣ I j
    · simp [C,h]
    · by_cases h' : q ∣ I j <;> simp [C,h,h',hlt.ne,show p ≠ R j by omega]
  have cq (j : Fin k) : q=C j ↔ q ∣ I j := by
    have hh := rb j
    by_cases h : p ∣ I j
    · simp [C,h,hlt.ne',show ¬q ∣ I j from disjoint j h]
    · by_cases h' : q ∣ I j <;> simp [C,h,h',show q ≠ R j by omega]
  refine ⟨C,fun j => ?_,fun j h₁ h₂ => ?_,fun r hr => ?_⟩
  · dsimp [C]; split <;> first | assumption | split <;> first | assumption | exact rp j
  · simpa [C,h₁,h₂] using rb j
  by_cases ep : r = p
  · subst r
    refine ⟨q,fun j => ?_⟩
    have h := anchor_local hp hq hlt.ne (ibound j)
    exact ⟨h.1.trans (cp j).symm,h.2⟩
  by_cases eq : r = q
  · subst r
    refine ⟨p,fun j => ?_⟩
    have h := anchor_local hq hp hlt.ne' ((ibound j).trans_le widthq)
    rw [mul_comm q p] at h
    exact ⟨h.1.trans (cq j).symm,h.2⟩
  have rs : ¬r ∣ p*q := by
    rintro h
    rcases hr.dvd_mul.mp h with h|h
    · exact ep ((Nat.prime_dvd_prime_iff_eq hr hp).mp h)
    · exact eq ((Nat.prime_dvd_prime_iff_eq hr hq).mp h)
  by_cases hit : ∃ j, r=C j
  · obtain ⟨j,hj⟩ := hit
    have assigned : ∀ j, r=C j → r=R j := by
      intro t ht
      dsimp [C] at ht
      split at ht <;> first | contradiction | split at ht <;> first | contradiction | assumption
    have ir (t : Fin k) : I t < r := by
      have h := (ibound t).trans_le width
      have : p*q < r := (assigned j hj).symm ▸ rb j
      omega
    have cop := hr.coprime_iff_not_dvd.mpr (show ¬r ∣ I j from
      fun h => (Nat.not_le_of_lt (ir j)) (Nat.le_of_dvd (ipos j) h))
    obtain ⟨d,hcong⟩ := solve_linear (pow_pos hr.pos 2) (cop.symm.pow_right 2) (p*q) r
    have hd := (hcong.dvd_iff (dvd_pow_self r (by decide : 2 ≠ 0))).mpr (dvd_refl r)
    refine ⟨d,fun t => ?_⟩
    by_cases same : t = j
    · subst t
      refine ⟨iff_of_true hd hj,fun h => ?_⟩
      have bound := Nat.le_of_dvd hr.pos ((hcong.dvd_iff (dvd_refl (r^2))).mp h)
      have := hr.two_le
      nlinarith
    · have off : ¬r ∣ p*q+I t*d := fun h =>
        same (hI (same_index hr rs (ir t) (ir j) h hd))
      have ne : r ≠ C t := fun ht => same (inj ((assigned t ht).symm.trans (assigned j hj)))
      exact ⟨iff_of_false off ne,fun h => off ((dvd_pow_self r (by decide : 2 ≠ 0)).trans h)⟩
  · refine ⟨0,fun j => ?_⟩
    simp only [mul_zero,add_zero]
    exact ⟨iff_of_false rs (fun h => hit ⟨j,h⟩),fun h => rs ((dvd_pow_self r (by decide : 2 ≠ 0)).trans h)⟩

/-- Every distinct-prime semiprime starts progressions of the maximal
coprime length p(p-1), with arbitrarily large common difference, under Dickson. -/
theorem attain_semiprime_length (hd : Dickson) {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hlt : p < q) (lo : ℕ) : ∃ d > lo, (p*q).Coprime d ∧ ∀ i < p*(p-1),
      signature (p*q+i*d) = signature (p*q) := by
  let L := p*(p-1)
  let I := fun j : Fin (L-1) => j.val+1
  have hinj : Function.Injective I := fun _ _ h => Fin.ext (Nat.add_right_cancel h)
  have ib (j : Fin (L-1)) : I j < p*(p-1) := by
    have h := j.isLt
    change I j < L
    dsimp [I]; omega
  obtain ⟨C,cp,big,localOK⟩ := assign_factors hp hq hlt I hinj (fun _ => Nat.succ_pos _) ib
  obtain ⟨d,high,terms⟩ := anchored_semiprimes (Nat.mul_pos hp.pos hq.pos) I C
    (fun _ => Nat.succ_pos _) cp hd localOK lo
  have hp2 := hp.two_le
  have hL : 2 ≤ L := by
    dsimp [L]
    exact (by decide : 2 ≤ 2*1).trans (Nat.mul_le_mul hp2 (by omega))
  let j₀ : Fin (L-1) := ⟨0,by omega⟩
  have hr := big j₀ hp.not_dvd_one hq.not_dvd_one
  obtain ⟨P,hP,hC,hprod⟩ := terms j₀
  change p*q+1*d=C j₀*P at hprod
  rw [one_mul] at hprod
  have excludes (r : ℕ) (rprime : r.Prime) (div : r ∣ p*q) : r.Coprime d := by
    apply rprime.coprime_iff_not_dvd.mpr
    intro rd
    have h := dvd_add div rd
    rw [hprod] at h
    have le := Nat.le_of_dvd (Nat.mul_pos hp.pos hq.pos) div
    rcases rprime.dvd_mul.mp h with h|h
    · have := (Nat.prime_dvd_prime_iff_eq rprime (cp j₀)).mp h
      omega
    · have := (Nat.prime_dvd_prime_iff_eq rprime hP).mp h
      omega
  refine ⟨d,high,(excludes p hp (dvd_mul_right _ _)).mul_left (excludes q hq (dvd_mul_left _ _)),fun i hi => ?_⟩
  cases i with
  | zero => simp
  | succ i =>
    let j : Fin (L-1) := ⟨i,by change i+1 < L at hi; omega⟩
    obtain ⟨P,hP,hlt',heq⟩ := terms j
    change p*q+(i+1)*d = C j*P at heq
    rw [heq]
    have one {a b : ℕ} (ha : a.Prime) (hb : b.Prime) (h : a ≠ b) :
        signature (a*b) = {1,1} := by
      simpa using pair_signature ha hb h (show 0 < 1 by decide)
    exact (one (cp j) hP hlt'.ne).trans (one hp hq hlt.ne).symm

end A113459Gaps
#print axioms A113459Gaps.attain_semiprime_length

namespace A113459Gaps
open OMA.S_oeis_a113459
open OMA.R_oeis_a113459_R2 (H1 H2)

/-- It suffices to check q equal to the prime immediately following p. -/
def SemiprimeGap : Prop := ∀ p q : ℕ, p.Prime → q.Prime → p < q →
  ∃ r : ℕ, r.Prime ∧ p*(p-1) ≤ r ∧ r ≤ p*q

theorem semiprime_length_le {p q n d : ℕ} (hp : p.Prime) (hq : q.Prime) (hlt : p < q)
    (cd : (p*q).Coprime d) (equal : ∀ i < n, signature (p*q+i*d) = signature (p*q)) :
    n ≤ p*(p-1) := by
  have cop := (cd.of_dvd_left (dvd_mul_right p q)).symm
  obtain ⟨j,hj⟩ := solve_linear hp.pos cop q 0
  let k := j%p
  have rem : k ≡ j [MOD p] := by simp [k,Nat.ModEq]
  have div := Nat.modEq_zero_iff_dvd.mp (((rem.mul_left d).add_left q).trans hj)
  have hdiv : p^2 ∣ p*q+(p*k)*d := by
    rw [pow_two,show p*q+(p*k)*d = p*(q+d*k) by ring]
    exact Nat.mul_dvd_mul_left _ div
  have hk : k < p := Nat.mod_lt _ hp.pos
  by_contra! h
  have hin := (Nat.mul_le_mul_left p (show k ≤ p-1 by omega)).trans_lt h
  let x := p*q+(p*k)*d
  have hx : 0 < x := Nat.add_pos_left (Nat.mul_pos hp.pos hq.pos) _
  have val := (hp.pow_dvd_iff_le_factorization hx.ne').mp hdiv
  have m := Nat.mem_primeFactors.mpr ⟨hp,(dvd_pow_self p (by decide : 2 ≠ 0)).trans hdiv,hx.ne'⟩
  have mem : x.factorization p ∈ signature x := Multiset.mem_map.mpr ⟨p,m,rfl⟩
  rw [show signature x = signature (p*q) from equal _ hin,
    show signature (p*q) = {1,1} by simpa using pair_signature hp hq hlt.ne (show 0<1 by decide)] at mem
  simp at mem
  change 2 ≤ x.factorization p at val
  omega

theorem gap_implies_H2 (gap : SemiprimeGap) : H2 := by
  intro n s d hn hns hleast hpow hd hcop
  by_contra! equal
  obtain ⟨a,b,ha,hb,hne,hab⟩ := exceptional_semiprime hn hns hleast hpow hd hcop equal
  obtain ⟨p,q,hp,hq,hlt,hs⟩ : ∃ p q, Nat.Prime p ∧ Nat.Prime q ∧ p < q ∧ s=p*q := by
    rcases lt_or_gt_of_ne hne with h|h
    · exact ⟨a,b,ha,hb,h,hab⟩
    · exact ⟨b,a,hb,ha,h,hab.trans (mul_comm _ _)⟩
  rw [hs] at hcop equal hleast
  obtain ⟨r,hr,hlo,hhi⟩ := gap _ _ hp hq hlt
  have nle := (semiprime_length_le hp hq hlt hcop equal).trans hlo
  have hmin : leastPrimeGe n ≤ r := Nat.sInf_le (s := {z : ℕ | z.Prime ∧ n ≤ z}) ⟨hr,nle⟩
  omega

private theorem interval_from_upper {n s : ℕ} (htop : leastPrimeGe n ≤ s) :
    ∃ r : ℕ, r.Prime ∧ n ≤ r ∧ r ≤ s := by
  obtain ⟨P,hP,hprime⟩ := Nat.exists_infinite_primes n
  obtain ⟨hp,hn⟩ := Nat.sInf_mem (s := {z : ℕ | z.Prime ∧ n ≤ z}) ⟨P,hprime,hP⟩
  exact ⟨_,hp,hn,htop⟩

/-- Conditional converse to the sufficient obstruction in Desk note 949493. -/
theorem H2_iff_gap (hd : Dickson) : H2 ↔ SemiprimeGap := by
  refine ⟨fun h2 p q hp hq hlt => ?_,gap_implies_H2⟩
  let n := p*(p-1)
  have hp2 := hp.two_le
  have hn : 1 < n := (by decide : 1 < 2*1).trans_le (Nat.mul_le_mul hp2 (by omega))
  have ns : n ≤ p*q := Nat.mul_le_mul_left p (by omega)
  apply interval_from_upper
  by_contra! hgap
  obtain ⟨d,hpos,hcop,equal⟩ := attain_semiprime_length hd hp hq hlt 0
  have nonsingle : ¬IsPrimePow (p*q) := by
    rw [isPrimePow_iff_card_primeFactors_eq_one]
    simp [Nat.primeFactors_mul,hp.ne_zero,hq.ne_zero,hp.primeFactors,hq.primeFactors,hlt.ne]
  obtain ⟨i,hi,ne⟩ := h2 n (p*q) d hn ns hgap nonsingle hpos hcop
  exact ne (equal _ hi)

/-- Under Dickson's conjecture, Wasserman's complete OEIS conjecture is
equivalent to a prime in [p(p-1), pq] for each pair of consecutive primes. -/
theorem wasserman_iff_gap (hd : Dickson) : (type_of% OMA.S_oeis_a113459.main) ↔ SemiprimeGap := by
  refine ⟨fun root p q hp hq hlt => ?_,fun hg =>
    OMA.R_oeis_a113459_R2.main (dickson_implies_H1 hd) (gap_implies_H2 hg)⟩
  let n := p*(p-1)
  have hp2 := hp.two_le
  have hn : 1 < n := (by decide : 1 < 2*1).trans_le (Nat.mul_le_mul hp2 (by omega))
  obtain ⟨d,hpos,_,equal⟩ := attain_semiprime_length hd hp hq hlt 0
  have st : Begins n (p*q) := ⟨Nat.mul_pos hp.pos hq.pos,d,hpos,equal⟩
  have low : a n ≤ p*q := Nat.sInf_le st
  rw [root n hn] at low
  exact interval_from_upper low

end A113459Gaps
#print axioms A113459Gaps.semiprime_length_le
#print axioms A113459Gaps.H2_iff_gap
#print axioms A113459Gaps.wasserman_iff_gap



namespace A113459Gaps
open OMA.S_oeis_a113459

/-- An H2 counterexample forces a single prime-free gap containing n, p² and s,
and in particular the full interval between p² and (p+1)². -/
theorem bad_square_interval {n s d : ℕ} (hn : 1 < n) (hns : n ≤ s)
    (miss : s < leastPrimeGe n) (np : ¬ IsPrimePow s) (hd : 0 < d)
    (cop : s.Coprime d) (equal : ∀ i < n, signature (s+i*d)=signature s) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p+2 ≤ q ∧ s=p*q ∧ n ≤ p*(p-1) ∧
      n+3*p ≤ s ∧ (∀ r ∈ Finset.Icc n s, ¬ r.Prime) ∧
      (∀ r ∈ Finset.Ioo (p^2) ((p+1)^2), ¬ r.Prime) := by
  obtain ⟨a,b,ha,hb,ab,hs⟩ := exceptional_semiprime hn hns miss np hd cop equal
  obtain ⟨p,q,hp,hq,hlt,hpq⟩ : ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p < q ∧ s=p*q := by
    rcases lt_or_gt_of_ne ab with h|h
    · exact ⟨a,b,ha,hb,h,hs⟩
    · exact ⟨b,a,hb,ha,h,hs.trans (mul_comm _ _)⟩
  have empty : ∀ r ∈ Finset.Icc n s, ¬ r.Prime := by
    intro r hr prime
    obtain ⟨lo,hi⟩ := Finset.mem_Icc.mp hr
    have := Nat.sInf_le (s:={x : ℕ | x.Prime ∧ n ≤ x}) ⟨prime,lo⟩
    change leastPrimeGe n ≤ r at this
    omega
  have length := semiprime_length_le hp hq hlt (hpq ▸ cop) (hpq ▸ equal)
  have oddp : p ≠ 2 := by
    rintro rfl
    have n2 : n ≤ 2 := length
    exact empty 2 (Finset.mem_Icc.mpr ⟨n2,by omega⟩) Nat.prime_two
  have p2 := hp.two_le
  have oq : q ≠ 2 := by omega
  obtain ⟨u,hu⟩ := hp.odd_of_ne_two oddp
  obtain ⟨v,hv⟩ := hq.odd_of_ne_two oq
  have step : p+2 ≤ q := by omega
  have stop := Nat.mul_le_mul_left p step
  have sub : p-1+1=p := by omega
  have len : p*(p-1)+p=p*p := by calc
    p*(p-1)+p=p*(p-1+1) := by ring
    _=p*p := by rw [sub]
  refine ⟨p,q,hp,hq,step,hpq,length,by nlinarith,empty,?_⟩
  intro r hr
  obtain ⟨lo,hi⟩ := Finset.mem_Ioo.mp hr
  exact empty _ (Finset.mem_Icc.mpr ⟨by nlinarith,by nlinarith⟩)

end A113459Gaps
#print axioms A113459Gaps.bad_square_interval


namespace A113459Gaps
open OMA.S_oeis_a113459
open OMA.R_oeis_a113459_R2

/-- A start below the next prime forces the forward prime gap to exceed 3√n. -/
theorem short_gap_obstruction {n s : ℕ} (hn : 1 < n) (start : Begins n s)
    (miss : s < leastPrimeGe n) : 9*n < (leastPrimeGe n - n)^2 := by
  obtain ⟨hs,d,hd,equal⟩ := start
  have hns := length_le_start hs hd equal
  obtain ⟨q,hq,hnq,hq2⟩ := Nat.exists_prime_lt_and_le_two_mul n (by omega)
  have least : leastPrimeGe n ≤ q := Nat.sInf_le (s := {z : ℕ | z.Prime ∧ n ≤ z}) ⟨hq,hnq.le⟩
  have np : ¬ IsPrimePow s := by
    intro pp
    obtain ⟨p,k,hp,hk,rfl⟩ := (isPrimePow_nat_iff s).mp pp
    have length := base_bound hp hk.ne' hd equal
    have lp : leastPrimeGe n ≤ p := Nat.sInf_le (s := {z : ℕ | z.Prime ∧ n ≤ z}) ⟨hp,length⟩
    have divisor := Nat.le_of_dvd (pow_pos hp.pos k) (dvd_pow_self p hk.ne')
    omega
  have cop := step_coprime hs hd (show s < 2*n by omega) equal
  obtain ⟨p,_,_,_,_,_,length,gap,_,_⟩ := bad_square_interval hn hns miss np hd cop equal
  have h := length.trans (Nat.mul_le_mul_left p (show p-1 ≤ p by omega))
  have g : 3*p < leastPrimeGe n - n := by omega
  have sq := Nat.mul_self_lt_mul_self g
  nlinarith
end A113459Gaps
#print axioms A113459Gaps.short_gap_obstruction
