import OMAReductions.R_oeis_a349093_R1
import Mathlib
/-!
A349093.R1.H1. A common threshold requires two distinct critical prime powers
A and B in consecutive integers. For n=A*x and n+1=B*y, the product x*y
divides P(m)/(A*B). Enumerate divisors on the side with the larger critical
power, carrying the unique congruence class of its remaining cofactor modulo
the other power. As soon as that progression is short, test it directly.
The bounds on the remaining product and on n eliminate empty progressions.
Each factorization row, modular inverse, and final divisibility check is
validated by Lean's kernel.

Credit: @PianothShaveck (Codex). @perturbedmuffin proved the reduction,
the critical-power criterion and the coarse factorial bound, and reported
an independent divisor enumeration in desk note 571777 and its follow-up.
-/

open OMA.S_oeis_a349093

-- Each row contains an exact prime-power factor and the inverses of its
-- admissible divisors modulo the critical power on the opposite side.
private structure Layer where
  p : ℕ
  e : ℕ
  rest : ℕ
  choices : List (ℕ × ℕ)
deriving Repr

private def valid (b : ℕ) : ℕ → List Layer → Bool
  | _, [] => true
  | r, h :: tail => decide (h.p.Prime ∧ r = h.p ^ h.e * h.rest) &&
    (List.range (h.e + 1)).all (fun j => !decide (b.Coprime (h.p ^ j)) ||
      h.choices.any (fun w => decide (w.1 = h.p^j ∧ w.1*w.2 % b = 1 % b))) &&
    valid b h.rest tail

private def walk (ok : ℕ → Bool) (bound b : ℕ) : List Layer → ℕ → ℕ → ℕ → Bool
  | rows, f, r, s =>
    let lim := min (bound / f) r
    if lim < s then true else
    if lim / b ≤ 8 || rows.isEmpty then
      (List.range ((lim-s)/b+1)).all fun i => ok (f*(s+b*i))
    else match rows with
      | [] => false
      | h :: tail => h.choices.all fun w => walk ok bound b tail (f*w.1) h.rest (s*w.2 % b)

private theorem walk_sound {ok : ℕ → Bool} {bound b : ℕ}
    (rows : List Layer) {f r s t : ℕ} (hf : 0 < f) (hr : 0 < r)
    (ht : 0 < t) (hd : t ∣ r) (hc : f*t ≤ bound)
    (hco : b.Coprime t) (hs : t % b = s) (hv : valid b r rows = true)
    (hw : walk ok bound b rows f r s = true) : ok (f*t) = true := by
  induction rows generalizing r s f t with
  | nil | cons h tail ih =>
    all_goals
      have htlim : t ≤ min (bound / f) r :=
        le_min ((Nat.le_div_iff_mul_le hf).mpr (by simpa [Nat.mul_comm] using hc)) (Nat.le_of_dvd hr hd)
      have hsle : s ≤ t := hs ▸ Nat.mod_le _ _
      rw [walk, if_neg (by omega)] at hw
      split_ifs at hw with hshort
      · have htq : t/b ≤ (min (bound/f) r - s) / b := by
          by_cases hb : b = 0
          · simp [hb]
          · apply (Nat.le_div_iff_mul_le (by omega : 0 < b)).mpr
            have heq := Nat.mod_add_div t b
            rw [hs, mul_comm b] at heq
            omega
        have htest := List.all_eq_true.mp hw (t/b) (List.mem_range.mpr (Nat.lt_succ_of_le htq))
        have heq : s + b*(t/b) = t := hs ▸ Nat.mod_add_div t b
        simpa [heq] using htest
    all_goals first
    | contradiction
    | obtain ⟨hrow,hrest⟩ := Bool.and_eq_true_iff.mp hv
      obtain ⟨hbase,hchoices⟩ := Bool.and_eq_true_iff.mp hrow
      obtain ⟨hp,he⟩ : h.p.Prime ∧ r = h.p^h.e*h.rest := of_decide_eq_true hbase
      obtain ⟨a,z,ha,hz,rfl⟩ := Nat.dvd_mul.mp (he ▸ hd)
      obtain ⟨j,hj,rfl⟩ := (Nat.dvd_prime_pow hp).mp ha
      have hca := Nat.Coprime.of_dvd_right (dvd_mul_right (h.p^j) z) hco
      have hh := List.all_eq_true.mp hchoices j (List.mem_range.mpr (Nat.lt_succ_of_le hj))
      have hdec : decide (b.Coprime (h.p^j)) = true := decide_eq_true hca
      rw [hdec] at hh
      change h.choices.any _ = true at hh
      rw [List.any_eq_true] at hh
      obtain ⟨w,hm,hw'⟩ := hh
      obtain ⟨hdw,hi⟩ : w.1 = h.p^j ∧ w.1*w.2 % b = 1 % b := of_decide_eq_true hw'
      have hi' : h.p^j*w.2 ≡ 1 [MOD b] := hdw ▸ hi
      have hres : z % b = s*w.2 % b := by
        have hmul := hi'.mul_left z
        rw [mul_one] at hmul
        calc z % b = (z*(h.p^j*w.2)) % b := hmul.symm
             _ = ((h.p^j*z)*w.2) % b := by ring_nf
             _ = s*w.2 % b := by rw [← hs, Nat.mod_mul_mod]
      have hgo := List.all_eq_true.mp hw w hm
      rw [hdw] at hgo
      simpa only [Nat.mul_assoc] using ih (Nat.mul_pos hf (pow_pos hp.pos j))
        (Nat.pos_of_mul_pos_left (he ▸ hr)) (Nat.pos_of_mul_pos_left ht) hz
        (by simpa [Nat.mul_assoc] using hc) (Nat.Coprime.of_dvd_right (dvd_mul_left z _) hco)
        hres hrest hgo

private def verified (ok : ℕ → Bool) (bound b res f r s : ℕ) (rows : List Layer) :=
  decide (s < b ∧ f*s % b = res % b) && valid b r rows && walk ok bound b rows f r s

private theorem verified_sound {ok : ℕ → Bool} {bound b res f r s t : ℕ}
    (rows : List Layer) (hf : 0 < f) (hr : 0 < r) (ht : 0 < t) (hd : t ∣ r)
    (hc : f*t ≤ bound) (co : b.Coprime (f*t)) (hm : f*t ≡ res [MOD b])
    (cert : verified ok bound b res f r s rows = true) : ok (f*t) = true := by
  obtain ⟨header,hw⟩ := Bool.and_eq_true_iff.mp cert
  obtain ⟨htest,hv⟩ := Bool.and_eq_true_iff.mp header
  obtain ⟨hs,hi⟩ : s < b ∧ f*s % b = res % b := of_decide_eq_true htest
  have hfco := Nat.Coprime.of_dvd_right (dvd_mul_right f t) co
  have hres : t ≡ s [MOD b] := Nat.ModEq.cancel_left_of_coprime hfco (hm.trans (show f*s ≡ res [MOD b] from hi).symm)
  exact walk_sound rows hf hr ht hd hc (Nat.Coprime.of_dvd_right (dvd_mul_left t f) co)
    (Eq.trans hres (Nat.mod_eq_of_lt hs)) hv hw

private def pairCheck (P A B s : ℕ) (rows : List Layer) : Bool :=
  let bound := min (10^24) (P.sqrt+1)
  if A > bound || B > bound || P % (A*B) ≠ 0 then true else
  let r := P/(A*B)
  if A > B then verified (fun x => decide (¬ x*(x+1) ∣ P)) bound B (B-1) A r s rows
  else verified (fun y => decide (¬ (y-1)*y ∣ P)) bound A 1 B r s rows

private theorem pair_sound {n P A B s : ℕ} {rows : List Layer} (hn : 0 < n) (hnc : n+1 ≤ 10^24)
    (hP : 0 < P) (ha : 0 < A) (hb : 0 < B) (had : A ∣ n) (hbd : B ∣ n+1)
    (good : pairCheck P A B s rows = true) : ¬ n*(n+1) ∣ P := by
  intro hnprod
  have hnP := Nat.le_of_dvd hP hnprod
  have hsqrt : n ≤ P.sqrt := Nat.le_sqrt.mpr (by nlinarith)
  let bound := min (10^24) (P.sqrt+1)
  have hc : n+1 ≤ bound := le_min hnc (by omega)
  have hae : A ≤ n := Nat.le_of_dvd hn had
  have hbe : B ≤ n+1 := Nat.le_of_dvd (by omega) hbd
  have hab := (Nat.mul_dvd_mul had hbd).trans hnprod
  have hmod := Nat.mod_eq_zero_of_dvd hab
  unfold pairCheck at good
  dsimp only at good
  rw [if_neg (by simp only [Bool.or_eq_true, decide_eq_true_eq]; omega)] at good
  let R := P / (A*B)
  obtain ⟨x,hx⟩ := had
  obtain ⟨y,hy⟩ := hbd
  have hxy : x*y ∣ R := Nat.dvd_div_of_mul_dvd (show (A*B)*(x*y) ∣ P by
    convert hnprod using 1; rw [hy,hx]; ring)
  have hR : 0 < R := Nat.div_pos (Nat.le_of_dvd hP hab) (Nat.mul_pos ha hb)
  have cop : n.Coprime (n+1) := by simp
  by_cases order : A > B
  · rw [if_pos order] at good
    have H := @verified_sound (fun w => decide (¬ w*(w+1) ∣ P)) bound B (B-1) A R s x rows
      ha hR (Nat.pos_of_mul_pos_left (hx ▸ hn)) ((dvd_mul_right x y).trans hxy)
      (by rw [← hx]; omega) (by rw [← hx]; exact Nat.Coprime.of_dvd_left ⟨y,hy⟩ cop.symm)
    have hmode : n ≡ B-1 [MOD B] := by
      apply Nat.ModEq.add_right_cancel' 1
      rw [Nat.sub_add_cancel hb]
      exact (Nat.modEq_zero_iff_dvd.mpr ⟨y,hy⟩).trans (Nat.modEq_zero_iff_dvd.mpr (dvd_refl B)).symm
    exact (of_decide_eq_true (H (hx ▸ hmode) good)) (hx ▸ hnprod)
  · rw [if_neg order] at good
    have H := @verified_sound (fun w => decide (¬ (w-1)*w ∣ P)) bound A 1 B R s y rows
      hb hR (Nat.pos_of_mul_pos_left (show 0 < B*y by rw [← hy]; omega)) ((dvd_mul_left y x).trans hxy)
      (hy ▸ hc) (by rw [← hy]; exact Nat.Coprime.of_dvd_left ⟨x,hx⟩ cop)
    have hm : n+1 ≡ 1 [MOD A] := (Nat.modEq_zero_iff_dvd.mpr ⟨x,hx⟩).add_right 1
    have hz := of_decide_eq_true (H (hy ▸ hm) good)
    rw [← hy] at hz
    exact hz (by simpa using hnprod)


private def Claim (m p q : ℕ) : Prop := ∀ n : ℕ, 1 ≤ n → n+1 ≤ 10^24 →
    p^((m-1).factorial.factorization p) ∣ n →
    q^((m-1).factorial.factorization q) ∣ n+1 →
    ¬ n*(n+1) ∣ P m

private theorem certificate {m p q V A B s : ℕ} {rows : List Layer}
    (hv : P m = V) (ha : p^((m-1).factorial.factorization p) = A)
    (hb : q^((m-1).factorial.factorization q) = B)
    (pos : 0 < A ∧ 0 < B) (cert : pairCheck V A B s rows = true) : Claim m p q := by
  intro n hn hc hd he
  rw [ha] at hd
  rw [hb] at he
  rw [hv]
  have hpos : 0 < P m := Finset.prod_pos fun i hi => (Finset.mem_Icc.mp (Finset.mem_filter.mp hi).1).1
  exact pair_sound hn hc (hv ▸ hpos) pos.1 pos.2 hd he cert

private theorem exponent_lower {n p : ℕ} (hp : p.Prime) : n/p ≤ n.factorial.factorization p := by
  have h := Nat.factorization_le_factorization_of_dvd_right (a := p)
    (Nat.factorial_dvd_factorial (Nat.mul_div_le n p))
    (Nat.factorial_ne_zero _) (Nat.factorial_ne_zero _)
  rw [Nat.factorization_factorial_mul hp] at h
  omega

private abbrev Triple := ℕ × ℕ × ℕ
private def covers (known : List Triple) (m : ℕ) : Bool :=
  let ps := m.primeFactorsList
  ps.all fun p => ps.all fun q => p == q ||
    decide (p^((m-1)/p) > 10^24) || decide (q^((m-1)/q) > 10^24) || known.contains (m,p,q)

private theorem covers_sound {m n p q : ℕ} (known : List Triple) (hm : 1 < m)
    (hn : 0 < n) (hnc : n+1 ≤ 10^24) (hp : p.Prime) (hq : q.Prime) (hne : p ≠ q)
    (hdp : p ∣ m) (hdq : q ∣ m) (hap : p^((m-1).factorial.factorization p) ∣ n)
    (hbq : q^((m-1).factorial.factorization q) ∣ n+1)
    (h : covers known m = true) : (m,p,q) ∈ known := by
  have hm0 : m ≠ 0 := by omega
  have pm := (Nat.mem_primeFactorsList hm0).mpr ⟨hp,hdp⟩
  have qm := (Nat.mem_primeFactorsList hm0).mpr ⟨hq,hdq⟩
  have hh := List.all_eq_true.mp (List.all_eq_true.mp h p pm) q qm
  have ep := (Nat.pow_le_pow_right hp.pos (exponent_lower (n:=m-1) hp)).trans (Nat.le_of_dvd hn hap)
  have eq := (Nat.pow_le_pow_right hq.pos (exponent_lower (n:=m-1) hq)).trans (Nat.le_of_dvd (Nat.succ_pos n) hbq)
  simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq, List.contains_iff_mem] at hh
  rcases hh with ((contra | contra) | contra) | good
  · contradiction
  · omega
  · omega
  · exact good

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_6 : P 6 = 24 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_6_2 : 2 ^ ((6-1 : ℕ).factorial.factorization 2) = 8 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_6_3 : 3 ^ ((6-1 : ℕ).factorial.factorization 3) = 3 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_6_2_3 : Claim 6 2 3 :=
  certificate (s := 0) (rows := []) product_6 critical_6_2 critical_6_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_6_3_2 : Claim 6 3 2 :=
  certificate (s := 0) (rows := []) product_6 critical_6_3 critical_6_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_10 : P 10 = 17280 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_10_2 : 2 ^ ((10-1 : ℕ).factorial.factorization 2) = 128 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_10_5 : 5 ^ ((10-1 : ℕ).factorial.factorization 5) = 5 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_10_2_5 : Claim 10 2 5 :=
  certificate (s := 3) (rows := []) product_10 critical_10_2 critical_10_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_10_5_2 : Claim 10 5 2 :=
  certificate (s := 2) (rows := []) product_10 critical_10_5 critical_10_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_12 : P 12 = 207360 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_12_2 : 2 ^ ((12-1 : ℕ).factorial.factorization 2) = 256 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_12_3 : 3 ^ ((12-1 : ℕ).factorial.factorization 3) = 81 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_12_2_3 : Claim 12 2 3 :=
  certificate (s := 56) (rows := []) product_12 critical_12_2 critical_12_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_12_3_2 : Claim 12 3 2 :=
  certificate (s := 25) (rows := []) product_12 critical_12_3 critical_12_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_14 : P 14 = 2903040 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_14_2 : 2 ^ ((14-1 : ℕ).factorial.factorization 2) = 1024 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_14_7 : 7 ^ ((14-1 : ℕ).factorial.factorization 7) = 7 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_14_2_7 : Claim 14 2 7 :=
  certificate (s := 3) (rows := []) product_14 critical_14_2 critical_14_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_14_7_2 : Claim 14 7 2 :=
  certificate (s := 4) (rows := []) product_14 critical_14_7 critical_14_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_15 : P 15 = 43545600 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_15_3 : 3 ^ ((15-1 : ℕ).factorial.factorization 3) = 243 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_15_5 : 5 ^ ((15-1 : ℕ).factorial.factorization 5) = 25 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_15_3_5 : Claim 15 3 5 :=
  certificate (s := 18) (rows := []) product_15 critical_15_3 critical_15_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_15_5_3 : Claim 15 5 3 :=
  certificate (s := 7) (rows := []) product_15 critical_15_5 critical_15_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_18 : P 18 = 12541132800 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_18_2 : 2 ^ ((18-1 : ℕ).factorial.factorization 2) = 32768 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_18_3 : 3 ^ ((18-1 : ℕ).factorial.factorization 3) = 729 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_18_2_3 : Claim 18 2 3 :=
  certificate (s := 532) (rows := []) product_18 critical_18_2 critical_18_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_18_3_2 : Claim 18 3 2 :=
  certificate (s := 197) (rows := []) product_18 critical_18_3 critical_18_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_20 : P 20 = 250822656000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_20_2 : 2 ^ ((20-1 : ℕ).factorial.factorization 2) = 65536 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_20_5 : 5 ^ ((20-1 : ℕ).factorial.factorization 5) = 125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_20_2_5 : Claim 20 2 5 :=
  certificate (s := 59) (rows := []) product_20 critical_20_2 critical_20_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_20_5_2 : Claim 20 5 2 :=
  certificate (s := 66) (rows := []) product_20 critical_20_5 critical_20_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_21 : P 21 = 5267275776000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_21_3 : 3 ^ ((21-1 : ℕ).factorial.factorization 3) = 6561 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_21_7 : 7 ^ ((21-1 : ℕ).factorial.factorization 7) = 49 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_21_3_7 : Claim 21 3 7 :=
  certificate (s := 10) (rows := []) product_21 critical_21_3 critical_21_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_21_7_3 : Claim 21 7 3 :=
  certificate (s := 39) (rows := []) product_21 critical_21_7 critical_21_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_22 : P 22 = 115880067072000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_22_2 : 2 ^ ((22-1 : ℕ).factorial.factorization 2) = 262144 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_22_11 : 11 ^ ((22-1 : ℕ).factorial.factorization 11) = 11 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_22_2_11 : Claim 22 2 11 :=
  certificate (s := 7) (rows := []) product_22 critical_22_2 critical_22_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_22_11_2 : Claim 22 11 2 :=
  certificate (s := 4) (rows := []) product_22 critical_22_11 critical_22_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_24 : P 24 = 2781121609728000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_24_2 : 2 ^ ((24-1 : ℕ).factorial.factorization 2) = 524288 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_24_3 : 3 ^ ((24-1 : ℕ).factorial.factorization 3) = 19683 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_24_2_3 : Claim 24 2 3 :=
  certificate (s := 18076) (rows := []) product_24 critical_24_2 critical_24_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_24_3_2 : Claim 24 3 2 :=
  certificate (s := 1607) (rows := []) product_24 critical_24_3 critical_24_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_26 : P 26 = 1807729046323200000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_26_2 : 2 ^ ((26-1 : ℕ).factorial.factorization 2) = 4194304 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_26_13 : 13 ^ ((26-1 : ℕ).factorial.factorization 13) = 13 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_26_2_13 : Claim 26 2 13 :=
  certificate (s := 9) (rows := []) product_26 critical_26_2 critical_26_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_26_13_2 : Claim 26 13 2 :=
  certificate (s := 4) (rows := []) product_26 critical_26_13 critical_26_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_28 : P 28 = 1366643159020339200000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_28_2 : 2 ^ ((28-1 : ℕ).factorial.factorization 2) = 8388608 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_28_7 : 7 ^ ((28-1 : ℕ).factorial.factorization 7) = 343 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_28_2_7 : Claim 28 2 7 :=
  certificate (s := 12) (rows := []) product_28 critical_28_2 critical_28_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_28_7_2 : Claim 28 7 2 :=
  certificate (s := 331) (rows := []) product_28 critical_28_7 critical_28_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_30 : P 30 = 40999294770610176000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_30_2 : 2 ^ ((30-1 : ℕ).factorial.factorization 2) = 33554432 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_30_3 : 3 ^ ((30-1 : ℕ).factorial.factorization 3) = 1594323 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_30_5 : 5 ^ ((30-1 : ℕ).factorial.factorization 5) = 15625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_30_2_3 : Claim 30 2 3 :=
  certificate (s := 200803) (rows := []) product_30 critical_30_2 critical_30_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_30_2_5 : Claim 30 2 5 :=
  certificate (s := 5932) (rows := []) product_30 critical_30_2 critical_30_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_30_3_2 : Claim 30 3 2 :=
  certificate (s := 1393520) (rows := []) product_30 critical_30_3 critical_30_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_30_3_5 : Claim 30 3 5 :=
  certificate (s := 4363) (rows := []) product_30 critical_30_3 critical_30_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_30_5_2 : Claim 30 5 2 :=
  certificate (s := 9693) (rows := []) product_30 critical_30_5 critical_30_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_30_5_3 : Claim 30 5 3 :=
  certificate (s := 11262) (rows := []) product_30 critical_30_5 critical_30_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_33 : P 33 = 43295255277764345856000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_33_3 : 3 ^ ((33-1 : ℕ).factorial.factorization 3) = 4782969 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_33_11 : 11 ^ ((33-1 : ℕ).factorial.factorization 11) = 121 := by decide +kernel
