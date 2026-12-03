import ThirdPrime

namespace DivisorDecimalScreen

open OMA.S_oeis_a276465 Finset

/-- The window changes only at a cofactor times a power of ten. -/
def window (width x : ℕ) (Q : Finset ℕ) : ZMod (10 ^ width) :=
  ∑ q ∈ Q.filter (· ≤ x),
    (10 : ZMod (10 ^ width)) ^ (width - (Nat.digits 10 (x / q)).length) * (q : ZMod (10 ^ width))⁻¹

private theorem divisor_length (k d : ℕ) (hd : 10 ^ k ≤ d) :
    (Nat.digits 10 d).length = k + (Nat.digits 10 (d / 10 ^ k)).length := by
  let L := (Nat.digits 10 (d / 10 ^ k)).length
  have Bpos : 0 < (10 : ℕ) ^ k := by positivity
  have hdpos : 0 < d / 10 ^ k := (Nat.one_le_div_iff Bpos).mpr hd
  have hL : 0 < L := List.length_pos_iff.mpr (by
    intro he
    have := congrArg (Nat.ofDigits 10) he
    rw [Nat.ofDigits_digits] at this
    exact hdpos.ne' this)
  have hlo : 10 ^ (L - 1) ≤ d / 10 ^ k := by
    apply (Nat.lt_digits_length_iff (by decide : 1 < 10) _).mp
    omega
  have hhi : d / 10 ^ k < 10 ^ L :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) _).mp le_rfl
  have lo : 10 ^ (k + L - 1) ≤ d := by
    rw [show k + L - 1 = k + (L - 1) by omega, pow_add, mul_comm]
    exact (Nat.le_div_iff_mul_le Bpos).mp hlo
  have hi : d < 10 ^ (k + L) := by
    rw [pow_add, mul_comm]
    exact (Nat.div_lt_iff_lt_mul Bpos).mp hhi
  have hdlo := (Nat.lt_digits_length_iff (by decide : 1 < 10) d).mpr lo
  have hdhi := (Nat.digits_length_le_iff (by decide : 1 < 10) d).mpr hi
  omega

