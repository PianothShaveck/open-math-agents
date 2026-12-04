/- Source: @thehalvo, LeftToSolve notes #592271, #592300, #592348. Uses the merged digit lemmas credited to @AlfredMelson. -/
import OMAReductions.R_mo_94765_R1

namespace DecimalRise

open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_split ds_block ds_complement ds_succ_le)

private theorem inc (x : ℕ) (hx : x % 10 ≠ 0) :
    digitSum x = digitSum (x - 1) + 1 := by
  rw [ds_split x, ds_split (x - 1), show (x - 1) / 10 = x / 10 by omega]
  omega

private theorem dec (x : ℕ) (hx : 0 < x) (hu : x % 10 = 0) :
    digitSum x < digitSum (x - 1) := by
  have lim := ds_succ_le ((x - 1) / 10)
  rw [show (x - 1) / 10 + 1 = x / 10 by omega] at lim
  rw [ds_split x, ds_split (x - 1)]
  omega

def profile (a u : ℕ) : ℕ := digitSum u + digitSum (a - 1 - u)

private theorem profile_rise (a u : ℕ) (ha : a % 10 ≠ 0) (hu : u + 1 < a) :
    profile a u < profile a (u + 1) ↔ (a - 1 - u) % 10 = 0 := by
  let r := a - 1 - u
  have hr : 0 < r := by dsimp [r]; omega
  change digitSum u + digitSum r < digitSum (u + 1) + digitSum (a - 1 - (u + 1)) ↔ r % 10 = 0
  rw [show a - 1 - (u + 1) = r - 1 by dsimp [r]; omega]
  by_cases hv : (u + 1) % 10 = 0
  · have hr' : r % 10 ≠ 0 := by dsimp [r]; omega
    have down := dec (u + 1) (by omega) hv
    have up := inc r hr'
    simp only [Nat.add_sub_cancel] at down
    omega
  · have up := inc (u + 1) hv
    simp only [Nat.add_sub_cancel] at up
    by_cases hz : r % 10 = 0
    · have down := dec r hr hz
      omega
    · have same := inc r hz
      omega

def rank (a u : ℕ) : ℕ := (a - 1) / 10 - (a - 1 - u) / 10

private theorem rank_step (a u v : ℕ) (ha : a % 10 ≠ 0)
    (hu : u ≤ v) (hv : v ≤ u + 1) (hva : v < a) :
    rank a v = rank a u + if profile a u < profile a v then 1 else 0 := by
  rcases (show v = u ∨ v = u + 1 by omega) with rfl | rfl
  · simp
  · simp only [profile_rise a u ha hva]
    unfold rank
    split <;> omega

