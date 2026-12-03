import FourPrimeReduction

namespace DivisorDecimalScreen
namespace FourPrimeInterval

open Finset

structure Span where
  lo : ℕ
  hi : ℕ
  deriving DecidableEq, Repr

def Span.Holds (s : Span) (x : ℕ) : Prop := s.lo ≤ x ∧ x < s.hi

instance (r : Span) (x : ℕ) : Decidable (r.Holds x) :=
  inferInstanceAs (Decidable (r.lo ≤ x ∧ x < r.hi))

def Span.lift (s : Span) : Span := ⟨10 * s.lo, 10 * s.hi⟩

theorem Span.holds_lift {s : Span} {x : ℕ} (h : s.Holds (x / 10)) :
    s.lift.Holds x := by
  simp only [Span.Holds, Span.lift] at *
  omega

private abbrev Exponents := (ℕ × ℕ) × ℕ × ℕ

private def exponents (s : FourPrimeState) : List Exponents :=
  ((List.range (s.a+1)).product (List.range (s.b+1))).product
    ((List.range (s.c+1)).product (List.range (s.d+1)))

private def cofactor (p q : ℕ) (e : Exponents) : ℕ :=
  3^e.1.1 * 7^e.1.2 * p^e.2.1 * q^e.2.2

private theorem exponents_nodup (s : FourPrimeState) : (exponents s).Nodup := by
  exact ((List.nodup_range).product List.nodup_range).product
    ((List.nodup_range).product List.nodup_range)

private theorem cofactor_inj {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hp11 : 11 ≤ p) (hpq : p < q) : Function.Injective (cofactor p q) := by
  rintro ⟨⟨a,b⟩,c,d⟩ ⟨⟨a',b'⟩,c',d'⟩ h
  have hit {r : ℕ} (hr : r.Prime) (i j k l : ℕ) :
      (3^i * 7^j * p^k * q^l).factorization r =
        (if 3 = r then i else 0) + (if 7 = r then j else 0) +
        (if p = r then k else 0) + (if q = r then l else 0) := by
    have hpos := hp.pos
    have hqpos := hq.pos
    rw [Nat.factorization_mul (by positivity) (by positivity),
      Nat.factorization_mul (by positivity) (by positivity),
      Nat.factorization_mul (by positivity) (by positivity)]
    simp only [Nat.prime_three.factorization_pow, Nat.prime_seven.factorization_pow,
      hp.factorization_pow, hq.factorization_pow, Finsupp.add_apply, Finsupp.single_apply]
  simp only [cofactor] at h
  have eq3 := congrArg (fun n : ℕ => n.factorization 3) h
  have eq7 := congrArg (fun n : ℕ => n.factorization 7) h
  have eqp := congrArg (fun n : ℕ => n.factorization p) h
  have eqq := congrArg (fun n : ℕ => n.factorization q) h
  rw [hit Nat.prime_three, hit Nat.prime_three] at eq3
  rw [hit Nat.prime_seven, hit Nat.prime_seven] at eq7
  rw [hit hp, hit hp] at eqp
  rw [hit hq, hit hq] at eqq
  have p3 : p ≠ 3 := by omega
  have p7 : p ≠ 7 := by omega
  have q3 : q ≠ 3 := by omega
  have q7 : q ≠ 7 := by omega
  simp_all [p3.symm, p7.symm, q3.symm, q7.symm, hpq.ne, hpq.ne.symm]

private def cofactors (s : FourPrimeState) : List ℕ :=
  (exponents s).map (cofactor s.p s.q)