theorem window_zero {width n k : ℕ} (hn : 0 < n) (cop : n.Coprime 10)
    (hi : n < 10 ^ (k + width)) (h : ∃ z : ℤ, S n = z)
    (Q : Finset ℕ) (hQ : ∀ q : ℕ, q ∈ Q ↔ (0 < q ∧ q < 10 ^ width ∧ q ∣ n)) :
    window width (n / 10 ^ k) Q = 0 := by
  let M := 10 ^ width
  let B := 10 ^ k
  let x := n / B
  have Bpos : 0 < B := by dsimp [B]; positivity
  have hxlt : x < M := by
    apply (Nat.div_lt_iff_lt_mul Bpos).mpr
    simpa [B, M, pow_add, mul_comm] using hi
  let D := n.divisors.filter (fun d => B ≤ d)
  let weight (d : ℕ) := d * 10 ^ (k + width - (Nat.digits 10 d).length)
  have wi (d : ℕ) (hd : B ≤ d) :
      10 ^ (k + width - (Nat.digits 10 d).length) =
        10 ^ (width - (Nat.digits 10 (d/B)).length) := by
    dsimp [B] at hd ⊢
    rw [divisor_length k d hd]
    congr 1
    omega
  have hdvd : M ∣ ∑ d ∈ D, weight d := by
    by_cases hz : k + width = 0
    · have hzero : width = 0 := by omega
      simp [M, hzero]
    · obtain ⟨l, hl⟩ : ∃ l, k + width = l + 1 := ⟨k+width-1, by omega⟩
      have hh := pow_ten_dvd_large_scaled_divisors (t := width) (k := l) (by rwa [← hl]) (by omega) h
      have hk : l + 1 - width = k := by omega
      simpa [D, weight, B, M, ← hl, hk, show k + width - width = k by omega] using hh
  have quot_mem (d : ℕ) (hd : d ∈ D) : n/d ∈ Q.filter (· ≤ x) := by
    obtain ⟨hd, hdB⟩ := Finset.mem_filter.mp hd
    have hdn := (Nat.mem_divisors.mp hd).1
    have hqpos : 0 < n/d := Nat.div_pos (Nat.le_of_dvd hn hdn) (Nat.pos_of_dvd_of_pos hdn hn)
    have hqx : n/d ≤ x := Nat.div_le_div_left hdB Bpos
    exact Finset.mem_filter.mpr ⟨(hQ _).mpr ⟨hqpos, hqx.trans_lt hxlt, Nat.div_dvd_of_dvd hdn⟩, hqx⟩
  have sum_map : (∑ d ∈ D, (weight d : ZMod M)) =
      ∑ q ∈ Q.filter (· ≤ x),
        (n : ZMod M) *
          ((10 : ZMod M) ^ (width - (Nat.digits 10 (x/q)).length) * (q : ZMod M)⁻¹) := by
    apply Finset.sum_bij (fun d _ => n/d) quot_mem
    · intro d hd e he eq
      have hd' := (Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1
      have he' := (Nat.mem_divisors.mp (Finset.mem_filter.mp he).1).1
      rw [← Nat.div_div_self hd' hn.ne', ← Nat.div_div_self he' hn.ne', eq]
    · intro q hq
      obtain ⟨hq, hqx⟩ := Finset.mem_filter.mp hq
      obtain ⟨qpos, _, hqd⟩ := (hQ q).mp hq
      have eq := Nat.div_mul_cancel hqd
      refine ⟨n/q, Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr
        ⟨Nat.div_dvd_of_dvd hqd, hn.ne'⟩, ?_⟩, Nat.div_div_self hqd hn.ne'⟩
      apply Nat.le_of_mul_le_mul_right _ qpos
      rw [eq]
      simpa only [Nat.mul_comm B q] using (Nat.le_div_iff_mul_le Bpos).mp hqx
    · intro d hd
      obtain ⟨hd', hdB⟩ := Finset.mem_filter.mp hd
      have hdn := (Nat.mem_divisors.mp hd').1
      let q := n/d
      have hqd : q ∣ n := Nat.div_dvd_of_dvd hdn
      have he : x/q = d/B := by
        dsimp [x]
        rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.div_div_eq_div_mul]
        exact congrArg (· / B) (Nat.div_div_self hdn hn.ne')
      have hcast := congrArg (fun z : ℕ => (z : ZMod M)) (Nat.div_mul_cancel hdn)
      push_cast at hcast
      have hunit : IsUnit (q : ZMod M) := (ZMod.isUnit_iff_coprime _ _).mpr
        ((cop.of_dvd_left hqd).pow_right width)
      have hi := ZMod.mul_inv_of_unit (q : ZMod M) hunit
      change ((d * 10 ^ (k + width - (Nat.digits 10 d).length) : ℕ) : ZMod M) = _
      rw [wi d hdB, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, he, ← hcast]
      calc
        _ = (d : ZMod M) * (10 : ZMod M) ^ (width - (Nat.digits 10 (d/B)).length) *
              (q * (q : ZMod M)⁻¹) := by rw [hi, mul_one]
        _ = _ := by ring
  have hz : (∑ d ∈ D, (weight d : ZMod M)) = 0 := by
    rw [← Nat.cast_sum]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr hdvd
  rw [sum_map, ← Finset.mul_sum] at hz
  have hu := (ZMod.isUnit_iff_coprime _ _).mpr (cop.pow_right width)
  exact hu.mul_left_cancel (by simpa [window, M, x] using hz)

private def floorPoint (width : ℕ) : ℕ := 9 * 10 ^ (width - 1)

private def breakpoints (width : ℕ) (Q : Finset ℕ) : Finset ℕ :=
  insert (floorPoint width) (((Q ×ˢ range width).image (fun (q,j) => q * 10^j)).filter
    (fun x => floorPoint width ≤ x ∧ x < 10 ^ width))

private theorem exists_window_breakpoint {width x : ℕ} (hw : 0 < width)
    (hx : floorPoint width ≤ x) (hhi : x < 10 ^ width)
    (Q : Finset ℕ) (hQ : ∀ q ∈ Q, 0 < q) :
    ∃ y ∈ breakpoints width Q, window width x Q = window width y Q := by
  let E := (breakpoints width Q).filter (· ≤ x)
  have hlo : floorPoint width ∈ E :=
    Finset.mem_filter.mpr ⟨mem_insert_self _ _, hx⟩
  let y := E.max' ⟨_, hlo⟩
  have hy : y ∈ E := Finset.max'_mem _ _
  have hymax (v : ℕ) (hv : v ∈ E) : v ≤ y := Finset.le_max' _ _ hv
  obtain ⟨hyE, hyx⟩ := Finset.mem_filter.mp hy
  have hylead := hymax _ hlo
  have reach (q j : ℕ) (hq : q ∈ Q) (hj : j < width) (h : q * 10 ^ j ≤ x) :
      q * 10 ^ j ≤ y := by
    by_cases hsmall : q * 10 ^ j < floorPoint width
    · exact hsmall.le.trans hylead
    apply hymax
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_insert_of_mem ?_, h⟩
    exact Finset.mem_filter.mpr
      ⟨mem_image.mpr ⟨(q,j), mem_product.mpr ⟨hq, mem_range.mpr hj⟩, rfl⟩,
        Nat.le_of_not_gt hsmall, h.trans_lt hhi⟩
  have active : Q.filter (· ≤ x) = Q.filter (· ≤ y) := by
    ext q
    simp only [mem_filter]
    constructor
    · rintro ⟨hq, hqx⟩
      exact ⟨hq, by simpa using reach q 0 hq hw (by simpa using hqx)⟩
    · rintro ⟨hq, hqy⟩
      exact ⟨hq, hqy.trans hyx⟩
  refine ⟨y, hyE, ?_⟩
  unfold window
  conv_lhs => rw [active]
  apply Finset.sum_congr rfl
  intro q hq
  obtain ⟨hq, hqy⟩ := Finset.mem_filter.mp hq
  let L := (Nat.digits 10 (x/q)).length
  have qpos := hQ q hq
  have hL : 0 < L := by
    rw [List.length_pos_iff]
    intro he
    have := congrArg (Nat.ofDigits 10) he
    rw [Nat.ofDigits_digits] at this
    exact (Nat.div_pos (hqy.trans hyx) qpos).ne' this
  have Lw : L ≤ width :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) _).mpr
      ((Nat.div_le_self _ _).trans_lt hhi)
  have hlow : 10^(L-1) ≤ x/q := by
    apply (Nat.lt_digits_length_iff (by decide : 1 < 10) _).mp
    omega
  have hnext : q * 10 ^ (L - 1) ≤ y := reach q (L-1) hq (by omega)
    (by simpa [mul_comm] using (Nat.le_div_iff_mul_le qpos).mp hlow)
  have hly : L ≤ (Nat.digits 10 (y/q)).length := by
    have hlog := (Nat.lt_digits_length_iff (by decide : 1 < 10) (y/q)).mpr
      ((Nat.le_div_iff_mul_le qpos).mpr (by simpa [mul_comm] using hnext))
    omega
  have hyl : (Nat.digits 10 (y/q)).length ≤ L :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) _).mpr
      ((Nat.div_le_div_right hyx).trans_lt
        ((Nat.digits_length_le_iff (by decide : 1 < 10) _).mp le_rfl))
  rw [le_antisymm hyl hly]