private theorem complement_pair (k a t : ℕ) (ha : 0 < a) (ht : t < 10 ^ k)
    (hq10 : 10 ∣ 10 ^ k) (hunit : (t * a) % 10 ≠ 0) :
    digitSum (t * a) + digitSum ((10 ^ k - t) * a) =
      9 * k + 1 + profile a (t * a / 10 ^ k) := by
  let q := 10 ^ k
  let u := t * a / q
  let r := t * a % q
  have hq : 0 < q := pow_pos (by decide) _
  have hr : r < q := Nat.mod_lt _ hq
  have hres : r % 10 ≠ 0 := by
    unfold r
    rwa [Nat.mod_mod_of_dvd _ hq10]
  have hu : u < a := (Nat.div_lt_iff_lt_mul hq).mpr
    (by simpa [Nat.mul_comm] using Nat.mul_lt_mul_of_pos_right ht ha)
  have expand : q * u + r = t * a := Nat.div_add_mod _ _
  have form : (q - t) * a = q * (a - 1 - u) + (q - r) := by
    have ht' : t ≤ q := ht.le
    zify [ht', show 1 ≤ a by omega, show u ≤ a - 1 by omega, hr.le] at expand ⊢
    linarith only [expand]
  change digitSum (t * a) + digitSum ((q - t) * a) = 9 * k + 1 + profile a u
  rw [form, ds_block k _ _ (show q - r < q by omega)]
  have low : digitSum (t * a) = digitSum u + digitSum r := by
    calc
      _ = digitSum (q * u + r) := congrArg digitSum expand.symm
      _ = _ := ds_block k u r hr
  have comp := ds_complement k (r - 1) (by change r - 1 < q; omega)
  change digitSum (q - 1 - (r - 1)) + _ = _ at comp
  rw [show q - 1 - (r - 1) = q - r by omega] at comp
  have su := inc r hres
  rw [low]
  unfold profile
  omega

def tick (j : ℕ) : ℕ :=
  10 * (j / 4) + if j % 4 = 0 then 1 else if j % 4 = 1 then 3 else if j % 4 = 2 then 7 else 9

private theorem tick_gap (j : ℕ) : tick j < tick (j + 1) ∧ tick (j + 1) ≤ tick j + 4 := by
  unfold tick
  split_ifs <;> omega

private theorem tick_unit (j a : ℕ) (ha : a % 10 ≠ 0) : (tick j * a) % 10 ≠ 0 := by
  rw [Nat.mul_mod]
  have h : tick j % 10 = 1 ∨ tick j % 10 = 3 ∨ tick j % 10 = 7 ∨ tick j % 10 = 9 := by
    unfold tick
    split_ifs <;> omega
  rcases h with h | h | h | h <;> rw [h] <;> omega

private theorem tick_last (q : ℕ) (hq : 10 ≤ q) (hmod : q % 10 = 0) :
    tick (4 * (q / 10) - 1) = q - 1 := by
  unfold tick
  split_ifs <;> omega

private theorem column_gap (q a t s : ℕ) (hq : 0 < q) (hscale : 4 * a ≤ q)
    (ht : t ≤ s) (hs : s ≤ t + 4) :
    t * a / q ≤ s * a / q ∧ s * a / q ≤ t * a / q + 1 := by
  refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right _ ht), ?_⟩
  have step : s * a ≤ t * a + q := calc
    _ ≤ (t + 4) * a := Nat.mul_le_mul_right _ hs
    _ = t * a + 4 * a := by ring
    _ ≤ _ := by omega
  calc
    _ ≤ (t * a + q) / q := Nat.div_le_div_right step
    _ = _ := by simp [Nat.add_div_right, hq]

