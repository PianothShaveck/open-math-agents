import OMAReductions.R_oeis_a240568_R1

/-! Mandl's inequality on the finite range of the reduction.

Attribution. The sieve (`multMask`, `stepW`, `sieveW`, ...), the SWAR population count
(`dsum`, `swar`, `pc`, ...) and the certified-table checker (`Good`, `chk`, ...) are adapted
from Neal Patel's refutation of A262995,
https://github.com/thatnealpatel/proofs, file
Proofs/Sorry/NumberComplexity/A262995Refutation.lean at commit
e0c9810910fd2faa896326257d0a7b95216756cc, used under the MIT License:

  MIT License

  Copyright (c) 2026 Neal Patel

  Permission is hereby granted, free of charge, to any person obtaining a copy
  of this software and associated documentation files (the 'Software'), to deal
  in the Software without restriction, including without limitation the rights
  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
  copies of the Software, and to permit persons to whom the Software is
  furnished to do so, subject to the following conditions:

  The above copyright notice and this permission notice shall be included in all
  copies or substantial portions of the Software.

  THE SOFTWARE IS PROVIDED 'AS IS', WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
  SOFTWARE.

(Double quotes in the license notice are written as single quotes because this
repository forbids the double-quote character.) The generic implementation is
adapted from the accepted proofs/oeis-a262999.lean and the complete windowed
A262446 certificate submitted by @Dolcruz in pending PR80358:
https://github.com/lefttosolve2/open-math-agents/pull/80358
(file proofs/OeisA262446.conjecture_1.R1.H1.lean).
For this proof the sieve and population count are taken from Dolcruz's merged
A238902 certificate. The new interval argument bounds the running sum of primes
between adjacent sieve checkpoints to verify Mandl's strict inequality.
-/

namespace MandlFinite
/-! ## Bitmask of the multiples of `d` -/

/-- `m ||| (m <<< s)`. -/
def dbl (s m : ℕ) : ℕ := m ||| (m <<< s)

/-- The bitmask of the multiples of `d` below `d * 2 ^ t`, built by doubling. -/
def multMask (d : ℕ) : ℕ → ℕ
  | 0 => 1
  | t + 1 => dbl (d * 2 ^ t) (multMask d t)

theorem testBit_multMask {d : ℕ} (hd : 0 < d) (t i : ℕ) :
    (multMask d t).testBit i = true ↔ d ∣ i ∧ i < d * 2 ^ t := by
  induction t generalizing i with
  | zero =>
    rw [multMask, Nat.testBit_one_eq_true_iff_self_eq_zero, pow_zero, mul_one]
    constructor
    · rintro rfl
      exact ⟨dvd_zero d, hd⟩
    · rintro ⟨hdvd, hlt⟩
      exact Nat.eq_zero_of_dvd_of_lt hdvd hlt
  | succ t ih =>
    rw [multMask, dbl, Nat.testBit_lor, Nat.testBit_shiftLeft, Bool.or_eq_true,
      Bool.and_eq_true, decide_eq_true_iff, ih, ih]
    have hs : d ∣ d * 2 ^ t := dvd_mul_right d _
    have hpow : d * 2 ^ (t + 1) = d * 2 ^ t + d * 2 ^ t := by ring
    rw [hpow]
    constructor
    · rintro (⟨hdvd, hlt⟩ | ⟨hle, hdvd, hlt⟩)
      · exact ⟨hdvd, by omega⟩
      · refine ⟨?_, by omega⟩
        have h := Nat.dvd_add hdvd hs
        rwa [Nat.sub_add_cancel hle] at h
    · rintro ⟨hdvd, hlt⟩
      by_cases hle : d * 2 ^ t ≤ i
      · right
        exact ⟨hle, Nat.dvd_sub hdvd hs, by omega⟩
      · left
        exact ⟨hdvd, by omega⟩

/-- The bits of `B` not in `M`. -/
def clear (B M : ℕ) : ℕ := B ^^^ (B &&& M)

theorem testBit_clear (B M i : ℕ) :
    (clear B M).testBit i = (B.testBit i && !M.testBit i) := by
  rw [clear, Nat.testBit_xor, Nat.testBit_land]
  cases B.testBit i <;> cases M.testBit i <;> rfl

/-! ## A windowed sieve of Eratosthenes on bitmasks -/

/-- The number of doublings after which `d * 2 ^ t` exceeds `S`. -/
def tB (S d : ℕ) : ℕ := Nat.log2 (S / d) + 1

theorem lt_mul_two_pow_tB {S d : ℕ} (hd : 0 < d) : S < d * 2 ^ tB S d := by
  have h1 : S / d < 2 ^ tB S d := Nat.lt_log2_self
  have h2 : S < d * (S / d + 1) := Nat.lt_mul_div_succ S hd
  calc S < d * (S / d + 1) := h2
    _ ≤ d * 2 ^ tB S d := Nat.mul_le_mul_left d h1

/-- The least multiple of `d` that is at least `max lo (2 * d)`. -/
def firstMult (lo d : ℕ) : ℕ := (max lo (2 * d) + d - 1) / d * d

theorem dvd_firstMult (lo d : ℕ) : d ∣ firstMult lo d := Dvd.intro_left _ rfl

theorem le_firstMult {lo d : ℕ} (hd : 0 < d) : max lo (2 * d) ≤ firstMult lo d := by
  set m := max lo (2 * d)
  have hdm := Nat.div_add_mod (m + d - 1) d
  have hmod := Nat.mod_lt (m + d - 1) hd
  rw [firstMult, Nat.mul_comm]
  set q := (m + d - 1) / d
  set r := (m + d - 1) % d
  omega

theorem firstMult_le {lo d x : ℕ} (hd : 0 < d) (hdx : d ∣ x) (hx : max lo (2 * d) ≤ x) :
    firstMult lo d ≤ x := by
  obtain ⟨y, rfl⟩ := hdx
  rw [firstMult, Nat.mul_comm d y]
  apply Nat.mul_le_mul_right
  · rw [Nat.div_le_iff_le_mul_add_pred hd]
    set m := max lo (2 * d)
    set z := d * y
    omega

/-- One sieve step on the window `[lo, lo + S)`: clear the multiples `x` of `d` with
`2 * d ≤ x`. -/
def stepW (lo S d B : ℕ) : ℕ := clear B (multMask d (tB S d) <<< (firstMult lo d - lo))