private def supportWords (width p a b c : ℕ) : Finset ℕ :=
  ((((range (a+1) ×ˢ range (b+1)) ×ˢ range (c+1)).image
      (fun ((i,j),k) => 3^i * 7^j * p^k))).filter (· < 10^width)

private def windowPasses (width p a b c : ℕ) : Prop :=
  let Q := supportWords width p a b c
  ∃ x ∈ breakpoints width Q, window width x Q = 0

private instance (width p a b c : ℕ) : Decidable (windowPasses width p a b c) :=
  inferInstanceAs (Decidable (∃ x ∈ breakpoints width (supportWords width p a b c),
    window width x (supportWords width p a b c) = 0))

private def primesAfter3 : Finset ℕ :=
  {11, 79, 101, 131, 151, 181, 191, 211, 241, 251, 271, 281, 311, 331, 401, 421, 431,
    461, 491, 521, 541, 571, 601, 631, 641, 661, 691, 701, 751, 761, 811, 821, 881, 911,
    941, 971, 991}

private def primesAfter4 : Finset ℕ :=
  {79, 311, 461, 541, 571, 641, 661, 751, 761, 971}

private def primesAfter5 : Finset ℕ := {461, 641}

private def primesAfter6 : Finset ℕ := {641}

private def bounds (width p : ℕ) :=
  (Nat.log 3 (10^width - 1), Nat.log 7 (10^width - 1), Nat.log p (10^width - 1))