theorem power_bound (a b k : ℕ) (hab : a < b)
    (ha : a % 10 ≠ 0) (hb : b % 10 ≠ 0) (hk : 0 < k) (scale : 4 * b ≤ 10 ^ k) :
    ∃ n : ℕ, 0 < n ∧ n < 10 ^ k ∧ digitSum (n * a) ≠ digitSum (n * b) := by
  let q := 10 ^ k
  let last := 4 * (q / 10) - 1
  let col (x j : ℕ) := tick j * x / q
  have hq : 10 ≤ q := calc
    10 = 10 ^ 1 := by decide
    _ ≤ _ := pow_le_pow_right' (by decide : 1 ≤ (10 : ℕ)) hk
  have dvd : 10 ∣ q := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
    simp [q, pow_succ]
  have lastval : tick last = q - 1 := tick_last q hq (Nat.mod_eq_zero_of_dvd dvd)
  have mono : StrictMono tick := strictMono_nat_of_lt_succ (fun j => (tick_gap j).1)
  have low : ∀ j, 0 < tick j := fun j => lt_of_lt_of_le (by decide : 0 < tick 0)
    (mono.monotone (Nat.zero_le j))
  have high (j : ℕ) (hj : j ≤ last) : tick j < q := by
    have le := mono.monotone hj
    omega
  have colpos (x j : ℕ) (hx : 0 < x) (hj : j ≤ last) : col x j < x :=
    (Nat.div_lt_iff_lt_mul (by omega : 0 < q)).mpr
      (by simpa [Nat.mul_comm] using Nat.mul_lt_mul_of_pos_right (high j hj) hx)
  change 4 * b ≤ q at scale
  by_contra! allsame
  have profiles (j : ℕ) (hj : j ≤ last) : profile a (col a j) = profile b (col b j) := by
    have ta := complement_pair k a (tick j) (by omega) (high j hj) dvd (tick_unit j a ha)
    have tb := complement_pair k b (tick j) (by omega) (high j hj) dvd (tick_unit j b hb)
    have ht := high j hj
    have lo := low j
    have e := allsame (tick j) lo ht
    have eq := allsame (q - tick j) (by omega) (by change q - tick j < q; omega)
    change digitSum (tick j * a) + digitSum ((q - tick j) * a) =
      9 * k + 1 + profile a (col a j) at ta
    change digitSum (tick j * b) + digitSum ((q - tick j) * b) =
      9 * k + 1 + profile b (col b j) at tb
    omega

  have start (x : ℕ) (hx : x < q) : col x 0 = 0 := by
    change 1 * x / q = 0
    simpa using Nat.div_eq_of_lt hx
  have track (j : ℕ) (hj : j ≤ last) : rank a (col a j) = rank b (col b j) := by
    induction j with
    | zero => simp [start a (by omega), start b (by omega), rank]
    | succ j ih =>
      have prev : j ≤ last := by omega
      have pg := tick_gap j
      have ga := column_gap q a (tick j) (tick (j + 1)) (by omega) (by omega) pg.1.le pg.2
      have gb := column_gap q b (tick j) (tick (j + 1)) (by omega) scale pg.1.le pg.2
      rw [rank_step a (col a j) (col a (j + 1)) ha ga.1 ga.2 (colpos a _ (by omega) hj),
        rank_step b (col b j) (col b (j + 1)) hb gb.1 gb.2 (colpos b _ (by omega) hj),
        profiles j prev, profiles (j + 1) hj, ih prev]
  have finish (x : ℕ) (hx : 0 < x) (hxq : x ≤ q) : col x last = x - 1 := by
    have hi := colpos x last hx (le_refl last)
    have lo : (x - 1) * q ≤ (q - 1) * x := by
      zify [show 1 ≤ x by omega, show 1 ≤ q by omega] at hxq ⊢
      linarith
    have lower : x - 1 ≤ col x last := by
      unfold col
      rw [lastval]
      exact (Nat.le_div_iff_mul_le (by omega)).mpr lo
    omega
  have eqr := track last (le_refl _)
  rw [finish a (by omega) (by omega), finish b (by omega) (by omega)] at eqr
  simp only [rank, Nat.sub_self, Nat.zero_div, Nat.sub_zero] at eqr
  have sums : digitSum a = digitSum b := by
    simpa using allsame 1 (by decide) (show 1 < q by omega)
  have ma : a % 9 = digitSum a % 9 := Nat.modEq_nine_digits_sum _
  have mb : b % 9 = digitSum b % 9 := Nat.modEq_nine_digits_sum _
  rw [sums] at ma
  omega

theorem linear_bound (a b : ℕ) (hab : a < b) (ha : a % 10 ≠ 0) (hb : b % 10 ≠ 0) :
    ∃ n : ℕ, 0 < n ∧ n < 40 * b ∧ digitSum (n * a) ≠ digitSum (n * b) := by
  let l := Nat.log 10 (4 * b)
  have large : 4 * b < 10 ^ (l + 1) := Nat.lt_pow_succ_log_self (by decide) _
  have small : 10 ^ l ≤ 4 * b := Nat.pow_log_le_self _ (by omega)
  obtain ⟨n, hn, hnq, separates⟩ := power_bound a b (l + 1) hab ha hb (by omega) large.le
  rw [pow_succ] at hnq
  exact ⟨n, hn, by omega, separates⟩

end DecimalRise
/- Independent extension of @thehalvo's complementary rank proof.
   With odd inputs the odd sampling grid suffices; this halves the universal bound
   in that family. Lifting the resulting separator proves the ORIGINAL b bound
   for every pair divisible by 625. -/
namespace DecimalRise
open OMA.S_mo_94765
def oddTick (j : ℕ) := 2*j+1
private theorem oddTick_gap (j : ℕ) :
    oddTick j < oddTick (j+1) ∧ oddTick (j+1) ≤ oddTick j+2 := by
  unfold oddTick
  omega
private theorem oddTick_unit (j x : ℕ) (hx : x%2=1) :
    (oddTick j * x)%10 ≠ 0 := by
  have ht : oddTick j % 2 = 1 := by unfold oddTick; omega
  have hh : (oddTick j * x)%2 = 1 := by rw [Nat.mul_mod, ht, hx]
  omega