private def rows_33_3_11 : List Layer := [⟨2,30,69671875,[(1, 1), (2, 61), (4, 91), (8, 106), (16, 53), (32, 87), (64, 104), (128, 52), (256, 26), (512, 13), (1024, 67), (2048, 94), (4096, 47), (8192, 84), (16384, 42), (32768, 21), (65536, 71), (131072, 96), (262144, 48), (524288, 24), (1048576, 12), (2097152, 6), (4194304, 3), (8388608, 62), (16777216, 31), (33554432, 76), (67108864, 38), (134217728, 19), (268435456, 70), (536870912, 35), (1073741824, 78)]⟩,⟨5,6,4459,[(1, 1), (5, 97), (25, 92), (125, 91), (625, 115), (3125, 23), (15625, 53)]⟩,⟨7,3,13,[(1, 1), (7, 52), (49, 42), (343, 6)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_33_3_11 : Claim 33 3 11 :=
  certificate (s := 118) (rows := rows_33_3_11) product_33 critical_33_3 critical_33_11
    (by decide) (by decide +kernel)
private def rows_33_11_3 : List Layer := [⟨2,30,69671875,[(1, 1), (2, 61), (4, 91), (8, 106), (16, 53), (32, 87), (64, 104), (128, 52), (256, 26), (512, 13), (1024, 67), (2048, 94), (4096, 47), (8192, 84), (16384, 42), (32768, 21), (65536, 71), (131072, 96), (262144, 48), (524288, 24), (1048576, 12), (2097152, 6), (4194304, 3), (8388608, 62), (16777216, 31), (33554432, 76), (67108864, 38), (134217728, 19), (268435456, 70), (536870912, 35), (1073741824, 78)]⟩,⟨5,6,4459,[(1, 1), (5, 97), (25, 92), (125, 91), (625, 115), (3125, 23), (15625, 53)]⟩,⟨7,3,13,[(1, 1), (7, 52), (49, 42), (343, 6)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_33_11_3 : Claim 33 11 3 :=
  certificate (s := 3) (rows := rows_33_11_3) product_33 critical_33_11 critical_33_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_34 : P 34 = 1472038679443987759104000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_34_2 : 2 ^ ((34-1 : ℕ).factorial.factorization 2) = 2147483648 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_34_17 : 17 ^ ((34-1 : ℕ).factorial.factorization 17) = 17 := by decide +kernel
private def rows_34_2_17 : List Layer := [⟨3,14,8430296875,[(1, 1), (3, 6), (9, 2), (27, 12), (81, 4), (243, 7), (729, 8), (2187, 14), (6561, 16), (19683, 11), (59049, 15), (177147, 5), (531441, 13), (1594323, 10), (4782969, 9)]⟩,⟨5,6,539539,[(1, 1), (5, 7), (25, 15), (125, 3), (625, 4), (3125, 11), (15625, 9)]⟩,⟨7,3,1573,[(1, 1), (7, 5), (49, 8), (343, 6)]⟩,⟨11,2,13,[(1, 1), (11, 14), (121, 9)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_34_2_17 : Claim 34 2 17 :=
  certificate (s := 15) (rows := rows_34_2_17) product_34 critical_34_2 critical_34_17
    (by decide) (by decide +kernel)
private def rows_34_17_2 : List Layer := [⟨3,14,8430296875,[(1, 1), (3, 6), (9, 2), (27, 12), (81, 4), (243, 7), (729, 8), (2187, 14), (6561, 16), (19683, 11), (59049, 15), (177147, 5), (531441, 13), (1594323, 10), (4782969, 9)]⟩,⟨5,6,539539,[(1, 1), (5, 7), (25, 15), (125, 3), (625, 4), (3125, 11), (15625, 9)]⟩,⟨7,3,1573,[(1, 1), (7, 5), (49, 8), (343, 6)]⟩,⟨11,2,13,[(1, 1), (11, 14), (121, 9)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_34_17_2 : Claim 34 17 2 :=
  certificate (s := 2) (rows := rows_34_17_2) product_34 critical_34_17 critical_34_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_35 : P 35 = 51521353780539571568640000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_35_5 : 5 ^ ((35-1 : ℕ).factorial.factorization 5) = 78125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_35_7 : 7 ^ ((35-1 : ℕ).factorial.factorization 7) = 2401 := by decide +kernel
private def rows_35_5_7 : List Layer := [⟨2,31,127901374029,[(1, 1), (2, 1201), (4, 1801), (8, 2101), (16, 2251), (32, 2326), (64, 1163), (128, 1782), (256, 891), (512, 1646), (1024, 823), (2048, 1612), (4096, 806), (8192, 403), (16384, 1402), (32768, 701), (65536, 1551), (131072, 1976), (262144, 988), (524288, 494), (1048576, 247), (2097152, 1324), (4194304, 662), (8388608, 331), (16777216, 1366), (33554432, 683), (67108864, 1542), (134217728, 771), (268435456, 1586), (536870912, 793), (1073741824, 1597), (2147483648, 1999)]⟩,⟨3,14,26741,[(1, 1), (3, 1601), (9, 1334), (27, 1245), (81, 415), (243, 1739), (729, 1380), (2187, 460), (6561, 1754), (19683, 1385), (59049, 1262), (177147, 1221), (531441, 407), (1594323, 936), (4782969, 312)]⟩,⟨11,2,221,[(1, 1), (11, 1528), (121, 1012)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_35_5_7 : Claim 35 5 7 :=
  certificate (s := 1194) (rows := rows_35_5_7) product_35 critical_35_5 critical_35_7
    (by decide) (by decide +kernel)
private def rows_35_7_5 : List Layer := [⟨2,31,127901374029,[(1, 1), (2, 1201), (4, 1801), (8, 2101), (16, 2251), (32, 2326), (64, 1163), (128, 1782), (256, 891), (512, 1646), (1024, 823), (2048, 1612), (4096, 806), (8192, 403), (16384, 1402), (32768, 701), (65536, 1551), (131072, 1976), (262144, 988), (524288, 494), (1048576, 247), (2097152, 1324), (4194304, 662), (8388608, 331), (16777216, 1366), (33554432, 683), (67108864, 1542), (134217728, 771), (268435456, 1586), (536870912, 793), (1073741824, 1597), (2147483648, 1999)]⟩,⟨3,14,26741,[(1, 1), (3, 1601), (9, 1334), (27, 1245), (81, 415), (243, 1739), (729, 1380), (2187, 460), (6561, 1754), (19683, 1385), (59049, 1262), (177147, 1221), (531441, 407), (1594323, 936), (4782969, 312)]⟩,⟨11,2,221,[(1, 1), (11, 1528), (121, 1012)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_35_7_5 : Claim 35 7 5 :=
  certificate (s := 1207) (rows := rows_35_7_5) product_35 critical_35_7 critical_35_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_36 : P 36 = 1854768736099424576471040000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_36_2 : 2 ^ ((36-1 : ℕ).factorial.factorization 2) = 4294967296 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_36_3 : 3 ^ ((36-1 : ℕ).factorial.factorization 3) = 14348907 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_36_2_3 : Claim 36 2 3 :=
  certificate (s := 2579888) (rows := []) product_36 critical_36_2 critical_36_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_36_3_2 : Claim 36 3 2 :=
  certificate (s := 11769019) (rows := []) product_36 critical_36_3 critical_36_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_38 : P 38 = 70481211971778133905899520000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_38_2 : 2 ^ ((38-1 : ℕ).factorial.factorization 2) = 17179869184 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_38_19 : 19 ^ ((38-1 : ℕ).factorial.factorization 19) = 19 := by decide +kernel
private def rows_38_2_19 : List Layer := [⟨3,16,5016026640625,[(1, 1), (3, 13), (9, 17), (27, 12), (81, 4), (243, 14), (729, 11), (2187, 10), (6561, 16), (19683, 18), (59049, 6), (177147, 2), (531441, 7), (1594323, 15), (4782969, 5), (14348907, 8), (43046721, 9)]⟩,⟨5,7,64205141,[(1, 1), (5, 4), (25, 16), (125, 7), (625, 9), (3125, 17), (15625, 11), (78125, 6)]⟩,⟨7,4,26741,[(1, 1), (7, 11), (49, 7), (343, 1), (2401, 11)]⟩,⟨11,2,221,[(1, 1), (11, 7), (121, 11)]⟩,⟨13,1,17,[(1, 1), (13, 3)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_38_2_19 : Claim 38 2 19 :=
  certificate (s := 15) (rows := rows_38_2_19) product_38 critical_38_2 critical_38_19
    (by decide) (by decide +kernel)
private def rows_38_19_2 : List Layer := [⟨3,16,5016026640625,[(1, 1), (3, 13), (9, 17), (27, 12), (81, 4), (243, 14), (729, 11), (2187, 10), (6561, 16), (19683, 18), (59049, 6), (177147, 2), (531441, 7), (1594323, 15), (4782969, 5), (14348907, 8), (43046721, 9)]⟩,⟨5,7,64205141,[(1, 1), (5, 4), (25, 16), (125, 7), (625, 9), (3125, 17), (15625, 11), (78125, 6)]⟩,⟨7,4,26741,[(1, 1), (7, 11), (49, 7), (343, 1), (2401, 11)]⟩,⟨11,2,221,[(1, 1), (11, 7), (121, 11)]⟩,⟨13,1,17,[(1, 1), (13, 3)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_38_19_2 : Claim 38 19 2 :=
  certificate (s := 4) (rows := rows_38_19_2) product_38 critical_38_19 critical_38_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_39 : P 39 = 2748767266899347222330081280000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_39_3 : 3 ^ ((39-1 : ℕ).factorial.factorization 3) = 129140163 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_39_13 : 13 ^ ((39-1 : ℕ).factorial.factorization 13) = 169 := by decide +kernel
private def rows_39_3_13 : List Layer := [⟨2,34,7331115859375,[(1, 1), (2, 85), (4, 127), (8, 148), (16, 74), (32, 37), (64, 103), (128, 136), (256, 68), (512, 34), (1024, 17), (2048, 93), (4096, 131), (8192, 150), (16384, 75), (32768, 122), (65536, 61), (131072, 115), (262144, 142), (524288, 71), (1048576, 120), (2097152, 60), (4194304, 30), (8388608, 15), (16777216, 92), (33554432, 46), (67108864, 23), (134217728, 96), (268435456, 48), (536870912, 24), (1073741824, 12), (2147483648, 6), (4294967296, 3), (8589934592, 86), (17179869184, 43)]⟩,⟨5,7,93838283,[(1, 1), (5, 34), (25, 142), (125, 96), (625, 53), (3125, 112), (15625, 90), (78125, 18)]⟩,⟨7,4,39083,[(1, 1), (7, 145), (49, 69), (343, 34), (2401, 29)]⟩,⟨11,2,323,[(1, 1), (11, 123), (121, 88)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_39_3_13 : Claim 39 3 13 :=
  certificate (s := 127) (rows := rows_39_3_13) product_39 critical_39_3 critical_39_13
    (by decide) (by decide +kernel)
private def rows_39_13_3 : List Layer := [⟨2,34,7331115859375,[(1, 1), (2, 85), (4, 127), (8, 148), (16, 74), (32, 37), (64, 103), (128, 136), (256, 68), (512, 34), (1024, 17), (2048, 93), (4096, 131), (8192, 150), (16384, 75), (32768, 122), (65536, 61), (131072, 115), (262144, 142), (524288, 71), (1048576, 120), (2097152, 60), (4194304, 30), (8388608, 15), (16777216, 92), (33554432, 46), (67108864, 23), (134217728, 96), (268435456, 48), (536870912, 24), (1073741824, 12), (2147483648, 6), (4294967296, 3), (8589934592, 86), (17179869184, 43)]⟩,⟨5,7,93838283,[(1, 1), (5, 34), (25, 142), (125, 96), (625, 53), (3125, 112), (15625, 90), (78125, 18)]⟩,⟨7,4,39083,[(1, 1), (7, 145), (49, 69), (343, 34), (2401, 29)]⟩,⟨11,2,323,[(1, 1), (11, 123), (121, 88)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_39_13_3 : Claim 39 13 3 :=
  certificate (s := 42) (rows := rows_39_13_3) product_39 critical_39_13 critical_39_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_40 : P 40 = 109950690675973888893203251200000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_40_2 : 2 ^ ((40-1 : ℕ).factorial.factorization 2) = 34359738368 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_40_5 : 5 ^ ((40-1 : ℕ).factorial.factorization 5) = 390625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_40_2_5 : Claim 40 2 5 :=
  certificate (s := 153143) (rows := []) product_40 critical_40_2 critical_40_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_40_5_2 : Claim 40 5 2 :=
  certificate (s := 237482) (rows := []) product_40 critical_40_5 critical_40_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_42 : P 42 = 4617929008390903333514536550400000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_42_2 : 2 ^ ((42-1 : ℕ).factorial.factorization 2) = 274877906944 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_42_3 : 3 ^ ((42-1 : ℕ).factorial.factorization 3) = 387420489 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_42_7 : 7 ^ ((42-1 : ℕ).factorial.factorization 7) = 16807 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_42_2_3 : Claim 42 2 3 :=
  certificate (s := 139942154) (rows := []) product_42 critical_42_2 critical_42_3
    (by decide) (by decide +kernel)
private def rows_42_2_7 : List Layer := [⟨3,18,2580088671875,[(1, 1), (3, 11205), (9, 3735), (27, 1245), (81, 415), (243, 11343), (729, 3781), (2187, 12465), (6561, 4155), (19683, 1385), (59049, 6064), (177147, 13226), (531441, 10011), (1594323, 3337), (4782969, 12317), (14348907, 9708), (43046721, 3236), (129140163, 6681), (387420489, 2227)]⟩,⟨5,8,6605027,[(1, 1), (5, 6723), (25, 4706), (125, 7664), (625, 11617), (3125, 15769), (15625, 13238), (78125, 6009), (390625, 11286)]⟩,⟨11,2,54587,[(1, 1), (11, 1528), (121, 15418)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_42_2_7 : Claim 42 2 7 :=
  certificate (s := 866) (rows := rows_42_2_7) product_42 critical_42_2 critical_42_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_42_3_2 : Claim 42 3 2 :=
  certificate (s := 247478335) (rows := []) product_42 critical_42_3 critical_42_2
    (by decide) (by decide +kernel)
private def rows_42_3_7 : List Layer := [⟨2,38,2580088671875,[(1, 1), (2, 8404), (4, 4202), (8, 2101), (16, 9454), (32, 4727), (64, 10767), (128, 13787), (256, 15297), (512, 16052), (1024, 8026), (2048, 4013), (4096, 10410), (8192, 5205), (16384, 11006), (32768, 5503), (65536, 11155), (131072, 13981), (262144, 15394), (524288, 7697), (1048576, 12252), (2097152, 6126), (4194304, 3063), (8388608, 9935), (16777216, 13371), (33554432, 15089), (67108864, 15948), (134217728, 7974), (268435456, 3987), (536870912, 10397), (1073741824, 13602), (2147483648, 6801), (4294967296, 11804), (8589934592, 5902), (17179869184, 2951), (34359738368, 9879), (68719476736, 13343), (137438953472, 15075), (274877906944, 15941)]⟩,⟨5,8,6605027,[(1, 1), (5, 6723), (25, 4706), (125, 7664), (625, 11617), (3125, 15769), (15625, 13238), (78125, 6009), (390625, 11286)]⟩,⟨11,2,54587,[(1, 1), (11, 1528), (121, 15418)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_42_3_7 : Claim 42 3 7 :=
  certificate (s := 14580) (rows := rows_42_3_7) product_42 critical_42_3 critical_42_7
    (by decide) (by decide +kernel)
private def rows_42_7_2 : List Layer := [⟨3,18,2580088671875,[(1, 1), (3, 11205), (9, 3735), (27, 1245), (81, 415), (243, 11343), (729, 3781), (2187, 12465), (6561, 4155), (19683, 1385), (59049, 6064), (177147, 13226), (531441, 10011), (1594323, 3337), (4782969, 12317), (14348907, 9708), (43046721, 3236), (129140163, 6681), (387420489, 2227)]⟩,⟨5,8,6605027,[(1, 1), (5, 6723), (25, 4706), (125, 7664), (625, 11617), (3125, 15769), (15625, 13238), (78125, 6009), (390625, 11286)]⟩,⟨11,2,54587,[(1, 1), (11, 1528), (121, 15418)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_42_7_2 : Claim 42 7 2 :=
  certificate (s := 15941) (rows := rows_42_7_2) product_42 critical_42_7 critical_42_2
    (by decide) (by decide +kernel)
private def rows_42_7_3 : List Layer := [⟨2,38,2580088671875,[(1, 1), (2, 8404), (4, 4202), (8, 2101), (16, 9454), (32, 4727), (64, 10767), (128, 13787), (256, 15297), (512, 16052), (1024, 8026), (2048, 4013), (4096, 10410), (8192, 5205), (16384, 11006), (32768, 5503), (65536, 11155), (131072, 13981), (262144, 15394), (524288, 7697), (1048576, 12252), (2097152, 6126), (4194304, 3063), (8388608, 9935), (16777216, 13371), (33554432, 15089), (67108864, 15948), (134217728, 7974), (268435456, 3987), (536870912, 10397), (1073741824, 13602), (2147483648, 6801), (4294967296, 11804), (8589934592, 5902), (17179869184, 2951), (34359738368, 9879), (68719476736, 13343), (137438953472, 15075), (274877906944, 15941)]⟩,⟨5,8,6605027,[(1, 1), (5, 6723), (25, 4706), (125, 7664), (625, 11617), (3125, 15769), (15625, 13238), (78125, 6009), (390625, 11286)]⟩,⟨11,2,54587,[(1, 1), (11, 1528), (121, 15418)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_42_7_3 : Claim 42 7 3 :=
  certificate (s := 2227) (rows := rows_42_7_3) product_42 critical_42_7 critical_42_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_44 : P 44 = 203188876369199746674639608217600000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_44_2 : 2 ^ ((44-1 : ℕ).factorial.factorization 2) = 549755813888 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_44_11 : 11 ^ ((44-1 : ℕ).factorial.factorization 11) = 1331 := by decide +kernel
private def rows_44_2_11 : List Layer := [⟨2,1,138842379051075664453125,[(1, 1), (2, 666)]⟩,⟨3,18,358376448828125,[(1, 1), (3, 444), (9, 148), (27, 493), (81, 608), (243, 1090), (729, 807), (2187, 269), (6561, 977), (19683, 1213), (59049, 848), (177147, 1170), (531441, 390), (1594323, 130), (4782969, 487), (14348907, 606), (43046721, 202), (129140163, 511), (387420489, 614)]⟩,⟨5,8,917443709,[(1, 1), (5, 1065), (25, 213), (125, 575), (625, 115), (3125, 23), (15625, 537), (78125, 906), (390625, 1246)]⟩,⟨7,5,54587,[(1, 1), (7, 1141), (49, 163), (343, 974), (2401, 1280), (16807, 373)]⟩,⟨13,2,323,[(1, 1), (13, 512), (169, 1268)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_44_2_11 : Claim 44 2 11 :=
  certificate (s := 922) (rows := rows_44_2_11) product_44 critical_44_2 critical_44_11
    (by decide) (by decide +kernel)
private def rows_44_11_2 : List Layer := [⟨2,1,138842379051075664453125,[(1, 1), (2, 666)]⟩,⟨3,18,358376448828125,[(1, 1), (3, 444), (9, 148), (27, 493), (81, 608), (243, 1090), (729, 807), (2187, 269), (6561, 977), (19683, 1213), (59049, 848), (177147, 1170), (531441, 390), (1594323, 130), (4782969, 487), (14348907, 606), (43046721, 202), (129140163, 511), (387420489, 614)]⟩,⟨5,8,917443709,[(1, 1), (5, 1065), (25, 213), (125, 575), (625, 115), (3125, 23), (15625, 537), (78125, 906), (390625, 1246)]⟩,⟨7,5,54587,[(1, 1), (7, 1141), (49, 163), (343, 974), (2401, 1280), (16807, 373)]⟩,⟨13,2,323,[(1, 1), (13, 512), (169, 1268)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_44_11_2 : Claim 44 11 2 :=
  certificate (s := 409) (rows := rows_44_11_2) product_44 critical_44_11 critical_44_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_45 : P 45 = 9143499436613988600358782369792000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_45_3 : 3 ^ ((45-1 : ℕ).factorial.factorization 3) = 1162261467 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_45_5 : 5 ^ ((45-1 : ℕ).factorial.factorization 5) = 1953125 := by decide +kernel
private def rows_45_3_5 : List Layer := [⟨2,40,3663352730037,[(1, 1), (2, 976563), (4, 1464844), (8, 732422), (16, 366211), (32, 1159668), (64, 579834), (128, 289917), (256, 1121521), (512, 1537323), (1024, 1745224), (2048, 872612), (4096, 436306), (8192, 218153), (16384, 1085639), (32768, 1519382), (65536, 759691), (131072, 1356408), (262144, 678204), (524288, 339102), (1048576, 169551), (2097152, 1061338), (4194304, 530669), (8388608, 1241897), (16777216, 1597511), (33554432, 1775318), (67108864, 887659), (134217728, 1420392), (268435456, 710196), (536870912, 355098), (1073741824, 177549), (2147483648, 1065337), (4294967296, 1509231), (8589934592, 1731178), (17179869184, 865589), (34359738368, 1409357), (68719476736, 1681241), (137438953472, 1817183), (274877906944, 1885154), (549755813888, 942577), (1099511627776, 1447851)]⟩,⟨3,1,1221117576679,[(1, 1), (3, 651042)]⟩,⟨7,5,72655297,[(1, 1), (7, 279018), (49, 1434949), (343, 1600082), (2401, 507601), (16807, 909568)]⟩,⟨11,3,54587,[(1, 1), (11, 1065341), (121, 274406), (1331, 24946)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_45_3_5 : Claim 45 3 5 :=
  certificate (s := 163822) (rows := rows_45_3_5) product_45 critical_45_3 critical_45_5
    (by decide) (by decide +kernel)
private def rows_45_5_3 : List Layer := [⟨2,40,3663352730037,[(1, 1), (2, 976563), (4, 1464844), (8, 732422), (16, 366211), (32, 1159668), (64, 579834), (128, 289917), (256, 1121521), (512, 1537323), (1024, 1745224), (2048, 872612), (4096, 436306), (8192, 218153), (16384, 1085639), (32768, 1519382), (65536, 759691), (131072, 1356408), (262144, 678204), (524288, 339102), (1048576, 169551), (2097152, 1061338), (4194304, 530669), (8388608, 1241897), (16777216, 1597511), (33554432, 1775318), (67108864, 887659), (134217728, 1420392), (268435456, 710196), (536870912, 355098), (1073741824, 177549), (2147483648, 1065337), (4294967296, 1509231), (8589934592, 1731178), (17179869184, 865589), (34359738368, 1409357), (68719476736, 1681241), (137438953472, 1817183), (274877906944, 1885154), (549755813888, 942577), (1099511627776, 1447851)]⟩,⟨3,1,1221117576679,[(1, 1), (3, 651042)]⟩,⟨7,5,72655297,[(1, 1), (7, 279018), (49, 1434949), (343, 1600082), (2401, 507601), (16807, 909568)]⟩,⟨11,3,54587,[(1, 1), (11, 1065341), (121, 274406), (1331, 24946)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_45_5_3 : Claim 45 5 3 :=
  certificate (s := 1789303) (rows := rows_45_5_3) product_45 critical_45_5 critical_45_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_46 : P 46 = 420600974084243475616503989010432000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_46_2 : 2 ^ ((46-1 : ℕ).factorial.factorization 2) = 2199023255552 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_46_23 : 23 ^ ((46-1 : ℕ).factorial.factorization 23) = 23 := by decide +kernel
private def rows_46_2_23 : List Layer := [⟨3,20,2384995266951171875,[(1, 1), (3, 8), (9, 18), (27, 6), (81, 2), (243, 16), (729, 13), (2187, 12), (6561, 4), (19683, 9), (59049, 3), (177147, 1), (531441, 8), (1594323, 18), (4782969, 6), (14348907, 2), (43046721, 16), (129140163, 13), (387420489, 12), (1162261467, 4), (3486784401, 9)]⟩,⟨5,9,1221117576679,[(1, 1), (5, 14), (25, 12), (125, 7), (625, 6), (3125, 15), (15625, 3), (78125, 19), (390625, 13), (1953125, 21)]⟩,⟨7,5,72655297,[(1, 1), (7, 10), (49, 8), (343, 11), (2401, 18), (16807, 19)]⟩,⟨11,3,54587,[(1, 1), (11, 21), (121, 4), (1331, 15)]⟩,⟨13,2,323,[(1, 1), (13, 16), (169, 3)]⟩,⟨17,1,19,[(1, 1), (17, 19)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_46_2_23 : Claim 46 2 23 :=
  certificate (s := 15) (rows := rows_46_2_23) product_46 critical_46_2 critical_46_23
    (by decide) (by decide +kernel)
private def rows_46_23_2 : List Layer := [⟨3,20,2384995266951171875,[(1, 1), (3, 8), (9, 18), (27, 6), (81, 2), (243, 16), (729, 13), (2187, 12), (6561, 4), (19683, 9), (59049, 3), (177147, 1), (531441, 8), (1594323, 18), (4782969, 6), (14348907, 2), (43046721, 16), (129140163, 13), (387420489, 12), (1162261467, 4), (3486784401, 9)]⟩,⟨5,9,1221117576679,[(1, 1), (5, 14), (25, 12), (125, 7), (625, 6), (3125, 15), (15625, 3), (78125, 19), (390625, 13), (1953125, 21)]⟩,⟨7,5,72655297,[(1, 1), (7, 10), (49, 8), (343, 11), (2401, 18), (16807, 19)]⟩,⟨11,3,54587,[(1, 1), (11, 21), (121, 4), (1331, 15)]⟩,⟨13,2,323,[(1, 1), (13, 16), (169, 3)]⟩,⟨17,1,19,[(1, 1), (17, 19)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_46_23_2 : Claim 46 23 2 :=
  certificate (s := 8) (rows := rows_46_23_2) product_46 critical_46_23 critical_46_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_48 : P 48 = 20188846756043686829592191472500736000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_48_2 : 2 ^ ((48-1 : ℕ).factorial.factorization 2) = 4398046511104 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_48_3 : 3 ^ ((48-1 : ℕ).factorial.factorization 3) = 10460353203 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_48_2_3 : Claim 48 2 3 :=
  certificate (s := 4415654447) (rows := []) product_48 critical_48_2 critical_48_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_48_3_2 : Claim 48 3 2 :=
  certificate (s := 6044698756) (rows := []) product_48 critical_48_3 critical_48_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_50 : P 50 = 49462674552307032732500869107626803200000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_50_2 : 2 ^ ((50-1 : ℕ).factorial.factorization 2) = 70368744177664 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_50_5 : 5 ^ ((50-1 : ℕ).factorial.factorization 5) = 9765625 := by decide +kernel
private def rows_50_2_5 : List Layer := [⟨3,21,6880997544586165,[(1, 1), (3, 6510417), (9, 2170139), (27, 3978588), (81, 1326196), (243, 6952482), (729, 2317494), (2187, 772498), (6561, 6767916), (19683, 2255972), (59049, 4007199), (177147, 1335733), (531441, 6955661), (1594323, 5573762), (4782969, 5113129), (14348907, 8214793), (43046721, 9248681), (129140163, 6338102), (387420489, 5367909), (1162261467, 1789303), (3486784401, 7106851), (10460353203, 8879367)]⟩,⟨5,1,1376199508917233,[(1, 1)]⟩,⟨7,7,1671071831,[(1, 1), (7, 4185268), (49, 3388074), (343, 7459457), (2401, 2460726), (16807, 8722068), (117649, 2641099), (823543, 5957657)]⟩,⟨11,3,1255501,[(1, 1), (11, 8877841), (121, 6133781), (1331, 5884321)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_50_2_5 : Claim 50 2 5 :=
  certificate (s := 8247641) (rows := rows_50_2_5) product_50 critical_50_2 critical_50_5
    (by decide) (by decide +kernel)
private def rows_50_5_2 : List Layer := [⟨3,21,6880997544586165,[(1, 1), (3, 6510417), (9, 2170139), (27, 3978588), (81, 1326196), (243, 6952482), (729, 2317494), (2187, 772498), (6561, 6767916), (19683, 2255972), (59049, 4007199), (177147, 1335733), (531441, 6955661), (1594323, 5573762), (4782969, 5113129), (14348907, 8214793), (43046721, 9248681), (129140163, 6338102), (387420489, 5367909), (1162261467, 1789303), (3486784401, 7106851), (10460353203, 8879367)]⟩,⟨5,1,1376199508917233,[(1, 1)]⟩,⟨7,7,1671071831,[(1, 1), (7, 4185268), (49, 3388074), (343, 7459457), (2401, 2460726), (16807, 8722068), (117649, 2641099), (823543, 5957657)]⟩,⟨11,3,1255501,[(1, 1), (11, 8877841), (121, 6133781), (1331, 5884321)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_50_5_2 : Claim 50 5 2 :=
  certificate (s := 1517984) (rows := rows_50_5_2) product_50 critical_50_5 critical_50_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_51 : P 51 = 2522596402167658669357544324488966963200000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_51_3 : 3 ^ ((51-1 : ℕ).factorial.factorization 3) = 31381059609 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_51_17 : 17 ^ ((51-1 : ℕ).factorial.factorization 17) = 289 := by decide +kernel
private def rows_51_3_17 : List Layer := [⟨2,46,3952778920373486328125,[(1, 1), (2, 145), (4, 217), (8, 253), (16, 271), (32, 280), (64, 140), (128, 70), (256, 35), (512, 162), (1024, 81), (2048, 185), (4096, 237), (8192, 263), (16384, 276), (32768, 138), (65536, 69), (131072, 179), (262144, 234), (524288, 117), (1048576, 203), (2097152, 246), (4194304, 123), (8388608, 206), (16777216, 103), (33554432, 196), (67108864, 98), (134217728, 49), (268435456, 169), (536870912, 229), (1073741824, 259), (2147483648, 274), (4294967296, 137), (8589934592, 213), (17179869184, 251), (34359738368, 270), (68719476736, 135), (137438953472, 212), (274877906944, 106), (549755813888, 53), (1099511627776, 171), (2199023255552, 230), (4398046511104, 115), (8796093022208, 202), (17592186044416, 101), (35184372088832, 195), (70368744177664, 242)]⟩,⟨5,11,80952912289249,[(1, 1), (5, 58), (25, 185), (125, 37), (625, 123), (3125, 198), (15625, 213), (78125, 216), (390625, 101), (1953125, 78), (9765625, 189), (48828125, 269)]⟩,⟨7,7,98298343,[(1, 1), (7, 124), (49, 59), (343, 91), (2401, 13), (16807, 167), (117649, 189), (823543, 27)]⟩,⟨11,3,73853,[(1, 1), (11, 184), (121, 43), (1331, 109)]⟩,⟨13,2,437,[(1, 1), (13, 89), (169, 118)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_51_3_17 : Claim 51 3 17 :=
  certificate (s := 26) (rows := rows_51_3_17) product_51 critical_51_3 critical_51_17
    (by decide) (by decide +kernel)
private def rows_51_17_3 : List Layer := [⟨2,46,3952778920373486328125,[(1, 1), (2, 145), (4, 217), (8, 253), (16, 271), (32, 280), (64, 140), (128, 70), (256, 35), (512, 162), (1024, 81), (2048, 185), (4096, 237), (8192, 263), (16384, 276), (32768, 138), (65536, 69), (131072, 179), (262144, 234), (524288, 117), (1048576, 203), (2097152, 246), (4194304, 123), (8388608, 206), (16777216, 103), (33554432, 196), (67108864, 98), (134217728, 49), (268435456, 169), (536870912, 229), (1073741824, 259), (2147483648, 274), (4294967296, 137), (8589934592, 213), (17179869184, 251), (34359738368, 270), (68719476736, 135), (137438953472, 212), (274877906944, 106), (549755813888, 53), (1099511627776, 171), (2199023255552, 230), (4398046511104, 115), (8796093022208, 202), (17592186044416, 101), (35184372088832, 195), (70368744177664, 242)]⟩,⟨5,11,80952912289249,[(1, 1), (5, 58), (25, 185), (125, 37), (625, 123), (3125, 198), (15625, 213), (78125, 216), (390625, 101), (1953125, 78), (9765625, 189), (48828125, 269)]⟩,⟨7,7,98298343,[(1, 1), (7, 124), (49, 59), (343, 91), (2401, 13), (16807, 167), (117649, 189), (823543, 27)]⟩,⟨11,3,73853,[(1, 1), (11, 184), (121, 43), (1331, 109)]⟩,⟨13,2,437,[(1, 1), (13, 89), (169, 118)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_51_17_3 : Claim 51 17 3 :=
  certificate (s := 263) (rows := rows_51_17_3) product_51 critical_51_17 critical_51_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_52 : P 52 = 131175012912718250806592304873426282086400000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_52_2 : 2 ^ ((52-1 : ℕ).factorial.factorization 2) = 140737488355328 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_52_13 : 13 ^ ((52-1 : ℕ).factorial.factorization 13) = 2197 := by decide +kernel
private def rows_52_2_13 : List Layer := [⟨2,1,212119828262105812264761767578125,[(1, 1), (2, 1099)]⟩,⟨3,22,6759485846082470703125,[(1, 1), (3, 1465), (9, 1953), (27, 651), (81, 217), (243, 1537), (729, 1977), (2187, 659), (6561, 952), (19683, 1782), (59049, 594), (177147, 198), (531441, 66), (1594323, 22), (4782969, 1472), (14348907, 1223), (43046721, 1140), (129140163, 380), (387420489, 859), (1162261467, 1751), (3486784401, 1316), (10460353203, 1171), (31381059609, 1855)]⟩,⟨5,11,138434270127769,[(1, 1), (5, 879), (25, 1494), (125, 1617), (625, 2081), (3125, 1295), (15625, 259), (78125, 1370), (390625, 274), (1953125, 1373), (9765625, 714), (48828125, 1461)]⟩,⟨7,7,168095983,[(1, 1), (7, 314), (49, 1928), (343, 1217), (2401, 2057), (16807, 2177), (117649, 311), (823543, 986)]⟩,⟨11,3,126293,[(1, 1), (11, 799), (121, 1271), (1331, 515)]⟩,⟨17,2,437,[(1, 1), (17, 517), (289, 1452)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_52_2_13 : Claim 52 2 13 :=
  certificate (s := 141) (rows := rows_52_2_13) product_52 critical_52_2 critical_52_13
    (by decide) (by decide +kernel)
private def rows_52_13_2 : List Layer := [⟨2,1,212119828262105812264761767578125,[(1, 1), (2, 1099)]⟩,⟨3,22,6759485846082470703125,[(1, 1), (3, 1465), (9, 1953), (27, 651), (81, 217), (243, 1537), (729, 1977), (2187, 659), (6561, 952), (19683, 1782), (59049, 594), (177147, 198), (531441, 66), (1594323, 22), (4782969, 1472), (14348907, 1223), (43046721, 1140), (129140163, 380), (387420489, 859), (1162261467, 1751), (3486784401, 1316), (10460353203, 1171), (31381059609, 1855)]⟩,⟨5,11,138434270127769,[(1, 1), (5, 879), (25, 1494), (125, 1617), (625, 2081), (3125, 1295), (15625, 259), (78125, 1370), (390625, 274), (1953125, 1373), (9765625, 714), (48828125, 1461)]⟩,⟨7,7,168095983,[(1, 1), (7, 314), (49, 1928), (343, 1217), (2401, 2057), (16807, 2177), (117649, 311), (823543, 986)]⟩,⟨11,3,126293,[(1, 1), (11, 799), (121, 1271), (1331, 515)]⟩,⟨17,2,437,[(1, 1), (17, 517), (289, 1452)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_52_13_2 : Claim 52 13 2 :=
  certificate (s := 2056) (rows := rows_52_13_2) product_52 critical_52_13 critical_52_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_54 : P 54 = 7083450697286785543555984463165019232665600000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_54_2 : 2 ^ ((54-1 : ℕ).factorial.factorization 2) = 562949953421312 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_54_3 : 3 ^ ((54-1 : ℕ).factorial.factorization 3) = 94143178827 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_54_2_3 : Claim 54 2 3 :=
  certificate (s := 61080464821) (rows := []) product_54 critical_54_2 critical_54_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_54_3_2 : Claim 54 3 2 :=
  certificate (s := 33062714006) (rows := []) product_54 critical_54_3 critical_54_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_55 : P 55 = 389589788350773204895579145474076057796608000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_55_5 : 5 ^ ((55-1 : ℕ).factorial.factorization 5) = 244140625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_55_11 : 11 ^ ((55-1 : ℕ).factorial.factorization 11) = 14641 := by decide +kernel
private def rows_55_5_11 : List Layer := [⟨2,49,193609643259266283846716829,[(1, 1), (2, 7321), (4, 10981), (8, 12811), (16, 13726), (32, 6863), (64, 10752), (128, 5376), (256, 2688), (512, 1344), (1024, 672), (2048, 336), (4096, 168), (8192, 84), (16384, 42), (32768, 21), (65536, 7331), (131072, 10986), (262144, 5493), (524288, 10067), (1048576, 12354), (2097152, 6177), (4194304, 10409), (8388608, 12525), (16777216, 13583), (33554432, 14112), (67108864, 7056), (134217728, 3528), (268435456, 1764), (536870912, 882), (1073741824, 441), (2147483648, 7541), (4294967296, 11091), (8589934592, 12866), (17179869184, 6433), (34359738368, 10537), (68719476736, 12589), (137438953472, 13615), (274877906944, 14128), (549755813888, 7064), (1099511627776, 3532), (2199023255552, 1766), (4398046511104, 883), (8796093022208, 7762), (17592186044416, 3881), (35184372088832, 9261), (70368744177664, 11951), (140737488355328, 13296), (281474976710656, 6648), (562949953421312, 3324)]⟩,⟨3,25,228504952269503,[(1, 1), (3, 9761), (9, 8134), (27, 12472), (81, 13918), (243, 14400), (729, 4800), (2187, 1600), (6561, 10294), (19683, 13192), (59049, 14158), (177147, 14480), (531441, 9707), (1594323, 8116), (4782969, 12466), (14348907, 13916), (43046721, 9519), (129140163, 3173), (387420489, 5938), (1162261467, 11740), (3486784401, 13674), (10460353203, 4558), (31381059609, 11280), (94143178827, 3760), (282429536481, 11014), (847288609443, 13432)]⟩,⟨7,7,277465721,[(1, 1), (7, 10458), (49, 1494), (343, 2305), (2401, 6604), (16807, 3035), (117649, 12983), (823543, 10221)]⟩,⟨13,3,126293,[(1, 1), (13, 4505), (169, 2599), (2197, 10336)]⟩,⟨17,2,437,[(1, 1), (17, 3445), (289, 8815)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_55_5_11 : Claim 55 5 11 :=
  certificate (s := 458) (rows := rows_55_5_11) product_55 critical_55_5 critical_55_11
    (by decide) (by decide +kernel)
private def rows_55_11_5 : List Layer := [⟨2,49,193609643259266283846716829,[(1, 1), (2, 7321), (4, 10981), (8, 12811), (16, 13726), (32, 6863), (64, 10752), (128, 5376), (256, 2688), (512, 1344), (1024, 672), (2048, 336), (4096, 168), (8192, 84), (16384, 42), (32768, 21), (65536, 7331), (131072, 10986), (262144, 5493), (524288, 10067), (1048576, 12354), (2097152, 6177), (4194304, 10409), (8388608, 12525), (16777216, 13583), (33554432, 14112), (67108864, 7056), (134217728, 3528), (268435456, 1764), (536870912, 882), (1073741824, 441), (2147483648, 7541), (4294967296, 11091), (8589934592, 12866), (17179869184, 6433), (34359738368, 10537), (68719476736, 12589), (137438953472, 13615), (274877906944, 14128), (549755813888, 7064), (1099511627776, 3532), (2199023255552, 1766), (4398046511104, 883), (8796093022208, 7762), (17592186044416, 3881), (35184372088832, 9261), (70368744177664, 11951), (140737488355328, 13296), (281474976710656, 6648), (562949953421312, 3324)]⟩,⟨3,25,228504952269503,[(1, 1), (3, 9761), (9, 8134), (27, 12472), (81, 13918), (243, 14400), (729, 4800), (2187, 1600), (6561, 10294), (19683, 13192), (59049, 14158), (177147, 14480), (531441, 9707), (1594323, 8116), (4782969, 12466), (14348907, 13916), (43046721, 9519), (129140163, 3173), (387420489, 5938), (1162261467, 11740), (3486784401, 13674), (10460353203, 4558), (31381059609, 11280), (94143178827, 3760), (282429536481, 11014), (847288609443, 13432)]⟩,⟨7,7,277465721,[(1, 1), (7, 10458), (49, 1494), (343, 2305), (2401, 6604), (16807, 3035), (117649, 12983), (823543, 10221)]⟩,⟨13,3,126293,[(1, 1), (13, 4505), (169, 2599), (2197, 10336)]⟩,⟨17,2,437,[(1, 1), (17, 3445), (289, 8815)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_55_11_5 : Claim 55 11 5 :=
  certificate (s := 14183) (rows := rows_55_11_5) product_55 critical_55_11 critical_55_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_56 : P 56 = 21817028147643299474152432146548259236610048000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_56_2 : 2 ^ ((56-1 : ℕ).factorial.factorization 2) = 1125899906842624 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_56_7 : 7 ^ ((56-1 : ℕ).factorial.factorization 7) = 5764801 := by decide +kernel
private def rows_56_2_7 : List Layer := [⟨2,2,840333152121251722466631591796875,[(1, 1), (2, 2882401), (4, 4323601)]⟩,⟨3,25,991790923135009765625,[(1, 1), (3, 3843201), (9, 1281067), (27, 4270223), (81, 3345008), (243, 3036603), (729, 1012201), (2187, 4180601), (6561, 3315134), (19683, 3026645), (59049, 2930482), (177147, 4820028), (531441, 1606676), (1594323, 2457159), (4782969, 819053), (14348907, 2194618), (43046721, 4574740), (129140163, 5368114), (387420489, 5632572), (1162261467, 1877524), (3486784401, 4469042), (10460353203, 3411281), (31381059609, 3058694), (94143178827, 2941165), (282429536481, 4823589), (847288609443, 1607863)]⟩,⟨5,12,4062375621161,[(1, 1), (5, 4611841), (25, 5534209), (125, 2259802), (625, 3910841), (3125, 5394009), (15625, 2231762), (78125, 3905233), (390625, 3086967), (1953125, 4076274), (9765625, 1968215), (48828125, 393643), (244140625, 2384649)]⟩,⟨11,4,277465721,[(1, 1), (11, 3144437), (121, 2906222), (1331, 264202), (14641, 1072164)]⟩,⟨13,3,126293,[(1, 1), (13, 1773785), (169, 136445), (2197, 453942)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_56_2_7 : Claim 56 2 7 :=
  certificate (s := 914086) (rows := rows_56_2_7) product_56 critical_56_2 critical_56_7
    (by decide) (by decide +kernel)
private def rows_56_7_2 : List Layer := [⟨2,2,840333152121251722466631591796875,[(1, 1), (2, 2882401), (4, 4323601)]⟩,⟨3,25,991790923135009765625,[(1, 1), (3, 3843201), (9, 1281067), (27, 4270223), (81, 3345008), (243, 3036603), (729, 1012201), (2187, 4180601), (6561, 3315134), (19683, 3026645), (59049, 2930482), (177147, 4820028), (531441, 1606676), (1594323, 2457159), (4782969, 819053), (14348907, 2194618), (43046721, 4574740), (129140163, 5368114), (387420489, 5632572), (1162261467, 1877524), (3486784401, 4469042), (10460353203, 3411281), (31381059609, 3058694), (94143178827, 2941165), (282429536481, 4823589), (847288609443, 1607863)]⟩,⟨5,12,4062375621161,[(1, 1), (5, 4611841), (25, 5534209), (125, 2259802), (625, 3910841), (3125, 5394009), (15625, 2231762), (78125, 3905233), (390625, 3086967), (1953125, 4076274), (9765625, 1968215), (48828125, 393643), (244140625, 2384649)]⟩,⟨11,4,277465721,[(1, 1), (11, 3144437), (121, 2906222), (1331, 264202), (14641, 1072164)]⟩,⟨13,3,126293,[(1, 1), (13, 1773785), (169, 136445), (2197, 453942)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_56_7_2 : Claim 56 7 2 :=
  certificate (s := 4850715) (rows := rows_56_7_2) product_56 critical_56_7 critical_56_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_57 : P 57 = 1243570604415668070026688632353250776486772736000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_57_3 : 3 ^ ((57-1 : ℕ).factorial.factorization 3) = 2541865828329 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_57_19 : 19 ^ ((57-1 : ℕ).factorial.factorization 19) = 361 := by decide +kernel
private def rows_57_3_19 : List Layer := [⟨2,52,300919858183138285888671875,[(1, 1), (2, 181), (4, 271), (8, 316), (16, 158), (32, 79), (64, 220), (128, 110), (256, 55), (512, 208), (1024, 104), (2048, 52), (4096, 26), (8192, 13), (16384, 187), (32768, 274), (65536, 137), (131072, 249), (262144, 305), (524288, 333), (1048576, 347), (2097152, 354), (4194304, 177), (8388608, 269), (16777216, 315), (33554432, 338), (67108864, 169), (134217728, 265), (268435456, 313), (536870912, 337), (1073741824, 349), (2147483648, 355), (4294967296, 358), (8589934592, 179), (17179869184, 270), (34359738368, 135), (68719476736, 248), (137438953472, 124), (274877906944, 62), (549755813888, 31), (1099511627776, 196), (2199023255552, 98), (4398046511104, 49), (8796093022208, 205), (17592186044416, 283), (35184372088832, 322), (70368744177664, 161), (140737488355328, 261), (281474976710656, 311), (562949953421312, 336), (1125899906842624, 168), (2251799813685248, 84), (4503599627370496, 42)]⟩,⟨5,12,1232567739118134419,[(1, 1), (5, 289), (25, 130), (125, 26), (625, 294), (3125, 131), (15625, 315), (78125, 63), (390625, 157), (1953125, 248), (9765625, 194), (48828125, 111), (244140625, 311)]⟩,⟨7,8,213809243219,[(1, 1), (7, 258), (49, 140), (343, 20), (2401, 106), (16807, 273), (117649, 39), (823543, 315), (5764801, 45)]⟩,⟨11,4,14603459,[(1, 1), (11, 197), (121, 182), (1331, 115), (14641, 273)]⟩,⟨13,3,6647,[(1, 1), (13, 250), (169, 47), (2197, 198)]⟩,⟨17,2,23,[(1, 1), (17, 85), (289, 5)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_57_3_19 : Claim 57 3 19 :=
  certificate (s := 269) (rows := rows_57_3_19) product_57 critical_57_3 critical_57_19
    (by decide) (by decide +kernel)
private def rows_57_19_3 : List Layer := [⟨2,52,300919858183138285888671875,[(1, 1), (2, 181), (4, 271), (8, 316), (16, 158), (32, 79), (64, 220), (128, 110), (256, 55), (512, 208), (1024, 104), (2048, 52), (4096, 26), (8192, 13), (16384, 187), (32768, 274), (65536, 137), (131072, 249), (262144, 305), (524288, 333), (1048576, 347), (2097152, 354), (4194304, 177), (8388608, 269), (16777216, 315), (33554432, 338), (67108864, 169), (134217728, 265), (268435456, 313), (536870912, 337), (1073741824, 349), (2147483648, 355), (4294967296, 358), (8589934592, 179), (17179869184, 270), (34359738368, 135), (68719476736, 248), (137438953472, 124), (274877906944, 62), (549755813888, 31), (1099511627776, 196), (2199023255552, 98), (4398046511104, 49), (8796093022208, 205), (17592186044416, 283), (35184372088832, 322), (70368744177664, 161), (140737488355328, 261), (281474976710656, 311), (562949953421312, 336), (1125899906842624, 168), (2251799813685248, 84), (4503599627370496, 42)]⟩,⟨5,12,1232567739118134419,[(1, 1), (5, 289), (25, 130), (125, 26), (625, 294), (3125, 131), (15625, 315), (78125, 63), (390625, 157), (1953125, 248), (9765625, 194), (48828125, 111), (244140625, 311)]⟩,⟨7,8,213809243219,[(1, 1), (7, 258), (49, 140), (343, 20), (2401, 106), (16807, 273), (117649, 39), (823543, 315), (5764801, 45)]⟩,⟨11,4,14603459,[(1, 1), (11, 197), (121, 182), (1331, 115), (14641, 273)]⟩,⟨13,3,6647,[(1, 1), (13, 250), (169, 47), (2197, 198)]⟩,⟨17,2,23,[(1, 1), (17, 85), (289, 5)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_57_19_3 : Claim 57 19 3 :=
  certificate (s := 92) (rows := rows_57_19_3) product_57 critical_57_19 critical_57_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_58 : P 58 = 72127095056108748061547940676488545036232818688000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_58_2 : 2 ^ ((58-1 : ℕ).factorial.factorization 2) = 9007199254740992 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_58_29 : 29 ^ ((58-1 : ℕ).factorial.factorization 29) = 29 := by decide +kernel
private def rows_58_2_29 : List Layer := [⟨3,26,108632068804112921205810546875,[(1, 1), (3, 10), (9, 13), (27, 14), (81, 24), (243, 8), (729, 22), (2187, 17), (6561, 25), (19683, 18), (59049, 6), (177147, 2), (531441, 20), (1594323, 26), (4782969, 28), (14348907, 19), (43046721, 16), (129140163, 15), (387420489, 5), (1162261467, 21), (3486784401, 7), (10460353203, 12), (31381059609, 4), (94143178827, 11), (282429536481, 23), (847288609443, 27), (2541865828329, 9)]⟩,⟨5,12,444956953821646525259,[(1, 1), (5, 6), (25, 7), (125, 13), (625, 20), (3125, 4), (15625, 24), (78125, 28), (390625, 23), (1953125, 22), (9765625, 16), (48828125, 9), (244140625, 25)]⟩,⟨7,8,77185136802059,[(1, 1), (7, 25), (49, 16), (343, 23), (2401, 24), (16807, 20), (117649, 7), (823543, 1), (5764801, 25)]⟩,⟨11,4,5271848699,[(1, 1), (11, 8), (121, 6), (1331, 19), (14641, 7)]⟩,⟨13,3,2399567,[(1, 1), (13, 9), (169, 23), (2197, 4)]⟩,⟨17,2,8303,[(1, 1), (17, 12), (289, 28)]⟩,⟨19,2,23,[(1, 1), (19, 26), (361, 9)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_58_2_29 : Claim 58 2 29 :=
  certificate (s := 21) (rows := rows_58_2_29) product_58 critical_58_2 critical_58_29
    (by decide) (by decide +kernel)
private def rows_58_29_2 : List Layer := [⟨3,26,108632068804112921205810546875,[(1, 1), (3, 10), (9, 13), (27, 14), (81, 24), (243, 8), (729, 22), (2187, 17), (6561, 25), (19683, 18), (59049, 6), (177147, 2), (531441, 20), (1594323, 26), (4782969, 28), (14348907, 19), (43046721, 16), (129140163, 15), (387420489, 5), (1162261467, 21), (3486784401, 7), (10460353203, 12), (31381059609, 4), (94143178827, 11), (282429536481, 23), (847288609443, 27), (2541865828329, 9)]⟩,⟨5,12,444956953821646525259,[(1, 1), (5, 6), (25, 7), (125, 13), (625, 20), (3125, 4), (15625, 24), (78125, 28), (390625, 23), (1953125, 22), (9765625, 16), (48828125, 9), (244140625, 25)]⟩,⟨7,8,77185136802059,[(1, 1), (7, 25), (49, 16), (343, 23), (2401, 24), (16807, 20), (117649, 7), (823543, 1), (5764801, 25)]⟩,⟨11,4,5271848699,[(1, 1), (11, 8), (121, 6), (1331, 19), (14641, 7)]⟩,⟨13,3,2399567,[(1, 1), (13, 9), (169, 23), (2197, 4)]⟩,⟨17,2,8303,[(1, 1), (17, 12), (289, 28)]⟩,⟨19,2,23,[(1, 1), (19, 26), (361, 9)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_58_29_2 : Claim 58 29 2 :=
  certificate (s := 8) (rows := rows_58_29_2) product_58 critical_58_29 critical_58_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_60 : P 60 = 4327625703366524883692876440589312702173969121280000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_60_2 : 2 ^ ((60-1 : ℕ).factorial.factorization 2) = 18014398509481984 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_60_3 : 3 ^ ((60-1 : ℕ).factorial.factorization 3) = 7625597484987 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_60_5 : 5 ^ ((60-1 : ℕ).factorial.factorization 5) = 1220703125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_60_2_3 : Claim 60 2 3 :=
  certificate (s := 5182725574349) (rows := []) product_60 critical_60_2 critical_60_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_60_2_5 : Claim 60 2 5 :=
  certificate (s := 1109613211) (rows := []) product_60 critical_60_2 critical_60_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_60_3_2 : Claim 60 3 2 :=
  certificate (s := 2442871910638) (rows := []) product_60 critical_60_3 critical_60_2
    (by decide) (by decide +kernel)
private def rows_60_3_5 : List Layer := [⟨2,55,12903751660827749232511,[(1, 1), (2, 610351563), (4, 915527344), (8, 457763672), (16, 228881836), (32, 114440918), (64, 57220459), (128, 638961792), (256, 319480896), (512, 159740448), (1024, 79870224), (2048, 39935112), (4096, 19967556), (8192, 9983778), (16384, 4991889), (32768, 612847507), (65536, 916775316), (131072, 458387658), (262144, 229193829), (524288, 724948477), (1048576, 972825801), (2097152, 1096764463), (4194304, 1158733794), (8388608, 579366897), (16777216, 900035011), (33554432, 1060369068), (67108864, 530184534), (134217728, 265092267), (268435456, 742897696), (536870912, 371448848), (1073741824, 185724424), (2147483648, 92862212), (4294967296, 46431106), (8589934592, 23215553), (17179869184, 621959339), (34359738368, 921331232), (68719476736, 460665616), (137438953472, 230332808), (274877906944, 115166404), (549755813888, 57583202), (1099511627776, 28791601), (2199023255552, 624747363), (4398046511104, 922725244), (8796093022208, 461362622), (17592186044416, 230681311), (35184372088832, 725692218), (70368744177664, 362846109), (140737488355328, 791774617), (281474976710656, 1006238871), (562949953421312, 1113470998), (1125899906842624, 556735499), (2251799813685248, 888719312), (4503599627370496, 444359656), (9007199254740992, 222179828), (18014398509481984, 111089914), (36028797018963968, 55544957)]⟩,⟨7,8,2238368967259711,[(1, 1), (7, 697544643), (49, 1145966199), (343, 163709457), (2401, 197773226), (16807, 28253318), (117649, 178422349), (823543, 25488907), (5764801, 875572076)]⟩,⟨11,4,152883612271,[(1, 1), (11, 887784091), (121, 191680656), (1331, 572290571), (14641, 495918461)]⟩,⟨13,3,69587443,[(1, 1), (13, 469501202), (169, 505616679), (2197, 602295033)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_60_3_5 : Claim 60 3 5 :=
  certificate (s := 577284952) (rows := rows_60_3_5) product_60 critical_60_3 critical_60_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_60_5_2 : Claim 60 5 2 :=
  certificate (s := 111089914) (rows := []) product_60 critical_60_5 critical_60_2
    (by decide) (by decide +kernel)
private def rows_60_5_3 : List Layer := [⟨2,55,12903751660827749232511,[(1, 1), (2, 610351563), (4, 915527344), (8, 457763672), (16, 228881836), (32, 114440918), (64, 57220459), (128, 638961792), (256, 319480896), (512, 159740448), (1024, 79870224), (2048, 39935112), (4096, 19967556), (8192, 9983778), (16384, 4991889), (32768, 612847507), (65536, 916775316), (131072, 458387658), (262144, 229193829), (524288, 724948477), (1048576, 972825801), (2097152, 1096764463), (4194304, 1158733794), (8388608, 579366897), (16777216, 900035011), (33554432, 1060369068), (67108864, 530184534), (134217728, 265092267), (268435456, 742897696), (536870912, 371448848), (1073741824, 185724424), (2147483648, 92862212), (4294967296, 46431106), (8589934592, 23215553), (17179869184, 621959339), (34359738368, 921331232), (68719476736, 460665616), (137438953472, 230332808), (274877906944, 115166404), (549755813888, 57583202), (1099511627776, 28791601), (2199023255552, 624747363), (4398046511104, 922725244), (8796093022208, 461362622), (17592186044416, 230681311), (35184372088832, 725692218), (70368744177664, 362846109), (140737488355328, 791774617), (281474976710656, 1006238871), (562949953421312, 1113470998), (1125899906842624, 556735499), (2251799813685248, 888719312), (4503599627370496, 444359656), (9007199254740992, 222179828), (18014398509481984, 111089914), (36028797018963968, 55544957)]⟩,⟨7,8,2238368967259711,[(1, 1), (7, 697544643), (49, 1145966199), (343, 163709457), (2401, 197773226), (16807, 28253318), (117649, 178422349), (823543, 25488907), (5764801, 875572076)]⟩,⟨11,4,152883612271,[(1, 1), (11, 887784091), (121, 191680656), (1331, 572290571), (14641, 495918461)]⟩,⟨13,3,69587443,[(1, 1), (13, 469501202), (169, 505616679), (2197, 602295033)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_60_5_3 : Claim 60 5 3 :=
  certificate (s := 643418173) (rows := rows_60_5_3) product_60 critical_60_5 critical_60_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_62 : P 62 = 268312793608724542788958339316537387534786085519360000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_62_2 : 2 ^ ((62-1 : ℕ).factorial.factorization 2) = 72057594037927936 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_62_31 : 31 ^ ((62-1 : ℕ).factorial.factorization 31) = 31 := by decide +kernel
private def rows_62_2_31 : List Layer := [⟨3,27,15751649976596373574842529296875,[(1, 1), (3, 21), (9, 7), (27, 23), (81, 18), (243, 6), (729, 2), (2187, 11), (6561, 14), (19683, 15), (59049, 5), (177147, 12), (531441, 4), (1594323, 22), (4782969, 28), (14348907, 30), (43046721, 10), (129140163, 24), (387420489, 8), (1162261467, 13), (3486784401, 25), (10460353203, 29), (31381059609, 20), (94143178827, 17), (282429536481, 16), (847288609443, 26), (2541865828329, 19), (7625597484987, 27)]⟩,⟨5,13,12903751660827749232511,[(1, 1), (5, 25), (25, 5), (125, 1), (625, 25), (3125, 5), (15625, 1), (78125, 25), (390625, 5), (1953125, 1), (9765625, 25), (48828125, 5), (244140625, 1), (1220703125, 25)]⟩,⟨7,8,2238368967259711,[(1, 1), (7, 9), (49, 19), (343, 16), (2401, 20), (16807, 25), (117649, 8), (823543, 10), (5764801, 28)]⟩,⟨11,4,152883612271,[(1, 1), (11, 17), (121, 10), (1331, 15), (14641, 7)]⟩,⟨13,3,69587443,[(1, 1), (13, 12), (169, 20), (2197, 23)]⟩,⟨17,2,240787,[(1, 1), (17, 11), (289, 28)]⟩,⟨19,2,667,[(1, 1), (19, 18), (361, 14)]⟩,⟨23,1,29,[(1, 1), (23, 27)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_62_2_31 : Claim 62 2 31 :=
  certificate (s := 15) (rows := rows_62_2_31) product_62 critical_62_2 critical_62_31
    (by decide) (by decide +kernel)
private def rows_62_31_2 : List Layer := [⟨3,27,15751649976596373574842529296875,[(1, 1), (3, 21), (9, 7), (27, 23), (81, 18), (243, 6), (729, 2), (2187, 11), (6561, 14), (19683, 15), (59049, 5), (177147, 12), (531441, 4), (1594323, 22), (4782969, 28), (14348907, 30), (43046721, 10), (129140163, 24), (387420489, 8), (1162261467, 13), (3486784401, 25), (10460353203, 29), (31381059609, 20), (94143178827, 17), (282429536481, 16), (847288609443, 26), (2541865828329, 19), (7625597484987, 27)]⟩,⟨5,13,12903751660827749232511,[(1, 1), (5, 25), (25, 5), (125, 1), (625, 25), (3125, 5), (15625, 1), (78125, 25), (390625, 5), (1953125, 1), (9765625, 25), (48828125, 5), (244140625, 1), (1220703125, 25)]⟩,⟨7,8,2238368967259711,[(1, 1), (7, 9), (49, 19), (343, 16), (2401, 20), (16807, 25), (117649, 8), (823543, 10), (5764801, 28)]⟩,⟨11,4,152883612271,[(1, 1), (11, 17), (121, 10), (1331, 15), (14641, 7)]⟩,⟨13,3,69587443,[(1, 1), (13, 12), (169, 20), (2197, 23)]⟩,⟨17,2,240787,[(1, 1), (17, 11), (289, 28)]⟩,⟨19,2,667,[(1, 1), (19, 18), (361, 14)]⟩,⟨23,1,29,[(1, 1), (23, 27)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_62_31_2 : Claim 62 31 2 :=
  certificate (s := 16) (rows := rows_62_31_2) product_62 critical_62_31 critical_62_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_63 : P 63 = 16903705997349646195704375376941855414691523387719680000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_63_3 : 3 ^ ((63-1 : ℕ).factorial.factorization 3) = 22876792454961 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_63_7 : 7 ^ ((63-1 : ℕ).factorial.factorization 7) = 40353607 := by decide +kernel
private def rows_63_3_7 : List Layer := [⟨2,56,254111711371036527099609375,[(1, 1), (2, 20176804), (4, 10088402), (8, 5044201), (16, 22698904), (32, 11349452), (64, 5674726), (128, 2837363), (256, 21595485), (512, 30974546), (1024, 15487273), (2048, 27920440), (4096, 13960220), (8192, 6980110), (16384, 3490055), (32768, 21921831), (65536, 31137719), (131072, 35745663), (262144, 38049635), (524288, 39201621), (1048576, 39777614), (2097152, 19888807), (4194304, 30121207), (8388608, 35237407), (16777216, 37795507), (33554432, 39074557), (67108864, 39714082), (134217728, 19857041), (268435456, 30105324), (536870912, 15052662), (1073741824, 7526331), (2147483648, 23939969), (4294967296, 32146788), (8589934592, 16073394), (17179869184, 8036697), (34359738368, 24195152), (68719476736, 12097576), (137438953472, 6048788), (274877906944, 3024394), (549755813888, 1512197), (1099511627776, 20932902), (2199023255552, 10466451), (4398046511104, 25410029), (8796093022208, 32881818), (17592186044416, 16440909), (35184372088832, 28397258), (70368744177664, 14198629), (140737488355328, 27276118), (281474976710656, 13638059), (562949953421312, 26995833), (1125899906842624, 33674720), (2251799813685248, 16837360), (4503599627370496, 8418680), (9007199254740992, 4209340), (18014398509481984, 2104670), (36028797018963968, 1052335), (72057594037927936, 20702971)]⟩,⟨3,1,84703903790345509033203125,[(1, 1), (3, 26902405)]⟩,⟨5,13,69389437985051041,[(1, 1), (5, 16141443), (25, 11299010), (125, 2259802), (625, 32734846), (3125, 22688412), (15625, 36820568), (78125, 15434835), (390625, 3086967), (1953125, 32900279), (9765625, 30792220), (48828125, 6158444), (244140625, 25443853), (1220703125, 13159492)]⟩,⟨11,4,4739391980401,[(1, 1), (11, 14674039), (121, 8671023), (1331, 11793804), (14641, 1072164)]⟩,⟨13,3,2157210733,[(1, 1), (13, 24832989), (169, 17430848), (2197, 29277947)]⟩,⟨17,2,7464397,[(1, 1), (17, 11868708), (289, 19688092)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_63_3_7 : Claim 63 3 7 :=
  certificate (s := 19369964) (rows := rows_63_3_7) product_63 critical_63_3 critical_63_7
    (by decide) (by decide +kernel)
private def rows_63_7_3 : List Layer := [⟨2,56,254111711371036527099609375,[(1, 1), (2, 20176804), (4, 10088402), (8, 5044201), (16, 22698904), (32, 11349452), (64, 5674726), (128, 2837363), (256, 21595485), (512, 30974546), (1024, 15487273), (2048, 27920440), (4096, 13960220), (8192, 6980110), (16384, 3490055), (32768, 21921831), (65536, 31137719), (131072, 35745663), (262144, 38049635), (524288, 39201621), (1048576, 39777614), (2097152, 19888807), (4194304, 30121207), (8388608, 35237407), (16777216, 37795507), (33554432, 39074557), (67108864, 39714082), (134217728, 19857041), (268435456, 30105324), (536870912, 15052662), (1073741824, 7526331), (2147483648, 23939969), (4294967296, 32146788), (8589934592, 16073394), (17179869184, 8036697), (34359738368, 24195152), (68719476736, 12097576), (137438953472, 6048788), (274877906944, 3024394), (549755813888, 1512197), (1099511627776, 20932902), (2199023255552, 10466451), (4398046511104, 25410029), (8796093022208, 32881818), (17592186044416, 16440909), (35184372088832, 28397258), (70368744177664, 14198629), (140737488355328, 27276118), (281474976710656, 13638059), (562949953421312, 26995833), (1125899906842624, 33674720), (2251799813685248, 16837360), (4503599627370496, 8418680), (9007199254740992, 4209340), (18014398509481984, 2104670), (36028797018963968, 1052335), (72057594037927936, 20702971)]⟩,⟨3,1,84703903790345509033203125,[(1, 1), (3, 26902405)]⟩,⟨5,13,69389437985051041,[(1, 1), (5, 16141443), (25, 11299010), (125, 2259802), (625, 32734846), (3125, 22688412), (15625, 36820568), (78125, 15434835), (390625, 3086967), (1953125, 32900279), (9765625, 30792220), (48828125, 6158444), (244140625, 25443853), (1220703125, 13159492)]⟩,⟨11,4,4739391980401,[(1, 1), (11, 14674039), (121, 8671023), (1331, 11793804), (14641, 1072164)]⟩,⟨13,3,2157210733,[(1, 1), (13, 24832989), (169, 17430848), (2197, 29277947)]⟩,⟨17,2,7464397,[(1, 1), (17, 11868708), (289, 19688092)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_63_7_3 : Claim 63 7 3 :=
  certificate (s := 20983643) (rows := rows_63_7_3) product_63 critical_63_7 critical_63_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_65 : P 65 = 70319416948974528174130201568078118525116737292913868800000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_65_5 : 5 ^ ((65-1 : ℕ).factorial.factorization 5) = 6103515625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_65_13 : 13 ^ ((65-1 : ℕ).factorial.factorization 13) = 28561 := by decide +kernel
private def rows_65_5_13 : List Layer := [⟨2,62,87470590833618428254342730786603793,[(1, 1), (2, 14281), (4, 21421), (8, 24991), (16, 26776), (32, 13388), (64, 6694), (128, 3347), (256, 15954), (512, 7977), (1024, 18269), (2048, 23415), (4096, 25988), (8192, 12994), (16384, 6497), (32768, 17529), (65536, 23045), (131072, 25803), (262144, 27182), (524288, 13591), (1048576, 21076), (2097152, 10538), (4194304, 5269), (8388608, 16915), (16777216, 22738), (33554432, 11369), (67108864, 19965), (134217728, 24263), (268435456, 26412), (536870912, 13206), (1073741824, 6603), (2147483648, 17582), (4294967296, 8791), (8589934592, 18676), (17179869184, 9338), (34359738368, 4669), (68719476736, 16615), (137438953472, 22588), (274877906944, 11294), (549755813888, 5647), (1099511627776, 17104), (2199023255552, 8552), (4398046511104, 4276), (8796093022208, 2138), (17592186044416, 1069), (35184372088832, 14815), (70368744177664, 21688), (140737488355328, 10844), (281474976710656, 5422), (562949953421312, 2711), (1125899906842624, 15636), (2251799813685248, 7818), (4503599627370496, 3909), (9007199254740992, 16235), (18014398509481984, 22398), (36028797018963968, 11199), (72057594037927936, 19880), (144115188075855872, 9940), (288230376151711744, 4970), (576460752303423488, 2485), (1152921504606846976, 15523), (2305843009213693952, 22042), (4611686018427387904, 11021)]⟩,⟨3,29,1274517118980255613771,[(1, 1), (3, 19041), (9, 6347), (27, 11636), (81, 13399), (243, 23507), (729, 17356), (2187, 24826), (6561, 27316), (19683, 28146), (59049, 9382), (177147, 22168), (531441, 26430), (1594323, 8810), (4782969, 12457), (14348907, 23193), (43046721, 7731), (129140163, 2577), (387420489, 859), (1162261467, 19327), (3486784401, 25483), (10460353203, 27535), (31381059609, 28219), (94143178827, 28447), (282429536481, 28523), (847288609443, 19028), (2541865828329, 15863), (7625597484987, 14808), (22876792454961, 4936), (68630377364883, 20686)]⟩,⟨7,9,31583722341853,[(1, 1), (7, 24481), (49, 23898), (343, 3414), (2401, 8648), (16807, 17556), (117649, 2508), (823543, 20759), (5764801, 15206), (40353607, 22573)]⟩,⟨11,4,2157210733,[(1, 1), (11, 5193), (121, 5665), (1331, 515), (14641, 18222)]⟩,⟨17,2,7464397,[(1, 1), (17, 26881), (289, 23422)]⟩,⟨19,2,20677,[(1, 1), (19, 21045), (361, 25159)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_65_5_13 : Claim 65 5 13 :=
  certificate (s := 10323) (rows := rows_65_5_13) product_65 critical_65_5 critical_65_13
    (by decide) (by decide +kernel)
private def rows_65_13_5 : List Layer := [⟨2,62,87470590833618428254342730786603793,[(1, 1), (2, 14281), (4, 21421), (8, 24991), (16, 26776), (32, 13388), (64, 6694), (128, 3347), (256, 15954), (512, 7977), (1024, 18269), (2048, 23415), (4096, 25988), (8192, 12994), (16384, 6497), (32768, 17529), (65536, 23045), (131072, 25803), (262144, 27182), (524288, 13591), (1048576, 21076), (2097152, 10538), (4194304, 5269), (8388608, 16915), (16777216, 22738), (33554432, 11369), (67108864, 19965), (134217728, 24263), (268435456, 26412), (536870912, 13206), (1073741824, 6603), (2147483648, 17582), (4294967296, 8791), (8589934592, 18676), (17179869184, 9338), (34359738368, 4669), (68719476736, 16615), (137438953472, 22588), (274877906944, 11294), (549755813888, 5647), (1099511627776, 17104), (2199023255552, 8552), (4398046511104, 4276), (8796093022208, 2138), (17592186044416, 1069), (35184372088832, 14815), (70368744177664, 21688), (140737488355328, 10844), (281474976710656, 5422), (562949953421312, 2711), (1125899906842624, 15636), (2251799813685248, 7818), (4503599627370496, 3909), (9007199254740992, 16235), (18014398509481984, 22398), (36028797018963968, 11199), (72057594037927936, 19880), (144115188075855872, 9940), (288230376151711744, 4970), (576460752303423488, 2485), (1152921504606846976, 15523), (2305843009213693952, 22042), (4611686018427387904, 11021)]⟩,⟨3,29,1274517118980255613771,[(1, 1), (3, 19041), (9, 6347), (27, 11636), (81, 13399), (243, 23507), (729, 17356), (2187, 24826), (6561, 27316), (19683, 28146), (59049, 9382), (177147, 22168), (531441, 26430), (1594323, 8810), (4782969, 12457), (14348907, 23193), (43046721, 7731), (129140163, 2577), (387420489, 859), (1162261467, 19327), (3486784401, 25483), (10460353203, 27535), (31381059609, 28219), (94143178827, 28447), (282429536481, 28523), (847288609443, 19028), (2541865828329, 15863), (7625597484987, 14808), (22876792454961, 4936), (68630377364883, 20686)]⟩,⟨7,9,31583722341853,[(1, 1), (7, 24481), (49, 23898), (343, 3414), (2401, 8648), (16807, 17556), (117649, 2508), (823543, 20759), (5764801, 15206), (40353607, 22573)]⟩,⟨11,4,2157210733,[(1, 1), (11, 5193), (121, 5665), (1331, 515), (14641, 18222)]⟩,⟨17,2,7464397,[(1, 1), (17, 26881), (289, 23422)]⟩,⟨19,2,20677,[(1, 1), (19, 21045), (361, 25159)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_65_13_5 : Claim 65 13 5 :=
  certificate (s := 18238) (rows := rows_65_13_5) product_65 critical_65_13 critical_65_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_66 : P 66 = 4641081518632318859492593303493155822657704661332315340800000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_66_2 : 2 ^ ((66-1 : ℕ).factorial.factorization 2) = 9223372036854775808 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_66_3 : 3 ^ ((66-1 : ℕ).factorial.factorization 3) = 205891132094649 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_66_11 : 11 ^ ((66-1 : ℕ).factorial.factorization 11) = 161051 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_66_2_3 : Claim 66 2 3 :=
  certificate (s := 33982755056308) (rows := []) product_66 critical_66_2 critical_66_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_66_2_11 : Claim 66 2 11 :=
  certificate (s := 138571) (rows := []) product_66 critical_66_2 critical_66_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_66_3_2 : Claim 66 3 2 :=
  certificate (s := 171908377038341) (rows := []) product_66 critical_66_3 critical_66_2
    (by decide) (by decide +kernel)
private def rows_66_3_11 : List Layer := [⟨2,63,15174989612723983967840576171875,[(1, 1), (2, 80526), (4, 40263), (8, 100657), (16, 130854), (32, 65427), (64, 113239), (128, 137145), (256, 149098), (512, 74549), (1024, 117800), (2048, 58900), (4096, 29450), (8192, 14725), (16384, 87888), (32768, 43944), (65536, 21972), (131072, 10986), (262144, 5493), (524288, 83272), (1048576, 41636), (2097152, 20818), (4194304, 10409), (8388608, 85730), (16777216, 42865), (33554432, 101958), (67108864, 50979), (134217728, 106015), (268435456, 133533), (536870912, 147292), (1073741824, 73646), (2147483648, 36823), (4294967296, 98937), (8589934592, 129994), (17179869184, 64997), (34359738368, 113024), (68719476736, 56512), (137438953472, 28256), (274877906944, 14128), (549755813888, 7064), (1099511627776, 3532), (2199023255552, 1766), (4398046511104, 883), (8796093022208, 80967), (17592186044416, 121009), (35184372088832, 141030), (70368744177664, 70515), (140737488355328, 115783), (281474976710656, 138417), (562949953421312, 149734), (1125899906842624, 74867), (2251799813685248, 117959), (4503599627370496, 139505), (9007199254740992, 150278), (18014398509481984, 75139), (36028797018963968, 118095), (72057594037927936, 139573), (144115188075855872, 150312), (288230376151711744, 75156), (576460752303423488, 37578), (1152921504606846976, 18789), (2305843009213693952, 89920), (4611686018427387904, 44960), (9223372036854775808, 22480)]⟩,⟨5,14,2486270298148697533291,[(1, 1), (5, 128841), (25, 154609), (125, 63132), (625, 109257), (3125, 118482), (15625, 120327), (78125, 120696), (390625, 152980), (1953125, 30596), (9765625, 134960), (48828125, 26992), (244140625, 102029), (1220703125, 52616), (6103515625, 139364)]⟩,⟨7,9,61612095745213,[(1, 1), (7, 69022), (49, 147904), (343, 90151), (2401, 35886), (16807, 120163), (117649, 86188), (823543, 127349), (5764801, 41200), (40353607, 28893)]⟩,⟨13,4,2157210733,[(1, 1), (13, 136274), (169, 134368), (2197, 10336), (28561, 137069)]⟩,⟨17,2,7464397,[(1, 1), (17, 47368), (289, 125943)]⟩,⟨19,2,20677,[(1, 1), (19, 67811), (361, 3569)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_66_3_11 : Claim 66 3 11 :=
  certificate (s := 60015) (rows := rows_66_3_11) product_66 critical_66_3 critical_66_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_66_11_2 : Claim 66 11 2 :=
  certificate (s := 22480) (rows := []) product_66 critical_66_11 critical_66_2
    (by decide) (by decide +kernel)
private def rows_66_11_3 : List Layer := [⟨2,63,15174989612723983967840576171875,[(1, 1), (2, 80526), (4, 40263), (8, 100657), (16, 130854), (32, 65427), (64, 113239), (128, 137145), (256, 149098), (512, 74549), (1024, 117800), (2048, 58900), (4096, 29450), (8192, 14725), (16384, 87888), (32768, 43944), (65536, 21972), (131072, 10986), (262144, 5493), (524288, 83272), (1048576, 41636), (2097152, 20818), (4194304, 10409), (8388608, 85730), (16777216, 42865), (33554432, 101958), (67108864, 50979), (134217728, 106015), (268435456, 133533), (536870912, 147292), (1073741824, 73646), (2147483648, 36823), (4294967296, 98937), (8589934592, 129994), (17179869184, 64997), (34359738368, 113024), (68719476736, 56512), (137438953472, 28256), (274877906944, 14128), (549755813888, 7064), (1099511627776, 3532), (2199023255552, 1766), (4398046511104, 883), (8796093022208, 80967), (17592186044416, 121009), (35184372088832, 141030), (70368744177664, 70515), (140737488355328, 115783), (281474976710656, 138417), (562949953421312, 149734), (1125899906842624, 74867), (2251799813685248, 117959), (4503599627370496, 139505), (9007199254740992, 150278), (18014398509481984, 75139), (36028797018963968, 118095), (72057594037927936, 139573), (144115188075855872, 150312), (288230376151711744, 75156), (576460752303423488, 37578), (1152921504606846976, 18789), (2305843009213693952, 89920), (4611686018427387904, 44960), (9223372036854775808, 22480)]⟩,⟨5,14,2486270298148697533291,[(1, 1), (5, 128841), (25, 154609), (125, 63132), (625, 109257), (3125, 118482), (15625, 120327), (78125, 120696), (390625, 152980), (1953125, 30596), (9765625, 134960), (48828125, 26992), (244140625, 102029), (1220703125, 52616), (6103515625, 139364)]⟩,⟨7,9,61612095745213,[(1, 1), (7, 69022), (49, 147904), (343, 90151), (2401, 35886), (16807, 120163), (117649, 86188), (823543, 127349), (5764801, 41200), (40353607, 28893)]⟩,⟨13,4,2157210733,[(1, 1), (13, 136274), (169, 134368), (2197, 10336), (28561, 137069)]⟩,⟨17,2,7464397,[(1, 1), (17, 47368), (289, 125943)]⟩,⟨19,2,20677,[(1, 1), (19, 67811), (361, 3569)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_66_11_3 : Claim 66 11 3 :=
  certificate (s := 101036) (rows := rows_66_11_3) product_66 critical_66_11 critical_66_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_68 : P 68 = 315593543266997682445496344637534595940723916970597443174400000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_68_2 : 2 ^ ((68-1 : ℕ).factorial.factorization 2) = 18446744073709551616 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_68_17 : 17 ^ ((68-1 : ℕ).factorial.factorization 17) = 4913 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_68_2_17 : Claim 68 2 17 :=
  certificate (s := 4640) (rows := []) product_68 critical_68_2 critical_68_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_68_17_2 : Claim 68 17 2 :=
  certificate (s := 273) (rows := []) product_68 critical_68_17 critical_68_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_69 : P 69 = 21775954485422840088739247779989887119909950270971223579033600000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_69_3 : 3 ^ ((69-1 : ℕ).factorial.factorization 3) = 617673396283947 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_69_23 : 23 ^ ((69-1 : ℕ).factorial.factorization 23) = 529 := by decide +kernel
private def rows_69_3_23 : List Layer := [⟨2,65,1806395795044338078873033685302734375,[(1, 1), (2, 265), (4, 397), (8, 463), (16, 496), (32, 248), (64, 124), (128, 62), (256, 31), (512, 280), (1024, 140), (2048, 70), (4096, 35), (8192, 282), (16384, 141), (32768, 335), (65536, 432), (131072, 216), (262144, 108), (524288, 54), (1048576, 27), (2097152, 278), (4194304, 139), (8388608, 334), (16777216, 167), (33554432, 348), (67108864, 174), (134217728, 87), (268435456, 308), (536870912, 154), (1073741824, 77), (2147483648, 303), (4294967296, 416), (8589934592, 208), (17179869184, 104), (34359738368, 52), (68719476736, 26), (137438953472, 13), (274877906944, 271), (549755813888, 400), (1099511627776, 200), (2199023255552, 100), (4398046511104, 50), (8796093022208, 25), (17592186044416, 277), (35184372088832, 403), (70368744177664, 466), (140737488355328, 233), (281474976710656, 381), (562949953421312, 455), (1125899906842624, 492), (2251799813685248, 246), (4503599627370496, 123), (9007199254740992, 326), (18014398509481984, 163), (36028797018963968, 346), (72057594037927936, 173), (144115188075855872, 351), (288230376151711744, 440), (576460752303423488, 220), (1152921504606846976, 110), (2305843009213693952, 55), (4611686018427387904, 292), (9223372036854775808, 146), (18446744073709551616, 73), (36893488147419103232, 301)]⟩,⟨5,14,295959887060064350842557839,[(1, 1), (5, 106), (25, 127), (125, 237), (625, 259), (3125, 475), (15625, 95), (78125, 19), (390625, 427), (1953125, 297), (9765625, 271), (48828125, 160), (244140625, 32), (1220703125, 218), (6103515625, 361)]⟩,⟨7,9,7334161901811264377,[(1, 1), (7, 378), (49, 54), (343, 310), (2401, 271), (16807, 341), (117649, 351), (823543, 428), (5764801, 439), (40353607, 365)]⟩,⟨11,5,45539375116027,[(1, 1), (11, 481), (121, 188), (1331, 498), (14641, 430), (161051, 520)]⟩,⟨13,4,1594460107,[(1, 1), (13, 407), (169, 72), (2197, 209), (28561, 423)]⟩,⟨17,3,324539,[(1, 1), (17, 249), (289, 108), (4913, 442)]⟩,⟨19,2,899,[(1, 1), (19, 362), (361, 381)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_69_3_23 : Claim 69 3 23 :=
  certificate (s := 244) (rows := rows_69_3_23) product_69 critical_69_3 critical_69_23
    (by decide) (by decide +kernel)
private def rows_69_23_3 : List Layer := [⟨2,65,1806395795044338078873033685302734375,[(1, 1), (2, 265), (4, 397), (8, 463), (16, 496), (32, 248), (64, 124), (128, 62), (256, 31), (512, 280), (1024, 140), (2048, 70), (4096, 35), (8192, 282), (16384, 141), (32768, 335), (65536, 432), (131072, 216), (262144, 108), (524288, 54), (1048576, 27), (2097152, 278), (4194304, 139), (8388608, 334), (16777216, 167), (33554432, 348), (67108864, 174), (134217728, 87), (268435456, 308), (536870912, 154), (1073741824, 77), (2147483648, 303), (4294967296, 416), (8589934592, 208), (17179869184, 104), (34359738368, 52), (68719476736, 26), (137438953472, 13), (274877906944, 271), (549755813888, 400), (1099511627776, 200), (2199023255552, 100), (4398046511104, 50), (8796093022208, 25), (17592186044416, 277), (35184372088832, 403), (70368744177664, 466), (140737488355328, 233), (281474976710656, 381), (562949953421312, 455), (1125899906842624, 492), (2251799813685248, 246), (4503599627370496, 123), (9007199254740992, 326), (18014398509481984, 163), (36028797018963968, 346), (72057594037927936, 173), (144115188075855872, 351), (288230376151711744, 440), (576460752303423488, 220), (1152921504606846976, 110), (2305843009213693952, 55), (4611686018427387904, 292), (9223372036854775808, 146), (18446744073709551616, 73), (36893488147419103232, 301)]⟩,⟨5,14,295959887060064350842557839,[(1, 1), (5, 106), (25, 127), (125, 237), (625, 259), (3125, 475), (15625, 95), (78125, 19), (390625, 427), (1953125, 297), (9765625, 271), (48828125, 160), (244140625, 32), (1220703125, 218), (6103515625, 361)]⟩,⟨7,9,7334161901811264377,[(1, 1), (7, 378), (49, 54), (343, 310), (2401, 271), (16807, 341), (117649, 351), (823543, 428), (5764801, 439), (40353607, 365)]⟩,⟨11,5,45539375116027,[(1, 1), (11, 481), (121, 188), (1331, 498), (14641, 430), (161051, 520)]⟩,⟨13,4,1594460107,[(1, 1), (13, 407), (169, 72), (2197, 209), (28561, 423)]⟩,⟨17,3,324539,[(1, 1), (17, 249), (289, 108), (4913, 442)]⟩,⟨19,2,899,[(1, 1), (19, 362), (361, 381)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_69_23_3 : Claim 69 23 3 :=
  certificate (s := 285) (rows := rows_69_23_3) product_69 critical_69_23 critical_69_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_70 : P 70 = 1524316813979598806211747344599292098393696518967985650532352000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_70_2 : 2 ^ ((70-1 : ℕ).factorial.factorization 2) = 73786976294838206464 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_70_5 : 5 ^ ((70-1 : ℕ).factorial.factorization 5) = 30517578125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_70_7 : 7 ^ ((70-1 : ℕ).factorial.factorization 7) = 282475249 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_70_2_5 : Claim 70 2 5 :=
  certificate (s := 18811794816) (rows := []) product_70 critical_70_2 critical_70_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_70_2_7 : Claim 70 2 7 :=
  certificate (s := 87504549) (rows := []) product_70 critical_70_2 critical_70_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_70_5_2 : Claim 70 5 2 :=
  certificate (s := 11705783309) (rows := []) product_70 critical_70_5 critical_70_2
    (by decide) (by decide +kernel)
private def rows_70_5_7 : List Layer := [⟨2,66,2396431729426902513326050192991634051,[(1, 1), (2, 141237625), (4, 211856437), (8, 247165843), (16, 264820546), (32, 132410273), (64, 207442761), (128, 244959005), (256, 263717127), (512, 273096188), (1024, 136548094), (2048, 68274047), (4096, 175374648), (8192, 87687324), (16384, 43843662), (32768, 21921831), (65536, 152198540), (131072, 76099270), (262144, 38049635), (524288, 160262442), (1048576, 80131221), (2097152, 181303235), (4194304, 231889242), (8388608, 115944621), (16777216, 199209935), (33554432, 240842592), (67108864, 120421296), (134217728, 60210648), (268435456, 30105324), (536870912, 15052662), (1073741824, 7526331), (2147483648, 145000790), (4294967296, 72500395), (8589934592, 177487822), (17179869184, 88743911), (34359738368, 185609580), (68719476736, 92804790), (137438953472, 46402395), (274877906944, 164438822), (549755813888, 82219411), (1099511627776, 182347330), (2199023255552, 91173665), (4398046511104, 186824457), (8796093022208, 234649853), (17592186044416, 258562551), (35184372088832, 270518900), (70368744177664, 135259450), (140737488355328, 67629725), (281474976710656, 175052487), (562949953421312, 228763868), (1125899906842624, 114381934), (2251799813685248, 57190967), (4503599627370496, 169833108), (9007199254740992, 84916554), (18014398509481984, 42458277), (36028797018963968, 162466763), (72057594037927936, 222471006), (144115188075855872, 111235503), (288230376151711744, 196855376), (576460752303423488, 98427688), (1152921504606846976, 49213844), (2305843009213693952, 24606922), (4611686018427387904, 12303461), (9223372036854775808, 147389355), (18446744073709551616, 214932302), (36893488147419103232, 107466151), (73786976294838206464, 194970700)]⟩,⟨3,31,3879771646058158855433,[(1, 1), (3, 188316833), (9, 156930694), (27, 240627064), (81, 268525854), (243, 89508618), (729, 29836206), (2187, 9945402), (6561, 3315134), (19683, 95263461), (59049, 31754487), (177147, 10584829), (531441, 191845109), (1594323, 158106786), (4782969, 52702262), (14348907, 111725837), (43046721, 131400362), (129140163, 137958537), (387420489, 45986179), (1162261467, 203645559), (3486784401, 67881853), (10460353203, 210944117), (31381059609, 164473122), (94143178827, 54824374), (282429536481, 206591624), (847288609443, 163022291), (2541865828329, 148499180), (7625597484987, 143658143), (22876792454961, 142044464), (68630377364883, 141506571), (205891132094649, 47168857), (617673396283947, 204039785)]⟩,⟨11,5,24090329436378283,[(1, 1), (11, 256795681), (121, 49024630), (1331, 132854625), (14641, 243193806), (161051, 73467664)]⟩,⟨13,4,843469396603,[(1, 1), (13, 65186596), (169, 178845276), (2197, 231045982), (28561, 169874825)]⟩,⟨17,3,171681131,[(1, 1), (17, 132929529), (289, 140748913), (4913, 174441259)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_70_5_7 : Claim 70 5 7 :=
  certificate (s := 49512093) (rows := rows_70_5_7) product_70 critical_70_5 critical_70_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_70_7_2 : Claim 70 7 2 :=
  certificate (s := 194970700) (rows := []) product_70 critical_70_7 critical_70_2
    (by decide) (by decide +kernel)
private def rows_70_7_5 : List Layer := [⟨2,66,2396431729426902513326050192991634051,[(1, 1), (2, 141237625), (4, 211856437), (8, 247165843), (16, 264820546), (32, 132410273), (64, 207442761), (128, 244959005), (256, 263717127), (512, 273096188), (1024, 136548094), (2048, 68274047), (4096, 175374648), (8192, 87687324), (16384, 43843662), (32768, 21921831), (65536, 152198540), (131072, 76099270), (262144, 38049635), (524288, 160262442), (1048576, 80131221), (2097152, 181303235), (4194304, 231889242), (8388608, 115944621), (16777216, 199209935), (33554432, 240842592), (67108864, 120421296), (134217728, 60210648), (268435456, 30105324), (536870912, 15052662), (1073741824, 7526331), (2147483648, 145000790), (4294967296, 72500395), (8589934592, 177487822), (17179869184, 88743911), (34359738368, 185609580), (68719476736, 92804790), (137438953472, 46402395), (274877906944, 164438822), (549755813888, 82219411), (1099511627776, 182347330), (2199023255552, 91173665), (4398046511104, 186824457), (8796093022208, 234649853), (17592186044416, 258562551), (35184372088832, 270518900), (70368744177664, 135259450), (140737488355328, 67629725), (281474976710656, 175052487), (562949953421312, 228763868), (1125899906842624, 114381934), (2251799813685248, 57190967), (4503599627370496, 169833108), (9007199254740992, 84916554), (18014398509481984, 42458277), (36028797018963968, 162466763), (72057594037927936, 222471006), (144115188075855872, 111235503), (288230376151711744, 196855376), (576460752303423488, 98427688), (1152921504606846976, 49213844), (2305843009213693952, 24606922), (4611686018427387904, 12303461), (9223372036854775808, 147389355), (18446744073709551616, 214932302), (36893488147419103232, 107466151), (73786976294838206464, 194970700)]⟩,⟨3,31,3879771646058158855433,[(1, 1), (3, 188316833), (9, 156930694), (27, 240627064), (81, 268525854), (243, 89508618), (729, 29836206), (2187, 9945402), (6561, 3315134), (19683, 95263461), (59049, 31754487), (177147, 10584829), (531441, 191845109), (1594323, 158106786), (4782969, 52702262), (14348907, 111725837), (43046721, 131400362), (129140163, 137958537), (387420489, 45986179), (1162261467, 203645559), (3486784401, 67881853), (10460353203, 210944117), (31381059609, 164473122), (94143178827, 54824374), (282429536481, 206591624), (847288609443, 163022291), (2541865828329, 148499180), (7625597484987, 143658143), (22876792454961, 142044464), (68630377364883, 141506571), (205891132094649, 47168857), (617673396283947, 204039785)]⟩,⟨11,5,24090329436378283,[(1, 1), (11, 256795681), (121, 49024630), (1331, 132854625), (14641, 243193806), (161051, 73467664)]⟩,⟨13,4,843469396603,[(1, 1), (13, 65186596), (169, 178845276), (2197, 231045982), (28561, 169874825)]⟩,⟨17,3,171681131,[(1, 1), (17, 132929529), (289, 140748913), (4913, 174441259)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_70_7_5 : Claim 70 7 5 :=
  certificate (s := 232963156) (rows := rows_70_7_5) product_70 critical_70_7 critical_70_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_72 : P 72 = 109750810606531114047245808811149031084346149365694966838329344000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_72_2 : 2 ^ ((72-1 : ℕ).factorial.factorization 2) = 147573952589676412928 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_72_3 : 3 ^ ((72-1 : ℕ).factorial.factorization 3) = 1853020188851841 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_72_2_3 : Claim 72 2 3 :=
  certificate (s := 156542271262006) (rows := []) product_72 critical_72_2 critical_72_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_72_3_2 : Claim 72 3 2 :=
  certificate (s := 1696477917589835) (rows := []) product_72 critical_72_3 critical_72_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_74 : P 74 = 8121559984883302439496189852025028300241615053061427546036371456000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_74_2 : 2 ^ ((74-1 : ℕ).factorial.factorization 2) = 1180591620717411303424 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_74_37 : 37 ^ ((74-1 : ℕ).factorial.factorization 37) = 37 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_74_2_37 : Claim 74 2 37 :=
  certificate (s := 33) (rows := []) product_74 critical_74_2 critical_74_37
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_74_37_2 : Claim 74 37 2 :=
  certificate (s := 4) (rows := []) product_74 critical_74_37 critical_74_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_75 : P 75 = 609116998866247682962214238901877122518121128979607065952727859200000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_75_3 : 3 ^ ((75-1 : ℕ).factorial.factorization 3) = 16677181699666569 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_75_5 : 5 ^ ((75-1 : ℕ).factorial.factorization 5) = 152587890625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_75_3_5 : Claim 75 3 5 :=
  certificate (s := 22681787596) (rows := []) product_75 critical_75_3 critical_75_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_75_5_3 : Claim 75 5 3 :=
  certificate (s := 129906103029) (rows := []) product_75 critical_75_5 critical_75_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_76 : P 76 = 46292891913834823905128282156542661311377205802450137012407317299200000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_76_2 : 2 ^ ((76-1 : ℕ).factorial.factorization 2) = 2361183241434822606848 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_76_19 : 19 ^ ((76-1 : ℕ).factorial.factorization 19) = 6859 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_76_2_19 : Claim 76 2 19 :=
  certificate (s := 1898) (rows := []) product_76 critical_76_2 critical_76_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_76_19_2 : Claim 76 19 2 :=
  certificate (s := 4961) (rows := []) product_76 critical_76_19 critical_76_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_77 : P 77 = 3564552677365281440694877726053784920976044846788660549955363432038400000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_77_7 : 7 ^ ((77-1 : ℕ).factorial.factorization 7) = 1977326743 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_77_11 : 11 ^ ((77-1 : ℕ).factorial.factorization 11) = 1771561 := by decide +kernel
private def rows_77_7_11 : List Layer := [⟨2,72,215481900981415288758984525347047409820556640625,[(1, 1), (2, 885781), (4, 1328671), (8, 1550116), (16, 775058), (32, 387529), (64, 1079545), (128, 1425553), (256, 1598557), (512, 1685059), (1024, 1728310), (2048, 864155), (4096, 1317858), (8192, 658929), (16384, 1215245), (32768, 1493403), (65536, 1632482), (131072, 816241), (262144, 1293901), (524288, 1532731), (1048576, 1652146), (2097152, 826073), (4194304, 1298817), (8388608, 1535189), (16777216, 1653375), (33554432, 1712468), (67108864, 856234), (134217728, 428117), (268435456, 1099839), (536870912, 1435700), (1073741824, 717850), (2147483648, 358925), (4294967296, 1065243), (8589934592, 1418402), (17179869184, 709201), (34359738368, 1240381), (68719476736, 1505971), (137438953472, 1638766), (274877906944, 819383), (549755813888, 1295472), (1099511627776, 647736), (2199023255552, 323868), (4398046511104, 161934), (8796093022208, 80967), (17592186044416, 926264), (35184372088832, 463132), (70368744177664, 231566), (140737488355328, 115783), (281474976710656, 943672), (562949953421312, 471836), (1125899906842624, 235918), (2251799813685248, 117959), (4503599627370496, 944760), (9007199254740992, 472380), (18014398509481984, 236190), (36028797018963968, 118095), (72057594037927936, 944828), (144115188075855872, 472414), (288230376151711744, 236207), (576460752303423488, 1003884), (1152921504606846976, 501942), (2305843009213693952, 250971), (4611686018427387904, 1011266), (9223372036854775808, 505633), (18446744073709551616, 1138597), (36893488147419103232, 1455079), (73786976294838206464, 1613320), (147573952589676412928, 806660), (295147905179352825856, 403330), (590295810358705651712, 201665), (1180591620717411303424, 986613), (2361183241434822606848, 1379087), (4722366482869645213696, 1575324)]⟩,⟨3,34,12920762324351450308990478515625,[(1, 1), (3, 1181041), (9, 1574721), (27, 524907), (81, 174969), (243, 58323), (729, 19441), (2187, 1187521), (6561, 1576881), (19683, 525627), (59049, 175209), (177147, 58403), (531441, 609988), (1594323, 1384370), (4782969, 1051977), (14348907, 350659), (43046721, 1297927), (129140163, 1613683), (387420489, 1718935), (1162261467, 1754019), (3486784401, 584673), (10460353203, 194891), (31381059609, 655484), (94143178827, 809015), (282429536481, 860192), (847288609443, 877251), (2541865828329, 292417), (7625597484987, 1278513), (22876792454961, 426171), (68630377364883, 142057), (205891132094649, 1228393), (617673396283947, 1590505), (1853020188851841, 1711209), (5559060566555523, 570403), (16677181699666569, 1371175)]⟩,⟨5,17,16935501593773932949,[(1, 1), (5, 1417249), (25, 637762), (125, 1190489), (625, 592410), (3125, 118482), (15625, 1086633), (78125, 925951), (390625, 1602439), (1953125, 674800), (9765625, 134960), (48828125, 26992), (244140625, 1068335), (1220703125, 213667), (6103515625, 1105670), (30517578125, 221134), (152587890625, 398539), (762939453125, 434020)]⟩,⟨13,4,592958985811909,[(1, 1), (13, 136274), (169, 1100674), (2197, 493489), (28561, 1264426)]⟩,⟨17,3,120691835093,[(1, 1), (17, 208419), (289, 1575402), (4913, 822137)]⟩,⟨19,3,17596127,[(1, 1), (19, 1678321), (361, 647773), (6859, 1246214)]⟩,⟨23,2,33263,[(1, 1), (23, 385122), (529, 324842)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_77_7_11 : Claim 77 7 11 :=
  certificate (s := 1386421) (rows := rows_77_7_11) product_77 critical_77_7 critical_77_11
    (by decide) (by decide +kernel)
private def rows_77_11_7 : List Layer := [⟨2,72,215481900981415288758984525347047409820556640625,[(1, 1), (2, 885781), (4, 1328671), (8, 1550116), (16, 775058), (32, 387529), (64, 1079545), (128, 1425553), (256, 1598557), (512, 1685059), (1024, 1728310), (2048, 864155), (4096, 1317858), (8192, 658929), (16384, 1215245), (32768, 1493403), (65536, 1632482), (131072, 816241), (262144, 1293901), (524288, 1532731), (1048576, 1652146), (2097152, 826073), (4194304, 1298817), (8388608, 1535189), (16777216, 1653375), (33554432, 1712468), (67108864, 856234), (134217728, 428117), (268435456, 1099839), (536870912, 1435700), (1073741824, 717850), (2147483648, 358925), (4294967296, 1065243), (8589934592, 1418402), (17179869184, 709201), (34359738368, 1240381), (68719476736, 1505971), (137438953472, 1638766), (274877906944, 819383), (549755813888, 1295472), (1099511627776, 647736), (2199023255552, 323868), (4398046511104, 161934), (8796093022208, 80967), (17592186044416, 926264), (35184372088832, 463132), (70368744177664, 231566), (140737488355328, 115783), (281474976710656, 943672), (562949953421312, 471836), (1125899906842624, 235918), (2251799813685248, 117959), (4503599627370496, 944760), (9007199254740992, 472380), (18014398509481984, 236190), (36028797018963968, 118095), (72057594037927936, 944828), (144115188075855872, 472414), (288230376151711744, 236207), (576460752303423488, 1003884), (1152921504606846976, 501942), (2305843009213693952, 250971), (4611686018427387904, 1011266), (9223372036854775808, 505633), (18446744073709551616, 1138597), (36893488147419103232, 1455079), (73786976294838206464, 1613320), (147573952589676412928, 806660), (295147905179352825856, 403330), (590295810358705651712, 201665), (1180591620717411303424, 986613), (2361183241434822606848, 1379087), (4722366482869645213696, 1575324)]⟩,⟨3,34,12920762324351450308990478515625,[(1, 1), (3, 1181041), (9, 1574721), (27, 524907), (81, 174969), (243, 58323), (729, 19441), (2187, 1187521), (6561, 1576881), (19683, 525627), (59049, 175209), (177147, 58403), (531441, 609988), (1594323, 1384370), (4782969, 1051977), (14348907, 350659), (43046721, 1297927), (129140163, 1613683), (387420489, 1718935), (1162261467, 1754019), (3486784401, 584673), (10460353203, 194891), (31381059609, 655484), (94143178827, 809015), (282429536481, 860192), (847288609443, 877251), (2541865828329, 292417), (7625597484987, 1278513), (22876792454961, 426171), (68630377364883, 142057), (205891132094649, 1228393), (617673396283947, 1590505), (1853020188851841, 1711209), (5559060566555523, 570403), (16677181699666569, 1371175)]⟩,⟨5,17,16935501593773932949,[(1, 1), (5, 1417249), (25, 637762), (125, 1190489), (625, 592410), (3125, 118482), (15625, 1086633), (78125, 925951), (390625, 1602439), (1953125, 674800), (9765625, 134960), (48828125, 26992), (244140625, 1068335), (1220703125, 213667), (6103515625, 1105670), (30517578125, 221134), (152587890625, 398539), (762939453125, 434020)]⟩,⟨13,4,592958985811909,[(1, 1), (13, 136274), (169, 1100674), (2197, 493489), (28561, 1264426)]⟩,⟨17,3,120691835093,[(1, 1), (17, 208419), (289, 1575402), (4913, 822137)]⟩,⟨19,3,17596127,[(1, 1), (19, 1678321), (361, 647773), (6859, 1246214)]⟩,⟨23,2,33263,[(1, 1), (23, 385122), (529, 324842)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_77_11_7 : Claim 77 11 7 :=
  certificate (s := 385140) (rows := rows_77_11_7) product_77 critical_77_11 critical_77_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_78 : P 78 = 278035108834491952374200462632195223836131498049515522896518347698995200000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_78_2 : 2 ^ ((78-1 : ℕ).factorial.factorization 2) = 9444732965739290427392 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_78_3 : 3 ^ ((78-1 : ℕ).factorial.factorization 3) = 50031545098999707 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_78_13 : 13 ^ ((78-1 : ℕ).factorial.factorization 13) = 371293 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_78_2_3 : Claim 78 2 3 :=
  certificate (s := 44764464909940753) (rows := []) product_78 critical_78_2 critical_78_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_78_2_13 : Claim 78 2 13 :=
  certificate (s := 163286) (rows := []) product_78 critical_78_2 critical_78_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_78_3_2 : Claim 78 3 2 :=
  certificate (s := 5267080189058954) (rows := []) product_78 critical_78_3 critical_78_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_78_3_13 : Claim 78 3 13 :=
  certificate (s := 99798) (rows := []) product_78 critical_78_3 critical_78_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_78_13_2 : Claim 78 13 2 :=
  certificate (s := 208007) (rows := []) product_78 critical_78_13 critical_78_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_78_13_3 : Claim 78 13 3 :=
  certificate (s := 271495) (rows := []) product_78 critical_78_13 critical_78_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_80 : P 80 = 22242808706759356189936037010575617906890519843961241831721467815919616000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_80_2 : 2 ^ ((80-1 : ℕ).factorial.factorization 2) = 18889465931478580854784 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_80_5 : 5 ^ ((80-1 : ℕ).factorial.factorization 5) = 3814697265625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_80_2_5 : Claim 80 2 5 :=
  certificate (s := 1388623288261) (rows := []) product_80 critical_80_2 critical_80_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_80_5_2 : Claim 80 5 2 :=
  certificate (s := 2426073977364) (rows := []) product_80 critical_80_5 critical_80_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_82 : P 82 = 147736735430295643813555157824243254137566832803590568246293989233338089472000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_82_2 : 2 ^ ((82-1 : ℕ).factorial.factorization 2) = 302231454903657293676544 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_82_41 : 41 ^ ((82-1 : ℕ).factorial.factorization 41) = 41 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_82_2_41 : Claim 82 2 41 :=
  certificate (s := 37) (rows := []) product_82 critical_82_2 critical_82_41
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_82_41_2 : Claim 82 41 2 :=
  certificate (s := 4) (rows := []) product_82 critical_82_41 critical_82_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_84 : P 84 = 12409885776144834080338633257236433347555613955501607732688695095600399515648000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_84_2 : 2 ^ ((84-1 : ℕ).factorial.factorization 2) = 604462909807314587353088 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_84_3 : 3 ^ ((84-1 : ℕ).factorial.factorization 3) = 12157665459056928801 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_84_7 : 7 ^ ((84-1 : ℕ).factorial.factorization 7) = 13841287201 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_84_2_3 : Claim 84 2 3 :=
  certificate (s := 948953572968696646) (rows := []) product_84 critical_84_2 critical_84_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_84_2_7 : Claim 84 2 7 :=
  certificate (s := 2410256950) (rows := []) product_84 critical_84_2 critical_84_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_84_3_2 : Claim 84 3 2 :=
  certificate (s := 11208711886088232155) (rows := []) product_84 critical_84_3 critical_84_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_84_3_7 : Claim 84 3 7 :=
  certificate (s := 13167945852) (rows := []) product_84 critical_84_3 critical_84_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_84_7_2 : Claim 84 7 2 :=
  certificate (s := 11431030251) (rows := []) product_84 critical_84_7 critical_84_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_84_7_3 : Claim 84 7 3 :=
  certificate (s := 673341349) (rows := []) product_84 critical_84_7 critical_84_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_85 : P 85 = 1054840290972310896828783826865096834542227186217636657278539083126033958830080000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_85_5 : 5 ^ ((85-1 : ℕ).factorial.factorization 5) = 19073486328125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_85_17 : 17 ^ ((85-1 : ℕ).factorial.factorization 17) = 83521 := by decide +kernel
private def rows_85_5_17 : List Layer := [⟨2,80,547723391768499469421009788427202276042052632023475249,[(1, 1), (2, 41761), (4, 62641), (8, 73081), (16, 78301), (32, 80911), (64, 82216), (128, 41108), (256, 20554), (512, 10277), (1024, 46899), (2048, 65210), (4096, 32605), (8192, 58063), (16384, 70792), (32768, 35396), (65536, 17698), (131072, 8849), (262144, 46185), (524288, 64853), (1048576, 74187), (2097152, 78854), (4194304, 39427), (8388608, 61474), (16777216, 30737), (33554432, 57129), (67108864, 70325), (134217728, 76923), (268435456, 80222), (536870912, 40111), (1073741824, 61816), (2147483648, 30908), (4294967296, 15454), (8589934592, 7727), (17179869184, 45624), (34359738368, 22812), (68719476736, 11406), (137438953472, 5703), (274877906944, 44612), (549755813888, 22306), (1099511627776, 11153), (2199023255552, 47337), (4398046511104, 65429), (8796093022208, 74475), (17592186044416, 78998), (35184372088832, 39499), (70368744177664, 61510), (140737488355328, 30755), (281474976710656, 57138), (562949953421312, 28569), (1125899906842624, 56045), (2251799813685248, 69783), (4503599627370496, 76652), (9007199254740992, 38326), (18014398509481984, 19163), (36028797018963968, 51342), (72057594037927936, 25671), (144115188075855872, 54596), (288230376151711744, 27298), (576460752303423488, 13649), (1152921504606846976, 48585), (2305843009213693952, 66053), (4611686018427387904, 74787), (9223372036854775808, 79154), (18446744073709551616, 39577), (36893488147419103232, 61549), (73786976294838206464, 72535), (147573952589676412928, 78028), (295147905179352825856, 39014), (590295810358705651712, 19507), (1180591620717411303424, 51514), (2361183241434822606848, 25757), (4722366482869645213696, 54639), (9444732965739290427392, 69080), (18889465931478580854784, 34540), (37778931862957161709568, 17270), (75557863725914323419136, 8635), (151115727451828646838272, 46078), (302231454903657293676544, 23039), (604462909807314587353088, 53280), (1208925819614629174706176, 26640)]⟩,⟨3,40,45051691347574423387460500630764049,[(1, 1), (3, 55681), (9, 74241), (27, 24747), (81, 8249), (243, 30590), (729, 38037), (2187, 12679), (6561, 59907), (19683, 19969), (59049, 62337), (177147, 20779), (531441, 62607), (1594323, 20869), (4782969, 62637), (14348907, 20879), (43046721, 34800), (129140163, 11600), (387420489, 31707), (1162261467, 10569), (3486784401, 3523), (10460353203, 56855), (31381059609, 46792), (94143178827, 71278), (282429536481, 79440), (847288609443, 26480), (2541865828329, 36667), (7625597484987, 67903), (22876792454961, 78315), (68630377364883, 26105), (205891132094649, 36542), (617673396283947, 40021), (1853020188851841, 69021), (5559060566555523, 23007), (16677181699666569, 7669), (50031545098999707, 58237), (150094635296999121, 75093), (450283905890997363, 25031), (1350851717672992089, 36184), (4052555153018976267, 67742), (12157665459056928801, 50421)]⟩,⟨7,12,3254877288025606903051249,[(1, 1), (7, 59658), (49, 80112), (343, 83034), (2401, 11862), (16807, 73284), (117649, 70127), (823543, 69676), (5764801, 57680), (40353607, 8240), (282475249, 60835), (1977326743, 56417), (13841287201, 79649)]⟩,⟨11,6,1837293374614595209,[(1, 1), (11, 45557), (121, 26920), (1331, 55597), (14641, 58204), (161051, 58441), (1771561, 81241)]⟩,⟨13,5,4948365238813,[(1, 1), (13, 64247), (169, 69189), (2197, 31021), (28561, 28085), (371293, 72832)]⟩,⟨19,3,721441207,[(1, 1), (19, 57146), (361, 77737), (6859, 43654)]⟩,⟨23,2,1363783,[(1, 1), (23, 72627), (529, 79416)]⟩,⟨29,1,47027,[(1, 1), (29, 80641)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_85_5_17 : Claim 85 5 17 :=
  certificate (s := 74270) (rows := rows_85_5_17) product_85 critical_85_5 critical_85_17
    (by decide) (by decide +kernel)
private def rows_85_17_5 : List Layer := [⟨2,80,547723391768499469421009788427202276042052632023475249,[(1, 1), (2, 41761), (4, 62641), (8, 73081), (16, 78301), (32, 80911), (64, 82216), (128, 41108), (256, 20554), (512, 10277), (1024, 46899), (2048, 65210), (4096, 32605), (8192, 58063), (16384, 70792), (32768, 35396), (65536, 17698), (131072, 8849), (262144, 46185), (524288, 64853), (1048576, 74187), (2097152, 78854), (4194304, 39427), (8388608, 61474), (16777216, 30737), (33554432, 57129), (67108864, 70325), (134217728, 76923), (268435456, 80222), (536870912, 40111), (1073741824, 61816), (2147483648, 30908), (4294967296, 15454), (8589934592, 7727), (17179869184, 45624), (34359738368, 22812), (68719476736, 11406), (137438953472, 5703), (274877906944, 44612), (549755813888, 22306), (1099511627776, 11153), (2199023255552, 47337), (4398046511104, 65429), (8796093022208, 74475), (17592186044416, 78998), (35184372088832, 39499), (70368744177664, 61510), (140737488355328, 30755), (281474976710656, 57138), (562949953421312, 28569), (1125899906842624, 56045), (2251799813685248, 69783), (4503599627370496, 76652), (9007199254740992, 38326), (18014398509481984, 19163), (36028797018963968, 51342), (72057594037927936, 25671), (144115188075855872, 54596), (288230376151711744, 27298), (576460752303423488, 13649), (1152921504606846976, 48585), (2305843009213693952, 66053), (4611686018427387904, 74787), (9223372036854775808, 79154), (18446744073709551616, 39577), (36893488147419103232, 61549), (73786976294838206464, 72535), (147573952589676412928, 78028), (295147905179352825856, 39014), (590295810358705651712, 19507), (1180591620717411303424, 51514), (2361183241434822606848, 25757), (4722366482869645213696, 54639), (9444732965739290427392, 69080), (18889465931478580854784, 34540), (37778931862957161709568, 17270), (75557863725914323419136, 8635), (151115727451828646838272, 46078), (302231454903657293676544, 23039), (604462909807314587353088, 53280), (1208925819614629174706176, 26640)]⟩,⟨3,40,45051691347574423387460500630764049,[(1, 1), (3, 55681), (9, 74241), (27, 24747), (81, 8249), (243, 30590), (729, 38037), (2187, 12679), (6561, 59907), (19683, 19969), (59049, 62337), (177147, 20779), (531441, 62607), (1594323, 20869), (4782969, 62637), (14348907, 20879), (43046721, 34800), (129140163, 11600), (387420489, 31707), (1162261467, 10569), (3486784401, 3523), (10460353203, 56855), (31381059609, 46792), (94143178827, 71278), (282429536481, 79440), (847288609443, 26480), (2541865828329, 36667), (7625597484987, 67903), (22876792454961, 78315), (68630377364883, 26105), (205891132094649, 36542), (617673396283947, 40021), (1853020188851841, 69021), (5559060566555523, 23007), (16677181699666569, 7669), (50031545098999707, 58237), (150094635296999121, 75093), (450283905890997363, 25031), (1350851717672992089, 36184), (4052555153018976267, 67742), (12157665459056928801, 50421)]⟩,⟨7,12,3254877288025606903051249,[(1, 1), (7, 59658), (49, 80112), (343, 83034), (2401, 11862), (16807, 73284), (117649, 70127), (823543, 69676), (5764801, 57680), (40353607, 8240), (282475249, 60835), (1977326743, 56417), (13841287201, 79649)]⟩,⟨11,6,1837293374614595209,[(1, 1), (11, 45557), (121, 26920), (1331, 55597), (14641, 58204), (161051, 58441), (1771561, 81241)]⟩,⟨13,5,4948365238813,[(1, 1), (13, 64247), (169, 69189), (2197, 31021), (28561, 28085), (371293, 72832)]⟩,⟨19,3,721441207,[(1, 1), (19, 57146), (361, 77737), (6859, 43654)]⟩,⟨23,2,1363783,[(1, 1), (23, 72627), (529, 79416)]⟩,⟨29,1,47027,[(1, 1), (29, 80641)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_85_17_5 : Claim 85 17 5 :=
  certificate (s := 9251) (rows := rows_85_17_5) product_85 critical_85_17 critical_85_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_86 : P 86 = 90716265023618737127275409110398327770631538014716752525954361148838920459386880000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_86_2 : 2 ^ ((86-1 : ℕ).factorial.factorization 2) = 2417851639229258349412352 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_86_43 : 43 ^ ((86-1 : ℕ).factorial.factorization 43) = 43 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_86_2_43 : Claim 86 2 43 :=
  certificate (s := 0) (rows := []) product_86 critical_86_2 critical_86_43
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_86_43_2 : Claim 86 43 2 :=
  certificate (s := 0) (rows := []) product_86 critical_86_43 critical_86_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_87 : P 87 = 7892315057054830130072960592604654516044943807280357469758029419948986079966658560000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_87_3 : 3 ^ ((87-1 : ℕ).factorial.factorization 3) = 36472996377170786403 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_87_29 : 29 ^ ((87-1 : ℕ).factorial.factorization 29) = 841 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_87_3_29 : Claim 87 3 29 :=
  certificate (s := 148) (rows := []) product_87 critical_87_3 critical_87_29
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_87_29_3 : Claim 87 29 3 :=
  certificate (s := 693) (rows := []) product_87 critical_87_29 critical_87_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_88 : P 88 = 694523725020825051446420532149209597411955055040671457338706588955510775037065953280000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_88_2 : 2 ^ ((88-1 : ℕ).factorial.factorization 2) = 4835703278458516698824704 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_88_11 : 11 ^ ((88-1 : ℕ).factorial.factorization 11) = 19487171 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_88_2_11 : Claim 88 2 11 :=
  certificate (s := 0) (rows := []) product_88 critical_88_2 critical_88_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_88_11_2 : Claim 88 11 2 :=
  certificate (s := 0) (rows := []) product_88 critical_88_11 critical_88_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_90 : P 90 = 62507135251874254630177847893428863767075954953660431160483593005995969753335935795200000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_90_2 : 2 ^ ((90-1 : ℕ).factorial.factorization 2) = 38685626227668133590597632 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_90_3 : 3 ^ ((90-1 : ℕ).factorial.factorization 3) = 109418989131512359209 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_90_5 : 5 ^ ((90-1 : ℕ).factorial.factorization 5) = 95367431640625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_90_2_3 : Claim 90 2 3 :=
  certificate (s := 0) (rows := []) product_90 critical_90_2 critical_90_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_90_2_5 : Claim 90 2 5 :=
  certificate (s := 0) (rows := []) product_90 critical_90_2 critical_90_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_90_3_2 : Claim 90 3 2 :=
  certificate (s := 0) (rows := []) product_90 critical_90_3 critical_90_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_90_3_5 : Claim 90 3 5 :=
  certificate (s := 18147613163686) (rows := []) product_90 critical_90_3 critical_90_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_90_5_2 : Claim 90 5 2 :=
  certificate (s := 0) (rows := []) product_90 critical_90_5 critical_90_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_90_5_3 : Claim 90 5 3 :=
  certificate (s := 77219818476939) (rows := []) product_90 critical_90_5 critical_90_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_91 : P 91 = 5688149307920557171346184158302026602803911900783099235604006963545633247553570157363200000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_91_7 : 7 ^ ((91-1 : ℕ).factorial.factorization 7) = 96889010407 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_91_13 : 13 ^ ((91-1 : ℕ).factorial.factorization 13) = 4826809 := by decide +kernel
private def rows_91_7_13 : List Layer := [⟨2,85,314403029536588451424699881078047365564861675856304168701171875,[(1, 1), (2, 2413405), (4, 3620107), (8, 4223458), (16, 2111729), (32, 3469269), (64, 4148039), (128, 4487424), (256, 2243712), (512, 1121856), (1024, 560928), (2048, 280464), (4096, 140232), (8192, 70116), (16384, 35058), (32768, 17529), (65536, 2422169), (131072, 3624489), (262144, 4225649), (524288, 4526229), (1048576, 4676519), (2097152, 4751664), (4194304, 2375832), (8388608, 1187916), (16777216, 593958), (33554432, 296979), (67108864, 2561894), (134217728, 1280947), (268435456, 3053878), (536870912, 1526939), (1073741824, 3176874), (2147483648, 1588437), (4294967296, 3207623), (8589934592, 4017216), (17179869184, 2008608), (34359738368, 1004304), (68719476736, 502152), (137438953472, 251076), (274877906944, 125538), (549755813888, 62769), (1099511627776, 2444789), (2199023255552, 3635799), (4398046511104, 4231304), (8796093022208, 2115652), (17592186044416, 1057826), (35184372088832, 528913), (70368744177664, 2677861), (140737488355328, 3752335), (281474976710656, 4289572), (562949953421312, 2144786), (1125899906842624, 1072393), (2251799813685248, 2949601), (4503599627370496, 3888205), (9007199254740992, 4357507), (18014398509481984, 4592158), (36028797018963968, 2296079), (72057594037927936, 3561444), (144115188075855872, 1780722), (288230376151711744, 890361), (576460752303423488, 2858585), (1152921504606846976, 3842697), (2305843009213693952, 4334753), (4611686018427387904, 4580781), (9223372036854775808, 4703795), (18446744073709551616, 4765302), (36893488147419103232, 2382651), (73786976294838206464, 3604730), (147573952589676412928, 1802365), (295147905179352825856, 3314587), (590295810358705651712, 4070698), (1180591620717411303424, 2035349), (2361183241434822606848, 3431079), (4722366482869645213696, 4128944), (9444732965739290427392, 2064472), (18889465931478580854784, 1032236), (37778931862957161709568, 516118), (75557863725914323419136, 258059), (151115727451828646838272, 2542434), (302231454903657293676544, 1271217), (604462909807314587353088, 3049013), (1208925819614629174706176, 3937911), (2417851639229258349412352, 4382360), (4835703278458516698824704, 2191180), (9671406556917033397649408, 1095590), (19342813113834066795298816, 547795), (38685626227668133590597632, 2687302)]⟩,⟨3,43,957795449193627119376285724735260009765625,[(1, 1), (3, 3217873), (9, 4290497), (27, 3039102), (81, 1013034), (243, 337678), (729, 3330432), (2187, 1110144), (6561, 370048), (19683, 3341222), (59049, 2722677), (177147, 907559), (531441, 1911456), (1594323, 637152), (4782969, 212384), (14348907, 1679731), (43046721, 3777783), (129140163, 1259261), (387420489, 2028690), (1162261467, 676230), (3486784401, 225410), (10460353203, 1684073), (31381059609, 2170294), (94143178827, 3941304), (282429536481, 1313768), (847288609443, 2046859), (2541865828329, 3900159), (7625597484987, 1300053), (22876792454961, 433351), (68630377364883, 3362323), (205891132094649, 4338647), (617673396283947, 3055152), (1853020188851841, 1018384), (5559060566555523, 3557334), (16677181699666569, 1185778), (50031545098999707, 3613132), (150094635296999121, 4422250), (450283905890997363, 4691956), (1350851717672992089, 4781858), (4052555153018976267, 3202889), (12157665459056928801, 2676566), (36472996377170786403, 2501125), (109418989131512359209, 4051581), (328256967394537077627, 1350527)]⟩,⟨5,20,10043213209336567503271081801,[(1, 1), (5, 965362), (25, 2123796), (125, 1390121), (625, 1243386), (3125, 1214039), (15625, 4104255), (78125, 820851), (390625, 1129532), (1953125, 2156630), (9765625, 431326), (48828125, 1051627), (244140625, 2141049), (1220703125, 4289657), (6103515625, 2788655), (30517578125, 557731), (152587890625, 1076908), (762939453125, 3111467), (3814697265625, 2553017), (19073486328125, 2441327), (95367431640625, 2418989)]⟩,⟨11,7,515375639149293014531,[(1, 1), (11, 2632805), (121, 2433350), (1331, 4170421), (14641, 817930), (161051, 3145963), (1771561, 4235204), (19487171, 1701421)]⟩,⟨17,4,6170611452799811,[(1, 1), (17, 283930), (289, 3707791), (4913, 1921685), (83521, 1532690)]⟩,⟨19,3,899637185129,[(1, 1), (19, 3048511), (361, 1938746), (6859, 864167)]⟩,⟨23,2,1700637401,[(1, 1), (23, 3987364), (529, 2062115)]⟩,⟨29,2,2022161,[(1, 1), (29, 2163742), (841, 1572587)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_91_7_13 : Claim 91 7 13 :=
  certificate (s := 1031327) (rows := rows_91_7_13) product_91 critical_91_7 critical_91_13
    (by decide) (by decide +kernel)
private def rows_91_13_7 : List Layer := [⟨2,85,314403029536588451424699881078047365564861675856304168701171875,[(1, 1), (2, 2413405), (4, 3620107), (8, 4223458), (16, 2111729), (32, 3469269), (64, 4148039), (128, 4487424), (256, 2243712), (512, 1121856), (1024, 560928), (2048, 280464), (4096, 140232), (8192, 70116), (16384, 35058), (32768, 17529), (65536, 2422169), (131072, 3624489), (262144, 4225649), (524288, 4526229), (1048576, 4676519), (2097152, 4751664), (4194304, 2375832), (8388608, 1187916), (16777216, 593958), (33554432, 296979), (67108864, 2561894), (134217728, 1280947), (268435456, 3053878), (536870912, 1526939), (1073741824, 3176874), (2147483648, 1588437), (4294967296, 3207623), (8589934592, 4017216), (17179869184, 2008608), (34359738368, 1004304), (68719476736, 502152), (137438953472, 251076), (274877906944, 125538), (549755813888, 62769), (1099511627776, 2444789), (2199023255552, 3635799), (4398046511104, 4231304), (8796093022208, 2115652), (17592186044416, 1057826), (35184372088832, 528913), (70368744177664, 2677861), (140737488355328, 3752335), (281474976710656, 4289572), (562949953421312, 2144786), (1125899906842624, 1072393), (2251799813685248, 2949601), (4503599627370496, 3888205), (9007199254740992, 4357507), (18014398509481984, 4592158), (36028797018963968, 2296079), (72057594037927936, 3561444), (144115188075855872, 1780722), (288230376151711744, 890361), (576460752303423488, 2858585), (1152921504606846976, 3842697), (2305843009213693952, 4334753), (4611686018427387904, 4580781), (9223372036854775808, 4703795), (18446744073709551616, 4765302), (36893488147419103232, 2382651), (73786976294838206464, 3604730), (147573952589676412928, 1802365), (295147905179352825856, 3314587), (590295810358705651712, 4070698), (1180591620717411303424, 2035349), (2361183241434822606848, 3431079), (4722366482869645213696, 4128944), (9444732965739290427392, 2064472), (18889465931478580854784, 1032236), (37778931862957161709568, 516118), (75557863725914323419136, 258059), (151115727451828646838272, 2542434), (302231454903657293676544, 1271217), (604462909807314587353088, 3049013), (1208925819614629174706176, 3937911), (2417851639229258349412352, 4382360), (4835703278458516698824704, 2191180), (9671406556917033397649408, 1095590), (19342813113834066795298816, 547795), (38685626227668133590597632, 2687302)]⟩,⟨3,43,957795449193627119376285724735260009765625,[(1, 1), (3, 3217873), (9, 4290497), (27, 3039102), (81, 1013034), (243, 337678), (729, 3330432), (2187, 1110144), (6561, 370048), (19683, 3341222), (59049, 2722677), (177147, 907559), (531441, 1911456), (1594323, 637152), (4782969, 212384), (14348907, 1679731), (43046721, 3777783), (129140163, 1259261), (387420489, 2028690), (1162261467, 676230), (3486784401, 225410), (10460353203, 1684073), (31381059609, 2170294), (94143178827, 3941304), (282429536481, 1313768), (847288609443, 2046859), (2541865828329, 3900159), (7625597484987, 1300053), (22876792454961, 433351), (68630377364883, 3362323), (205891132094649, 4338647), (617673396283947, 3055152), (1853020188851841, 1018384), (5559060566555523, 3557334), (16677181699666569, 1185778), (50031545098999707, 3613132), (150094635296999121, 4422250), (450283905890997363, 4691956), (1350851717672992089, 4781858), (4052555153018976267, 3202889), (12157665459056928801, 2676566), (36472996377170786403, 2501125), (109418989131512359209, 4051581), (328256967394537077627, 1350527)]⟩,⟨5,20,10043213209336567503271081801,[(1, 1), (5, 965362), (25, 2123796), (125, 1390121), (625, 1243386), (3125, 1214039), (15625, 4104255), (78125, 820851), (390625, 1129532), (1953125, 2156630), (9765625, 431326), (48828125, 1051627), (244140625, 2141049), (1220703125, 4289657), (6103515625, 2788655), (30517578125, 557731), (152587890625, 1076908), (762939453125, 3111467), (3814697265625, 2553017), (19073486328125, 2441327), (95367431640625, 2418989)]⟩,⟨11,7,515375639149293014531,[(1, 1), (11, 2632805), (121, 2433350), (1331, 4170421), (14641, 817930), (161051, 3145963), (1771561, 4235204), (19487171, 1701421)]⟩,⟨17,4,6170611452799811,[(1, 1), (17, 283930), (289, 3707791), (4913, 1921685), (83521, 1532690)]⟩,⟨19,3,899637185129,[(1, 1), (19, 3048511), (361, 1938746), (6859, 864167)]⟩,⟨23,2,1700637401,[(1, 1), (23, 3987364), (529, 2062115)]⟩,⟨29,2,2022161,[(1, 1), (29, 2163742), (841, 1572587)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_91_13_7 : Claim 91 13 7 :=
  certificate (s := 3795482) (rows := rows_91_13_7) product_91 critical_91_13 critical_91_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_92 : P 92 = 523309736328691259763848942563786447457959894872045129675568640646198258774928454477414400000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_92_2 : 2 ^ ((92-1 : ℕ).factorial.factorization 2) = 77371252455336267181195264 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_92_23 : 23 ^ ((92-1 : ℕ).factorial.factorization 23) = 12167 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_92_2_23 : Claim 92 2 23 :=
  certificate (s := 0) (rows := []) product_92 critical_92_2 critical_92_23
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_92_23_2 : Claim 92 23 2 :=
  certificate (s := 0) (rows := []) product_92 critical_92_23 critical_92_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_93 : P 93 = 48667805478568287158037951658432139613590270223100197059827883580096438066068346266399539200000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_93_3 : 3 ^ ((93-1 : ℕ).factorial.factorization 3) = 984770902183611232881 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_93_31 : 31 ^ ((93-1 : ℕ).factorial.factorization 31) = 961 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_93_3_31 : Claim 93 3 31 :=
  certificate (s := 34) (rows := []) product_93 critical_93_3 critical_93_31
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_93_31_3 : Claim 93 31 3 :=
  certificate (s := 927) (rows := []) product_93 critical_93_31 critical_93_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_94 : P 94 = 4574773714985418992855567455892621123677485400971418523623821056529065178210424549041556684800000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_94_2 : 2 ^ ((94-1 : ℕ).factorial.factorization 2) = 309485009821345068724781056 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_94_47 : 47 ^ ((94-1 : ℕ).factorial.factorization 47) = 47 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_94_2_47 : Claim 94 2 47 :=
  certificate (s := 0) (rows := []) product_94 critical_94_2 critical_94_47
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_94_47_2 : Claim 94 47 2 :=
  certificate (s := 0) (rows := []) product_94 critical_94_47 critical_94_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_95 : P 95 = 434603502923614804321278908309799006749361113092284759744263000370261191929990332158947885056000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_95_5 : 5 ^ ((95-1 : ℕ).factorial.factorization 5) = 476837158203125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_95_19 : 19 ^ ((95-1 : ℕ).factorial.factorization 19) = 130321 := by decide +kernel
private def rows_95_5_19 : List Layer := [⟨2,88,22597953420764566370782123678166078091541341054292560445643241077187,[(1, 1), (2, 65161), (4, 97741), (8, 114031), (16, 122176), (32, 61088), (64, 30544), (128, 15272), (256, 7636), (512, 3818), (1024, 1909), (2048, 66115), (4096, 98218), (8192, 49109), (16384, 89715), (32768, 110018), (65536, 55009), (131072, 92665), (262144, 111493), (524288, 120907), (1048576, 125614), (2097152, 62807), (4194304, 96564), (8388608, 48282), (16777216, 24141), (33554432, 77231), (67108864, 103776), (134217728, 51888), (268435456, 25944), (536870912, 12972), (1073741824, 6486), (2147483648, 3243), (4294967296, 66782), (8589934592, 33391), (17179869184, 81856), (34359738368, 40928), (68719476736, 20464), (137438953472, 10232), (274877906944, 5116), (549755813888, 2558), (1099511627776, 1279), (2199023255552, 65800), (4398046511104, 32900), (8796093022208, 16450), (17592186044416, 8225), (35184372088832, 69273), (70368744177664, 99797), (140737488355328, 115059), (281474976710656, 122690), (562949953421312, 61345), (1125899906842624, 95833), (2251799813685248, 113077), (4503599627370496, 121699), (9007199254740992, 126010), (18014398509481984, 63005), (36028797018963968, 96663), (72057594037927936, 113492), (144115188075855872, 56746), (288230376151711744, 28373), (576460752303423488, 79347), (1152921504606846976, 104834), (2305843009213693952, 52417), (4611686018427387904, 91369), (9223372036854775808, 110845), (18446744073709551616, 120583), (36893488147419103232, 125452), (73786976294838206464, 62726), (147573952589676412928, 31363), (295147905179352825856, 80842), (590295810358705651712, 40421), (1180591620717411303424, 85371), (2361183241434822606848, 107846), (4722366482869645213696, 53923), (9444732965739290427392, 92122), (18889465931478580854784, 46061), (37778931862957161709568, 88191), (75557863725914323419136, 109256), (151115727451828646838272, 54628), (302231454903657293676544, 27314), (604462909807314587353088, 13657), (1208925819614629174706176, 71989), (2417851639229258349412352, 101155), (4835703278458516698824704, 115738), (9671406556917033397649408, 57869), (19342813113834066795298816, 94095), (38685626227668133590597632, 112208), (77371252455336267181195264, 56104), (154742504910672534362390528, 28052), (309485009821345068724781056, 14026)]⟩,⟨3,44,22947421954341175217121732143186247386168877427,[(1, 1), (3, 86881), (9, 115841), (27, 82054), (81, 114232), (243, 124958), (729, 85093), (2187, 115245), (6561, 38415), (19683, 12805), (59049, 91149), (177147, 30383), (531441, 53568), (1594323, 17856), (4782969, 5952), (14348907, 1984), (43046721, 87542), (129140163, 72621), (387420489, 24207), (1162261467, 8069), (3486784401, 46130), (10460353203, 58817), (31381059609, 63046), (94143178827, 107896), (282429536481, 122846), (847288609443, 84389), (2541865828329, 71570), (7625597484987, 67297), (22876792454961, 109313), (68630377364883, 79878), (205891132094649, 26626), (617673396283947, 95756), (1853020188851841, 75359), (5559060566555523, 68560), (16677181699666569, 109734), (50031545098999707, 36578), (150094635296999121, 55633), (450283905890997363, 105425), (1350851717672992089, 78582), (4052555153018976267, 26194), (12157665459056928801, 95612), (36472996377170786403, 75311), (109418989131512359209, 68544), (328256967394537077627, 22848), (984770902183611232881, 7616)]⟩,⟨7,13,236842360737779593339280044806931861,[(1, 1), (7, 55852), (49, 82448), (343, 123482), (2401, 129344), (16807, 37095), (117649, 117003), (823543, 35332), (5764801, 42282), (40353607, 117744), (282475249, 109907), (1977326743, 15701), (13841287201, 2243), (96889010407, 37555)]⟩,⟨11,7,12153758015351720028488488391,[(1, 1), (11, 94779), (121, 32311), (1331, 121411), (14641, 129511), (161051, 118400), (1771561, 22611), (19487171, 49445)]⟩,⟨13,6,2517969535432564252799,[(1, 1), (13, 100247), (169, 17736), (2197, 11389), (28561, 101123), (371293, 128075), (4826809, 39926)]⟩,⟨17,4,30147741710857919,[(1, 1), (17, 7666), (289, 123106), (4913, 76235), (83521, 58146)]⟩,⟨23,3,2477828693257,[(1, 1), (23, 84992), (529, 77355), (12167, 122352)]⟩,⟨29,2,2946288577,[(1, 1), (29, 26963), (841, 72831)]⟩,⟨31,2,3065857,[(1, 1), (31, 88282), (961, 124761)]⟩,⟨37,1,82861,[(1, 1), (37, 73966)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_95_5_19 : Claim 95 5 19 :=
  certificate (s := 4819) (rows := rows_95_5_19) product_95 critical_95_5 critical_95_19
    (by decide) (by decide +kernel)
private def rows_95_19_5 : List Layer := [⟨2,88,22597953420764566370782123678166078091541341054292560445643241077187,[(1, 1), (2, 65161), (4, 97741), (8, 114031), (16, 122176), (32, 61088), (64, 30544), (128, 15272), (256, 7636), (512, 3818), (1024, 1909), (2048, 66115), (4096, 98218), (8192, 49109), (16384, 89715), (32768, 110018), (65536, 55009), (131072, 92665), (262144, 111493), (524288, 120907), (1048576, 125614), (2097152, 62807), (4194304, 96564), (8388608, 48282), (16777216, 24141), (33554432, 77231), (67108864, 103776), (134217728, 51888), (268435456, 25944), (536870912, 12972), (1073741824, 6486), (2147483648, 3243), (4294967296, 66782), (8589934592, 33391), (17179869184, 81856), (34359738368, 40928), (68719476736, 20464), (137438953472, 10232), (274877906944, 5116), (549755813888, 2558), (1099511627776, 1279), (2199023255552, 65800), (4398046511104, 32900), (8796093022208, 16450), (17592186044416, 8225), (35184372088832, 69273), (70368744177664, 99797), (140737488355328, 115059), (281474976710656, 122690), (562949953421312, 61345), (1125899906842624, 95833), (2251799813685248, 113077), (4503599627370496, 121699), (9007199254740992, 126010), (18014398509481984, 63005), (36028797018963968, 96663), (72057594037927936, 113492), (144115188075855872, 56746), (288230376151711744, 28373), (576460752303423488, 79347), (1152921504606846976, 104834), (2305843009213693952, 52417), (4611686018427387904, 91369), (9223372036854775808, 110845), (18446744073709551616, 120583), (36893488147419103232, 125452), (73786976294838206464, 62726), (147573952589676412928, 31363), (295147905179352825856, 80842), (590295810358705651712, 40421), (1180591620717411303424, 85371), (2361183241434822606848, 107846), (4722366482869645213696, 53923), (9444732965739290427392, 92122), (18889465931478580854784, 46061), (37778931862957161709568, 88191), (75557863725914323419136, 109256), (151115727451828646838272, 54628), (302231454903657293676544, 27314), (604462909807314587353088, 13657), (1208925819614629174706176, 71989), (2417851639229258349412352, 101155), (4835703278458516698824704, 115738), (9671406556917033397649408, 57869), (19342813113834066795298816, 94095), (38685626227668133590597632, 112208), (77371252455336267181195264, 56104), (154742504910672534362390528, 28052), (309485009821345068724781056, 14026)]⟩,⟨3,44,22947421954341175217121732143186247386168877427,[(1, 1), (3, 86881), (9, 115841), (27, 82054), (81, 114232), (243, 124958), (729, 85093), (2187, 115245), (6561, 38415), (19683, 12805), (59049, 91149), (177147, 30383), (531441, 53568), (1594323, 17856), (4782969, 5952), (14348907, 1984), (43046721, 87542), (129140163, 72621), (387420489, 24207), (1162261467, 8069), (3486784401, 46130), (10460353203, 58817), (31381059609, 63046), (94143178827, 107896), (282429536481, 122846), (847288609443, 84389), (2541865828329, 71570), (7625597484987, 67297), (22876792454961, 109313), (68630377364883, 79878), (205891132094649, 26626), (617673396283947, 95756), (1853020188851841, 75359), (5559060566555523, 68560), (16677181699666569, 109734), (50031545098999707, 36578), (150094635296999121, 55633), (450283905890997363, 105425), (1350851717672992089, 78582), (4052555153018976267, 26194), (12157665459056928801, 95612), (36472996377170786403, 75311), (109418989131512359209, 68544), (328256967394537077627, 22848), (984770902183611232881, 7616)]⟩,⟨7,13,236842360737779593339280044806931861,[(1, 1), (7, 55852), (49, 82448), (343, 123482), (2401, 129344), (16807, 37095), (117649, 117003), (823543, 35332), (5764801, 42282), (40353607, 117744), (282475249, 109907), (1977326743, 15701), (13841287201, 2243), (96889010407, 37555)]⟩,⟨11,7,12153758015351720028488488391,[(1, 1), (11, 94779), (121, 32311), (1331, 121411), (14641, 129511), (161051, 118400), (1771561, 22611), (19487171, 49445)]⟩,⟨13,6,2517969535432564252799,[(1, 1), (13, 100247), (169, 17736), (2197, 11389), (28561, 101123), (371293, 128075), (4826809, 39926)]⟩,⟨17,4,30147741710857919,[(1, 1), (17, 7666), (289, 123106), (4913, 76235), (83521, 58146)]⟩,⟨23,3,2477828693257,[(1, 1), (23, 84992), (529, 77355), (12167, 122352)]⟩,⟨29,2,2946288577,[(1, 1), (29, 26963), (841, 72831)]⟩,⟨31,2,3065857,[(1, 1), (31, 88282), (961, 124761)]⟩,⟨37,1,82861,[(1, 1), (37, 73966)]⟩]
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_95_19_5 : Claim 95 19 5 :=
  certificate (s := 125502) (rows := rows_95_19_5) product_95 critical_95_19 critical_95_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_96 : P 96 = 41721936280667021214842775197740704647938666856859336935449248035545074425279071887258996965376000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_96_2 : 2 ^ ((96-1 : ℕ).factorial.factorization 2) = 618970019642690137449562112 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_96_3 : 3 ^ ((96-1 : ℕ).factorial.factorization 3) = 2954312706550833698643 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_96_2_3 : Claim 96 2 3 :=
  certificate (s := 0) (rows := []) product_96 critical_96_2 critical_96_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_96_3_2 : Claim 96 3 2 :=
  certificate (s := 0) (rows := []) product_96 critical_96_3 critical_96_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_98 : P 98 = 4088749755505368079054591969378589055497989351972215019674026307483417293677349044951381702606848000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_98_2 : 2 ^ ((98-1 : ℕ).factorial.factorization 2) = 19807040628566084398385987584 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_98_7 : 7 ^ ((98-1 : ℕ).factorial.factorization 7) = 678223072849 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_98_2_7 : Claim 98 2 7 :=
  certificate (s := 0) (rows := []) product_98 critical_98_2 critical_98_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_98_7_2 : Claim 98 7 2 :=
  certificate (s := 0) (rows := []) product_98 critical_98_7 critical_98_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_99 : P 99 = 404786225795031439826404604968480316494300945845249286947728604440858312074057555450186788558077952000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_99_3 : 3 ^ ((99-1 : ℕ).factorial.factorization 3) = 8862938119652501095929 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_99_11 : 11 ^ ((99-1 : ℕ).factorial.factorization 11) = 214358881 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_99_3_11 : Claim 99 3 11 :=
  certificate (s := 206985423) (rows := []) product_99 critical_99_3 critical_99_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_99_11_3 : Claim 99 11 3 :=
  certificate (s := 7373458) (rows := []) product_99 critical_99_11 critical_99_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_100 : P 100 = 40478622579503143982640460496848031649430094584524928694772860444085831207405755545018678855807795200000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_100_2 : 2 ^ ((100-1 : ℕ).factorial.factorization 2) = 39614081257132168796771975168 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_100_5 : 5 ^ ((100-1 : ℕ).factorial.factorization 5) = 2384185791015625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_100_2_5 : Claim 100 2 5 :=
  certificate (s := 0) (rows := []) product_100 critical_100_2 critical_100_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_100_5_2 : Claim 100 5 2 :=
  certificate (s := 0) (rows := []) product_100 critical_100_5 critical_100_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_102 : P 102 = 4128819503109320686229326970678499228241869647621542726866831765296754783155387065591905243292395110400000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_102_2 : 2 ^ ((102-1 : ℕ).factorial.factorization 2) = 158456325028528675187087900672 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_102_3 : 3 ^ ((102-1 : ℕ).factorial.factorization 3) = 79766443076872509863361 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_102_17 : 17 ^ ((102-1 : ℕ).factorial.factorization 17) = 1419857 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_102_2_3 : Claim 102 2 3 :=
  certificate (s := 0) (rows := []) product_102 critical_102_2 critical_102_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_102_2_17 : Claim 102 2 17 :=
  certificate (s := 0) (rows := []) product_102 critical_102_2 critical_102_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_102_3_2 : Claim 102 3 2 :=
  certificate (s := 0) (rows := []) product_102 critical_102_3 critical_102_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_102_3_17 : Claim 102 3 17 :=
  certificate (s := 884849) (rows := []) product_102 critical_102_3 critical_102_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_102_17_2 : Claim 102 17 2 :=
  certificate (s := 0) (rows := []) product_102 critical_102_17 critical_102_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_102_17_3 : Claim 102 17 3 :=
  certificate (s := 535008) (rows := []) product_102 critical_102_17 critical_102_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_104 : P 104 = 429397228323369351367850004950563919737154443352640443594150503590862497448160254821558145302409091481600000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_104_2 : 2 ^ ((104-1 : ℕ).factorial.factorization 2) = 316912650057057350374175801344 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_104_13 : 13 ^ ((104-1 : ℕ).factorial.factorization 13) = 62748517 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_104_2_13 : Claim 104 2 13 :=
  certificate (s := 0) (rows := []) product_104 critical_104_2 critical_104_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_104_13_2 : Claim 104 13 2 :=
  certificate (s := 0) (rows := []) product_104 critical_104_13 critical_104_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_105 : P 105 = 45086708973953781893624250519809211572401216552027246577385802877040562232056826756263605256752954605568000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_105_3 : 3 ^ ((105-1 : ℕ).factorial.factorization 3) = 239299329230617529590083 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_105_5 : 5 ^ ((105-1 : ℕ).factorial.factorization 5) = 59604644775390625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_105_7 : 7 ^ ((105-1 : ℕ).factorial.factorization 7) = 33232930569601 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_105_3_5 : Claim 105 3 5 :=
  certificate (s := 14176353027748253) (rows := []) product_105 critical_105_3 critical_105_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_105_3_7 : Claim 105 3 7 :=
  certificate (s := 13399425714194) (rows := []) product_105 critical_105_3 critical_105_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_105_5_3 : Claim 105 5 3 :=
  certificate (s := 45428291747642372) (rows := []) product_105 critical_105_5 critical_105_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_105_5_7 : Claim 105 5 7 :=
  certificate (s := 26978477640288) (rows := []) product_105 critical_105_5 critical_105_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_105_7_3 : Claim 105 7 3 :=
  certificate (s := 19833504855407) (rows := []) product_105 critical_105_7 critical_105_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_105_7_5 : Claim 105 7 5 :=
  certificate (s := 6254452929313) (rows := []) product_105 critical_105_7 critical_105_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_106 : P 106 = 4779191151239100880724170555099776426674528954514888137202895104966299596598023636163942157215813188190208000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_106_2 : 2 ^ ((106-1 : ℕ).factorial.factorization 2) = 2535301200456458802993406410752 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_106_53 : 53 ^ ((106-1 : ℕ).factorial.factorization 53) = 53 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_106_2_53 : Claim 106 2 53 :=
  certificate (s := 0) (rows := []) product_106 critical_106_2 critical_106_53
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_106_53_2 : Claim 106 53 2 :=
  certificate (s := 0) (rows := []) product_106 critical_106_53 critical_106_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_108 : P 108 = 516152644333822895118210419950775854080849127087607918817912671336360356432586552705705752979307824324542464000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_108_2 : 2 ^ ((108-1 : ℕ).factorial.factorization 2) = 5070602400912917605986812821504 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_108_3 : 3 ^ ((108-1 : ℕ).factorial.factorization 3) = 717897987691852588770249 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_108_2_3 : Claim 108 2 3 :=
  certificate (s := 0) (rows := []) product_108 critical_108_2 critical_108_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_108_3_2 : Claim 108 3 2 :=
  certificate (s := 0) (rows := []) product_108 critical_108_3 critical_108_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_110 : P 110 = 56776790876720518463003146194585343948893403979636871069970393846999639207584520797627632827723860675699671040000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_110_2 : 2 ^ ((110-1 : ℕ).factorial.factorization 2) = 20282409603651670423947251286016 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_110_5 : 5 ^ ((110-1 : ℕ).factorial.factorization 5) = 298023223876953125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_110_11 : 11 ^ ((110-1 : ℕ).factorial.factorization 11) = 2357947691 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_110_2_5 : Claim 110 2 5 :=
  certificate (s := 0) (rows := []) product_110 critical_110_2 critical_110_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_110_2_11 : Claim 110 2 11 :=
  certificate (s := 0) (rows := []) product_110 critical_110_2 critical_110_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_110_5_2 : Claim 110 5 2 :=
  certificate (s := 0) (rows := []) product_110 critical_110_5 critical_110_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_110_5_11 : Claim 110 5 11 :=
  certificate (s := 1563760329) (rows := []) product_110 critical_110_5 critical_110_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_110_11_2 : Claim 110 11 2 :=
  certificate (s := 0) (rows := []) product_110 critical_110_11 critical_110_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_110_11_5 : Claim 110 11 5 :=
  certificate (s := 794187362) (rows := []) product_110 critical_110_11 critical_110_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_111 : P 111 = 6302223787315977549393349227598973178327167841739692688766713717016959952041881808536667243877348535002663485440000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_111_3 : 3 ^ ((111-1 : ℕ).factorial.factorization 3) = 19383245667680019896796723 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_111_37 : 37 ^ ((111-1 : ℕ).factorial.factorization 37) = 1369 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_111_3_37 : Claim 111 3 37 :=
  certificate (s := 0) (rows := []) product_111 critical_111_3 critical_111_37
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_111_37_3 : Claim 111 37 3 :=
  certificate (s := 0) (rows := []) product_111 critical_111_37 critical_111_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_112 : P 112 = 705849064179389485532055113491084995972642798274845581141871936305899514628690762556106731314263035920298310369280000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_112_2 : 2 ^ ((112-1 : ℕ).factorial.factorization 2) = 40564819207303340847894502572032 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_112_7 : 7 ^ ((112-1 : ℕ).factorial.factorization 7) = 232630513987207 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_112_2_7 : Claim 112 2 7 :=
  certificate (s := 0) (rows := []) product_112 critical_112_2 critical_112_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_112_7_2 : Claim 112 7 2 :=
  certificate (s := 0) (rows := []) product_112 critical_112_7 critical_112_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_114 : P 114 = 80466793316450401350654282937983689540881279003332396250173400738872544667670746931396167369825986094914007382097920000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_114_2 : 2 ^ ((114-1 : ℕ).factorial.factorization 2) = 649037107316853453566312041152512 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_114_3 : 3 ^ ((114-1 : ℕ).factorial.factorization 3) = 58149737003040059690390169 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_114_19 : 19 ^ ((114-1 : ℕ).factorial.factorization 19) = 2476099 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_114_2_3 : Claim 114 2 3 :=
  certificate (s := 0) (rows := []) product_114 critical_114_2 critical_114_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_114_2_19 : Claim 114 2 19 :=
  certificate (s := 0) (rows := []) product_114 critical_114_2 critical_114_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_114_3_2 : Claim 114 3 2 :=
  certificate (s := 0) (rows := []) product_114 critical_114_3 critical_114_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_114_3_19 : Claim 114 3 19 :=
  certificate (s := 0) (rows := []) product_114 critical_114_3 critical_114_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_114_19_2 : Claim 114 19 2 :=
  certificate (s := 0) (rows := []) product_114 critical_114_19 critical_114_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_114_19_3 : Claim 114 19 3 :=
  certificate (s := 0) (rows := []) product_114 critical_114_19 critical_114_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_115 : P 115 = 9253681231391796155325242537868124297201347085383225568769941084970342636782135897110559247529988400915110848941260800000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_115_5 : 5 ^ ((115-1 : ℕ).factorial.factorization 5) = 1490116119384765625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_115_23 : 23 ^ ((115-1 : ℕ).factorial.factorization 23) = 279841 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_115_5_23 : Claim 115 5 23 :=
  certificate (s := 185236) (rows := []) product_115 critical_115_5 critical_115_23
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_115_23_5 : Claim 115 23 5 :=
  certificate (s := 94605) (rows := []) product_115 critical_115_23 critical_115_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_116 : P 116 = 1073427022841448354017728134392702418475356261904454165977313165856559745866727764064824872713478654506152858477186252800000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_116_2 : 2 ^ ((116-1 : ℕ).factorial.factorization 2) = 1298074214633706907132624082305024 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_116_29 : 29 ^ ((116-1 : ℕ).factorial.factorization 29) = 24389 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_116_2_29 : Claim 116 2 29 :=
  certificate (s := 0) (rows := []) product_116 critical_116_2 critical_116_29
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_116_29_2 : Claim 116 29 2 :=
  certificate (s := 0) (rows := []) product_116 critical_116_29 critical_116_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_117 : P 117 = 125590961672449457420074191723946182961616682642821137419345640405217490266407148395584510107477002577219884441830791577600000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_117_3 : 3 ^ ((117-1 : ℕ).factorial.factorization 3) = 174449211009120179071170507 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_117_13 : 13 ^ ((117-1 : ℕ).factorial.factorization 13) = 815730721 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_117_3_13 : Claim 117 3 13 :=
  certificate (s := 0) (rows := []) product_117 critical_117_3 critical_117_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_117_13_3 : Claim 117 13 3 :=
  certificate (s := 0) (rows := []) product_117 critical_117_13 critical_117_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_118 : P 118 = 14819733477349035975568754623425649589470768551852894215482785567815663851436043510678972192682286304111946364136033406156800000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_118_2 : 2 ^ ((118-1 : ℕ).factorial.factorization 2) = 5192296858534827628530496329220096 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_118_59 : 59 ^ ((118-1 : ℕ).factorial.factorization 59) = 59 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_118_2_59 : Claim 118 2 59 :=
  certificate (s := 0) (rows := []) product_118 critical_118_2 critical_118_59
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_118_59_2 : Claim 118 59 2 :=
  certificate (s := 0) (rows := []) product_118 critical_118_59 critical_118_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_119 : P 119 = 1763548283804535281092681800187652301147021457670494411642451482570063998320889177770797690929192070189321617332187975332659200000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_119_7 : 7 ^ ((119-1 : ℕ).factorial.factorization 7) = 1628413597910449 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_119_17 : 17 ^ ((119-1 : ℕ).factorial.factorization 17) = 24137569 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_119_7_17 : Claim 119 7 17 :=
  certificate (s := 4264544) (rows := []) product_119 critical_119_7 critical_119_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_119_17_7 : Claim 119 17 7 :=
  certificate (s := 19873025) (rows := []) product_119 critical_119_17 critical_119_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_120 : P 120 = 211625794056544233731121816022518276137642574920459329397094177908407679798506701332495722911503048422718594079862557039919104000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_120_2 : 2 ^ ((120-1 : ℕ).factorial.factorization 2) = 10384593717069655257060992658440192 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_120_3 : 3 ^ ((120-1 : ℕ).factorial.factorization 3) = 1570042899082081611640534563 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_120_5 : 5 ^ ((120-1 : ℕ).factorial.factorization 5) = 7450580596923828125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_120_2_3 : Claim 120 2 3 :=
  certificate (s := 0) (rows := []) product_120 critical_120_2 critical_120_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_120_2_5 : Claim 120 2 5 :=
  certificate (s := 0) (rows := []) product_120 critical_120_2 critical_120_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_120_3_2 : Claim 120 3 2 :=
  certificate (s := 0) (rows := []) product_120 critical_120_3 critical_120_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_120_3_5 : Claim 120 3 5 :=
  certificate (s := 0) (rows := []) product_120 critical_120_3 critical_120_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_120_5_2 : Claim 120 5 2 :=
  certificate (s := 0) (rows := []) product_120 critical_120_5 critical_120_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_120_5_3 : Claim 120 5 3 :=
  certificate (s := 0) (rows := []) product_120 critical_120_5 critical_120_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_122 : P 122 = 3124019971862705978338820248124414792343879690975820620559904254283914169185555925070301861619608000816171885806931067023285813248000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_122_2 : 2 ^ ((122-1 : ℕ).factorial.factorization 2) = 83076749736557242056487941267521536 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_122_61 : 61 ^ ((122-1 : ℕ).factorial.factorization 61) = 61 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_122_2_61 : Claim 122 2 61 :=
  certificate (s := 0) (rows := []) product_122 critical_122_2 critical_122_61
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_122_61_2 : Claim 122 61 2 :=
  certificate (s := 0) (rows := []) product_122 critical_122_61 critical_122_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_123 : P 123 = 384254456539112835335674890519303019458297201990025936328868223276921442809823378783647128979211784100389141954252521243864155029504000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_123_3 : 3 ^ ((123-1 : ℕ).factorial.factorization 3) = 4710128697246244834921603689 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_123_41 : 41 ^ ((123-1 : ℕ).factorial.factorization 41) = 1681 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_123_3_41 : Claim 123 3 41 :=
  certificate (s := 0) (rows := []) product_123 critical_123_3 critical_123_41
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_123_41_3 : Claim 123 41 3 :=
  certificate (s := 0) (rows := []) product_123 critical_123_41 critical_123_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_124 : P 124 = 47647552610849991581623686424393574412828853046763216104779659686338258908418098969172243993422261228448253602327312634239155223658496000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_124_2 : 2 ^ ((124-1 : ℕ).factorial.factorization 2) = 166153499473114484112975882535043072 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_124_31 : 31 ^ ((124-1 : ℕ).factorial.factorization 31) = 29791 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_124_2_31 : Claim 124 2 31 :=
  certificate (s := 0) (rows := []) product_124 critical_124_2 critical_124_31
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_124_31_2 : Claim 124 31 2 :=
  certificate (s := 0) (rows := []) product_124 critical_124_31 critical_124_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_126 : P 126 = 750448953620887367410573061184198797002054435486520653650279640059827577807585058764462842896400614348059994236655173989266694772621312000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_126_2 : 2 ^ ((126-1 : ℕ).factorial.factorization 2) = 664613997892457936451903530140172288 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_126_3 : 3 ^ ((126-1 : ℕ).factorial.factorization 3) = 14130386091738734504764811067 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_126_7 : 7 ^ ((126-1 : ℕ).factorial.factorization 7) = 11398895185373143 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_126_2_3 : Claim 126 2 3 :=
  certificate (s := 0) (rows := []) product_126 critical_126_2 critical_126_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_126_2_7 : Claim 126 2 7 :=
  certificate (s := 0) (rows := []) product_126 critical_126_2 critical_126_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_126_3_2 : Claim 126 3 2 :=
  certificate (s := 0) (rows := []) product_126 critical_126_3 critical_126_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_126_3_7 : Claim 126 3 7 :=
  certificate (s := 0) (rows := []) product_126 critical_126_3 critical_126_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_126_7_2 : Claim 126 7 2 :=
  certificate (s := 0) (rows := []) product_126 critical_126_7 critical_126_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_126_7_3 : Claim 126 7 3 :=
  certificate (s := 0) (rows := []) product_126 critical_126_7 critical_126_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_129 : P 129 = 12391413122188092210683382386273490536097922838753429033073417416667872964758844490318810461905366944115166624835650232910771664085523103744000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_129_3 : 3 ^ ((129-1 : ℕ).factorial.factorization 3) = 127173474825648610542883299603 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_129_43 : 43 ^ ((129-1 : ℕ).factorial.factorization 43) = 1849 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_129_3_43 : Claim 129 3 43 :=
  certificate (s := 0) (rows := []) product_129 critical_129_3 critical_129_43
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_129_43_3 : Claim 129 43 3 :=
  certificate (s := 0) (rows := []) product_129 critical_129_43 critical_129_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_130 : P 130 = 1610883705884451987388839710215553769692729969037945774299544264166823485418649783741445360047697702734971661228634530278400316331118003486720000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_130_2 : 2 ^ ((130-1 : ℕ).factorial.factorization 2) = 170141183460469231731687303715884105728 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_130_5 : 5 ^ ((130-1 : ℕ).factorial.factorization 5) = 4656612873077392578125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_130_13 : 13 ^ ((130-1 : ℕ).factorial.factorization 13) = 10604499373 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_130_2_5 : Claim 130 2 5 :=
  certificate (s := 0) (rows := []) product_130 critical_130_2 critical_130_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_130_2_13 : Claim 130 2 13 :=
  certificate (s := 0) (rows := []) product_130 critical_130_2 critical_130_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_130_5_2 : Claim 130 5 2 :=
  certificate (s := 0) (rows := []) product_130 critical_130_5 critical_130_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_130_5_13 : Claim 130 5 13 :=
  certificate (s := 7538477825) (rows := []) product_130 critical_130_5 critical_130_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_130_13_2 : Claim 130 13 2 :=
  certificate (s := 0) (rows := []) product_130 critical_130_13 critical_130_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_130_13_5 : Claim 130 13 5 :=
  certificate (s := 3066021548) (rows := []) product_130 critical_130_13 critical_130_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_132 : P 132 = 212636649176747662335326841748453097599440355913008842207539842870020700075261771453870787526296096761016259282179757996748841755707576460247040000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_132_2 : 2 ^ ((132-1 : ℕ).factorial.factorization 2) = 340282366920938463463374607431768211456 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_132_3 : 3 ^ ((132-1 : ℕ).factorial.factorization 3) = 381520424476945831628649898809 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_132_11 : 11 ^ ((132-1 : ℕ).factorial.factorization 11) = 3138428376721 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_132_2_3 : Claim 132 2 3 :=
  certificate (s := 0) (rows := []) product_132 critical_132_2 critical_132_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_132_2_11 : Claim 132 2 11 :=
  certificate (s := 0) (rows := []) product_132 critical_132_2 critical_132_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_132_3_2 : Claim 132 3 2 :=
  certificate (s := 0) (rows := []) product_132 critical_132_3 critical_132_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_132_3_11 : Claim 132 3 11 :=
  certificate (s := 0) (rows := []) product_132 critical_132_3 critical_132_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_132_11_2 : Claim 132 11 2 :=
  certificate (s := 0) (rows := []) product_132 critical_132_11 critical_132_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_132_11_3 : Claim 132 11 3 :=
  certificate (s := 0) (rows := []) product_132 critical_132_11 critical_132_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_133 : P 133 = 28280674340507439090598469952544261980725567336430176013602799101712753110009815603364814740997380869215162484529907813567595953509107669212856320000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_133_7 : 7 ^ ((133-1 : ℕ).factorial.factorization 7) = 79792266297612001 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_133_19 : 19 ^ ((133-1 : ℕ).factorial.factorization 19) = 47045881 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_133_7_19 : Claim 133 7 19 :=
  certificate (s := 31181881) (rows := []) product_133 critical_133_7 critical_133_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_133_19_7 : Claim 133 19 7 :=
  certificate (s := 15864000) (rows := []) product_133 critical_133_19 critical_133_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_134 : P 134 = 3789610361627996838140194973640931105417226023081643585822775079629508916741315290850885175293649036474831772927007647018057857770220427674522746880000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_134_2 : 2 ^ ((134-1 : ℕ).factorial.factorization 2) = 1361129467683753853853498429727072845824 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_134_67 : 67 ^ ((134-1 : ℕ).factorial.factorization 67) = 67 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_134_2_67 : Claim 134 2 67 :=
  certificate (s := 0) (rows := []) product_134 critical_134_2 critical_134_67
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_134_67_2 : Claim 134 67 2 :=
  certificate (s := 0) (rows := []) product_134 critical_134_67 critical_134_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_135 : P 135 = 511597398819779573148926321441525699231325513116021884086074635749983703760077564264869498664642619924102289345146032347437810798979757736060570828800000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_135_3 : 3 ^ ((135-1 : ℕ).factorial.factorization 3) = 1144561273430837494885949696427 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_135_5 : 5 ^ ((135-1 : ℕ).factorial.factorization 5) = 23283064365386962890625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_135_3_5 : Claim 135 3 5 :=
  certificate (s := 0) (rows := []) product_135 critical_135_3 critical_135_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_135_5_3 : Claim 135 5 3 :=
  certificate (s := 0) (rows := []) product_135 critical_135_5 critical_135_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_136 : P 136 = 69577246239490021948253979716047495095460269783778976235706150461997783711370548740022251818391396309677911350939860399251542268661247052104237632716800000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_136_2 : 2 ^ ((136-1 : ℕ).factorial.factorization 2) = 2722258935367507707706996859454145691648 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_136_17 : 17 ^ ((136-1 : ℕ).factorial.factorization 17) = 410338673 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_136_2_17 : Claim 136 2 17 :=
  certificate (s := 0) (rows := []) product_136 critical_136_2 critical_136_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_136_17_2 : Claim 136 17 2 :=
  certificate (s := 0) (rows := []) product_136 critical_136_17 critical_136_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_138 : P 138 = 9601659981049623028859049200814554323173517230161498720527448763755694152169135726123070750938012690735551766429700735096712833075252093190384793314918400000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_138_2 : 2 ^ ((138-1 : ℕ).factorial.factorization 2) = 21778071482940061661655974875633165533184 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_138_3 : 3 ^ ((138-1 : ℕ).factorial.factorization 3) = 30903154382632612361920641803529 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_138_23 : 23 ^ ((138-1 : ℕ).factorial.factorization 23) = 6436343 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_138_2_3 : Claim 138 2 3 :=
  certificate (s := 0) (rows := []) product_138 critical_138_2 critical_138_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_138_2_23 : Claim 138 2 23 :=
  certificate (s := 0) (rows := []) product_138 critical_138_2 critical_138_23
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_138_3_2 : Claim 138 3 2 :=
  certificate (s := 0) (rows := []) product_138 critical_138_3 critical_138_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_138_3_23 : Claim 138 3 23 :=
  certificate (s := 0) (rows := []) product_138 critical_138_3 critical_138_23
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_138_23_2 : Claim 138 23 2 :=
  certificate (s := 0) (rows := []) product_138 critical_138_23 critical_138_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_138_23_3 : Claim 138 23 3 :=
  certificate (s := 0) (rows := []) product_138 critical_138_23 critical_138_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_140 : P 140 = 1344232397346947224040266888114037605244292412222609820873842826925797181303679001657229905131321776702977247300158102913539796630535293046653871064088576000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_140_2 : 2 ^ ((140-1 : ℕ).factorial.factorization 2) = 43556142965880123323311949751266331066368 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_140_5 : 5 ^ ((140-1 : ℕ).factorial.factorization 5) = 116415321826934814453125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_140_7 : 7 ^ ((140-1 : ℕ).factorial.factorization 7) = 558545864083284007 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_140_2_5 : Claim 140 2 5 :=
  certificate (s := 0) (rows := []) product_140 critical_140_2 critical_140_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_140_2_7 : Claim 140 2 7 :=
  certificate (s := 0) (rows := []) product_140 critical_140_2 critical_140_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_140_5_2 : Claim 140 5 2 :=
  certificate (s := 0) (rows := []) product_140 critical_140_5 critical_140_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_140_5_7 : Claim 140 5 7 :=
  certificate (s := 198646723587854543) (rows := []) product_140 critical_140_5 critical_140_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_140_7_2 : Claim 140 7 2 :=
  certificate (s := 0) (rows := []) product_140 critical_140_7 critical_140_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_140_7_5 : Claim 140 7 5 :=
  certificate (s := 359899140495429464) (rows := []) product_140 critical_140_7 critical_140_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_141 : P 141 = 189536768025919558589677631224079302339445230123387984743211838596537402563818739233669416623516370515119791869322292510809111324905476319578195820036489216000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_141_3 : 3 ^ ((141-1 : ℕ).factorial.factorization 3) = 92709463147897837085761925410587 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_141_47 : 47 ^ ((141-1 : ℕ).factorial.factorization 47) = 2209 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_141_3_47 : Claim 141 3 47 :=
  certificate (s := 0) (rows := []) product_141 critical_141_3 critical_141_47
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_141_47_3 : Claim 141 47 3 :=
  certificate (s := 0) (rows := []) product_141 critical_141_47 critical_141_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_142 : P 142 = 26914221059680577319734223633819260932201222677521093833536081080708311164062260971181057160539324613147010445443765536534893808136577637380103806445181468672000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_142_2 : 2 ^ ((142-1 : ℕ).factorial.factorization 2) = 174224571863520493293247799005065324265472 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_142_71 : 71 ^ ((142-1 : ℕ).factorial.factorization 71) = 71 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_142_2_71 : Claim 142 2 71 :=
  certificate (s := 0) (rows := []) product_142 critical_142_2 critical_142_71
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_142_71_2 : Claim 142 71 2 :=
  certificate (s := 0) (rows := []) product_142 critical_142_71 critical_142_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_143 : P 143 = 3848733611534322556721993979636154313304774842885516418195659594541288496460903318878891173957123419680022493698458471724489814563530602145354844321660950020096000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_143_11 : 11 ^ ((143-1 : ℕ).factorial.factorization 11) = 34522712143931 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_143_13 : 13 ^ ((143-1 : ℕ).factorial.factorization 13) = 137858491849 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_143_11_13 : Claim 143 11 13 :=
  certificate (s := 1009705353) (rows := []) product_143 critical_143_11 critical_143_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_143_13_11 : Claim 143 13 11 :=
  certificate (s := 136848786496) (rows := []) product_143 critical_143_13 critical_143_11
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_144 : P 144 = 554217640060942448167967133067606221115887577375514364220174981613945543490370077918560329049825772433923239092578019928326533297148406708931097582319176802893824000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_144_2 : 2 ^ ((144-1 : ℕ).factorial.factorization 2) = 348449143727040986586495598010130648530944 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_144_3 : 3 ^ ((144-1 : ℕ).factorial.factorization 3) = 278128389443693511257285776231761 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_144_2_3 : Claim 144 2 3 :=
  certificate (s := 0) (rows := []) product_144 critical_144_2 critical_144_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_144_3_2 : Claim 144 3 2 :=
  certificate (s := 0) (rows := []) product_144 critical_144_3 critical_144_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_145 : P 145 = 80361557808836654984355234294802902061803698719449582811925372334022103806103661298191247712224737002918869668423812889607347328086518972795009149436280636419604480000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_145_5 : 5 ^ ((145-1 : ℕ).factorial.factorization 5) = 582076609134674072265625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_145_29 : 29 ^ ((145-1 : ℕ).factorial.factorization 29) = 707281 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_145_5_29 : Claim 145 5 29 :=
  certificate (s := 374598) (rows := []) product_145 critical_145_5 critical_145_29
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_145_29_5 : Claim 145 29 5 :=
  certificate (s := 332683) (rows := []) product_145 critical_145_29 critical_145_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_146 : P 146 = 11732787440090151627715864207041223701023340013039639090541104360767227155691134549535922165984811602426154971589876681882672709900631770028071335817696972917262254080000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_146_2 : 2 ^ ((146-1 : ℕ).factorial.factorization 2) = 5575186299632655785383929568162090376495104 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_146_73 : 73 ^ ((146-1 : ℕ).factorial.factorization 73) = 73 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_146_2_73 : Claim 146 2 73 :=
  certificate (s := 0) (rows := []) product_146 critical_146_2 critical_146_73
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_146_73_2 : Claim 146 73 2 :=
  certificate (s := 0) (rows := []) product_146 critical_146_73 critical_146_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_147 : P 147 = 1724719753693252289274232038435059884050430981916826946309542341032782391886596778781780558399767305556644780823711872236752888355392870194126486365201455018837551349760000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_147_3 : 3 ^ ((147-1 : ℕ).factorial.factorization 3) = 2503155504993241601315571986085849 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_147_7 : 7 ^ ((147-1 : ℕ).factorial.factorization 7) = 3909821048582988049 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_147_3_7 : Claim 147 3 7 :=
  certificate (s := 0) (rows := []) product_147 critical_147_3 critical_147_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_147_7_3 : Claim 147 7 3 :=
  certificate (s := 0) (rows := []) product_147 critical_147_7 critical_147_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_148 : P 148 = 255258523546601338812586341688388862839463785323690388053812266472851793999216323259703522643165561222383427561909357091039427476598144788730719982049815342787957599764480000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_148_2 : 2 ^ ((148-1 : ℕ).factorial.factorization 2) = 11150372599265311570767859136324180752990208 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_148_37 : 37 ^ ((148-1 : ℕ).factorial.factorization 37) = 50653 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_148_2_37 : Claim 148 2 37 :=
  certificate (s := 0) (rows := []) product_148 critical_148_2 critical_148_37
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_148_37_2 : Claim 148 37 2 :=
  certificate (s := 0) (rows := []) product_148 critical_148_37 critical_148_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_150 : P 150 = 38288778531990200821887951253258329425919567798553558208071839970927769099882448488955528396474834183357514134286403563655914121489721718309607997307472301418193639964672000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_150_2 : 2 ^ ((150-1 : ℕ).factorial.factorization 2) = 44601490397061246283071436545296723011960832 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_150_3 : 3 ^ ((150-1 : ℕ).factorial.factorization 3) = 7509466514979724803946715958257547 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_150_5 : 5 ^ ((150-1 : ℕ).factorial.factorization 5) = 2910383045673370361328125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_150_2_3 : Claim 150 2 3 :=
  certificate (s := 0) (rows := []) product_150 critical_150_2 critical_150_3
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_150_2_5 : Claim 150 2 5 :=
  certificate (s := 0) (rows := []) product_150 critical_150_2 critical_150_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_150_3_2 : Claim 150 3 2 :=
  certificate (s := 0) (rows := []) product_150 critical_150_3 critical_150_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_150_3_5 : Claim 150 3 5 :=
  certificate (s := 0) (rows := []) product_150 critical_150_3 critical_150_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_150_5_2 : Claim 150 5 2 :=
  certificate (s := 0) (rows := []) product_150 critical_150_5 critical_150_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_150_5_3 : Claim 150 5 3 :=
  certificate (s := 0) (rows := []) product_150 critical_150_5 critical_150_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_152 : P 152 = 5819894336862510524926968590495266072739774305380140847626919675581020903182132170321240316264174795870342148411533341675698946466437701183060415590735789815565433274630144000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_152_2 : 2 ^ ((152-1 : ℕ).factorial.factorization 2) = 89202980794122492566142873090593446023921664 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_152_19 : 19 ^ ((152-1 : ℕ).factorial.factorization 19) = 893871739 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_152_2_19 : Claim 152 2 19 :=
  certificate (s := 0) (rows := []) product_152 critical_152_2 critical_152_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_152_19_2 : Claim 152 19 2 :=
  certificate (s := 0) (rows := []) product_152 critical_152_19 critical_152_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_153 : P 153 = 890443833539964110313826194345775709129185468723161549686918710363896198186866222059149768388418743768162348706964601276381938809364968281008243585382575841781511291018412032000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_153_3 : 3 ^ ((153-1 : ℕ).factorial.factorization 3) = 22528399544939174411840147874772641 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_153_17 : 17 ^ ((153-1 : ℕ).factorial.factorization 17) = 6975757441 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_153_3_17 : Claim 153 3 17 :=
  certificate (s := 0) (rows := []) product_153 critical_153_3 critical_153_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_153_17_3 : Claim 153 17 3 :=
  certificate (s := 0) (rows := []) product_153 critical_153_17 critical_153_3
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_154 : P 154 = 137128350365154472988329233929249459205894562183366878651785481396040014520777398197109064331816486540297001700872548596562818576642205115275269512148916679634352738816835452928000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_154_2 : 2 ^ ((154-1 : ℕ).factorial.factorization 2) = 713623846352979940529142984724747568191373312 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_154_7 : 7 ^ ((154-1 : ℕ).factorial.factorization 7) = 191581231380566414401 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_154_11 : 11 ^ ((154-1 : ℕ).factorial.factorization 11) = 379749833583241 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_154_2_7 : Claim 154 2 7 :=
  certificate (s := 0) (rows := []) product_154 critical_154_2 critical_154_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_154_2_11 : Claim 154 2 11 :=
  certificate (s := 0) (rows := []) product_154 critical_154_2 critical_154_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_154_7_2 : Claim 154 7 2 :=
  certificate (s := 0) (rows := []) product_154 critical_154_7 critical_154_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_154_7_11 : Claim 154 7 11 :=
  certificate (s := 218454992620377) (rows := []) product_154 critical_154_7 critical_154_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_154_11_2 : Claim 154 11 2 :=
  certificate (s := 0) (rows := []) product_154 critical_154_11 critical_154_2
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_154_11_7 : Claim 154 11 7 :=
  certificate (s := 161294840962864) (rows := []) product_154 critical_154_11 critical_154_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_155 : P 155 = 21254894306598943313191031259033666176913657138421866191026749616386202250720496720551904971431555413746035263635245032467236879379541792867666774383082085343324674516609495203840000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_155_5 : 5 ^ ((155-1 : ℕ).factorial.factorization 5) = 72759576141834259033203125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_155_31 : 31 ^ ((155-1 : ℕ).factorial.factorization 31) = 923521 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_155_5_31 : Claim 155 5 31 :=
  certificate (s := 0) (rows := []) product_155 critical_155_5 critical_155_31
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_155_31_5 : Claim 155 31 5 :=
  certificate (s := 0) (rows := []) product_155 critical_155_31 critical_155_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_156 : P 156 = 3315763511829435156857800876409251923598530513593811125800172940156247551112397488406097175543322644544381501127098225064888953183208519687356016803760805313558649224591081251799040000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_156_2 : 2 ^ ((156-1 : ℕ).factorial.factorization 2) = 1427247692705959881058285969449495136382746624 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_156_13 : 13 ^ ((156-1 : ℕ).factorial.factorization 13) = 1792160394037 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_156_2_13 : Claim 156 2 13 :=
  certificate (s := 0) (rows := []) product_156 critical_156_2 critical_156_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_156_13_2 : Claim 156 13 2 :=
  certificate (s := 0) (rows := []) product_156 critical_156_13 critical_156_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_158 : P 158 = 523890634869050754783532538472661803928567821147822157876427324544687113075758803168163353735844977838012277178081519560252454602946946110602250654994207239542266577485390837784248320000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_158_2 : 2 ^ ((158-1 : ℕ).factorial.factorization 2) = 5708990770823839524233143877797980545530986496 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_158_79 : 79 ^ ((158-1 : ℕ).factorial.factorization 79) = 79 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_158_2_79 : Claim 158 2 79 :=
  certificate (s := 0) (rows := []) product_158 critical_158_2 critical_158_79
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_158_79_2 : Claim 158 79 2 :=
  certificate (s := 0) (rows := []) product_158 critical_158_79 critical_158_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_160 : P 160 = 13327777751068651201693067778744516291942765370000595696376311136416840156647303952598075719039896236199032331410393857612822445098970309053721256663052632173955261731228342913231277260800000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_160_2 : 2 ^ ((160-1 : ℕ).factorial.factorization 2) = 11417981541647679048466287755595961091061972992 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_160_5 : 5 ^ ((160-1 : ℕ).factorial.factorization 5) = 363797880709171295166015625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_160_2_5 : Claim 160 2 5 :=
  certificate (s := 0) (rows := []) product_160 critical_160_2 critical_160_5
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_160_5_2 : Claim 160 5 2 :=
  certificate (s := 0) (rows := []) product_160 critical_160_5 critical_160_2
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_161 : P 161 = 2145772217922052843472583912377867123002785224570095907116586092963111265220215936368290190765423294028044205357073411075664413660934219757649122322751473780006797138727763209030235638988800000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_161_7 : 7 ^ ((161-1 : ℕ).factorial.factorization 7) = 1341068619663964900807 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_161_23 : 23 ^ ((161-1 : ℕ).factorial.factorization 23) = 148035889 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_161_7_23 : Claim 161 7 23 :=
  certificate (s := 126464408) (rows := []) product_161 critical_161_7 critical_161_23
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_161_23_7 : Claim 161 23 7 :=
  certificate (s := 21571481) (rows := []) product_161 critical_161_23 critical_161_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_165 : P 165 = 9406464587149261490987635548369103664449769644652420829945120787444250115571165004576401075062201402496617943907909853600611603453710557836001610508692090638891396752983670134690024575347982336000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_165_5 : 5 ^ ((165-1 : ℕ).factorial.factorization 5) = 1818989403545856475830078125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_165_11 : 11 ^ ((165-1 : ℕ).factorial.factorization 11) = 4177248169415651 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_165_5_11 : Claim 165 5 11 :=
  certificate (s := 0) (rows := []) product_165 critical_165_5 critical_165_11
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_165_11_5 : Claim 165 11 5 :=
  certificate (s := 0) (rows := []) product_165 critical_165_11 critical_165_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_170 : P 170 = 7536668626996406506154853166367921584822652802172416638791288754386645952718187704376314320499745147039481821442089886619954094289173709461010763015381816331975596023154302868737443195915359186730352640000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_170_5 : 5 ^ ((170-1 : ℕ).factorial.factorization 5) = 9094947017729282379150390625 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_170_17 : 17 ^ ((170-1 : ℕ).factorial.factorization 17) = 118587876497 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_170_5_17 : Claim 170 5 17 :=
  certificate (s := 0) (rows := []) product_170 critical_170_5 critical_170_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_170_17_5 : Claim 170 17 5 :=
  certificate (s := 0) (rows := []) product_170 critical_170_17 critical_170_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_175 : P 175 = 6749805753662297483442358183474545278927877665422726348584939768500409936683026404375986974393697454860883537667157068843352435056550243994217718707066083950562216710595287139448057934023094476983444864761856000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_175_5 : 5 ^ ((175-1 : ℕ).factorial.factorization 5) = 45474735088646411895751953125 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_175_7 : 7 ^ ((175-1 : ℕ).factorial.factorization 7) = 65712362363534280139543 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_175_5_7 : Claim 175 5 7 :=
  certificate (s := 0) (rows := []) product_175 critical_175_5 critical_175_7
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_175_7_5 : Claim 175 7 5 :=
  certificate (s := 0) (rows := []) product_175 critical_175_7 critical_175_5
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_182 : P 182 = 1226142947260565158221206045945150818069207384937482894587968425682228866832259256278716825054571339906392699910600146274756329168892846677390046349615155062327191370210106998776699951387781450149049784901034239705743360000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_182_7 : 7 ^ ((182-1 : ℕ).factorial.factorization 7) = 459986536544739960976801 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_182_13 : 13 ^ ((182-1 : ℕ).factorial.factorization 13) = 3937376385699289 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_182_7_13 : Claim 182 7 13 :=
  certificate (s := 2220016095229228) (rows := []) product_182 critical_182_7 critical_182_13
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_182_13_7 : Claim 182 13 7 :=
  certificate (s := 1717360290470061) (rows := []) product_182 critical_182_13 critical_182_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_187 : P 187 = 265666195429059469241560819546790945067625380411380383186023911854262128186151177689064544530915512438774115611445741876433364583623661434143138662181668260904198078815014395763631450327285708232503497833064494439934078648477286400000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_187_11 : 11 ^ ((187-1 : ℕ).factorial.factorization 11) = 505447028499293771 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_187_17 : 17 ^ ((187-1 : ℕ).factorial.factorization 17) = 2015993900449 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_187_11_17 : Claim 187 11 17 :=
  certificate (s := 413651375028) (rows := []) product_187 critical_187_11 critical_187_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_187_17_11 : Claim 187 17 11 :=
  certificate (s := 1602342525421) (rows := []) product_187 critical_187_17 critical_187_11
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_203 : P 203 = 833377637828072607825848702213678679118851473909626042637591890771053997984908302266869022228590011230361357069663156437359532443280618606625943893143941071982020814560280537750682433356452319851913035562884995267598303909543528458656654789803321065472000000000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_203_7 : 7 ^ ((203-1 : ℕ).factorial.factorization 7) = 1104427674243920646305299201 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_203_29 : 29 ^ ((203-1 : ℕ).factorial.factorization 29) = 594823321 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_203_7_29 : Claim 203 7 29 :=
  certificate (s := 0) (rows := []) product_203 critical_203_7 critical_203_29
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_203_29_7 : Claim 203 29 7 :=
  certificate (s := 0) (rows := []) product_203 critical_203_29 critical_203_7
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_209 : P 209 = 64606030508843510981724832580661812171345879766103901168953925866473709361294533172768208588518759063979206890816971105952563131877729399500712603281685562391891645003365388031506660253535546540035520954110445324548995586425152547165944487032479463355183870729256960000000000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_209_11 : 11 ^ ((209-1 : ℕ).factorial.factorization 11) = 61159090448414546291 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_209_19 : 19 ^ ((209-1 : ℕ).factorial.factorization 19) = 6131066257801 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_209_11_19 : Claim 209 11 19 :=
  certificate (s := 3209203535515) (rows := []) product_209 critical_209_11 critical_209_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_209_19_11 : Claim 209 19 11 :=
  certificate (s := 2921862722286) (rows := []) product_209 critical_209_19 critical_209_11
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_221 : P 221 = 3066825731690285725381729883294841796010845769913654909452188339149175669504686902864137191629200857932963816945908451626496541290193669389653595815320654425492537468074336713098919879621891147185079668033479629899490534417999116946691872714363827793789428333554248330878732133489683988480000000000000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_221_13 : 13 ^ ((221-1 : ℕ).factorial.factorization 13) = 8650415919381337933 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_221_17 : 17 ^ ((221-1 : ℕ).factorial.factorization 17) = 582622237229761 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_221_13_17 : Claim 221 13 17 :=
  certificate (s := 89107377348365) (rows := []) product_221 critical_221_13 critical_221_17
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_221_17_13 : Claim 221 17 13 :=
  certificate (s := 493514859881396) (rows := []) product_221 critical_221_17 critical_221_13
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_247 : P 247 = 817872440865401526936380729445975594260775140730880760564924049563452207934297273336073191896718549522901379717244617659541390928521065259567729597237903653347780435562042018985304197612240686536949582384535098747530668801333214216308105750348989164137552489427624522308773117619486256421241412377582164001668430840595821489029120000000000000000000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_247_13 : 13 ^ ((247-1 : ℕ).factorial.factorization 13) = 1461920290375446110677 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_247_19 : 19 ^ ((247-1 : ℕ).factorial.factorization 19) = 2213314919066161 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_247_13_19 : Claim 247 13 19 :=
  certificate (s := 787502693616970) (rows := []) product_247 critical_247_13 critical_247_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_247_19_13 : Claim 247 19 13 :=
  certificate (s := 1425812225449191) (rows := []) product_247 critical_247_19 critical_247_13
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_253 : P 253 = 805003322696056864681432226524876537369957909270698365350172321953849631564333721330181067239592245926132865438770377407979567563558825148404784596694753685814020738924369039757948866181749373701098557435260984189230913411669842661265917393804783864310461110613199497186183428136702695470694000672721692981619170294878193834164397392527360000000000000000000000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_253_11 : 11 ^ ((253-1 : ℕ).factorial.factorization 11) = 9849732675807611094711841 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_253_23 : 23 ^ ((253-1 : ℕ).factorial.factorization 23) = 41426511213649 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_253_11_23 : Claim 253 11 23 :=
  certificate (s := 0) (rows := []) product_253 critical_253_11 critical_253_23
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_253_23_11 : Claim 253 23 11 :=
  certificate (s := 0) (rows := []) product_253 critical_253_23 critical_253_11
    (by decide) (by decide +kernel)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem product_323 : P 323 = 36489158069959923310625034449538566310932924076087852038251426272274973070718193801587223781873550441206207432985266232034849060587966680347081567926192735531981888720109831716500483477585579311751434509263225884165737332637191694590068068464633130584048887616834284951173765537043866387760696022755984475872872843452705679163307624907381640729159061561516292939461370323905054437101291797547675845673824069489646909332867252662826354838375033285748597721660601139200000000000000000000000000000000000000000000000000000000000000000000000000000 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_323_17 : 17 ^ ((323-1 : ℕ).factorial.factorization 17) = 239072435685151324847153 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem critical_323_19 : 19 ^ ((323-1 : ℕ).factorial.factorization 19) = 288441413567621167681 := by decide +kernel
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_323_17_19 : Claim 323 17 19 :=
  certificate (s := 258396631998829926541) (rows := []) product_323 critical_323_17 critical_323_19
    (by decide) (by decide +kernel)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem claim_323_19_17 : Claim 323 19 17 :=
  certificate (s := 30044781568791241140) (rows := []) product_323 critical_323_19 critical_323_17
    (by decide) (by decide +kernel)

private def certified : (m : ℕ) → List {pq : ℕ × ℕ // Claim m pq.1 pq.2}
  | 6 => [⟨(2, 3), claim_6_2_3⟩, ⟨(3, 2), claim_6_3_2⟩]
  | 10 => [⟨(2, 5), claim_10_2_5⟩, ⟨(5, 2), claim_10_5_2⟩]
  | 12 => [⟨(2, 3), claim_12_2_3⟩, ⟨(3, 2), claim_12_3_2⟩]
  | 14 => [⟨(2, 7), claim_14_2_7⟩, ⟨(7, 2), claim_14_7_2⟩]
  | 15 => [⟨(3, 5), claim_15_3_5⟩, ⟨(5, 3), claim_15_5_3⟩]
  | 18 => [⟨(2, 3), claim_18_2_3⟩, ⟨(3, 2), claim_18_3_2⟩]
  | 20 => [⟨(2, 5), claim_20_2_5⟩, ⟨(5, 2), claim_20_5_2⟩]
  | 21 => [⟨(3, 7), claim_21_3_7⟩, ⟨(7, 3), claim_21_7_3⟩]
  | 22 => [⟨(2, 11), claim_22_2_11⟩, ⟨(11, 2), claim_22_11_2⟩]
  | 24 => [⟨(2, 3), claim_24_2_3⟩, ⟨(3, 2), claim_24_3_2⟩]
  | 26 => [⟨(2, 13), claim_26_2_13⟩, ⟨(13, 2), claim_26_13_2⟩]
  | 28 => [⟨(2, 7), claim_28_2_7⟩, ⟨(7, 2), claim_28_7_2⟩]
  | 30 => [⟨(2, 3), claim_30_2_3⟩, ⟨(2, 5), claim_30_2_5⟩, ⟨(3, 2), claim_30_3_2⟩, ⟨(3, 5), claim_30_3_5⟩, ⟨(5, 2), claim_30_5_2⟩, ⟨(5, 3), claim_30_5_3⟩]
  | 33 => [⟨(3, 11), claim_33_3_11⟩, ⟨(11, 3), claim_33_11_3⟩]
  | 34 => [⟨(2, 17), claim_34_2_17⟩, ⟨(17, 2), claim_34_17_2⟩]
  | 35 => [⟨(5, 7), claim_35_5_7⟩, ⟨(7, 5), claim_35_7_5⟩]
  | 36 => [⟨(2, 3), claim_36_2_3⟩, ⟨(3, 2), claim_36_3_2⟩]
  | 38 => [⟨(2, 19), claim_38_2_19⟩, ⟨(19, 2), claim_38_19_2⟩]
  | 39 => [⟨(3, 13), claim_39_3_13⟩, ⟨(13, 3), claim_39_13_3⟩]
  | 40 => [⟨(2, 5), claim_40_2_5⟩, ⟨(5, 2), claim_40_5_2⟩]
  | 42 => [⟨(2, 3), claim_42_2_3⟩, ⟨(2, 7), claim_42_2_7⟩, ⟨(3, 2), claim_42_3_2⟩, ⟨(3, 7), claim_42_3_7⟩, ⟨(7, 2), claim_42_7_2⟩, ⟨(7, 3), claim_42_7_3⟩]
  | 44 => [⟨(2, 11), claim_44_2_11⟩, ⟨(11, 2), claim_44_11_2⟩]
  | 45 => [⟨(3, 5), claim_45_3_5⟩, ⟨(5, 3), claim_45_5_3⟩]
  | 46 => [⟨(2, 23), claim_46_2_23⟩, ⟨(23, 2), claim_46_23_2⟩]
  | 48 => [⟨(2, 3), claim_48_2_3⟩, ⟨(3, 2), claim_48_3_2⟩]
  | 50 => [⟨(2, 5), claim_50_2_5⟩, ⟨(5, 2), claim_50_5_2⟩]
  | 51 => [⟨(3, 17), claim_51_3_17⟩, ⟨(17, 3), claim_51_17_3⟩]
  | 52 => [⟨(2, 13), claim_52_2_13⟩, ⟨(13, 2), claim_52_13_2⟩]
  | 54 => [⟨(2, 3), claim_54_2_3⟩, ⟨(3, 2), claim_54_3_2⟩]
  | 55 => [⟨(5, 11), claim_55_5_11⟩, ⟨(11, 5), claim_55_11_5⟩]
  | 56 => [⟨(2, 7), claim_56_2_7⟩, ⟨(7, 2), claim_56_7_2⟩]
  | 57 => [⟨(3, 19), claim_57_3_19⟩, ⟨(19, 3), claim_57_19_3⟩]
  | 58 => [⟨(2, 29), claim_58_2_29⟩, ⟨(29, 2), claim_58_29_2⟩]
  | 60 => [⟨(2, 3), claim_60_2_3⟩, ⟨(2, 5), claim_60_2_5⟩, ⟨(3, 2), claim_60_3_2⟩, ⟨(3, 5), claim_60_3_5⟩, ⟨(5, 2), claim_60_5_2⟩, ⟨(5, 3), claim_60_5_3⟩]
  | 62 => [⟨(2, 31), claim_62_2_31⟩, ⟨(31, 2), claim_62_31_2⟩]
  | 63 => [⟨(3, 7), claim_63_3_7⟩, ⟨(7, 3), claim_63_7_3⟩]
  | 65 => [⟨(5, 13), claim_65_5_13⟩, ⟨(13, 5), claim_65_13_5⟩]
  | 66 => [⟨(2, 3), claim_66_2_3⟩, ⟨(2, 11), claim_66_2_11⟩, ⟨(3, 2), claim_66_3_2⟩, ⟨(3, 11), claim_66_3_11⟩, ⟨(11, 2), claim_66_11_2⟩, ⟨(11, 3), claim_66_11_3⟩]
  | 68 => [⟨(2, 17), claim_68_2_17⟩, ⟨(17, 2), claim_68_17_2⟩]
  | 69 => [⟨(3, 23), claim_69_3_23⟩, ⟨(23, 3), claim_69_23_3⟩]
  | 70 => [⟨(2, 5), claim_70_2_5⟩, ⟨(2, 7), claim_70_2_7⟩, ⟨(5, 2), claim_70_5_2⟩, ⟨(5, 7), claim_70_5_7⟩, ⟨(7, 2), claim_70_7_2⟩, ⟨(7, 5), claim_70_7_5⟩]
  | 72 => [⟨(2, 3), claim_72_2_3⟩, ⟨(3, 2), claim_72_3_2⟩]
  | 74 => [⟨(2, 37), claim_74_2_37⟩, ⟨(37, 2), claim_74_37_2⟩]
  | 75 => [⟨(3, 5), claim_75_3_5⟩, ⟨(5, 3), claim_75_5_3⟩]
  | 76 => [⟨(2, 19), claim_76_2_19⟩, ⟨(19, 2), claim_76_19_2⟩]
  | 77 => [⟨(7, 11), claim_77_7_11⟩, ⟨(11, 7), claim_77_11_7⟩]
  | 78 => [⟨(2, 3), claim_78_2_3⟩, ⟨(2, 13), claim_78_2_13⟩, ⟨(3, 2), claim_78_3_2⟩, ⟨(3, 13), claim_78_3_13⟩, ⟨(13, 2), claim_78_13_2⟩, ⟨(13, 3), claim_78_13_3⟩]
  | 80 => [⟨(2, 5), claim_80_2_5⟩, ⟨(5, 2), claim_80_5_2⟩]
  | 82 => [⟨(2, 41), claim_82_2_41⟩, ⟨(41, 2), claim_82_41_2⟩]
  | 84 => [⟨(2, 3), claim_84_2_3⟩, ⟨(2, 7), claim_84_2_7⟩, ⟨(3, 2), claim_84_3_2⟩, ⟨(3, 7), claim_84_3_7⟩, ⟨(7, 2), claim_84_7_2⟩, ⟨(7, 3), claim_84_7_3⟩]
  | 85 => [⟨(5, 17), claim_85_5_17⟩, ⟨(17, 5), claim_85_17_5⟩]
  | 86 => [⟨(2, 43), claim_86_2_43⟩, ⟨(43, 2), claim_86_43_2⟩]
  | 87 => [⟨(3, 29), claim_87_3_29⟩, ⟨(29, 3), claim_87_29_3⟩]
  | 88 => [⟨(2, 11), claim_88_2_11⟩, ⟨(11, 2), claim_88_11_2⟩]
  | 90 => [⟨(2, 3), claim_90_2_3⟩, ⟨(2, 5), claim_90_2_5⟩, ⟨(3, 2), claim_90_3_2⟩, ⟨(3, 5), claim_90_3_5⟩, ⟨(5, 2), claim_90_5_2⟩, ⟨(5, 3), claim_90_5_3⟩]
  | 91 => [⟨(7, 13), claim_91_7_13⟩, ⟨(13, 7), claim_91_13_7⟩]
  | 92 => [⟨(2, 23), claim_92_2_23⟩, ⟨(23, 2), claim_92_23_2⟩]
  | 93 => [⟨(3, 31), claim_93_3_31⟩, ⟨(31, 3), claim_93_31_3⟩]
  | 94 => [⟨(2, 47), claim_94_2_47⟩, ⟨(47, 2), claim_94_47_2⟩]
  | 95 => [⟨(5, 19), claim_95_5_19⟩, ⟨(19, 5), claim_95_19_5⟩]
  | 96 => [⟨(2, 3), claim_96_2_3⟩, ⟨(3, 2), claim_96_3_2⟩]
  | 98 => [⟨(2, 7), claim_98_2_7⟩, ⟨(7, 2), claim_98_7_2⟩]
  | 99 => [⟨(3, 11), claim_99_3_11⟩, ⟨(11, 3), claim_99_11_3⟩]
  | 100 => [⟨(2, 5), claim_100_2_5⟩, ⟨(5, 2), claim_100_5_2⟩]
  | 102 => [⟨(2, 3), claim_102_2_3⟩, ⟨(2, 17), claim_102_2_17⟩, ⟨(3, 2), claim_102_3_2⟩, ⟨(3, 17), claim_102_3_17⟩, ⟨(17, 2), claim_102_17_2⟩, ⟨(17, 3), claim_102_17_3⟩]
  | 104 => [⟨(2, 13), claim_104_2_13⟩, ⟨(13, 2), claim_104_13_2⟩]
  | 105 => [⟨(3, 5), claim_105_3_5⟩, ⟨(3, 7), claim_105_3_7⟩, ⟨(5, 3), claim_105_5_3⟩, ⟨(5, 7), claim_105_5_7⟩, ⟨(7, 3), claim_105_7_3⟩, ⟨(7, 5), claim_105_7_5⟩]
  | 106 => [⟨(2, 53), claim_106_2_53⟩, ⟨(53, 2), claim_106_53_2⟩]
  | 108 => [⟨(2, 3), claim_108_2_3⟩, ⟨(3, 2), claim_108_3_2⟩]
  | 110 => [⟨(2, 5), claim_110_2_5⟩, ⟨(2, 11), claim_110_2_11⟩, ⟨(5, 2), claim_110_5_2⟩, ⟨(5, 11), claim_110_5_11⟩, ⟨(11, 2), claim_110_11_2⟩, ⟨(11, 5), claim_110_11_5⟩]
  | 111 => [⟨(3, 37), claim_111_3_37⟩, ⟨(37, 3), claim_111_37_3⟩]
  | 112 => [⟨(2, 7), claim_112_2_7⟩, ⟨(7, 2), claim_112_7_2⟩]
  | 114 => [⟨(2, 3), claim_114_2_3⟩, ⟨(2, 19), claim_114_2_19⟩, ⟨(3, 2), claim_114_3_2⟩, ⟨(3, 19), claim_114_3_19⟩, ⟨(19, 2), claim_114_19_2⟩, ⟨(19, 3), claim_114_19_3⟩]
  | 115 => [⟨(5, 23), claim_115_5_23⟩, ⟨(23, 5), claim_115_23_5⟩]
  | 116 => [⟨(2, 29), claim_116_2_29⟩, ⟨(29, 2), claim_116_29_2⟩]
  | 117 => [⟨(3, 13), claim_117_3_13⟩, ⟨(13, 3), claim_117_13_3⟩]
  | 118 => [⟨(2, 59), claim_118_2_59⟩, ⟨(59, 2), claim_118_59_2⟩]
  | 119 => [⟨(7, 17), claim_119_7_17⟩, ⟨(17, 7), claim_119_17_7⟩]
  | 120 => [⟨(2, 3), claim_120_2_3⟩, ⟨(2, 5), claim_120_2_5⟩, ⟨(3, 2), claim_120_3_2⟩, ⟨(3, 5), claim_120_3_5⟩, ⟨(5, 2), claim_120_5_2⟩, ⟨(5, 3), claim_120_5_3⟩]
  | 122 => [⟨(2, 61), claim_122_2_61⟩, ⟨(61, 2), claim_122_61_2⟩]
  | 123 => [⟨(3, 41), claim_123_3_41⟩, ⟨(41, 3), claim_123_41_3⟩]
  | 124 => [⟨(2, 31), claim_124_2_31⟩, ⟨(31, 2), claim_124_31_2⟩]
  | 126 => [⟨(2, 3), claim_126_2_3⟩, ⟨(2, 7), claim_126_2_7⟩, ⟨(3, 2), claim_126_3_2⟩, ⟨(3, 7), claim_126_3_7⟩, ⟨(7, 2), claim_126_7_2⟩, ⟨(7, 3), claim_126_7_3⟩]
  | 129 => [⟨(3, 43), claim_129_3_43⟩, ⟨(43, 3), claim_129_43_3⟩]
  | 130 => [⟨(2, 5), claim_130_2_5⟩, ⟨(2, 13), claim_130_2_13⟩, ⟨(5, 2), claim_130_5_2⟩, ⟨(5, 13), claim_130_5_13⟩, ⟨(13, 2), claim_130_13_2⟩, ⟨(13, 5), claim_130_13_5⟩]
  | 132 => [⟨(2, 3), claim_132_2_3⟩, ⟨(2, 11), claim_132_2_11⟩, ⟨(3, 2), claim_132_3_2⟩, ⟨(3, 11), claim_132_3_11⟩, ⟨(11, 2), claim_132_11_2⟩, ⟨(11, 3), claim_132_11_3⟩]
  | 133 => [⟨(7, 19), claim_133_7_19⟩, ⟨(19, 7), claim_133_19_7⟩]
  | 134 => [⟨(2, 67), claim_134_2_67⟩, ⟨(67, 2), claim_134_67_2⟩]
  | 135 => [⟨(3, 5), claim_135_3_5⟩, ⟨(5, 3), claim_135_5_3⟩]
  | 136 => [⟨(2, 17), claim_136_2_17⟩, ⟨(17, 2), claim_136_17_2⟩]
  | 138 => [⟨(2, 3), claim_138_2_3⟩, ⟨(2, 23), claim_138_2_23⟩, ⟨(3, 2), claim_138_3_2⟩, ⟨(3, 23), claim_138_3_23⟩, ⟨(23, 2), claim_138_23_2⟩, ⟨(23, 3), claim_138_23_3⟩]
  | 140 => [⟨(2, 5), claim_140_2_5⟩, ⟨(2, 7), claim_140_2_7⟩, ⟨(5, 2), claim_140_5_2⟩, ⟨(5, 7), claim_140_5_7⟩, ⟨(7, 2), claim_140_7_2⟩, ⟨(7, 5), claim_140_7_5⟩]
  | 141 => [⟨(3, 47), claim_141_3_47⟩, ⟨(47, 3), claim_141_47_3⟩]
  | 142 => [⟨(2, 71), claim_142_2_71⟩, ⟨(71, 2), claim_142_71_2⟩]
  | 143 => [⟨(11, 13), claim_143_11_13⟩, ⟨(13, 11), claim_143_13_11⟩]
  | 144 => [⟨(2, 3), claim_144_2_3⟩, ⟨(3, 2), claim_144_3_2⟩]
  | 145 => [⟨(5, 29), claim_145_5_29⟩, ⟨(29, 5), claim_145_29_5⟩]
  | 146 => [⟨(2, 73), claim_146_2_73⟩, ⟨(73, 2), claim_146_73_2⟩]
  | 147 => [⟨(3, 7), claim_147_3_7⟩, ⟨(7, 3), claim_147_7_3⟩]
  | 148 => [⟨(2, 37), claim_148_2_37⟩, ⟨(37, 2), claim_148_37_2⟩]
  | 150 => [⟨(2, 3), claim_150_2_3⟩, ⟨(2, 5), claim_150_2_5⟩, ⟨(3, 2), claim_150_3_2⟩, ⟨(3, 5), claim_150_3_5⟩, ⟨(5, 2), claim_150_5_2⟩, ⟨(5, 3), claim_150_5_3⟩]
  | 152 => [⟨(2, 19), claim_152_2_19⟩, ⟨(19, 2), claim_152_19_2⟩]
  | 153 => [⟨(3, 17), claim_153_3_17⟩, ⟨(17, 3), claim_153_17_3⟩]
  | 154 => [⟨(2, 7), claim_154_2_7⟩, ⟨(2, 11), claim_154_2_11⟩, ⟨(7, 2), claim_154_7_2⟩, ⟨(7, 11), claim_154_7_11⟩, ⟨(11, 2), claim_154_11_2⟩, ⟨(11, 7), claim_154_11_7⟩]
  | 155 => [⟨(5, 31), claim_155_5_31⟩, ⟨(31, 5), claim_155_31_5⟩]
  | 156 => [⟨(2, 13), claim_156_2_13⟩, ⟨(13, 2), claim_156_13_2⟩]
  | 158 => [⟨(2, 79), claim_158_2_79⟩, ⟨(79, 2), claim_158_79_2⟩]
  | 160 => [⟨(2, 5), claim_160_2_5⟩, ⟨(5, 2), claim_160_5_2⟩]
  | 161 => [⟨(7, 23), claim_161_7_23⟩, ⟨(23, 7), claim_161_23_7⟩]
  | 165 => [⟨(5, 11), claim_165_5_11⟩, ⟨(11, 5), claim_165_11_5⟩]
  | 170 => [⟨(5, 17), claim_170_5_17⟩, ⟨(17, 5), claim_170_17_5⟩]
  | 175 => [⟨(5, 7), claim_175_5_7⟩, ⟨(7, 5), claim_175_7_5⟩]
  | 182 => [⟨(7, 13), claim_182_7_13⟩, ⟨(13, 7), claim_182_13_7⟩]
  | 187 => [⟨(11, 17), claim_187_11_17⟩, ⟨(17, 11), claim_187_17_11⟩]
  | 203 => [⟨(7, 29), claim_203_7_29⟩, ⟨(29, 7), claim_203_29_7⟩]
  | 209 => [⟨(11, 19), claim_209_11_19⟩, ⟨(19, 11), claim_209_19_11⟩]
  | 221 => [⟨(13, 17), claim_221_13_17⟩, ⟨(17, 13), claim_221_17_13⟩]
  | 247 => [⟨(13, 19), claim_247_13_19⟩, ⟨(19, 13), claim_247_19_13⟩]
  | 253 => [⟨(11, 23), claim_253_11_23⟩, ⟨(23, 11), claim_253_23_11⟩]
  | 323 => [⟨(17, 19), claim_323_17_19⟩, ⟨(19, 17), claim_323_19_17⟩]
  | _ => []
private def knownAt (m : ℕ) : List Triple := (certified m).map fun w => (m, w.val.1, w.val.2)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
private theorem completeTable : ∀ i : Fin 1041, covers (knownAt i.val) i.val = true := by decide +kernel

theorem OMA.solution : OMA.R_oeis_a349093_R1.H1 := by
  intro n m p q hn hc hm hmax hp hq hne hdp hdq ha hb
  have ht := completeTable ⟨m, by omega⟩
  have hmem := covers_sound (knownAt m) hm hn hc hp hq hne hdp hdq ha hb ht
  obtain ⟨w, _, heq⟩ := List.mem_map.mp hmem
  have eqp := congrArg (fun a : Triple => a.2.1) heq
  have eqq := congrArg (fun a : Triple => a.2.2) heq
  change w.val.1 = p at eqp
  change w.val.2 = q at eqq
  have hw := w.property
  rw [eqp,eqq] at hw
  exact hw n hn hc ha hb