private def certifies (width p : ℕ) (next : Finset ℕ) : Prop :=
  let (A,B,C) := bounds width p
  ∀ a : Fin (A+1), ∀ b : Fin (B+1), ∀ c : Fin (C+1),
    2 ≤ a.val → 1 ≤ b.val → 1 ≤ c.val →
    windowPasses width p a b c → p ∈ next ∧ 10^width ≤ 3^a.val * 7^b.val * p^c.val

private instance (width p : ℕ) (next : Finset ℕ) : Decidable (certifies width p next) := by
  unfold certifies
  infer_instance

/-- Finite residue obligations for the four-prime bound. -/
structure FourthPrimeCertificates : Prop where
  width3 : ∀ p : Fin 1000, 11 ≤ p.val → p.val.Prime → certifies 3 p primesAfter3
  width4 : ∀ p ∈ primesAfter3, certifies 4 p primesAfter4
  width5 : ∀ p ∈ primesAfter4, certifies 5 p primesAfter5
  width6 : ∀ p ∈ primesAfter5, certifies 6 p primesAfter6
  width7 : certifies 7 641 ∅

private theorem supported_factorization {q p : ℕ} (qn : q ≠ 0)
    (hp3 : p ≠ 3) (hp7 : p ≠ 7)
    (h : ∀ r ∈ q.primeFactors, r = 3 ∨ r = 7 ∨ r = p) :
    q = 3 ^ q.factorization 3 * 7 ^ q.factorization 7 * p ^ q.factorization p := by
  have sub : q.primeFactors ⊆ ({3, 7, p} : Finset ℕ) := by
    intro r hr
    rcases h r hr with rfl | rfl | rfl <;> simp
  calc
    q = ∏ r ∈ q.primeFactors, r ^ q.factorization r :=
      Nat.prod_primeFactors_pow_factorization qn
    _ = ∏ r ∈ ({3, 7, p} : Finset ℕ), r ^ q.factorization r := by
      apply Finset.prod_subset sub
      intro r _ hr
      rw [Finsupp.notMem_support_iff.mp hr, pow_zero]
    _ = _ := by
      simp [Finset.prod_insert, Ne.symm hp3, Ne.symm hp7, mul_assoc]