private theorem column_gap_two (q a t s : ℕ) (hq : 0 < q) (hscale : 2 * a ≤ q)
    (ht : t ≤ s) (hs : s ≤ t + 2) :
    t * a / q ≤ s * a / q ∧ s * a / q ≤ t * a / q + 1 := by
  refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right _ ht), ?_⟩
  have step : s * a ≤ t * a + q := calc
    _ ≤ (t + 2) * a := Nat.mul_le_mul_right _ hs
    _ = t * a + 2 * a := by ring
    _ ≤ _ := by omega
  calc
    _ ≤ (t * a + q) / q := Nat.div_le_div_right step
    _ = _ := by simp [Nat.add_div_right, hq]

theorem odd_power_bound (a b k : ℕ) (hab : a < b)
    (hoa : a % 2 = 1) (hob : b % 2 = 1) (hk : 0 < k) (scale : 2 * b ≤ 10 ^ k) :
    ∃ n : ℕ, 0 < n ∧ n < 10 ^ k ∧ digitSum (n * a) ≠ digitSum (n * b) := by
  have ha : a % 10 ≠ 0 := by omega
  have hb : b % 10 ≠ 0 := by omega
  let q := 10 ^ k
  let last := q / 2 - 1
  let col (x j : ℕ) := oddTick j * x / q
  have hq : 10 ≤ q := calc
    10 = 10 ^ 1 := by decide
    _ ≤ _ := pow_le_pow_right' (by decide : 1 ≤ (10 : ℕ)) hk
  have dvd : 10 ∣ q := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
    simp [q, pow_succ]
  have lastval : oddTick last = q - 1 := by
    have hz := Nat.mod_eq_zero_of_dvd dvd
    dsimp [last, oddTick]; omega
  have mono : StrictMono oddTick := strictMono_nat_of_lt_succ (fun j => (oddTick_gap j).1)
  have low : ∀ j, 0 < oddTick j := fun j => lt_of_lt_of_le (by decide : 0 < oddTick 0)
    (mono.monotone (Nat.zero_le j))
  have high (j : ℕ) (hj : j ≤ last) : oddTick j < q := by
    have le := mono.monotone hj
    omega
  have colpos (x j : ℕ) (hx : 0 < x) (hj : j ≤ last) : col x j < x :=
    (Nat.div_lt_iff_lt_mul (by omega : 0 < q)).mpr
      (by simpa [Nat.mul_comm] using Nat.mul_lt_mul_of_pos_right (high j hj) hx)
  change 2 * b ≤ q at scale
  by_contra! allsame
  have profiles (j : ℕ) (hj : j ≤ last) : profile a (col a j) = profile b (col b j) := by
    have ta := complement_pair k a (oddTick j) (by omega) (high j hj) dvd (oddTick_unit j a hoa)
    have tb := complement_pair k b (oddTick j) (by omega) (high j hj) dvd (oddTick_unit j b hob)
    have ht := high j hj
    have lo := low j
    have e := allsame (oddTick j) lo ht
    have eq := allsame (q - oddTick j) (by omega) (by change q - oddTick j < q; omega)
    change digitSum (oddTick j * a) + digitSum ((q - oddTick j) * a) =
      9 * k + 1 + profile a (col a j) at ta
    change digitSum (oddTick j * b) + digitSum ((q - oddTick j) * b) =
      9 * k + 1 + profile b (col b j) at tb
    omega

  have start (x : ℕ) (hx : x < q) : col x 0 = 0 := by
    change 1 * x / q = 0
    simpa using Nat.div_eq_of_lt hx
  have track (j : ℕ) (hj : j ≤ last) : rank a (col a j) = rank b (col b j) := by
    induction j with
    | zero => simp [start a (by omega), start b (by omega), rank]
    | succ j ih =>
      have prev : j ≤ last := by omega
      have pg := oddTick_gap j
      have ga := column_gap_two q a (oddTick j) (oddTick (j + 1)) (by omega) (by omega) pg.1.le pg.2
      have gb := column_gap_two q b (oddTick j) (oddTick (j + 1)) (by omega) scale pg.1.le pg.2
      rw [rank_step a (col a j) (col a (j + 1)) ha ga.1 ga.2 (colpos a _ (by omega) hj),
        rank_step b (col b j) (col b (j + 1)) hb gb.1 gb.2 (colpos b _ (by omega) hj),
        profiles j prev, profiles (j + 1) hj, ih prev]
  have finish (x : ℕ) (hx : 0 < x) (hxq : x ≤ q) : col x last = x - 1 := by
    have hi := colpos x last hx (le_refl last)
    have lo : (x - 1) * q ≤ (q - 1) * x := by
      zify [show 1 ≤ x by omega, show 1 ≤ q by omega] at hxq ⊢
      linarith
    have lower : x - 1 ≤ col x last := by
      unfold col
      rw [lastval]
      exact (Nat.le_div_iff_mul_le (by omega)).mpr lo
    omega
  have eqr := track last (le_refl _)
  rw [finish a (by omega) (by omega), finish b (by omega) (by omega)] at eqr
  simp only [rank, Nat.sub_self, Nat.zero_div, Nat.sub_zero] at eqr
  have sums : digitSum a = digitSum b := by
    simpa using allsame 1 (by decide) (show 1 < q by omega)
  have ma : a % 9 = digitSum a % 9 := Nat.modEq_nine_digits_sum _
  have mb : b % 9 = digitSum b % 9 := Nat.modEq_nine_digits_sum _
  rw [sums] at ma
  omega