private theorem cofactors_nodup {w : ℕ} {s : FourPrimeState} (hv : s.valid w) :
    (cofactors s).Nodup := by
  rcases hv.2.2.2 with ⟨hq, hd⟩ | ⟨hq, hpq, _, _⟩
  · apply (List.nodup_map_iff_inj_on (exponents_nodup s)).mpr
    rintro ⟨⟨i,j⟩,k,m⟩ h₁ ⟨⟨i',j'⟩,k',m'⟩ h₂ h
    simp [exponents, hd] at h₁ h₂
    have hm : m = 0 := by omega
    have hm' : m' = 0 := by omega
    subst m
    subst m'
    have eq : cofactor s.p (s.p.succ.succ) ((i,j),k,0) =
        cofactor s.p (s.p.succ.succ) ((i',j'),k',0) := by
      simpa [cofactor] using h
    have ⟨r, hr, hlt⟩ := Nat.exists_infinite_primes (s.p + 1)
    apply cofactor_inj hv.1 hlt hv.2.1 (by omega : s.p < r)
    simpa [cofactor] using eq
  · exact (List.nodup_map_iff (cofactor_inj hv.1 hq hv.2.1 hpq)).mpr (exponents_nodup s)

private theorem words_eq (w : ℕ) (s : FourPrimeState) :
    s.words w = (cofactors s).toFinset.filter (· < 10^w) := by
  ext r
  simp [FourPrimeState.words, exponents, cofactors, cofactor, and_assoc]

/-- Inactive cofactors start at `r`. Active terms change next at the subsequent
decimal power times `r`. The residue uses the same inverse as `ZMod.inv`. -/
private def term (modulus w x r : ℕ) : ℤ × ℕ :=
  if r ≤ x then
    let d := Nat.log 10 (x/r) + 1
    (Int.ofNat (10^(w-d)) * Nat.gcdA r modulus, r * 10^d)
  else (0, r)

private def profile (modulus w x hi : ℕ) (rs : List ℕ) : ℤ × ℕ :=
  rs.foldr (fun r acc =>
    let t := term modulus w x r
    (t.1 + acc.1, min t.2 acc.2)) (0, hi)

private theorem term_end {modulus w x r : ℕ} (hr : 0 < r) :
    x < (term modulus w x r).2 := by
  unfold term
  split
  · simpa [Nat.mul_comm] using (Nat.div_lt_iff_lt_mul hr).mp
      (Nat.lt_pow_succ_log_self (by decide : 1 < 10) (x/r))
  · omega

private theorem term_const {modulus w x y r : ℕ} (hr : 0 < r)
    (hxy : x ≤ y) (hy : y < (term modulus w x r).2) :
    (term modulus w y r).1 = (term modulus w x r).1 := by
  unfold term at *
  split at hy
  · rename_i h
    have h' := h.trans hxy
    have hl := Nat.log_mono_right (b := 10) (Nat.div_le_div_right (c := r) hxy)
    have hu := (Nat.log_lt_iff_lt_pow (by decide : 1 < 10)
      ((Nat.div_pos h' hr).ne')).mpr ((Nat.div_lt_iff_lt_mul hr).mpr
        (by simpa [Nat.mul_comm] using hy))
    have eq : Nat.log 10 (y/r) = Nat.log 10 (x/r) := by omega
    simp [h, h', eq]
  · simp [Nat.not_le.mpr hy, Nat.not_le.mpr (lt_of_le_of_lt hxy hy)]

private theorem profile_end {modulus w x hi : ℕ} {rs : List ℕ}
    (hp : ∀ r ∈ rs, 0 < r) (hhi : x < hi) :
    x < (profile modulus w x hi rs).2 ∧ (profile modulus w x hi rs).2 ≤ hi := by
  induction rs with
  | nil => exact ⟨hhi, le_rfl⟩
  | cons r rs ih =>
    obtain ⟨ih₁,ih₂⟩ := ih (fun s hs => hp s (by simp [hs]))
    exact ⟨lt_min (term_end (hp r (by simp))) ih₁, (min_le_right _ _).trans ih₂⟩

private theorem profile_const {modulus w x y hi : ℕ} {rs : List ℕ}
    (hp : ∀ r ∈ rs, 0 < r) (hxy : x ≤ y)
    (hy : y < (profile modulus w x hi rs).2) :
    (profile modulus w y hi rs).1 = (profile modulus w x hi rs).1 := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    change y < min (term modulus w x r).2 (profile modulus w x hi rs).2 at hy
    change (term modulus w y r).1 + (profile modulus w y hi rs).1 =
      (term modulus w x r).1 + (profile modulus w x hi rs).1
    rw [term_const (hp r (by simp)) hxy (hy.trans_le (min_le_left _ _)),
      ih (fun s hs => hp s (by simp [hs])) (hy.trans_le (min_le_right _ _))]

private theorem cofactors_pos {w : ℕ} {s : FourPrimeState} (hv : s.valid w) :
    ∀ r ∈ cofactors s, 0 < r := by
  intro r hr
  obtain ⟨⟨⟨i,j⟩,k,m⟩, ht, rfl⟩ := List.mem_map.mp hr
  have hp := hv.1.pos
  rcases hv.2.2.2 with ⟨_, hd⟩ | ⟨hq, _, _, _⟩
  · have hm : m = 0 := by
      simp [exponents, hd] at ht
      omega
    subst m
    simp only [cofactor, pow_zero, mul_one]
    positivity
  · have := hq.pos
    unfold cofactor
    dsimp
    positivity

private theorem profile_sum {w x hi : ℕ} {rs : List ℕ} (hn : rs.Nodup) :
    ((profile (10^w) w x hi rs).1 : ZMod (10^w)) =
      ∑ r ∈ rs.toFinset, ((term (10^w) w x r).1 : ZMod (10^w)) := by
  induction rs with
  | nil => simp [profile]
  | cons r rs ih =>
    have h := List.nodup_cons.mp hn
    rw [List.toFinset_cons, Finset.sum_insert (by simpa using h.1)]
    change (((term (10^w) w x r).1 + (profile (10^w) w x hi rs).1 : ℤ)
        : ZMod (10^w)) = _
    rw [Int.cast_add, ih h.2]

private theorem profile_window {w x hi : ℕ} {s : FourPrimeState}
    (hv : s.valid w) (hx : x < 10^w) :
    ((profile (10^w) w x hi (cofactors s)).1 : ZMod (10^w)) =
      window w x (s.words w) := by
  rw [profile_sum (cofactors_nodup hv), window, words_eq, Finset.sum_filter,
    Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro r hr
  by_cases h : r ≤ x
  · have hr' := h.trans_lt hx
    have hrpos := cofactors_pos hv r (List.mem_toFinset.mp hr)
    rw [if_pos hr', if_pos h, term, if_pos h,
      Nat.length_digits _ _ (by decide) (Nat.div_pos h hrpos).ne']
    have inv : ((r : ℕ) : ZMod (10^w))⁻¹ =
        (Nat.gcdA r (10^w) : ZMod (10^w)) := by
      generalize hm : (10^w : ℕ) = M at *
      cases M with
      | zero => omega
      | succ M =>
        change (Nat.gcdA ((r : ZMod (M+1)).val) (M+1) : ZMod (M+1)) = _
        rw [ZMod.val_natCast, Nat.mod_eq_of_lt hr']
    rw [Int.cast_mul, inv]
    norm_cast
  · by_cases hr' : r < 10^w <;> simp [term, h, hr']

private theorem profile_zero {w x hi : ℕ} {s : FourPrimeState}
    (hv : s.valid w) (hx : x < 10^w) (h : window w x (s.words w) = 0) :
    (profile (10^w) w x hi (cofactors s)).1 % (10^w : ℕ) = 0 := by
  have hcast := (profile_window (hi := hi) hv hx).trans h
  exact Int.emod_eq_zero_of_dvd ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hcast)

private def scan (modulus w hi : ℕ) (rs : List ℕ) : ℕ → ℕ → List Span
  | 0, lo => if lo < hi then [⟨lo, hi⟩] else []
  | fuel+1, lo =>
    if lo < hi then
      let a := profile modulus w lo hi rs
      let rest := scan modulus w hi rs fuel a.2
      if a.1 % modulus = 0 then ⟨lo, a.2⟩ :: rest else rest
    else []

/-- Retain every part of the interval where the window can vanish.
An exhausted scan retains the unchecked part of the interval. -/
def windowScan (w : ℕ) (s : FourPrimeState) (r : Span) : List Span :=
  scan (10^w) w r.hi (cofactors s) 64 r.lo

theorem windowScan_cover {w : ℕ} {s : FourPrimeState} {r : Span}
    (hv : s.valid w) (hx : r.Holds s.x) (hz : window w s.x (s.words w) = 0) :
    ∃ t ∈ windowScan w s r, t.Holds s.x := by
  have hxhi : s.x < 10^w := by
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,_,hxhi⟩ := hv
    exact hxhi
  have hzero := profile_zero (hi := r.hi) hv hxhi hz
  have hp := cofactors_pos hv
  have cover (fuel lo : ℕ) (hl : lo ≤ s.x) : ∃ t ∈
      scan (10^w) w r.hi (cofactors s) fuel lo, t.Holds s.x := by
    induction fuel generalizing lo with
    | zero =>
      have h := hl.trans_lt hx.2
      exact ⟨⟨lo,r.hi⟩, by simp [scan, h], hl, hx.2⟩
    | succ fuel ih =>
      have h := hl.trans_lt hx.2
      let a := profile (10^w) w lo r.hi (cofactors s)
      simp only [scan, if_pos h]
      let rest := scan (10^w) w r.hi (cofactors s) fuel a.2
      change ∃ t ∈ (if a.1 % (10^w : ℕ) = 0
        then (⟨lo,a.2⟩ : Span) :: rest else rest), t.Holds s.x
      by_cases end_le : a.2 ≤ s.x
      · obtain ⟨t, ht, htx⟩ := ih a.2 end_le
        refine ⟨t, ?_, htx⟩
        split
        · exact List.mem_cons_of_mem _ ht
        · exact ht
      · have hb := lt_of_not_ge end_le
        have he := profile_const hp hl hb
        change (profile (10^w) w s.x r.hi (cofactors s)).1 = a.1 at he
        rw [he] at hzero
        exact ⟨⟨lo,a.2⟩, by rw [if_pos hzero]; exact List.mem_cons_self, hl, hb⟩
  exact cover 64 r.lo hx.1

def baseState (s : FourPrimeState) : FourPrimeState := {s with q := 0, d := 0}

theorem baseState_valid {w : ℕ} {s : FourPrimeState} (h : s.valid w) :
    (baseState s).valid w := by
  obtain ⟨hp,hp11,hp1000,_,ha,hb,hc,la,lb,lc,_,hx,hy⟩ := h
  exact ⟨hp,hp11,hp1000,Or.inl ⟨rfl,rfl⟩,ha,hb,hc,la,lb,lc,Nat.zero_le _,hx,hy⟩

private theorem base_cofactor_coprime {w : ℕ} {s : FourPrimeState}
    (hv : s.valid w) {r : ℕ} (hr : r ∈ (baseState s).words w) :
    r.Coprime (10^w) := by
  rw [FourPrimeState.words] at hr
  obtain ⟨⟨⟨⟨a,b⟩,c⟩,d⟩, h, rfl⟩ := mem_image.mp (mem_filter.mp hr).1
  have hd : d = 0 := by
    simp [baseState] at h
    omega
  subst d
  have hp := hv.1.coprime_iff_not_dvd.mpr (fun h => by
    have := Nat.le_of_dvd (by decide : 0 < 10) h
    have := hv.2.1
    omega)
  simp only [baseState, pow_zero, mul_one]
  exact ((((by decide : Nat.Coprime 3 10).pow_left a).mul_left
    ((by decide : Nat.Coprime 7 10).pow_left b)).mul_left (hp.pow_left c)).pow_right w

private def active (w x : ℕ) (s : FourPrimeState) : Finset ℕ :=
  (s.words w).filter (· ≤ x)

private theorem active_mem {w x : ℕ} {s : FourPrimeState} {r : ℕ} (hx : x < 10^w) :
    r ∈ active w x s ↔
      ∃ (a b c d : ℕ), a ≤ s.a ∧ b ≤ s.b ∧ c ≤ s.c ∧ d ≤ s.d ∧
        3^a * 7^b * s.p^c * s.q^d = r ∧ r ≤ x := by
  simp only [active, FourPrimeState.words, mem_filter, mem_image, mem_product,
    mem_range, Nat.lt_succ_iff]
  constructor
  · rintro ⟨⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩, ⟨⟨⟨ha,hb⟩,hc⟩,hd⟩, he⟩, _⟩, hr⟩
    exact ⟨a,b,c,d,ha,hb,hc,hd,he,hr⟩
  · rintro ⟨a,b,c,d,ha,hb,hc,hd,he,hr⟩
    exact ⟨⟨⟨(((a,b),c),d), ⟨⟨⟨ha,hb⟩,hc⟩,hd⟩, he⟩, hr.trans_lt hx⟩, hr⟩

private theorem active_base_mem {w x : ℕ} {s : FourPrimeState} {r : ℕ} (hx : x < 10^w) :
    r ∈ active w x (baseState s) ↔
      ∃ (a b c : ℕ), a ≤ s.a ∧ b ≤ s.b ∧ c ≤ s.c ∧
        3^a * 7^b * s.p^c = r ∧ r ≤ x := by
  rw [active_mem hx]
  constructor
  · rintro ⟨a,b,c,d,ha,hb,hc,hd,he,hr⟩
    have : d = 0 := Nat.eq_zero_of_le_zero hd
    subst d
    exact ⟨a,b,c,ha,hb,hc,by simpa [baseState] using he,hr⟩
  · rintro ⟨a,b,c,ha,hb,hc,he,hr⟩
    exact ⟨a,b,c,0,ha,hb,hc,le_rfl,by simpa,hr⟩

/-- For exponent one, multiplying the window by the fourth prime removes its
inverse from the extra terms. The two remaining windows have the same fixed
three-prime support, evaluated at `x` and `x/q`. -/
theorem mul_window_eq {w : ℕ} {s : FourPrimeState}
    (hv : s.valid w) (hq : s.q ≠ 0) (hd : s.d = 1) :
    (s.q : ZMod (10^w)) * window w s.x (s.words w) =
      (s.q : ZMod (10^w)) * window w s.x ((baseState s).words w) +
        window w (s.x / s.q) ((baseState s).words w) := by
  have hv' := hv
  obtain ⟨hp,hp11,_,hvisible,_,_,_,_,_,_,_,_,hx⟩ := hv'
  obtain ⟨qp,hpq,_,_⟩ := hvisible.resolve_left (fun h => hq h.1)
  have hy : s.x / s.q < 10^w := (Nat.div_le_self _ _).trans_lt hx
  let A := active w s.x (baseState s)
  let C := active w (s.x / s.q) (baseState s)
  let B := C.image (fun r => r * s.q)
  have cover : active w s.x s = A ∪ B := by
    ext r
    rw [active_mem hx, mem_union]
    change _ ↔ r ∈ active w s.x (baseState s) ∨ r ∈ C.image _
    rw [active_base_mem hx, mem_image]
    constructor
    · rintro ⟨a,b,c,d,ha,hb,hc,hD,he,hr⟩
      have cases : d = 0 ∨ d = 1 := by omega
      rcases cases with rfl | rfl
      · exact Or.inl ⟨a,b,c,ha,hb,hc,by simpa using he,hr⟩
      · simp only [pow_one] at he
        have hle := (Nat.le_div_iff_mul_le qp.pos).mpr (he ▸ hr)
        exact Or.inr ⟨_, (active_base_mem hy).mpr ⟨a,b,c,ha,hb,hc,rfl,hle⟩, he⟩
    · rintro (⟨a,b,c,ha,hb,hc,he,hr⟩ | ⟨r, hr, rfl⟩)
      · exact ⟨a,b,c,0,ha,hb,hc,Nat.zero_le _,by simpa,hr⟩
      · obtain ⟨a,b,c,ha,hb,hc,rfl,hr⟩ := (active_base_mem hy).mp hr
        exact ⟨a,b,c,1,ha,hb,hc,hd.ge,by simp,(Nat.le_div_iff_mul_le qp.pos).mp hr⟩
  have disjoint : Disjoint A B := by
    refine Finset.disjoint_left.mpr ?_
    intro r hr hr'
    obtain ⟨a,b,c,_,_,_,he,_⟩ := (active_base_mem hx).mp hr
    obtain ⟨u,hu,hu'⟩ := mem_image.mp hr'
    obtain ⟨i,j,k,_,_,_,rfl,_⟩ := (active_base_mem hy).mp hu
    have eq : cofactor s.p s.q ((a,b),c,0) = cofactor s.p s.q ((i,j),k,1) := by
      simpa [cofactor] using he.trans hu'.symm
    have absurd := congrArg (fun (t : Exponents) => t.2.2)
      (cofactor_inj hp qp hp11 hpq eq)
    exact Nat.zero_ne_one absurd
  let termAt (x r : ℕ) : ZMod (10^w) :=
    (10 : ZMod (10^w)) ^ (w - (Nat.digits 10 (x/r)).length) * (r : ZMod (10^w))⁻¹
  change (s.q : ZMod (10^w)) * (∑ r ∈ active w s.x s, termAt s.x r) =
    (s.q : ZMod (10^w)) * (∑ r ∈ A, termAt s.x r) +
      ∑ r ∈ C, termAt (s.x/s.q) r
  rw [cover, Finset.sum_union disjoint, mul_add]
  congr 1
  rw [Finset.sum_image (fun _ _ _ _ he => Nat.eq_of_mul_eq_mul_right qp.pos he),
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro r hr
  have hrcop := base_cofactor_coprime hv (mem_filter.mp hr).1
  have hqcop : s.q.Coprime (10^w) :=
    (qp.coprime_iff_not_dvd.mpr (fun hdvd => by
      have := Nat.le_of_dvd (by decide : 0 < 10) hdvd
      omega)).pow_right w
  have invProd : ((r * s.q : ℕ) : ZMod (10^w))⁻¹ =
      (r : ZMod (10^w))⁻¹ * (s.q : ZMod (10^w))⁻¹ := by
    apply ZMod.inv_eq_of_mul_eq_one
    rw [Nat.cast_mul, mul_mul_mul_comm, ZMod.coe_mul_inv_eq_one _ hrcop,
      ZMod.coe_mul_inv_eq_one _ hqcop, mul_one]
  have hterm : termAt s.x (r * s.q) =
      termAt (s.x / s.q) r * (s.q : ZMod (10^w))⁻¹ := by
    simp only [termAt, Nat.div_div_eq_div_mul, Nat.mul_comm s.q r, invProd, mul_assoc]
  rw [hterm]
  calc
    _ = termAt (s.x / s.q) r * ((s.q : ZMod (10^w)) * (s.q : ZMod (10^w))⁻¹) := by ring
    _ = _ := by rw [ZMod.coe_mul_inv_eq_one _ hqcop, mul_one]

structure Segment where
  span : Span
  residue : ℤ

private def partition (modulus w hi : ℕ) (rs : List ℕ) :
    ℕ → ℕ → Option (List Segment)
  | 0, lo => if lo < hi then none else some []
  | fuel+1, lo =>
      if lo < hi then
        let a := profile modulus w lo hi rs
        (partition modulus w hi rs fuel a.2).map (fun rest => ⟨⟨lo, a.2⟩, a.1⟩ :: rest)
      else some []

def segments (w : ℕ) (s : FourPrimeState) (r : Span) : Option (List Segment) :=
  partition (10^w) w r.hi (cofactors s) 64 r.lo

theorem segments_cover {w : ℕ} {s : FourPrimeState} {r : Span} {parts : List Segment}
    (hv : s.valid w) {x : ℕ} (hx : r.Holds x) (hxhi : x < 10^w)
    (hs : segments w s r = some parts) :
    ∃ t ∈ parts, t.span.Holds x ∧
      (t.residue : ZMod (10^w)) = window w x (s.words w) := by
  have hp := cofactors_pos hv
  have cover (fuel lo : ℕ) (hl : lo ≤ x) (parts : List Segment)
      (hs : partition (10^w) w r.hi (cofactors s) fuel lo = some parts) :
      ∃ t ∈ parts, t.span.Holds x ∧ (t.residue : ZMod (10^w)) = window w x (s.words w) := by
    induction fuel generalizing lo parts with
    | zero => simp [partition, hl.trans_lt hx.2] at hs
    | succ fuel ih =>
      let a := profile (10^w) w lo r.hi (cofactors s)
      simp only [partition, if_pos (hl.trans_lt hx.2)] at hs
      cases hr : partition (10^w) w r.hi (cofactors s) fuel a.2 with
      | none =>
        change (partition (10^w) w r.hi (cofactors s) fuel a.2).map _ = _ at hs
        simp [hr] at hs
      | some rest =>
        change (partition (10^w) w r.hi (cofactors s) fuel a.2).map _ = _ at hs
        simp only [hr, Option.map_some, Option.some.injEq] at hs
        subst parts
        by_cases hend : a.2 ≤ x
        · obtain ⟨t, hmem, htx, he⟩ := ih a.2 hend rest hr
          exact ⟨t, List.mem_cons_of_mem _ hmem, htx, he⟩
        · have hb := lt_of_not_ge hend
          have he : (profile (10^w) w x r.hi (cofactors s)).1 = a.1 :=
            profile_const hp hl hb
          refine ⟨⟨⟨lo,a.2⟩,a.1⟩, List.mem_cons_self, ⟨hl,hb⟩, ?_⟩
          rw [← profile_window (hi := r.hi) hv hxhi, he]
  exact cover 64 r.lo hx.1 parts hs

theorem segments_x (w : ℕ) (s : FourPrimeState) (x : ℕ) (r : Span) :
    segments w {s with x := x} r = segments w s r := by
  cases s
  rfl

end FourPrimeInterval
end DivisorDecimalScreen