theorem testBit_stepW {lo S d B i : ℕ} (hd : 0 < d) (hi : i < S) :
    (stepW lo S d B).testBit i = true ↔
      B.testBit i = true ∧ ¬ (2 * d ≤ lo + i ∧ d ∣ lo + i) := by
  rw [stepW, testBit_clear, Bool.and_eq_true, Bool.not_eq_true', Nat.testBit_shiftLeft,
    Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.eq_false_iff, ne_eq,
    testBit_multMask hd]
  have hc := le_firstMult (lo := lo) hd
  have hcd := dvd_firstMult lo d
  have hS := lt_mul_two_pow_tB (S := S) hd
  rw [max_le_iff] at hc
  apply and_congr_right
  intro _
  constructor
  · rintro (hlt | hnot) ⟨h2d, hdvd⟩
    · have hle := firstMult_le (lo := lo) hd hdvd (max_le_iff.mpr ⟨by omega, h2d⟩)
      omega
    · apply hnot
      have hle := firstMult_le (lo := lo) hd hdvd (max_le_iff.mpr ⟨by omega, h2d⟩)
      refine ⟨?_, by omega⟩
      have h := Nat.dvd_sub hdvd hcd
      rwa [show lo + i - firstMult lo d = i - (firstMult lo d - lo) by omega] at h
  · intro hnot
    by_cases hlt : i < firstMult lo d - lo
    · left; omega
    · right
      rintro ⟨hdvd, _⟩
      apply hnot
      refine ⟨by omega, ?_⟩
      have h := Nat.dvd_add hdvd hcd
      rwa [show i - (firstMult lo d - lo) + firstMult lo d = lo + i by omega] at h

/-- The window `[lo, lo + S)` with the integers below `2` removed. -/
def initW (lo S : ℕ) : ℕ := (2 ^ S - 1) ^^^ (2 ^ (2 - lo) - 1)