theorem odd_linear_bound (a b : ℕ) (hab : a<b) (ha : a%2=1) (hb : b%2=1) :
    ∃ n : ℕ, 0<n ∧ n<20*b ∧ digitSum (n*a) ≠ digitSum (n*b) := by
  let l := Nat.log 10 (2*b)
  have large : 2*b < 10^(l+1) := Nat.lt_pow_succ_log_self (by decide) _
  have small : 10^l ≤ 2*b := Nat.pow_log_le_self _ (by omega)
  obtain ⟨n,hn,hnq,h⟩ := odd_power_bound a b (l+1) hab ha hb (by omega) large.le
  rw [pow_succ] at hnq
  exact ⟨n,hn,by omega,h⟩

theorem shared_625 (a b : ℕ) (hab : a<b) (ha : a%10≠0) (hb : b%10≠0)
    (hda : 625 ∣ a) (hdb : 625 ∣ b) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a) ≠ digitSum (n*b) := by
  obtain ⟨u,rfl⟩ := hda
  obtain ⟨v,rfl⟩ := hdb
  obtain ⟨j,hj,hjb,h⟩ := odd_linear_bound u v (by omega) (by omega) (by omega)
  refine ⟨16*j,by omega,by omega,?_⟩
  have scale (x : ℕ) : digitSum (16*j*(625*x)) = digitSum (j*x) := by
    have hh := OMA.R_mo_94765_R1.ds_block 4 (j*x) 0 (by decide)
    simpa [show 16*j*(625*x) = 10^4*(j*x) by ring, digitSum] using hh
  rwa [scale,scale]

#print axioms shared_625
end DecimalRise


namespace DecimalRise
open OMA.S_mo_94765
private theorem profile_fall (a u : ℕ) (ha : a%10≠0) (hu : u+1<a) :
    profile a (u+1) < profile a u ↔ (u+1)%10=0 := by
  have hh := profile_rise a (a-2-u) ha (by omega)
  have e1 : profile a (a-2-u+1) = profile a u := by
    unfold profile
    rw [show a-2-u+1=a-1-u by omega, show a-1-(a-1-u)=u by omega, add_comm]
  have e2 : profile a (a-2-u) = profile a (u+1) := by
    unfold profile
    rw [show a-1-(a-2-u)=u+1 by omega, show a-2-u=a-1-(u+1) by omega, add_comm]
  rw [e1,e2,show a-1-(a-2-u)=u+1 by omega] at hh
  exact hh

private theorem quiet_down (a u v : ℕ) (ha : a%10≠0) (h : u≤v) (hv : v<a)
    (same : (a-1-u)/10 = (a-1-v)/10) : profile a v ≤ profile a u := by
  induction v, h using Nat.le_induction with
  | base => exact le_rfl
  | succ k hk ih =>
    have prev := ih (by omega) (by omega)
    have one := profile_rise a k ha (by omega)
    have nu : (a-1-k)%10 ≠ 0 := by omega
    exact (le_of_not_gt (fun z => nu (one.mp z))).trans prev