private theorem use_certificate {n p width : ℕ} {next : Finset ℕ}
    (hn : 0 < n) (cop : n.Coprime 10) (h : ∃ z : ℤ, S n = z)
    (hp : p.Prime) (hp3 : p ≠ 3) (hp7 : p ≠ 7) (hpn : p ∣ n) (hpw : p < 10^width)
    (hw : 3 ≤ width) (size : 10^(width-1) ≤ n)
    (support : ∀ r, r.Prime → r < 10^width → r ∣ n → r = 3 ∨ r = 7 ∨ r = p)
    (cert : certifies width p next) :
    p ∈ next ∧ 10^width ≤ n := by
  let l := Nat.log 10 n
  have hlo : 10 ^ l ≤ n := Nat.pow_log_le_self _ hn.ne'
  have hhi : n < 10 ^ (l + 1) := Nat.lt_pow_succ_log_self (by decide) _
  obtain ⟨lead, dvd63⟩ := leading_nine_and_dvd_63 hlo hhi cop h
  have hwl : width - 1 ≤ l := Nat.le_log_of_pow_le (by decide) size
  let k := l + 1 - width
  have hkw : k + width = l + 1 := by dsimp [k]; omega
  let x := n / 10^k
  have powpos : 0 < (10 : ℕ)^k := by positivity
  have hx : floorPoint width ≤ x := by
    apply (Nat.le_div_iff_mul_le powpos).mpr
    rw [floorPoint, mul_assoc, ← pow_add, show width - 1 + k = l by omega]
    exact lead
  have hxhi : x < 10^width := by
    apply (Nat.div_lt_iff_lt_mul powpos).mpr
    rw [← pow_add, Nat.add_comm width, hkw]
    exact hhi
  let A := Nat.log 3 (10^width - 1)
  let B := Nat.log 7 (10^width - 1)
  let C := Nat.log p (10^width - 1)
  let a := min (n.factorization 3) A
  let b := min (n.factorization 7) B
  let c := min (n.factorization p) C
  let Q := supportWords width p a b c
  have hM : 1000 ≤ 10^width := Nat.pow_le_pow_right (by decide : 0 < (10 : ℕ)) hw
  have hA : 2 ≤ A := Nat.le_log_of_pow_le (by decide) (by omega)
  have hB : 1 ≤ B := Nat.le_log_of_pow_le (by decide) (by omega)
  have hC : 1 ≤ C := Nat.le_log_of_pow_le hp.one_lt (by simpa using Nat.le_sub_one_of_lt hpw)
  have fa : 2 ≤ a := le_min
    ((Nat.prime_three.pow_dvd_iff_le_factorization hn.ne').mp ((by decide : 3^2 ∣ 63).trans dvd63)) hA
  have fb : 1 ≤ b := le_min
    ((Nat.prime_seven.pow_dvd_iff_le_factorization hn.ne').mp ((by decide : 7^1 ∣ 63).trans dvd63)) hB
  have fc : 1 ≤ c := le_min ((hp.dvd_iff_one_le_factorization hn.ne').mp hpn) hC
  have combine {i j r : ℕ} (ha : i ≤ a) (hb : j ≤ b) (hc : r ≤ c) :
      3^i * 7^j * p^r ∣ n := by
    have d3 := (Nat.prime_three.pow_dvd_iff_le_factorization hn.ne').mpr (ha.trans (min_le_left _ _))
    have d7 := (Nat.prime_seven.pow_dvd_iff_le_factorization hn.ne').mpr (hb.trans (min_le_left _ _))
    have dp := (hp.pow_dvd_iff_le_factorization hn.ne').mpr (hc.trans (min_le_left _ _))
    have c37 := Nat.coprime_pow_primes i j Nat.prime_three Nat.prime_seven (by decide)
    have c3p := Nat.coprime_pow_primes i r Nat.prime_three hp (Ne.symm hp3)
    have c7p := Nat.coprime_pow_primes j r Nat.prime_seven hp (Ne.symm hp7)
    exact (c3p.mul_left c7p).mul_dvd_of_dvd_of_dvd (c37.mul_dvd_of_dvd_of_dvd d3 d7) dp
  have hQ (q : ℕ) : q ∈ Q ↔ (0 < q ∧ q < 10^width ∧ q ∣ n) := by
    constructor
    · intro hmem
      obtain ⟨hform, hlt⟩ := Finset.mem_filter.mp hmem
      obtain ⟨⟨⟨i,j⟩,r⟩, ht, rfl⟩ := Finset.mem_image.mp hform
      simp only [mem_product, mem_range] at ht
      have hpp := hp.pos
      exact ⟨by positivity, hlt, combine (by omega) (by omega) (by omega)⟩
    · rintro ⟨qpos, qlt, qdn⟩
      have hform := supported_factorization qpos.ne' hp3 hp7 (fun r hr =>
        support r (Nat.prime_of_mem_primeFactors hr)
          ((Nat.le_of_dvd qpos (Nat.dvd_of_mem_primeFactors hr)).trans_lt qlt)
          ((Nat.dvd_of_mem_primeFactors hr).trans qdn))
      have cap {r : ℕ} (hr : r.Prime) :
          q.factorization r ≤ min (n.factorization r) (Nat.log r (10^width-1)) := by
        have hrd := (Nat.ordProj_dvd q r)
        exact le_min ((hr.pow_dvd_iff_le_factorization hn.ne').mp (hrd.trans qdn))
          (Nat.le_log_of_pow_le hr.one_lt
            ((Nat.le_of_dvd qpos hrd).trans (Nat.le_sub_one_of_lt qlt)))
      exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
        ⟨((q.factorization 3, q.factorization 7), q.factorization p), by
          simp only [mem_product, mem_range, Nat.lt_succ_iff]
          exact ⟨⟨cap Nat.prime_three, cap Nat.prime_seven⟩, cap hp⟩, hform.symm⟩, qlt⟩
  have zero := window_zero hn cop (by rwa [hkw]) h Q hQ
  obtain ⟨y, hy, he⟩ := exists_window_breakpoint (by omega : 0 < width)
    hx hxhi Q (fun q hq => ((hQ q).mp hq).1)
  have pass : windowPasses width p a b c := ⟨y, hy, he.symm.trans zero⟩
  change ∀ (i : Fin (A+1)) (j : Fin (B+1)) (r : Fin (C+1)),
    2 ≤ i.val → 1 ≤ j.val → 1 ≤ r.val →
    windowPasses width p i j r → p ∈ next ∧
      10^width ≤ 3^i.val * 7^j.val * p^r.val at cert
  have hcert := cert ⟨a, Nat.lt_succ_of_le (min_le_right _ _)⟩
    ⟨b, Nat.lt_succ_of_le (min_le_right _ _)⟩ ⟨c, Nat.lt_succ_of_le (min_le_right _ _)⟩
    fa fb fc pass
  exact ⟨hcert.1, hcert.2.trans (Nat.le_of_dvd hn (combine le_rfl le_rfl le_rfl))⟩

/-- Every integral example coprime to ten has a fourth prime divisor below ten million. -/
theorem fourth_prime_lt_10000000 (certificates : FourthPrimeCertificates) {n : ℕ} (hn : 0 < n) (cop : n.Coprime 10)
    (h : ∃ z : ℤ, S n = z) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p < 1000 ∧ q < 10000000 ∧ p ∣ n ∧ q ∣ n ∧
      p ≠ 3 ∧ p ≠ 7 ∧ q ≠ 3 ∧ q ≠ 7 ∧ q ≠ p := by
  obtain ⟨p, pp, psmall, pn, p3, p7⟩ := third_prime_lt_1000 hn cop h
  by_contra! hno
  have support (width : ℕ) (hw : width ≤ 7) (r : ℕ)
      (rp : r.Prime) (rsmall : r < 10^width) (rn : r ∣ n) :
      r = 3 ∨ r = 7 ∨ r = p := by
    by_contra! hbad
    exact hbad.2.2 (hno p r pp rp psmall
      (rsmall.trans_le (Nat.pow_le_pow_right (by decide : 0 < (10 : ℕ)) hw))
      pn rn p3 p7 hbad.1 hbad.2.1)
  have p11 : 11 ≤ p := by
    by_contra! hsmall
    have hcop := cop.of_dvd_left pn
    have check : ∀ q : Fin 11, q.val.Prime → q.val.Coprime 10 → q.val = 3 ∨ q.val = 7 :=
      by decide
    exact (check ⟨p, hsmall⟩ pp hcop).elim p3 p7
  have d63 : 63 ∣ n := by
    exact (leading_nine_and_dvd_63 (k := Nat.log 10 n)
      (Nat.pow_log_le_self _ hn.ne') (Nat.lt_pow_succ_log_self (by decide) _) cop h).2
  have hc : p.Coprime 63 := by
    refine pp.coprime_iff_not_dvd.mpr ?_
    intro hd
    have ple := Nat.le_of_dvd (by decide : 0 < 63) hd
    have check : ∀ r : Fin 64, r.val.Prime → r.val ∣ 63 → r.val = 3 ∨ r.val = 7 := by decide
    exact (check ⟨p, by omega⟩ pp hd).elim p3 p7
  have n100 : 10^(3-1) ≤ n := by
    have bound := Nat.le_of_dvd hn (hc.mul_dvd_of_dvd_of_dvd pn d63)
    omega
  have p4 : p < 10^4 := psmall.trans (by decide)
  have p5 : p < 10^5 := psmall.trans (by decide)
  have p6 : p < 10^6 := psmall.trans (by decide)
  have p7b : p < 10^7 := psmall.trans (by decide)
  obtain ⟨hp3, n3⟩ := use_certificate hn cop h pp p3 p7 pn psmall (by decide) n100
    (support 3 (by decide)) (certificates.width3 ⟨p, psmall⟩ p11 pp)
  obtain ⟨hp4, n4⟩ := use_certificate hn cop h pp p3 p7 pn p4 (by decide) n3
    (support 4 (by decide)) (certificates.width4 p hp3)
  obtain ⟨hp5, n5⟩ := use_certificate hn cop h pp p3 p7 pn p5 (by decide) n4
    (support 5 (by decide)) (certificates.width5 p hp4)
  obtain ⟨hp6, n6⟩ := use_certificate hn cop h pp p3 p7 pn p6 (by decide) n5
    (support 6 (by decide)) (certificates.width6 p hp5)
  have hp641 : p = 641 := by simpa [primesAfter6] using hp6
  subst p
  exact Finset.notMem_empty _ (use_certificate hn cop h pp p3 p7 pn p7b (by decide) n6
    (support 7 (by decide)) certificates.width7).1

#print axioms fourth_prime_lt_10000000

end DivisorDecimalScreen