theorem testBit_initW {lo S i : ℕ} (hi : i < S) :
    (initW lo S).testBit i = true ↔ 2 ≤ lo + i := by
  rw [initW, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, Nat.testBit_two_pow_sub_one,
    decide_eq_true hi, Bool.true_xor, Bool.not_eq_true', decide_eq_false_iff_not]
  omega

/-- The sieve of the window `[lo, lo + S)` by the list `ds`: bit `i` stands for `lo + i`. -/
def sieveW (lo S : ℕ) (ds : List ℕ) : ℕ := ds.foldl (fun B d => stepW lo S d B) (initW lo S)

theorem testBit_foldl_stepW {lo S i : ℕ} (hi : i < S) (ds : List ℕ) (hds : ∀ d ∈ ds, 0 < d) :
    ∀ B : ℕ, (ds.foldl (fun B d => stepW lo S d B) B).testBit i = true ↔
      B.testBit i = true ∧ ∀ d ∈ ds, ¬ (2 * d ≤ lo + i ∧ d ∣ lo + i) := by
  induction ds with
  | nil => intro B; simp
  | cons d ds ih =>
    intro B
    rw [List.foldl_cons, ih (fun e he => hds e (List.mem_cons_of_mem d he)),
      testBit_stepW (hds d List.mem_cons_self) hi, List.forall_mem_cons, and_assoc]

theorem testBit_sieveW {lo S i : ℕ} (hi : i < S) (ds : List ℕ) (hds : ∀ d ∈ ds, 0 < d) :
    (sieveW lo S ds).testBit i = true ↔
      2 ≤ lo + i ∧ ∀ d ∈ ds, ¬ (2 * d ≤ lo + i ∧ d ∣ lo + i) := by
  rw [sieveW, testBit_foldl_stepW hi ds hds, testBit_initW hi]

theorem sieve_cond_iff_prime {N x : ℕ} (hx : x < N) (ds : List ℕ)
    (hall : ∀ p : ℕ, p.Prime → p * p < N → p ∈ ds) (hds : ∀ d ∈ ds, 2 ≤ d) :
    (2 ≤ x ∧ ∀ d ∈ ds, ¬ (2 * d ≤ x ∧ d ∣ x)) ↔ x.Prime := by
  constructor
  · rintro ⟨h2, hnone⟩
    by_contra hnp
    have hx1 : x ≠ 1 := by omega
    have hq := Nat.minFac_prime hx1
    have hsq : x.minFac ^ 2 ≤ x := Nat.minFac_sq_le_self (by omega) hnp
    have hmem : x.minFac ∈ ds := hall _ hq (by nlinarith)
    apply hnone _ hmem
    refine ⟨?_, Nat.minFac_dvd x⟩
    obtain ⟨y, hy⟩ := Nat.minFac_dvd x
    have hy2 : 2 ≤ y := by
      by_contra hy2
      interval_cases y
      · omega
      · rw [mul_one] at hy
        exact hnp (hy ▸ hq)
    nlinarith
  · intro hp
    refine ⟨hp.two_le, ?_⟩
    rintro d hd ⟨h2d, hdvd⟩
    rcases hp.eq_one_or_self_of_dvd d hdvd with h1 | hself
    · have := hds d hd
      omega
    · have := hp.two_le
      omega

/-! ## Population count by SWAR -/

/-- The sum of the first `L` base-`2 ^ w` digits of `x`. -/
def dsum (w : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 0
  | L + 1, x => x % 2 ^ w + dsum w L (x / 2 ^ w)

/-- `(q ^ L - 1) / (q - 1) = 1 + q + ... + q ^ (L - 1)`. -/
theorem geo_succ {q : ℕ} (hq : 2 ≤ q) (L : ℕ) :
    (q ^ (L + 1) - 1) / (q - 1) = q * ((q ^ L - 1) / (q - 1)) + 1 := by
  obtain ⟨s, hs⟩ : q - 1 ∣ q ^ L - 1 := by simpa only [one_pow] using Nat.sub_dvd_pow_sub_pow q 1 L
  have h1 : 1 ≤ q ^ L := Nat.one_le_pow _ _ (by omega)
  have h2 : 1 ≤ q ^ (L + 1) := Nat.one_le_pow _ _ (by omega)
  have hpos : 0 < q - 1 := by omega
  have key : q ^ (L + 1) - 1 = (q - 1) * (q * s + 1) := by
    zify [h1, h2, (by omega : 1 ≤ q)] at hs ⊢
    rw [pow_succ]
    have hsm := congrArg (fun z : ℤ => (q : ℤ) * z) hs
    nlinarith only [hsm]
  rw [key, hs, Nat.mul_div_cancel_left _ hpos, Nat.mul_div_cancel_left _ hpos]

/-- The mask selecting the low `w` bits of each of `L` consecutive `2 * w`-bit fields,
in closed form. -/
def evenMask (w L : ℕ) : ℕ := (2 ^ w - 1) * (((2 ^ (2 * w)) ^ L - 1) / (2 ^ (2 * w) - 1))

theorem evenMask_succ (w L : ℕ) :
    evenMask w (L + 1) = 2 ^ (2 * w) * evenMask w L + (2 ^ w - 1) := by
  have hq : 2 ≤ 2 ^ (2 * w) ∨ w = 0 := by
    rcases Nat.eq_zero_or_pos w with h | h
    · exact Or.inr h
    · left
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (2 * w) := Nat.pow_le_pow_right (by norm_num) (by omega)
  rcases hq with hq | rfl
  · rw [evenMask, evenMask, geo_succ hq]
    ring
  · simp [evenMask]

/-- One SWAR step: add adjacent `w`-bit fields into `2 * w`-bit fields. -/
def swar (w L x : ℕ) : ℕ := (x &&& evenMask w L) + ((x >>> w) &&& evenMask w L)

theorem land_evenMask_succ (w L x : ℕ) :
    x &&& evenMask w (L + 1) = 2 ^ (2 * w) * ((x / 2 ^ (2 * w)) &&& evenMask w L) + x % 2 ^ w := by
  have hpow : 2 ^ w ≤ 2 ^ (2 * w) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h1 : 2 ^ w - 1 < 2 ^ (2 * w) := by have := Nat.one_le_two_pow (n := w); omega
  have h2 : x % 2 ^ w < 2 ^ (2 * w) := lt_of_lt_of_le (Nat.mod_lt _ (by positivity)) hpow
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_land, evenMask_succ, Nat.testBit_two_pow_mul_add _ h1,
    Nat.testBit_two_pow_mul_add _ h2]
  split_ifs with hj
  · rw [Nat.testBit_two_pow_sub_one, Nat.testBit_mod_two_pow, Bool.and_comm]
  · rw [Nat.testBit_land, Nat.testBit_div_two_pow, Nat.sub_add_cancel (by omega)]

theorem swar_succ (w L x : ℕ) :
    swar w (L + 1) x =
      2 ^ (2 * w) * swar w L (x / 2 ^ (2 * w)) + (x % 2 ^ w + x / 2 ^ w % 2 ^ w) := by
  have hshift : x >>> w / 2 ^ (2 * w) = (x / 2 ^ (2 * w)) >>> w := by
    rw [Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul,
      Nat.div_div_eq_div_mul, Nat.mul_comm]
  rw [swar, swar, land_evenMask_succ, land_evenMask_succ, hshift, Nat.shiftRight_eq_div_pow x w]
  ring

theorem dsum_swar {w : ℕ} (hw : 0 < w) (L : ℕ) :
    ∀ x : ℕ, dsum (2 * w) L (swar w L x) = dsum w (2 * L) x := by
  induction L with
  | zero => intro x; rfl
  | succ L ih =>
    intro x
    have hd0 : x % 2 ^ w < 2 ^ w := Nat.mod_lt _ (by positivity)
    have hd1 : x / 2 ^ w % 2 ^ w < 2 ^ w := Nat.mod_lt _ (by positivity)
    have hpow : 2 ^ w + 2 ^ w ≤ 2 ^ (2 * w) := by
      rw [← two_mul, ← pow_succ']
      exact Nat.pow_le_pow_right (by norm_num) (by omega)
    have hr : x % 2 ^ w + x / 2 ^ w % 2 ^ w < 2 ^ (2 * w) := by omega
    have hdiv : x / 2 ^ w / 2 ^ w = x / 2 ^ (2 * w) := by
      rw [Nat.div_div_eq_div_mul, ← pow_add, two_mul]
    rw [swar_succ, show 2 * (L + 1) = 2 * L + 1 + 1 by ring, dsum, dsum, dsum,
      Nat.add_comm (2 ^ (2 * w) * _), Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr,
      Nat.add_mul_div_left _ _ (by positivity), Nat.div_eq_of_lt hr, zero_add, ih, hdiv, add_assoc]

theorem dsum_swar' {w w2 L L2 : ℕ} (hw : 0 < w) (hw2 : w2 = 2 * w) (hL2 : L2 = 2 * L)
    (x : ℕ) : dsum w2 L (swar w L x) = dsum w L2 x := by
  rw [hw2, hL2, dsum_swar hw]

/-- Population count of the low `32768` bits, by fifteen SWAR steps. -/
def pc (x : ℕ) : ℕ :=
  swar 16384 1 (swar 8192 2 (swar 4096 4 (swar 2048 8 (swar 1024 16 (swar 512 32
    (swar 256 64 (swar 128 128 (swar 64 256 (swar 32 512 (swar 16 1024 (swar 8 2048
      (swar 4 4096 (swar 2 8192 (swar 1 16384 x)))))))))))))) % 2 ^ 32768

theorem pc_eq_dsum (x : ℕ) : pc x = dsum 1 32768 x := by
  have h : pc x = dsum 32768 1 (swar 16384 1 (swar 8192 2 (swar 4096 4 (swar 2048 8
      (swar 1024 16 (swar 512 32 (swar 256 64 (swar 128 128 (swar 64 256 (swar 32 512
        (swar 16 1024 (swar 8 2048 (swar 4 4096 (swar 2 8192 (swar 1 16384 x))))))))))))))) := by
    rw [pc, dsum, dsum, add_zero]
  rw [h, dsum_swar' (w := 16384) (w2 := 32768) (L := 1) (L2 := 2) (by norm_num) rfl rfl,
    dsum_swar' (w := 8192) (w2 := 16384) (L := 2) (L2 := 4) (by norm_num) rfl rfl,
    dsum_swar' (w := 4096) (w2 := 8192) (L := 4) (L2 := 8) (by norm_num) rfl rfl,
    dsum_swar' (w := 2048) (w2 := 4096) (L := 8) (L2 := 16) (by norm_num) rfl rfl,
    dsum_swar' (w := 1024) (w2 := 2048) (L := 16) (L2 := 32) (by norm_num) rfl rfl,
    dsum_swar' (w := 512) (w2 := 1024) (L := 32) (L2 := 64) (by norm_num) rfl rfl,
    dsum_swar' (w := 256) (w2 := 512) (L := 64) (L2 := 128) (by norm_num) rfl rfl,
    dsum_swar' (w := 128) (w2 := 256) (L := 128) (L2 := 256) (by norm_num) rfl rfl,
    dsum_swar' (w := 64) (w2 := 128) (L := 256) (L2 := 512) (by norm_num) rfl rfl,
    dsum_swar' (w := 32) (w2 := 64) (L := 512) (L2 := 1024) (by norm_num) rfl rfl,
    dsum_swar' (w := 16) (w2 := 32) (L := 1024) (L2 := 2048) (by norm_num) rfl rfl,
    dsum_swar' (w := 8) (w2 := 16) (L := 2048) (L2 := 4096) (by norm_num) rfl rfl,
    dsum_swar' (w := 4) (w2 := 8) (L := 4096) (L2 := 8192) (by norm_num) rfl rfl,
    dsum_swar' (w := 2) (w2 := 4) (L := 8192) (L2 := 16384) (by norm_num) rfl rfl,
    dsum_swar' (w := 1) (w2 := 2) (L := 16384) (L2 := 32768) (by norm_num) rfl rfl]

theorem dsum_one_eq_count (L : ℕ) :
    ∀ x : ℕ, dsum 1 L x = Nat.count (fun i => x.testBit i = true) L := by
  induction L with
  | zero => intro x; rfl
  | succ L ih =>
    intro x
    rw [dsum, Nat.count_succ', ih, pow_one]
    simp only [Nat.testBit_div_two]
    rw [Nat.testBit_zero]
    rcases Nat.mod_two_eq_zero_or_one x with h | h <;> simp [h, add_comm]

theorem count_lt_and {len M : ℕ} (q : ℕ → Prop) [DecidablePred q] (h : len ≤ M) :
    Nat.count (fun i => i < len ∧ q i) M = Nat.count q len := by
  induction M, h using Nat.le_induction with
  | base =>
    rw [Nat.count_eq_card_filter_range, Nat.count_eq_card_filter_range]
    congr 1
    apply Finset.filter_congr
    intro i hi
    rw [Finset.mem_range] at hi
    simp [hi]
  | succ M hM ih =>
    rw [Nat.count_succ, ih]
    simp only [show ¬ M < len by omega, false_and, if_false, add_zero]

/-- The number of set bits of `B` at positions `a, ..., a + len - 1`, for `len ≤ 32768`. -/
def segCount (B a len : ℕ) : ℕ := pc ((B >>> a) % 2 ^ len)

theorem segCount_eq {len : ℕ} (B a : ℕ) (hlen : len ≤ 32768) :
    segCount B a len = Nat.count (fun i => B.testBit (a + i) = true) len := by
  rw [segCount, pc_eq_dsum, dsum_one_eq_count, ← count_lt_and _ hlen]
  congr 1
  funext i
  rw [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, Bool.and_eq_true, decide_eq_true_iff]

/-! ## Certified tables of prime counts -/

theorem count_congr_lt {p q : ℕ → Prop} [DecidablePred p] [DecidablePred q] {n : ℕ}
    (h : ∀ i < n, p i ↔ q i) : Nat.count p n = Nat.count q n := by
  rw [Nat.count_eq_card_filter_range, Nat.count_eq_card_filter_range]
  congr 1
  apply Finset.filter_congr
  intro i hi
  exact h i (Finset.mem_range.mp hi)

/-! ## The sieving primes: the primes below `2300` -/

/-- The prime bitmask of `[0, 2300)`, sieved by `2, ..., 47`. -/
def smallSieve : ℕ := sieveW 0 2300 (List.range' 2 46)

theorem testBit_smallSieve {i : ℕ} (hi : i < 2300) : smallSieve.testBit i = true ↔ i.Prime := by
  have hpos : ∀ d ∈ List.range' 2 46, 0 < d := by
    intro d hd
    rw [List.mem_range'_1] at hd
    omega
  have hall : ∀ p : ℕ, p.Prime → p * p < 2300 → p ∈ List.range' 2 46 := by
    intro p hp hpp
    have h2 := hp.two_le
    rw [List.mem_range'_1]
    constructor
    · exact h2
    · nlinarith
  have h2 : ∀ d ∈ List.range' 2 46, 2 ≤ d := by
    intro d hd
    rw [List.mem_range'_1] at hd
    omega
  rw [smallSieve, testBit_sieveW hi _ hpos,
    sieve_cond_iff_prime (by omega : 0 + i < 2300) _ hall h2, zero_add]


/-- The primes below `2300`. -/
def ds : List ℕ := (List.range 2300).filter (fun p => smallSieve.testBit p)

theorem ds_eq : ds = (List.range 2300).filter (fun p => smallSieve.testBit p) := rfl

theorem mem_ds {p : ℕ} : p ∈ ds ↔ p < 2300 ∧ p.Prime := by
  rw [ds_eq, List.mem_filter, List.mem_range]
  constructor
  · rintro ⟨hp, hbit⟩
    exact ⟨hp, (testBit_smallSieve hp).mp hbit⟩
  · rintro ⟨hp, hprime⟩
    exact ⟨hp, (testBit_smallSieve hp).mpr hprime⟩

/-- Sieving by `ds` is exact below `2300 ^ 2`. -/
def NMax : ℕ := 2300 * 2300

theorem testBit_sieveW_ds {lo S : ℕ} (hN : lo + S ≤ NMax) :
    ∀ i < S, (sieveW lo S ds).testBit i = true ↔ (lo + i).Prime := by
  intro i hi
  have hpos : ∀ d ∈ ds, 0 < d := fun d hd => (mem_ds.mp hd).2.pos
  have h2 : ∀ d ∈ ds, 2 ≤ d := fun d hd => (mem_ds.mp hd).2.two_le
  have hall : ∀ p : ℕ, p.Prime → p * p < NMax → p ∈ ds := by
    intro p hp hpp
    refine mem_ds.mpr ⟨?_, hp⟩
    by_contra hbig
    unfold NMax at hpp
    nlinarith
  rw [testBit_sieveW hi _ hpos, sieve_cond_iff_prime (by omega : lo + i < NMax) _ hall h2]

open OMA.S_oeis_a240568

noncomputable def primeSum (n : ℕ) : ℕ := ∑ i ∈ Finset.Icc 1 n, prime i

theorem primeSum_succ (n : ℕ) : primeSum (n+1) = primeSum n + prime (n+1) := by
  have h : Finset.Icc 1 (n+1) = insert (n+1) (Finset.Icc 1 n) := by
    ext i; simp; omega
  simp [primeSum, h, add_comm]

structure Bound (lo c u : ℕ) : Prop where
  count : Nat.count Nat.Prime lo = c
  upper : primeSum c ≤ u
  mandl : ∀ n, 8 < n → n ≤ c → 2 * primeSum n < n * prime n

theorem base : Bound 0 0 0 := by
  constructor
  · rfl
  · simp [primeSum]
  · omega

theorem advance {lo c u hi d : ℕ} (b : Bound lo c u)
    (cnt : Nat.count Nat.Prime hi = d) (cd : c ≤ d) (lh : lo ≤ 2*(hi-1))
    (test : d ≤ 8 ∨ 2*(u+(d-c)*(hi-1)) < d*lo) :
    Bound hi d (u+(d-c)*(hi-1)) := by
  have infp : (Set.ofPred Nat.Prime).Infinite := Nat.infinite_setOfPred_prime
  have up : ∀ k, c ≤ k → k ≤ d → primeSum k ≤ u+(k-c)*(hi-1) := by
    intro k hck
    induction k, hck using Nat.le_induction with
    | base => simpa using fun _ : c ≤ d => b.upper
    | succ k hk ih =>
      intro hd
      have hp : prime (k+1) < hi := by
        apply (Nat.lt_nth_iff_count_lt infp).mp
        rw [cnt]
        simp; omega
      have h := ih (by omega)
      rw [primeSum_succ, show k+1-c = (k-c)+1 by omega, Nat.add_mul]
      omega
  refine ⟨cnt, up d cd le_rfl, ?_⟩
  intro n hn hnd
  by_cases hnc : n ≤ c
  · exact b.mandl n hn hnc
  have hlo : lo ≤ prime n := by
    apply (Nat.count_le_iff_le_nth infp).mp
    rw [b.count]
    omega
  have hprev := up n (by omega) hnd
  have hg := test.resolve_left (by omega)
  have hgrow := Nat.mul_le_mul_left (d-n) lh
  rw [show d-c = (n-c)+(d-n) by omega, Nat.add_mul,
    show d*lo = n*lo + (d-n)*lo by rw [← Nat.add_mul, Nat.add_sub_of_le hnd]] at hg
  calc 2*primeSum n ≤ 2*(u+(n-c)*(hi-1)) := by omega
       _ < n * lo := by nlinarith only [hg, hgrow]
       _ ≤ n * prime n := Nat.mul_le_mul_left n hlo

abbrev Row := ℕ × ℕ
structure Pos where
  x : ℕ
  count : ℕ
  upper : ℕ
deriving DecidableEq

def verify (B start width : ℕ) (last : Pos) : Pos → List Row → Bool
  | p, [] => p == last
  | p, (x,c)::rows =>
    let u := p.upper + (c-p.count)*(x-1)
    (start ≤ p.x && p.x ≤ x && x ≤ start+width && x-p.x ≤ 32768 &&
      p.count ≤ c && p.x ≤ 2*(x-1) &&
      c == p.count + segCount B (p.x-start) (x-p.x) &&
      (c ≤ 8 || 2*u < c*p.x)) &&
       verify B start width last ⟨x,c,u⟩ rows

theorem verify_sound {start width : ℕ} (hw : start+width ≤ NMax)
    (last : Pos) (rows : List Row) (p : Pos)
    (b : Bound p.x p.count p.upper)
    (h : verify (sieveW start width ds) start width last p rows = true) :
    Bound last.x last.count last.upper := by
  induction rows generalizing p with
  | nil =>
    have e : p = last := by simpa [verify] using h
    rwa [← e]
  | cons row rows ih =>
    obtain ⟨x,c⟩ := row
    simp only [verify, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨ha,hb⟩,hc⟩,hd⟩,he⟩,hf⟩,hg⟩,hh⟩,rest⟩ := h
    have cnt : Nat.count Nat.Prime x = c := by
      conv_lhs => rw [show x = p.x+(x-p.x) by omega, Nat.count_add, b.count]
      rw [hg, segCount_eq _ _ hd]
      congr 1
      apply count_congr_lt
      intro i hi
      rw [testBit_sieveW_ds hw (p.x - start + i) (by omega : p.x - start + i < width),
        show start + (p.x - start + i) = p.x + i by omega]
    exact ih _ (advance b cnt he hf hh) rest

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows0 : List Row := [
  (1, 0), (2, 0), (3, 1), (4, 2), (5, 2), (6, 3),
  (7, 3), (8, 4), (9, 4), (10, 4), (11, 4), (12, 5),
  (13, 5), (14, 6), (15, 6), (16, 6), (17, 6), (18, 7),
  (19, 7), (20, 8), (21, 8), (22, 8), (23, 8), (24, 9),
  (25, 9), (26, 9), (27, 9), (28, 9), (29, 9), (30, 10),
  (31, 10), (32, 11), (33, 11), (34, 11), (35, 11), (36, 11),
  (37, 11), (38, 12), (39, 12), (40, 12), (41, 12), (42, 13),
  (43, 13), (44, 14), (45, 14), (46, 14), (47, 14), (48, 15),
  (49, 15), (50, 15), (51, 15), (52, 15), (53, 15), (54, 16),
  (55, 16), (56, 16), (57, 16), (58, 16), (59, 16), (60, 17),
  (61, 17), (62, 18), (63, 18), (64, 18), (65, 18), (66, 18),
  (67, 18), (68, 19), (69, 19), (70, 19), (71, 19), (72, 20),
  (73, 20), (74, 21), (75, 21), (76, 21), (77, 21), (78, 21),
  (79, 21), (80, 22), (81, 22), (82, 22), (83, 22), (84, 23),
  (85, 23), (86, 23), (87, 23), (88, 23), (89, 23), (90, 24),
  (91, 24), (92, 24), (93, 24), (94, 24), (95, 24), (96, 24),
  (97, 24), (98, 25), (99, 25), (100, 25), (101, 25), (102, 26),
  (103, 26), (104, 27), (105, 27), (106, 27), (107, 27), (108, 28),
  (109, 28), (110, 29), (111, 29), (112, 29), (113, 29), (114, 30),
  (115, 30), (116, 30), (117, 30), (118, 30), (119, 30), (120, 30),
  (121, 30), (122, 30), (123, 30), (124, 30), (125, 30), (126, 30),
  (127, 30), (128, 31), (129, 31), (130, 31), (131, 31), (132, 32),
  (133, 32), (134, 32), (135, 32), (136, 32), (137, 32), (138, 33),
  (139, 33), (140, 34), (141, 34), (142, 34), (143, 34), (144, 34),
  (145, 34), (146, 34), (147, 34), (148, 34), (149, 34), (150, 35),
  (151, 35), (152, 36), (153, 36), (154, 36), (155, 36), (156, 36),
  (157, 36), (158, 37), (159, 37), (160, 37), (161, 37), (162, 37),
  (163, 37), (164, 38), (165, 38), (166, 38), (167, 38), (168, 39),
  (169, 39), (170, 39), (171, 39), (172, 39), (173, 39), (174, 40),
  (175, 40), (176, 40), (177, 40), (178, 40), (179, 40), (180, 41),
  (181, 41), (182, 42), (183, 42), (184, 42), (185, 42), (186, 42),
  (187, 42), (188, 42), (189, 42), (190, 42), (191, 42), (192, 43),
  (193, 43), (194, 44), (195, 44), (196, 44), (197, 44), (198, 45),
  (199, 45), (200, 46), (202, 46), (204, 46), (206, 46), (208, 46),
  (210, 46), (212, 47), (214, 47), (216, 47), (218, 47), (220, 47),
  (222, 47), (224, 48), (226, 48), (228, 49), (230, 50), (232, 50),
  (234, 51), (236, 51), (238, 51), (240, 52), (242, 53), (244, 53),
  (246, 53), (248, 53), (250, 53), (252, 54), (254, 54), (256, 54),
  (258, 55), (260, 55), (262, 55), (264, 56), (266, 56), (268, 56),
  (270, 57), (272, 58), (274, 58), (276, 58), (278, 59), (280, 59),
  (282, 60), (284, 61), (286, 61), (288, 61), (290, 61), (292, 61),
  (294, 62), (296, 62), (298, 62), (300, 62), (303, 62), (306, 62),
  (309, 63), (312, 64), (315, 65), (318, 66), (321, 66), (324, 66),
  (327, 66), (330, 66), (333, 67), (336, 67), (339, 68), (342, 68),
  (345, 68), (348, 69), (351, 70), (354, 71), (357, 71), (360, 72),
  (363, 72), (366, 72), (369, 73), (372, 73), (375, 74), (378, 74),
  (381, 75), (384, 76), (387, 76), (390, 77), (393, 77), (396, 77),
  (399, 78), (402, 79), (406, 79), (410, 80), (414, 80), (418, 80),
  (422, 82), (426, 82), (430, 82), (434, 84), (438, 84), (442, 85),
  (446, 86), (450, 87), (454, 87), (458, 88), (462, 89), (466, 90),
  (470, 91), (474, 91), (478, 91), (482, 92), (486, 92), (490, 93),
  (494, 94), (498, 94), (502, 95), (507, 96), (512, 97), (517, 97),
  (522, 98), (527, 99), (532, 99), (537, 99), (542, 100), (547, 100),
  (552, 101), (557, 101), (562, 102), (567, 103), (572, 105), (577, 105),
  (582, 106), (587, 106), (592, 107), (597, 108), (602, 110), (608, 111),
  (614, 112), (620, 114), (626, 114), (632, 115), (638, 115), (644, 117),
  (650, 118), (656, 119), (662, 121), (668, 121), (674, 122), (680, 123),
  (686, 124), (692, 125), (698, 125), (704, 126), (711, 127), (718, 127),
  (725, 128), (732, 129), (739, 130), (746, 132), (753, 133), (760, 134),
  (767, 135), (774, 137), (781, 137), (788, 138), (795, 138), (802, 139),
  (810, 140), (818, 141), (826, 143), (834, 145), (842, 146), (850, 146),
  (858, 148), (866, 150), (874, 150), (882, 152), (890, 154), (898, 154),
  (906, 154), (915, 156), (924, 157), (933, 158), (942, 160), (951, 161),
  (960, 162), (969, 163), (978, 165), (987, 166), (996, 167), (1005, 168),
  (1015, 170), (1025, 172), (1035, 174), (1045, 175), (1055, 177), (1065, 179),
  (1075, 180), (1085, 180), (1095, 183), (1105, 185), (1116, 186), (1127, 188),
  (1138, 189), (1149, 189), (1160, 191), (1171, 192), (1182, 194), (1193, 195),
  (1204, 197), (1216, 198), (1228, 200), (1240, 203), (1252, 204), (1264, 205),
  (1276, 205), (1288, 208), (1300, 211), (1313, 214), (1326, 216), (1339, 217),
  (1352, 217), (1365, 218), (1378, 220), (1391, 221), (1404, 222), (1418, 223),
  (1432, 226), (1446, 228), (1460, 232), (1474, 233), (1488, 236), (1502, 239),
  (1517, 240), (1532, 242), (1547, 243), (1562, 246), (1577, 248), (1592, 250),
  (1607, 252), (1623, 257), (1639, 259), (1655, 259), (1671, 263), (1687, 263),
  (1703, 266), (1720, 267), (1737, 270), (1754, 273), (1771, 274), (1788, 277),
  (1805, 279), (1823, 280), (1841, 282), (1859, 283), (1877, 287), (1895, 290),
  (1913, 292), (1932, 294), (1951, 296), (1970, 297), (1989, 300), (2008, 304),
  (2028, 307), (2048, 309), (2068, 311), (2088, 315), (2108, 317), (2129, 319),
  (2150, 324), (2171, 326), (2192, 327), (2213, 329), (2235, 331), (2257, 335),
  (2279, 338), (2301, 342), (2324, 344), (2347, 347), (2370, 350), (2393, 355),
  (2416, 358), (2440, 361), (2464, 364), (2488, 367), (2512, 368), (2537, 370),
  (2562, 375), (2587, 376), (2612, 379), (2638, 382), (2664, 386), (2690, 391),
  (2716, 396), (2743, 400), (2770, 403), (2797, 406), (2824, 410), (2852, 414),
  (2880, 417), (2908, 420), (2937, 423), (2966, 427), (2995, 429), (3024, 434),
  (3054, 437), (3084, 441), (3114, 443), (3145, 446), (3176, 449), (3207, 453),
  (3239, 457), (3271, 461), (3303, 464), (3336, 470), (3369, 474), (3402, 478),
  (3436, 481), (3470, 487), (3504, 489), (3539, 494), (3574, 500), (3609, 504),
  (3645, 510), (3681, 514), (3717, 518), (3754, 522), (3791, 526), (3828, 531),
  (3866, 536), (3904, 539), (3943, 546), (3982, 549), (4021, 555), (4061, 560),
  (4101, 565), (4142, 570), (4183, 574), (4224, 578), (4266, 585), (4308, 590),
  (4351, 594), (4394, 598), (4437, 602), (4481, 607), (4525, 615), (4570, 619),
  (4615, 623), (4661, 630), (4707, 635), (4754, 640), (4801, 646), (4849, 650),
  (4897, 654), (4945, 661), (4994, 668), (5043, 675), (5093, 680), (5143, 685),
  (5194, 691), (5245, 697), (5297, 701), (5349, 707), (5402, 712), (5456, 721),
  (5510, 728), (5565, 734), (5620, 738), (5676, 747), (5732, 753), (5789, 759),
  (5846, 767), (5904, 777), (5963, 781), (6022, 785), (6082, 793), (6142, 800),
  (6203, 806), (6265, 814), (6327, 823), (6390, 833), (6453, 838), (6517, 842),
  (6582, 852), (6647, 856), (6713, 866), (6780, 872), (6847, 881), (6915, 889),
  (6984, 898), (7053, 906), (7123, 912), (7194, 919), (7265, 928), (7337, 935),
  (7410, 939), (7484, 947), (7558, 958), (7633, 968), (7709, 978), (7786, 985),
  (7863, 992), (7941, 1003), (8020, 1010), (8100, 1018), (8181, 1027), (8262, 1035),
  (8344, 1045), (8427, 1053), (8511, 1060), (8596, 1069), (8681, 1080), (8767, 1093),
  (8854, 1103), (8942, 1112), (9031, 1122), (9121, 1130), (9212, 1142), (9304, 1151),
  (9397, 1161), (9490, 1175), (9584, 1183), (9679, 1194), (9775, 1205), (9872, 1218),
  (9970, 1228), (10069, 1235), (10169, 1248), (10270, 1259), (10372, 1272), (10475, 1281),
  (10579, 1290), (10684, 1302), (10790, 1314), (10897, 1325), (11005, 1336), (11115, 1346),
  (11226, 1357), (11338, 1370), (11451, 1381), (11565, 1392), (11680, 1401), (11796, 1413),
  (11913, 1427), (12032, 1440), (12152, 1454), (12273, 1467), (12395, 1479), (12518, 1495),
  (12643, 1510), (12769, 1523), (12896, 1534), (13024, 1551), (13154, 1564), (13285, 1577),
  (13417, 1590), (13551, 1603), (13686, 1616), (13822, 1633), (13960, 1648), (14099, 1662),
  (14239, 1672), (14381, 1684), (14524, 1700), (14669, 1717), (14815, 1735), (14963, 1752),
  (15112, 1765), (15263, 1780), (15415, 1801), (15569, 1815), (15724, 1831), (15881, 1849),
  (16039, 1865), (16199, 1883), (16360, 1896), (16523, 1913), (16688, 1929), (16854, 1944),
  (17022, 1962), (17192, 1980), (17363, 1996), (17536, 2016), (17711, 2033), (17888, 2049),
  (18066, 2071), (18246, 2090), (18428, 2110), (18612, 2128), (18798, 2145), (18985, 2158),
  (19174, 2174), (19365, 2191), (19558, 2218), (19753, 2235), (19950, 2255), (20149, 2279),
  (20350, 2298), (20553, 2320), (20758, 2338), (20965, 2358), (21174, 2380), (21385, 2400),
  (21598, 2424), (21813, 2446), (22031, 2467), (22251, 2491), (22473, 2513), (22697, 2534),
  (22923, 2558), (23152, 2583), (23383, 2606), (23616, 2627), (23852, 2652), (24090, 2679),
  (24330, 2702), (24573, 2725), (24818, 2744), (25066, 2767), (25316, 2792), (25569, 2814),
  (25824, 2842), (26082, 2866), (26342, 2894), (26605, 2918), (26871, 2947), (27139, 2975),
  (27410, 2996), (27684, 3018), (27960, 3051), (28239, 3077), (28521, 3102), (28806, 3136),
  (29094, 3162), (29384, 3191), (29677, 3220), (29973, 3243), (30272, 3274), (30574, 3300),
  (30879, 3330), (31187, 3360), (31498, 3389), (31812, 3419), (32130, 3447), (32451, 3483),
  (32775, 3513), (33102, 3548), (33433, 3580), (33767, 3615), (34104, 3644), (34445, 3679),
  (34789, 3715), (35136, 3746), (35487, 3777), (35841, 3808), (36199, 3842), (36560, 3876),
  (36925, 3916), (37294, 3948), (37666, 3990), (38042, 4019), (38422, 4052), (38806, 4089),
  (39194, 4126), (39585, 4164), (39980, 4201), (40379, 4235), (40782, 4269), (41189, 4310),
  (41600, 4349), (42016, 4393), (42436, 4436), (42860, 4482), (43288, 4517), (43720, 4554),
  (44157, 4595), (44598, 4635), (45043, 4677), (45493, 4716), (45947, 4755), (46406, 4796),
  (46870, 4843), (47338, 4880), (47811, 4929), (48289, 4969), (48771, 5014), (49258, 5062),
  (49750, 5109), (50247, 5157), (50749, 5199), (51256, 5244), (51768, 5296), (52285, 5344),
  (52807, 5388), (53335, 5440), (53868, 5487), (54406, 5534), (54950, 5586), (55499, 5632),
  (56053, 5687), (56613, 5741), (57179, 5798), (57750, 5850), (58327, 5905), (58910, 5954),
  (59499, 6016), (60093, 6066), (60693, 6118), (61299, 6168), (61911, 6223), (62530, 6277),
  (63155, 6332), (63786, 6396), (64423, 6446), (65067, 6500), (65536, 6542)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound0 : Bound 65536 6542 203293491 :=
  verify_sound (start := 0) (width := 65536) (by decide) ⟨65536,6542,203293491⟩ rows0
    ⟨0,0,0⟩ base (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows1 : List Row := [
  (66191, 6607), (66852, 6661), (67520, 6726), (68195, 6787), (68876, 6842), (69564, 6904),
  (70259, 6964), (70961, 7027), (71670, 7094), (72386, 7164), (73109, 7228), (73840, 7287),
  (74578, 7356), (75323, 7420), (76076, 7488), (76836, 7554), (77604, 7626), (78380, 7694),
  (79163, 7759), (79954, 7831), (80753, 7903), (81560, 7978), (82375, 8054), (83198, 8120),
  (84029, 8192), (84869, 8267), (85717, 8342), (86574, 8418), (87439, 8488), (88313, 8563),
  (89196, 8638), (90087, 8725), (90987, 8800), (91896, 8877), (92814, 8967), (93742, 9047),
  (94679, 9129), (95625, 9218), (96581, 9299), (97546, 9378), (98521, 9461), (99506, 9547),
  (100501, 9632), (101506, 9721), (102521, 9815), (103546, 9892), (104581, 9984), (105626, 10077),
  (106682, 10167), (107748, 10253), (108825, 10345), (109913, 10447), (111012, 10536), (112122, 10630),
  (113243, 10733), (114375, 10821), (115518, 10914), (116673, 11015), (117839, 11118), (119017, 11214),
  (120207, 11319), (121409, 11426), (122623, 11534), (123849, 11638), (125087, 11739), (126337, 11849),
  (127600, 11948), (128876, 12063), (130164, 12173), (131072, 12251)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound1 : Bound 131072 12251 765362431 :=
  verify_sound (start := 65536) (width := 65536) (by decide) ⟨131072,12251,765362431⟩ rows1
    ⟨65536,6542,203293491⟩ bound0 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows2 : List Row := [
  (132382, 12358), (133705, 12473), (135042, 12580), (136392, 12700), (137755, 12821), (139132, 12934),
  (140523, 13052), (141928, 13177), (143347, 13288), (144780, 13406), (146227, 13528), (147689, 13650),
  (149165, 13776), (150656, 13905), (152162, 14037), (153683, 14164), (155219, 14291), (156771, 14417),
  (158338, 14545), (159921, 14679), (161520, 14808), (163135, 14943), (164766, 15078), (166413, 15206),
  (168077, 15344), (169757, 15475), (171454, 15618), (173168, 15765), (174899, 15907), (176647, 16057),
  (178413, 16193), (180197, 16355), (181998, 16492), (183817, 16648), (185655, 16801), (187511, 16965),
  (189386, 17111), (191279, 17267), (193191, 17432), (195122, 17584), (196608, 17704)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound2 : Bound 196608 17704 1662258807 :=
  verify_sound (start := 131072) (width := 65536) (by decide) ⟨196608,17704,1662258807⟩ rows2
    ⟨131072,12251,765362431⟩ bound1 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows3 : List Row := [
  (198574, 17869), (200559, 18026), (202564, 18188), (204589, 18351), (206634, 18522), (208700, 18698),
  (210787, 18873), (212894, 19037), (215022, 19213), (217172, 19376), (219343, 19553), (221536, 19737),
  (223751, 19919), (225988, 20103), (228247, 20278), (230529, 20484), (232834, 20662), (235162, 20846),
  (237513, 21020), (239888, 21213), (242286, 21413), (244708, 21610), (247155, 21806), (249626, 22015),
  (252122, 22210), (254643, 22404), (257189, 22610), (259760, 22819), (262144, 23000)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound3 : Bound 262144 23000 2882005396 :=
  verify_sound (start := 196608) (width := 65536) (by decide) ⟨262144,23000,2882005396⟩ rows3
    ⟨196608,17704,1662258807⟩ bound2 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows4 : List Row := [
  (264765, 23208), (267412, 23426), (270086, 23649), (272786, 23870), (275513, 24080), (278268, 24300),
  (281050, 24521), (283860, 24745), (286698, 24971), (289564, 25190), (292459, 25417), (295383, 25644),
  (298336, 25872), (301319, 26105), (304332, 26348), (307375, 26603), (310448, 26834), (313552, 27075),
  (316687, 27329), (319853, 27597), (323051, 27851), (326281, 28112), (327680, 28223)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound4 : Bound 327680 28223 4429890404 :=
  verify_sound (start := 262144) (width := 65536) (by decide) ⟨327680,28223,4429890404⟩ rows4
    ⟨262144,23000,2882005396⟩ bound3 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows5 : List Row := [
  (330956, 28482), (334265, 28738), (337607, 29002), (340983, 29265), (344392, 29535), (347835, 29802),
  (351313, 30079), (354826, 30361), (358374, 30632), (361957, 30899), (365576, 31191), (369231, 31472),
  (372923, 31744), (376652, 32038), (380418, 32331), (384222, 32621), (388064, 32911), (391944, 33223),
  (393216, 33335)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound5 : Bound 393216 33335 6281400785 :=
  verify_sound (start := 327680) (width := 65536) (by decide) ⟨393216,33335,6281400785⟩ rows5
    ⟨327680,28223,4429890404⟩ bound4 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows6 : List Row := [
  (397148, 33632), (401119, 33940), (405130, 34232), (409181, 34545), (413272, 34868), (417404, 35181),
  (421578, 35508), (425793, 35835), (430050, 36166), (434350, 36509), (438693, 36841), (443079, 37185),
  (447509, 37521), (451984, 37873), (456503, 38197), (458752, 38368)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound6 : Bound 458752 38368 8435698406 :=
  verify_sound (start := 393216) (width := 65536) (by decide) ⟨458752,38368,8435698406⟩ rows6
    ⟨393216,33335,6281400785⟩ bound5 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows7 : List Row := [
  (463339, 38701), (467972, 39065), (472651, 39436), (477377, 39804), (482150, 40172), (486971, 40524),
  (491840, 40910), (496758, 41286), (501725, 41673), (506742, 42048), (511809, 42430), (516927, 42816),
  (522096, 43225), (524288, 43390)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound7 : Bound 524288 43390 10916117045 :=
  verify_sound (start := 458752) (width := 65536) (by decide) ⟨524288,43390,10916117045⟩ rows7
    ⟨458752,38368,8435698406⟩ bound6 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows8 : List Row := [
  (529530, 43789), (534825, 44185), (540173, 44582), (545574, 44987), (551029, 45404), (556539, 45807),
  (562104, 46225), (567725, 46644), (573402, 47086), (579136, 47521), (584927, 47957), (589824, 48340)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound8 : Bound 589824 48340 13687790581 :=
  verify_sound (start := 524288) (width := 65536) (by decide) ⟨589824,48340,13687790581⟩ rows8
    ⟨524288,43390,10916117045⟩ bound7 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows9 : List Row := [
  (595722, 48783), (601679, 49222), (607695, 49678), (613771, 50144), (619908, 50605), (626107, 51060),
  (632368, 51521), (638691, 51985), (645077, 52454), (651527, 52934), (655360, 53228)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound9 : Bound 655360 53228 16745434284 :=
  verify_sound (start := 589824) (width := 65536) (by decide) ⟨655360,53228,16745434284⟩ rows9
    ⟨589824,48340,13687790581⟩ bound8 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows10 : List Row := [
  (661913, 53710), (668532, 54197), (675217, 54703), (681969, 55211), (688788, 55723), (695675, 56234),
  (702631, 56744), (709657, 57274), (716753, 57806), (720896, 58096)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound10 : Bound 720896 58096 20111128457 :=
  verify_sound (start := 655360) (width := 65536) (by decide) ⟨720896,58096,20111128457⟩ rows10
    ⟨655360,53228,16745434284⟩ bound9 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows11 : List Row := [
  (728104, 58644), (735385, 59188), (742738, 59728), (750165, 60253), (757666, 60800), (765242, 61378),
  (772894, 61946), (780622, 62507), (786432, 62946)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound11 : Bound 786432 62946 23784018744 :=
  verify_sound (start := 720896) (width := 65536) (by decide) ⟨786432,62946,23784018744⟩ rows11
    ⟨720896,58096,20111128457⟩ bound10 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows12 : List Row := [
  (794296, 63536), (802238, 64122), (810260, 64702), (818362, 65298), (826545, 65915), (834810, 66520),
  (843158, 67121), (851589, 67735), (851968, 67763)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound12 : Bound 851968 67763 27748961610 :=
  verify_sound (start := 786432) (width := 65536) (by decide) ⟨851968,67763,27748961610⟩ rows12
    ⟨786432,62946,23784018744⟩ bound11 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows13 : List Row := [
  (860487, 68379), (869091, 69029), (877781, 69653), (886558, 70308), (895423, 70953), (904377, 71582),
  (913420, 72263), (917504, 72547)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound13 : Bound 917504 72547 32001367926 :=
  verify_sound (start := 851968) (width := 65536) (by decide) ⟨917504,72547,32001367926⟩ rows13
    ⟨851968,67763,27748961610⟩ bound12 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows14 : List Row := [
  (926679, 73239), (935945, 73903), (945304, 74575), (954757, 75250), (964304, 75942), (973947, 76640),
  (983040, 77279)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound14 : Bound 983040 77279 36519073739 :=
  verify_sound (start := 917504) (width := 65536) (by decide) ⟨983040,77279,36519073739⟩ rows14
    ⟨917504,72547,32001367926⟩ bound13 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows15 : List Row := [
  (992870, 77984), (1002798, 78714), (1012825, 79460), (1022953, 80192), (1033182, 80922), (1043513, 81657),
  (1048576, 82025)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound15 : Bound 1048576 82025 41362534812 :=
  verify_sound (start := 983040) (width := 65536) (by decide) ⟨1048576,82025,41362534812⟩ rows15
    ⟨983040,77279,36519073739⟩ bound14 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows16 : List Row := [
  (1059061, 82766), (1069651, 83524), (1080347, 84300), (1091150, 85064), (1102061, 85862), (1113081, 86686),
  (1114112, 86756)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound16 : Bound 1114112 86756 46504688874 :=
  verify_sound (start := 1048576) (width := 65536) (by decide) ⟨1114112,86756,46504688874⟩ rows16
    ⟨1048576,82025,41362534812⟩ bound15 (by decide +kernel)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def rows17 : List Row := [
  (1125253, 87538), (1136505, 88361), (1147870, 89156), (1159348, 89989), (1159524, 90000)
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem bound17 : Bound 1159524 90000 50211025389 :=
  verify_sound (start := 1114112) (width := 45412) (by decide) ⟨1159524,90000,50211025389⟩ rows17
    ⟨1114112,86756,46504688874⟩ bound16 (by decide +kernel)

theorem result : OMA.R_oeis_a240568_R1.H3 := by
  intro n hn ht
  have h := bound17.mandl n hn (by omega)
  change 0 < (n : ℤ) * prime n - 2 * ∑ k ∈ Finset.Icc 1 n, (prime k : ℤ)
  apply sub_pos.mpr
  unfold primeSum at h
  exact_mod_cast h

end MandlFinite

theorem OMA.solution : OMA.R_oeis_a240568_R1.H3 := MandlFinite.result