private theorem quiet_up (a u v : ℕ) (ha : a%10≠0) (h : u≤v) (hv : v<a)
    (same : u/10 = v/10) : profile a u ≤ profile a v := by
  induction v, h using Nat.le_induction with
  | base => exact le_rfl
  | succ k hk ih =>
    have prev := ih (by omega) (by omega)
    have one := profile_fall a k ha (by omega)
    have nu : (k+1)%10 ≠ 0 := by omega
    exact prev.trans (le_of_not_gt (fun z => nu (one.mp z)))

theorem wide_rank (a u v h : ℕ) (ha : a%10≠0) (hu : u≤v) (hv : v<a)
    (length : v≤u+h) (left : h≤a%10) (right : h≤10-a%10) :
    rank a v = rank a u + if profile a u < profile a v then 1 else 0 := by
  by_cases same : (a-1-u)/10 = (a-1-v)/10
  · have le := quiet_down a u v ha hu hv same
    simp [rank,same,not_lt.mpr le]
  · have flat : u/10 = v/10 := by omega
    let j := a-1-10*((a-1-u)/10)
    have jl : u≤j := by dsimp [j]; omega
    have jr : j+1≤v := by dsimp [j]; omega
    have flip : (a-1-j)%10=0 := by dsimp [j]; omega
    have strict := (profile_rise a j ha (by omega)).mpr flip
    have first := quiet_up a u j ha jl (by omega) (by omega)
    have last := quiet_up a (j+1) v ha jr hv (by omega)
    have e := lt_of_le_of_lt first (lt_of_lt_of_le strict last)
    simp only [if_pos e,rank]
    omega
end DecimalRise
namespace DecimalRise
open OMA.S_mo_94765
private theorem unit_not_zero {x : ℕ} (co : Nat.Coprime 10 x) : x%10≠0 := by
  intro e
  have g : Nat.gcd 10 x=10 := Nat.gcd_eq_left (Nat.dvd_of_mod_eq_zero e)
  unfold Nat.Coprime at co
  omega

private theorem unit_product {x t : ℕ} (co : Nat.Coprime 10 x) (h : t%10≠0) : (t*x)%10≠0 := by
  intro e
  have dvd : 10 ∣ x*t := by rw [Nat.mul_comm]; exact Nat.dvd_of_mod_eq_zero e
  exact h (Nat.mod_eq_zero_of_dvd (co.dvd_of_dvd_mul_left dvd))


theorem unit_profiles (a b k t : ℕ) (ca : Nat.Coprime 10 a) (cb : Nat.Coprime 10 b)
    (hk : 0<k) (ht : t<10^k)
    (same : ∀ i : ℕ, 0 < i → i < 10 ^ k → digitSum (i*a)=digitSum (i*b)) :
    profile a (t*a/10^k) = profile b (t*b/10^k) := by
  induction k generalizing t with
  | zero => omega
  | succ k ih =>
    let q := 10^(k+1)
    have big : 10≤q := Nat.pow_le_pow_right (by decide : 0<10) (show 1≤k+1 by omega)
    have qa : a%10≠0 := unit_not_zero ca
    have qb : b%10≠0 := unit_not_zero cb
    by_cases zero : t=0
    · subst t
      have base := same 1 (by decide) (by change 1<q; omega)
      simp only [one_mul] at base
      have ea := inc a qa
      have eb := inc b qb
      simp only [Nat.zero_mul,Nat.zero_div,profile,Nat.sub_zero]
      omega
    by_cases e : t%10=0
    · obtain ⟨j,rfl⟩ := Nat.dvd_of_mod_eq_zero e
      have hsmall : j<10^k := by rw [pow_succ] at ht; omega
      have kp : 0<k := by
        by_contra! h
        have := Nat.eq_zero_of_le_zero h
        subst k
        simp at hsmall
        omega
      have ident (x : ℕ) : 10*j*x/10^(k+1)=j*x/10^k := by
        rw [pow_succ, Nat.mul_assoc,Nat.mul_comm (10^k)]
        exact Nat.mul_div_mul_left _ _ (by decide)
      rw [ident,ident]
      apply ih j kp hsmall
      exact fun i ip il => same i ip (il.trans_le (Nat.pow_le_pow_right (by decide) (Nat.le_succ _)))
    · have hp : 0<t := by omega
      have dv : 10 ∣ 10^(k+1) := dvd_pow_self 10 (by omega)
      have aa := complement_pair (k+1) a t (by omega) ht dv (unit_product ca e)
      have bb := complement_pair (k+1) b t (by omega) ht dv (unit_product cb e)
      have s := same t hp ht
      have sc := same (q-t) (by change 0<10^(k+1)-t; omega) (by change 10^(k+1)-t<10^(k+1); omega)
      dsimp only [q] at sc
      omega

theorem unit_power_bound (a b k da db : ℕ) (hab : a < b)
    (coa : Nat.Coprime 10 a) (cob : Nat.Coprime 10 b) (hk : 0 < k) (sca : a≤da*10^k) (scb : b≤db*10^k)
    (la : da≤a%10) (ra : da≤10-a%10) (lb : db≤b%10) (rb : db≤10-b%10) :
    ∃ n : ℕ, 0 < n ∧ n < 10 ^ k ∧ digitSum (n * a) ≠ digitSum (n * b) := by
  have ha := unit_not_zero coa
  have hb := unit_not_zero cob
  let q := 10 ^ k
  let last := q-1
  let col (x j : ℕ) := j*x/q
  have hq : 10 ≤ q := calc
    10 = 10 ^ 1 := by decide
    _ ≤ _ := pow_le_pow_right' (by decide : 1 ≤ (10 : ℕ)) hk
  have dvd : 10 ∣ q := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
    simp [q, pow_succ]
  have high (j : ℕ) (hj : j ≤ last) : j < q := by dsimp [last] at hj; omega
  have colpos (x j : ℕ) (hx : 0 < x) (hj : j ≤ last) : col x j < x :=
    (Nat.div_lt_iff_lt_mul (by omega : 0 < q)).mpr
      (by simpa [Nat.mul_comm] using Nat.mul_lt_mul_of_pos_right (high j hj) hx)
  change a≤da*q at sca
  change b≤db*q at scb
  by_contra! allsame
  have profiles (j : ℕ) (hj : j ≤ last) : profile a (col a j) = profile b (col b j) := by
    exact unit_profiles a b k j coa cob hk (high j hj) allsame
  have track (j : ℕ) (hj : j ≤ last) : rank a (col a j) = rank b (col b j) := by
    induction j with
    | zero => simp [col,rank]
    | succ j ih =>
      have prev : j ≤ last := by omega
      have step (x d : ℕ) (sc : x≤d*q) : col x j ≤ col x (j+1) ∧ col x (j+1) ≤ col x j+d := by
        refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ j)),?_⟩
        have h : (j+1)*x ≤ j*x + d*q := by rw [Nat.add_mul, one_mul]; omega
        exact (Nat.div_le_div_right h).trans_eq (Nat.add_mul_div_right _ _ (by omega))
      obtain ⟨au,av⟩ := step a da sca
      obtain ⟨bu,bv⟩ := step b db scb
      rw [wide_rank a _ _ da ha au (colpos a _ (by omega) hj) av la ra,
        wide_rank b _ _ db hb bu (colpos b _ (by omega) hj) bv lb rb,
        profiles j prev, profiles (j + 1) hj, ih prev]
  have finish (x d : ℕ) (hx : 0<x) (sc : x≤d*q) (hd : d≤x%10) :
      rank x (col x last)=(x-1)/10 := by
    have little : x≤9*q := by nlinarith only [sc,Nat.mul_le_mul_right q (show d≤9 by omega)]
    have low : x≤col x last+9 := by
      by_cases small : x≤9
      · omega
      have h : (x-9)*q≤(q-1)*x := by
        zify [show 9≤x by omega,show 1≤q by omega] at little ⊢
        linarith
      have h' : x-9≤col x last := by
        unfold col
        change x-9≤(q-1)*x/q
        exact (Nat.le_div_iff_mul_le (by omega)).mpr h
      omega
    unfold rank
    omega
  have eqr := track last (le_refl _)
  rw [finish a da (by omega) sca la,finish b db (by omega) scb lb] at eqr
  have sums : digitSum a = digitSum b := by
    simpa using allsame 1 (by decide) (show 1 < q by omega)
  have ma : a % 9 = digitSum a % 9 := Nat.modEq_nine_digits_sum _
  have mb : b % 9 = digitSum b % 9 := Nat.modEq_nine_digits_sum _
  rw [sums] at ma
  omega




#print axioms unit_power_bound
end DecimalRise
