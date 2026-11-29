import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H4_R2_H1_R1_H2_R1_H1_R1

/-! The dyadic frontier and its soundness adapt @aroth01's and @cristian-frunze's
search, in the z=11 implementation (#60813) by @ChristFollower873461. For the fixed base
17 we exclude both saturated divisors 5 and 13, use m ≥ 30, as in #100752, which starts at 1451
with the five ordinary primes from @sarrazola's reduction #78946. -/
-- Credit: @PianothShaveck
namespace OMA.Support34303

open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts path_bound tail_bound exists_child two_mul_le B_step B_anti
  B_nonneg one_add_le_B kernel_balance_one two_pow_of_no_odd_prime five_dvd_two_pow_add_one prime_dvd_prime_pow
  zleaf_form zleaf_bound)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1 (simple_of_unique_repeated)

-- Section 1. The checks, as computable functions on lists of numbers. The repeated prime `z` is a parameter.

/-- The products of the sublists of a list that are at most `N`. -/
private def subProdsLe (N : ℕ) : List ℕ → List ℕ
  | [] => [1]
  | c :: t => subProdsLe N t ++ ((subProdsLe N t).map (fun d => c * d)).filter (fun d => decide (d ≤ N))

/-- `powMod v f b e` is `b ^ e % v` when `e < 256 ^ f` (eight bits of the exponent at a time, so that the kernel
does the arithmetic on numerals). -/
private def powMod (v : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 1 % v
  | f + 1, b, e => (powMod v f b (e / 256)) ^ 256 * b ^ (e % 256) % v

/-- A certificate that the number `v` is not prime: a small proper factor, or the failure of Fermat's test to the
base 2 or 3. -/
private def comp (v : ℕ) : Bool :=
  [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47].any (fun q => v % q == 0 && Nat.blt q v) ||
    (Nat.blt v (2 ^ 64) &&
      (powMod v 8 2 (v - 1) != 1 % v || (Nat.blt 3 v && powMod v 8 3 (v - 1) != 1 % v)))

/-- The open members of `X`: not closed, and dividing no `x + 1` with `x` in `X`. -/
private def opens (X : List ℕ) : List ℕ :=
  X.filter (fun c => (c != 5 && c != 13) && X.all (fun x => (x + 1) % c != 0))

/-- The open members of `y :: X` from those of `X`. -/
private def opensCons (y : ℕ) (X O : List ℕ) : List ℕ :=
  (if (y != 5 && y != 13) && (y :: X).all (fun x => (x + 1) % y != 0) then [y] else []) ++
    O.filter (fun c => (y + 1) % c != 0)

/-- The product of the `x + 1`. -/
private def succProd (X : List ℕ) : ℕ := (X.map (fun x => x + 1)).prod

/-- The candidates of the window `[N, 2 * N - 1)`: for `z ^ j ≤ N` and `d` a product of distinct open members of
`X` with `z ^ j * d ≤ N`, the only number `2 ^ i * z ^ j * d - 1` in `[N, 2 * N)`. -/
private def candsA (z : ℕ) (O : List ℕ) (N : ℕ) : List ℕ :=
  (((List.range (Nat.log2 N + 2)).filter (fun j => Nat.ble (z ^ j) N)).flatMap (fun j =>
    (subProdsLe (N / z ^ j) O).map (fun d =>
      2 ^ (Nat.log2 (N / (z ^ j * d)) + 1) * (z ^ j * d) - 1))).filter (fun v => Nat.blt (v + 1) (2 * N))

/-- The candidates of the state `X`. -/
private def cands (z : ℕ) (X : List ℕ) (N : ℕ) : List ℕ := candsA z (opens X) N

/-- Membership in a list, as a computation on numerals. -/
private def memB (v : ℕ) : List ℕ → Bool
  | [] => false
  | x :: t => Nat.beq v x || memB v t

/-- A candidate that needs no attention: zero, certainly not prime, known, or excluded. -/
private def dead (X Y : List ℕ) (v : ℕ) : Bool :=
  v == 0 || comp v || memB v X || memB v Y

/-- The least member of a list, if any. -/
private def minOpt : List ℕ → Option ℕ
  | [] => none
  | v :: t => match minOpt t with
    | none => some v
    | some u => some (min v u)

/-- The least member of `l` that is not dead, with the members of `l` above it (the candidates are looked at in
increasing order, so that the expensive test `comp` is run on few of them). -/
private def firstLive (X Y : List ℕ) : ℕ → List ℕ → Option (ℕ × List ℕ)
  | 0, _ => none
  | f + 1, l => match minOpt l with
    | none => none
    | some v => if dead X Y v then firstLive X Y f (l.filter (fun u => u != v))
      else some (v, l.filter (fun u => u != v))

/-- The weight of `X` alone is already too large. -/
private def upOkA (Pi S : ℕ) : Bool := Nat.ble (2 * Pi) S

/-- The weight of `X` alone is already too large. -/
private def upOk (X : List ℕ) : Bool := upOkA X.prod (succProd X)

/-- The number of `j ≥ 1` with `z ^ j ≤ N`: the fibers `2 ^ k * z ^ j - 1` that are bounded one by one. -/
private def jOf (z N : ℕ) : ℕ := ((List.range (Nat.log2 N + 1)).filter (fun j => Nat.ble (z ^ (j + 1)) N)).length

/-- The weight of `X` together with everything that can still come above `N` is too small. -/
private def lowOkA (z : ℕ) (O : List ℕ) (S Pi N : ℕ) : Bool :=
  Nat.ble 5 N &&
    Nat.blt ((2 ^ 30 + 1) * (z ^ 32 + 1) * S * (N + 1) ^ (O.length + (jOf z N + 1)) * z ^ (jOf z N + 1))
      (2 * 2 ^ 30 * z ^ 32 * Pi * (N - 1) ^ O.length * (N - 3) ^ (jOf z N + 1) * (z ^ (jOf z N + 1) - 3))

/-- The weight of `X` together with everything that can still come above `N` is too small. -/
private def lowOk (z : ℕ) (X : List ℕ) (N : ℕ) : Bool := lowOkA z (opens X) (succProd X) X.prod N

-- Section 2. The setting and the state of the search.

/-- What is known about the set `P` of simple odd primes of `n = 2 ^ m * z ^ e * ∏ P` (`K = z ^ e`, `K' = 1 + z ^ e`,
`32 ≤ e`, `m = 2 mod 4`). -/
private structure Ctx (z : ℕ) (P : Finset ℕ) (m K K' : ℕ) : Prop where
  hz : z.Prime
  hz5 : 5 ≤ z
  hP : ∀ p ∈ P, p.Prime ∧ p ≠ 2
  E : (2 ^ m + 1) * K' * ∏ p ∈ P, (p + 1) = 2 ^ (m + 1) * K * ∏ p ∈ P, p
  hK0 : 0 < K
  hKK : K ≤ K'
  hKq : (K' : ℚ) / K ≤ ((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32
  s1 : ∀ c : ℕ, c.Prime → c ≠ 2 → c ≠ z → ∀ p ∈ P, c ∣ p + 1 → c ∈ P
  s3 : ∀ c : ℕ, c.Prime → c ≠ 2 → c ≠ z → ∀ p ∈ P, ∀ p' ∈ P, c ∣ p + 1 → c ∣ p' + 1 → p = p'
  s6 : ∀ c : ℕ, c.Prime → c ≠ 2 → c ≠ z → ∀ p ∈ P, ¬ c * c ∣ p + 1
  hc13 : ∀ p ∈ P, ¬ 13 ∣ p + 1
  hc5 : ∀ p ∈ P, ¬ 5 ∣ p + 1
  hm : 30 ≤ m

/-- The state: the members of `X` are simple primes, those of `Y` are not, and every simple prime below `N` is
in `X`. -/
private def St (P : Finset ℕ) (X Y : List ℕ) (N : ℕ) : Prop :=
  (∀ x ∈ X, x ∈ P) ∧ X.Nodup ∧ (∀ y ∈ Y, y ∉ P) ∧ ∀ p ∈ P, p < N → p ∈ X

private theorem incl {P : Finset ℕ} {X Y : List ℕ} {N y : ℕ} (h : St P X Y N) (hy : y ∈ P) (hyX : y ∉ X) :
    St P (y :: X) Y N := by
  obtain ⟨hXP, hXn, hY, hcl⟩ := h
  refine ⟨fun x hx => ?_, List.nodup_cons.mpr ⟨hyX, hXn⟩, hY, fun p hp hpN => List.mem_cons_of_mem _ (hcl p hp hpN)⟩
  rcases List.mem_cons.mp hx with rfl | hx
  · exact hy
  · exact hXP x hx

private theorem excl {P : Finset ℕ} {X Y : List ℕ} {N y : ℕ} (h : St P X Y N) (hy : y ∉ P) : St P X (y :: Y) N := by
  obtain ⟨hXP, hXn, hY, hcl⟩ := h
  refine ⟨hXP, hXn, fun x hx => ?_, hcl⟩
  rcases List.mem_cons.mp hx with rfl | hx
  · exact hy
  · exact hY x hx

-- Section 3. Elementary lemmas.

private theorem mem_subProdsLe (N : ℕ) : ∀ (l : List ℕ), (∀ c ∈ l, c.Prime) → ∀ d : ℕ, d ∣ l.prod → d ≤ N →
    d ∈ subProdsLe N l
  | [], _, d, hd, _ => by
    rw [List.prod_nil, Nat.dvd_one] at hd
    rw [hd]
    exact List.mem_singleton.mpr rfl
  | c :: t, hl, d, hd, hdN => by
    have hc : c.Prime := hl c List.mem_cons_self
    have ht : ∀ x ∈ t, x.Prime := fun x hx => hl x (List.mem_cons_of_mem _ hx)
    rw [List.prod_cons] at hd
    unfold subProdsLe
    rw [List.mem_append, List.mem_filter, List.mem_map]
    by_cases hcd : c ∣ d
    · obtain ⟨d', rfl⟩ := hcd
      have hd'N : d' ≤ N := (Nat.le_mul_of_pos_left d' hc.pos).trans hdN
      exact Or.inr ⟨⟨d', mem_subProdsLe N t ht d' (Nat.dvd_of_mul_dvd_mul_left hc.pos hd) hd'N, rfl⟩,
        decide_eq_true hdN⟩
    · have hcop : Nat.Coprime d c := ((Nat.Prime.coprime_iff_not_dvd hc).mpr hcd).symm
      rw [mul_comm] at hd
      exact Or.inl (mem_subProdsLe N t ht d (Nat.Coprime.dvd_of_dvd_mul_right hcop hd) hdN)

private theorem powMod_eq (v : ℕ) : ∀ (f b e : ℕ), e < 256 ^ f → powMod v f b e = b ^ e % v
  | 0, b, e, h => by
    have he : e = 0 := by
      rw [pow_zero] at h
      omega
    rw [he, pow_zero]
    rfl
  | f + 1, b, e, h => by
    have hlt : e / 256 < 256 ^ f := by
      rw [pow_succ] at h
      omega
    unfold powMod
    rw [powMod_eq v f b (e / 256) hlt]
    conv_rhs => rw [← Nat.div_add_mod e 256, pow_add, pow_mul']
    rw [Nat.mul_mod, ← Nat.pow_mod, ← Nat.mul_mod]

private theorem not_comp {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) : comp p = false := by
  have hfermat : ∀ b : ℕ, b.Prime → b ≠ p → b ^ (p - 1) % p = 1 % p := fun b hb hbp => by
    have hcop : Nat.Coprime b p := (Nat.coprime_primes hb hp).mpr hbp
    have h := Nat.ModEq.pow_totient hcop
    rw [Nat.totient_prime hp] at h
    exact h
  have hsm : ∀ q ∈ [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47], 1 < q := by decide
  unfold comp
  rw [Bool.or_eq_false_iff]
  refine ⟨?_, ?_⟩
  · rw [List.any_eq_false]
    intro q hq hc
    rw [Bool.and_eq_true, beq_iff_eq, Nat.blt_eq] at hc
    have hq1 : 1 < q := hsm q hq
    rcases (Nat.dvd_prime hp).mp (Nat.dvd_of_mod_eq_zero hc.1) with h | h <;> omega
  · rw [Bool.and_eq_false_iff]
    by_cases hlt : p < 2 ^ 64
    · right
      have hfuel : p - 1 < 256 ^ 8 := by
        norm_num at hlt ⊢
        omega
      rw [Bool.or_eq_false_iff, powMod_eq p 8 2 (p - 1) hfuel, hfermat 2 Nat.prime_two (Ne.symm hp2)]
      refine ⟨bne_self_eq_false' .., ?_⟩
      rw [Bool.and_eq_false_iff]
      by_cases h3 : 3 < p
      · right
        rw [powMod_eq p 8 3 (p - 1) hfuel, hfermat 3 Nat.prime_three (by omega)]
        exact bne_self_eq_false' ..
      · left
        by_contra hb
        rw [Bool.not_eq_false, Nat.blt_eq] at hb
        exact h3 hb
    · left
      by_contra hb
      rw [Bool.not_eq_false, Nat.blt_eq] at hb
      exact hlt hb

private theorem minOpt_none : ∀ l : List ℕ, minOpt l = none → l = []
  | [], _ => rfl
  | v :: t, h => by
    unfold minOpt at h
    split at h <;> exact absurd h (by simp)

private theorem minOpt_some : ∀ (l : List ℕ) (y : ℕ), minOpt l = some y → y ∈ l ∧ ∀ v ∈ l, y ≤ v
  | [], y, h => by simp [minOpt] at h
  | v :: t, y, h => by
    unfold minOpt at h
    split at h
    · rename_i hn
      have ht := minOpt_none t hn
      rw [Option.some.injEq] at h
      subst h
      subst ht
      exact ⟨List.mem_cons_self, fun w hw => by rw [List.mem_singleton.mp hw]⟩
    · rename_i u hu
      obtain ⟨hut, hmin⟩ := minOpt_some t u hu
      rw [Option.some.injEq] at h
      subst h
      refine ⟨?_, fun w hw => ?_⟩
      · rcases Nat.le_total v u with hvu | huv
        · rw [Nat.min_eq_left hvu]
          exact List.mem_cons_self
        · rw [Nat.min_eq_right huv]
          exact List.mem_cons_of_mem _ hut
      · rcases List.mem_cons.mp hw with rfl | hw
        · exact Nat.min_le_left _ _
        · exact (Nat.min_le_right _ _).trans (hmin w hw)

private theorem memB_iff (v : ℕ) : ∀ l : List ℕ, memB v l = true ↔ v ∈ l
  | [] => by simp [memB]
  | x :: t => by
    unfold memB
    rw [Bool.or_eq_true, memB_iff v t, List.mem_cons]
    constructor
    · rintro (h | h)
      · exact Or.inl (Nat.eq_of_beq_eq_true h)
      · exact Or.inr h
    · rintro (h | h)
      · exact Or.inl (h ▸ Nat.beq_refl v)
      · exact Or.inr h

private theorem dead_cons {X Y : List ℕ} {y v : ℕ} (h : dead X (y :: Y) v = false) : dead X Y v = false ∧ v ≠ y := by
  unfold dead at h ⊢
  rw [Bool.or_eq_false_iff, Bool.or_eq_false_iff, Bool.or_eq_false_iff] at h ⊢
  have h2 : ¬ v ∈ y :: Y := fun hm => by
    rw [(memB_iff v (y :: Y)).mpr hm] at h
    exact absurd h.2 (by simp)
  refine ⟨⟨h.1, ?_⟩, fun hvy => h2 (hvy ▸ List.mem_cons_self)⟩
  by_contra hc
  rw [Bool.not_eq_false, memB_iff] at hc
  exact h2 (List.mem_cons_of_mem _ hc)

private theorem firstLive_some (X Y : List ℕ) : ∀ (f : ℕ) (l : List ℕ) (y : ℕ) (r : List ℕ),
    firstLive X Y f l = some (y, r) →
    y ∈ l ∧ dead X Y y = false ∧ (∀ v ∈ l, dead X Y v = false → y ≤ v) ∧
      (∀ v ∈ l, dead X Y v = false → v ≠ y → v ∈ r) ∧ ∀ v ∈ r, v ∈ l
  | 0, _, _, _, h => by simp [firstLive] at h
  | f + 1, l, y, r, h => by
    unfold firstLive at h
    split at h
    · exact absurd h (by simp)
    · rename_i v hv
      obtain ⟨hvl, hvmin⟩ := minOpt_some l v hv
      split_ifs at h with hd
      · obtain ⟨hy, hyd, hymin, hrest, hsub⟩ := firstLive_some X Y f _ y r h
        have hne : ∀ w ∈ l, dead X Y w = false → (w != v) = true := fun w _ hwd => by
          rw [bne_iff_ne]
          rintro rfl
          rw [hd] at hwd
          exact absurd hwd (by simp)
        exact ⟨(List.mem_filter.mp hy).1, hyd,
          fun w hw hwd => hymin w (List.mem_filter.mpr ⟨hw, hne w hw hwd⟩) hwd,
          fun w hw hwd hwy => hrest w (List.mem_filter.mpr ⟨hw, hne w hw hwd⟩) hwd hwy,
          fun w hw => (List.mem_filter.mp (hsub w hw)).1⟩
      · rw [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        exact ⟨hvl, by simpa using hd, fun w hw _ => hvmin w hw,
          fun w hw _ hwy => List.mem_filter.mpr ⟨hw, by rw [bne_iff_ne]; exact hwy⟩,
          fun w hw => (List.mem_filter.mp hw).1⟩

private theorem firstLive_none (X Y : List ℕ) : ∀ (f : ℕ) (l : List ℕ), l.length < f → firstLive X Y f l = none →
    ∀ v ∈ l, dead X Y v = true
  | 0, _, hf, _ => absurd hf (Nat.not_lt_zero _)
  | f + 1, l, hf, h => by
    unfold firstLive at h
    split at h
    · rename_i hn
      rw [minOpt_none l hn]
      intro v hv
      exact absurd hv List.not_mem_nil
    · rename_i v hv
      obtain ⟨hvl, -⟩ := minOpt_some l v hv
      split_ifs at h with hd
      · have hlen : (l.filter (fun u => u != v)).length < l.length :=
          List.length_filter_lt_length_iff_exists.mpr ⟨v, hvl, by simp⟩
        have ih := firstLive_none X Y f _ (by omega) h
        intro w hw
        by_cases hwv : w = v
        · rw [hwv]
          exact hd
        · exact ih w (List.mem_filter.mpr ⟨hw, by rw [bne_iff_ne]; exact hwv⟩)

private theorem dvd_of_primes {d D : ℕ} (hsq : ∀ c : ℕ, c.Prime → ¬ c * c ∣ d)
    (h : ∀ c : ℕ, c.Prime → c ∣ d → c ∣ D) : d ∣ D := by
  refine (Nat.dvd_iff_prime_pow_dvd_dvd D d).mpr fun c k hc hck => ?_
  rcases k with _ | _ | k
  · rw [pow_zero]
    exact one_dvd _
  · rw [zero_add, pow_one] at hck ⊢
    exact h c hc hck
  · exact absurd ((Dvd.intro (c ^ k) (by ring) : c * c ∣ c ^ (k + 1 + 1)).trans hck) (hsq c hc)

private theorem mem_opens {X : List ℕ} {c : ℕ} (hc : c ∈ X) (h5 : c ≠ 5) (h13 : c ≠ 13)
    (h : ∀ x ∈ X, ¬ c ∣ x + 1) : c ∈ opens X := by
  refine List.mem_filter.mpr ⟨hc, ?_⟩
  simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, List.all_eq_true]
  exact ⟨⟨h5,h13⟩, fun x hx hmod => h x hx (Nat.dvd_of_mod_eq_zero hmod)⟩

private theorem opens_cons (y : ℕ) (X : List ℕ) : opens (y :: X) = opensCons y X (opens X) := by
  unfold opens opensCons
  rw [List.filter_cons, List.filter_filter]
  have hrest : List.filter (fun c => (c != 5 && c != 13) && (y :: X).all (fun x => (x + 1) % c != 0)) X =
      List.filter (fun c => ((y + 1) % c != 0) && ((c != 5 && c != 13) && X.all (fun x => (x + 1) % c != 0))) X := by
    refine List.filter_congr fun c _ => ?_
    rw [List.all_cons]
    cases ((y + 1) % c != 0) <;> simp
  rw [hrest]
  split_ifs <;> rfl

private theorem succProd_eq {X : List ℕ} (hn : X.Nodup) : ∏ x ∈ X.toFinset, (x + 1) = succProd X :=
  List.prod_toFinset _ hn

private theorem prod_eq {X : List ℕ} (hn : X.Nodup) : ∏ x ∈ X.toFinset, x = X.prod := by
  rw [List.prod_toFinset _ hn, List.map_id']

/-- The only `2 ^ i * w` in `(N, 2 * N)` is the one given by the binary logarithm of `N / w`. -/
private theorem pow_window {N w i t : ℕ} (hw : 0 < w) (hwN : w ≤ N) (ht : t = 2 ^ i * w) (h1 : N < t) (h2 : t < 2 * N) :
    2 ^ (Nat.log2 (N / w) + 1) * w = t := by
  have hq0 : N / w ≠ 0 := Nat.pos_iff_ne_zero.mp (Nat.div_pos hwN hw)
  have hk1 : 2 ^ Nat.log2 (N / w) * w ≤ N :=
    (Nat.mul_le_mul_right _ (Nat.log2_self_le hq0)).trans (Nat.div_mul_le_self _ _)
  have hk2 : N < 2 ^ (Nat.log2 (N / w) + 1) * w := (Nat.div_lt_iff_lt_mul hw).mp Nat.lt_log2_self
  have hgt : Nat.log2 (N / w) < i := by
    by_contra hle
    have h3 := Nat.mul_le_mul_right w (Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hle))
    omega
  have hlt : i < Nat.log2 (N / w) + 2 := by
    by_contra hge
    have h3 := Nat.mul_le_mul_right w (Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hge))
    have e : 2 ^ (Nat.log2 (N / w) + 2) * w = 2 * (2 ^ (Nat.log2 (N / w) + 1) * w) := by ring
    omega
  have hi : i = Nat.log2 (N / w) + 1 := by omega
  rw [ht, hi]

-- Section 4. The window lemma: a simple prime of the window `[N, 2 * N - 1)` outside `X` is a candidate.

private theorem cand_mem {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N : ℕ} (h : St P X Y N)
    {p : ℕ} (hp : p ∈ P) (hpN : ¬ p < N) (hpN' : p + 1 < 2 * N) (hpX : p ∉ X) :
    p ∈ cands z X N ∧ dead X Y p = false := by
  obtain ⟨hXP, hXn, hY, hcl⟩ := h
  have hpp := (C.hP p hp).1
  have hp2 := (C.hP p hp).2
  have hz1 : z ≠ 1 := by
    have := C.hz5
    omega
  have hpodd : p % 2 = 1 := by
    rcases hpp.eq_two_or_odd with h2 | h2
    · exact absurd h2 hp2
    · exact h2
  obtain ⟨i, u, hu, hiu⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := p + 1) (by omega) 2 (by norm_num)
  have hu0 : u ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hiu
    omega
  obtain ⟨j, d, hd, hjd⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := u) hu0 z hz1
  have hdvd : d ∣ p + 1 := ⟨2 ^ i * z ^ j, by rw [hiu, hjd]; ring⟩
  have hprime : ∀ c : ℕ, c.Prime → c ∣ d → c ≠ 2 ∧ c ≠ z := fun c _ hcd =>
    ⟨fun h2 => hu (by rw [hjd]; exact (h2 ▸ hcd).mul_left _), fun hz => hd (hz ▸ hcd)⟩
  have hopen : ∀ c : ℕ, c.Prime → c ∣ d → c ∈ opens X := fun c hc hcd => by
    obtain ⟨hc2, hcz⟩ := hprime c hc hcd
    have hcp : c ∣ p + 1 := hcd.trans hdvd
    have hcP : c ∈ P := C.s1 c hc hc2 hcz p hp hcp
    have h2c := two_mul_le hc hc2 hpp hp2 hcp
    have hcX : c ∈ X := hcl c hcP (by omega)
    refine mem_opens hcX (fun e => C.hc5 p hp (e ▸ hcp)) (fun e => C.hc13 p hp (e ▸ hcp)) fun x hx hcx => ?_
    exact hpX ((C.s3 c hc hc2 hcz p hp x (hXP x hx) hcp hcx) ▸ hx)
  have hdD : d ∣ (opens X).prod := dvd_of_primes
    (fun c hc hcc => by
      obtain ⟨hc2, hcz⟩ := hprime c hc ((Dvd.intro c rfl : c ∣ c * c).trans hcc)
      exact C.s6 c hc hc2 hcz p hp (hcc.trans hdvd))
    (fun c hc hcd => List.dvd_prod (hopen c hc hcd))
  have hjdvd : z ^ j ∣ p + 1 := ⟨2 ^ i * d, by rw [hiu, hjd]; ring⟩
  have hi1 : 1 ≤ i := by
    by_contra hi
    have hi0 : i = 0 := by omega
    rw [hi0, pow_zero, one_mul] at hiu
    exact hu ⟨(p + 1) / 2, by omega⟩
  have hw0 : 0 < z ^ j * d := Nat.pos_of_ne_zero (by rw [← hjd]; exact hu0)
  have hpw : p + 1 = 2 ^ i * (z ^ j * d) := by rw [hiu, hjd]
  have hwN : z ^ j * d ≤ N := by
    by_contra hNw
    have h2 : 2 ^ 1 * (z ^ j * d) ≤ 2 ^ i * (z ^ j * d) :=
      Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) hi1)
    omega
  have hzj : 0 < z ^ j := Nat.pos_of_ne_zero (by
    intro h0
    rw [h0, zero_mul] at hw0
    exact absurd hw0 (lt_irrefl 0))
  have hd0 : 0 < d := Nat.pos_of_ne_zero (by
    rintro rfl
    rw [mul_zero] at hw0
    exact absurd hw0 (lt_irrefl 0))
  have hzjN : z ^ j ≤ N := (Nat.le_mul_of_pos_right _ hd0).trans hwN
  have hjlt : j < Nat.log2 N + 2 := by
    have h1 : 2 ^ j ≤ z ^ j := Nat.pow_le_pow_left (by have := C.hz5; omega) j
    have h2 : N < 2 ^ (Nat.log2 N + 1) := Nat.lt_log2_self
    by_contra hge
    have h3 : 2 ^ (Nat.log2 N + 2) ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (not_lt.mp hge)
    rw [pow_succ] at h3
    omega
  have hmem : d ∈ subProdsLe (N / z ^ j) (opens X) := mem_subProdsLe _ _
    (fun c hc => (C.hP c (hXP c (List.mem_filter.mp hc).1)).1) d hdD
    ((Nat.le_div_iff_mul_le hzj).mpr (by rw [mul_comm]; exact hwN))
  have hv : 2 ^ (Nat.log2 (N / (z ^ j * d)) + 1) * (z ^ j * d) - 1 = p := by
    rw [pow_window hw0 hwN hpw (by omega) (by omega), Nat.add_sub_cancel]
  refine ⟨?_, ?_⟩
  · unfold cands candsA
    rw [List.mem_filter, List.mem_flatMap, Nat.blt_eq]
    refine ⟨⟨j, List.mem_filter.mpr ⟨List.mem_range.mpr hjlt, ?_⟩, List.mem_map.mpr ⟨d, hmem, hv⟩⟩, hpN'⟩
    rw [Nat.ble_eq]
    exact hzjN
  · unfold dead
    rw [Bool.or_eq_false_iff, Bool.or_eq_false_iff, Bool.or_eq_false_iff, beq_eq_false_iff_ne]
    refine ⟨⟨⟨hpp.ne_zero, not_comp hpp hp2⟩, ?_⟩, ?_⟩
    · by_contra hc
      rw [Bool.not_eq_false, memB_iff] at hc
      exact hpX hc
    · by_contra hc
      rw [Bool.not_eq_false, memB_iff] at hc
      exact hY p hc hp

private theorem extend {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N N' : ℕ}
    (h : St P X Y N) (hN' : N' < 2 * N) (hchk : ∀ v ∈ cands z X N, dead X Y v = false → N' ≤ v) :
    St P X Y N' := by
  refine ⟨h.1, h.2.1, h.2.2.1, fun p hp hpN' => ?_⟩
  by_cases hpN : p < N
  · exact h.2.2.2 p hp hpN
  by_contra hpX
  obtain ⟨hc, hd⟩ := cand_mem C h hp hpN (by omega) hpX
  have := hchk p hc hd
  omega

-- Section 5. The two contradictions.

private theorem up_kill {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N : ℕ}
    (h : St P X Y N) (hchk : upOk X = true) : False := by
  obtain ⟨hXP, hXn, -, -⟩ := h
  simp only [upOk, upOkA, Nat.ble_eq] at hchk
  have hF : X.toFinset ⊆ P := fun x hx => hXP x (List.mem_toFinset.mp hx)
  have h1 := Finset.prod_sdiff hF (f := fun p => p + 1)
  have h2 := Finset.prod_sdiff hF (f := fun p => p)
  rw [succProd_eq hXn] at h1
  rw [prod_eq hXn] at h2
  have hQ : ∏ p ∈ P \ X.toFinset, p ≤ ∏ p ∈ P \ X.toFinset, (p + 1) :=
    Finset.prod_le_prod (fun i _ => Nat.zero_le _) (fun i _ => Nat.le_succ i)
  have hpos : 0 < ∏ p ∈ P \ X.toFinset, (p + 1) := Finset.prod_pos fun p _ => Nat.succ_pos p
  have hSpos : 0 < succProd X := by
    unfold succProd
    exact List.prod_pos (fun a ha => by
      obtain ⟨x, -, rfl⟩ := List.mem_map.mp ha
      exact Nat.succ_pos x)
  have E := C.E
  rw [← h1, ← h2] at E
  have hK' : 0 < K' := lt_of_lt_of_le C.hK0 C.hKK
  have key : 2 ^ (m + 1) * K * ((∏ p ∈ P \ X.toFinset, p) * X.prod) <
      (2 ^ m + 1) * K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X) :=
    calc 2 ^ (m + 1) * K * ((∏ p ∈ P \ X.toFinset, p) * X.prod)
        = 2 ^ m * (K * ((∏ p ∈ P \ X.toFinset, p) * (2 * X.prod))) := by ring
      _ ≤ 2 ^ m * (K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X)) :=
          Nat.mul_le_mul_left _ (Nat.mul_le_mul C.hKK (Nat.mul_le_mul hQ hchk))
      _ < (2 ^ m + 1) * (K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X)) :=
          Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self _) (Nat.mul_pos hK' (Nat.mul_pos hpos hSpos))
      _ = (2 ^ m + 1) * K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X) := by ring
  exact absurd E.symm (Nat.ne_of_lt key)

private theorem balance_q {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') :
    (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) * ∏ p ∈ P, (1 + 1 / (p : ℚ)) = 2 := by
  have hpos : ∀ p ∈ P, 0 < p := fun p hp => (C.hP p hp).1.pos
  have hY : (0 : ℚ) < ∏ p ∈ P, (p : ℚ) := Finset.prod_pos fun p hp => by exact_mod_cast hpos p hp
  have hKq : (0 : ℚ) < K := by exact_mod_cast C.hK0
  have hcast : ((2 : ℚ) ^ m + 1) * K' * ∏ p ∈ P, ((p : ℚ) + 1) = 2 ^ (m + 1) * K * ∏ p ∈ P, (p : ℚ) := by
    have h := congrArg (Nat.cast : ℕ → ℚ) C.E
    push_cast at h
    exact h
  have e : ∏ p ∈ P, (1 + 1 / (p : ℚ)) = (∏ p ∈ P, ((p : ℚ) + 1)) / ∏ p ∈ P, (p : ℚ) := by
    rw [← Finset.prod_div_distrib]
    refine Finset.prod_congr rfl fun p hp => ?_
    have : (0 : ℚ) < p := by exact_mod_cast hpos p hp
    field_simp
  have h2 : (0 : ℚ) < (2 : ℚ) ^ m := by positivity
  rw [e]
  field_simp
  rw [pow_succ] at hcast
  linarith

private theorem weight_list : ∀ X : List ℕ, (∀ x ∈ X, 0 < x) →
    (X.map (fun x : ℕ => 1 + 1 / (x : ℚ))).prod = (succProd X : ℚ) / (X.prod : ℚ)
  | [], _ => by simp [succProd]
  | x :: t, h => by
    have hx : (0 : ℚ) < x := by exact_mod_cast h x List.mem_cons_self
    have ht : (0 : ℚ) < (t.prod : ℚ) := by
      exact_mod_cast List.prod_pos (fun a ha => h a (List.mem_cons_of_mem _ ha))
    have ih := weight_list t (fun a ha => h a (List.mem_cons_of_mem _ ha))
    unfold succProd at ih ⊢
    rw [List.map_cons, List.prod_cons, ih, List.map_cons, List.prod_cons, List.prod_cons]
    push_cast
    field_simp

/-- The leaves `2 ^ k * z ^ j - 1` that are at least `N`: the fibers `j = i, ..., i + J - 1` one by one, the
others together. -/
private theorem zfib {z N : ℕ} (hz : 4 ≤ z) (hN : 5 ≤ N) : ∀ (J i : ℕ) (L : Finset ℕ), 1 ≤ i →
    (∀ q ∈ L, ∃ k j, 1 ≤ k ∧ i ≤ j ∧ q + 1 = 2 ^ k * z ^ j) → (∀ q ∈ L, N ≤ q) →
    ∏ q ∈ L, (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ J * ((z : ℚ) ^ (i + J) / ((z : ℚ) ^ (i + J) - 3))
  | 0, i, L, hi, hL, _ => by
    rw [pow_zero, one_mul, add_zero]
    exact zleaf_bound hz i hi L hL
  | J + 1, i, L, hi, hL, hLN => by
    classical
    have hN5 : (5 : ℚ) ≤ N := by exact_mod_cast hN
    have hT0 : (0 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 3) := div_nonneg (by linarith) (by linarith)
    have hsplit := Finset.prod_filter_mul_prod_filter_not L (fun q => ∃ k, q + 1 = 2 ^ k * z ^ i)
      (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1))
    have h1 : ∏ q ∈ L.filter (fun q => ∃ k, q + 1 = 2 ^ k * z ^ i), (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
        ((N : ℚ) + 1) / ((N : ℚ) - 3) := by
      refine tail_bound _ _ N rfl (by omega) (fun q hq => hLN q (Finset.mem_filter.mp hq).1)
        (fun q hq q' hq' hlt => ?_)
      obtain ⟨k, hk⟩ := (Finset.mem_filter.mp hq).2
      obtain ⟨k', hk'⟩ := (Finset.mem_filter.mp hq').2
      have hzi : 0 < z ^ i := Nat.pos_of_ne_zero (by positivity)
      have hkk : k < k' := by
        by_contra hge
        have := Nat.mul_le_mul_right (z ^ i) (Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hge))
        omega
      have h3 : 2 ^ (k + 1) * z ^ i ≤ 2 ^ k' * z ^ i :=
        Nat.mul_le_mul_right (z ^ i) (Nat.pow_le_pow_right (by norm_num : 0 < 2) hkk)
      have e : 2 ^ (k + 1) * z ^ i = 2 * (2 ^ k * z ^ i) := by ring
      omega
    have h2 := zfib hz hN J (i + 1) (L.filter (fun q => ¬ ∃ k, q + 1 = 2 ^ k * z ^ i)) (by omega)
      (fun q hq => by
        obtain ⟨hqL, hne⟩ := Finset.mem_filter.mp hq
        obtain ⟨k, j, hk, hj, hkj⟩ := hL q hqL
        refine ⟨k, j, hk, ?_, hkj⟩
        by_contra hlt
        have hji : j = i := by omega
        exact hne ⟨k, hji ▸ hkj⟩)
      (fun q hq => hLN q (Finset.mem_filter.mp hq).1)
    have h0 : (0 : ℚ) ≤ ∏ q ∈ L.filter (fun q => ¬ ∃ k, q + 1 = 2 ^ k * z ^ i),
        (((q : ℚ) + 1) / ((q : ℚ) - 1)) := Finset.prod_nonneg fun q hq => by
      have : (5 : ℚ) ≤ q := by exact_mod_cast hN.trans (hLN q (Finset.mem_filter.mp hq).1)
      exact div_nonneg (by linarith) (by linarith)
    rw [← hsplit]
    calc (∏ q ∈ L.filter (fun q => ∃ k, q + 1 = 2 ^ k * z ^ i), (((q : ℚ) + 1) / ((q : ℚ) - 1))) *
          ∏ q ∈ L.filter (fun q => ¬ ∃ k, q + 1 = 2 ^ k * z ^ i), (((q : ℚ) + 1) / ((q : ℚ) - 1))
        ≤ (((N : ℚ) + 1) / ((N : ℚ) - 3)) * ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ J *
            ((z : ℚ) ^ (i + 1 + J) / ((z : ℚ) ^ (i + 1 + J) - 3))) := mul_le_mul h1 h2 h0 hT0
      _ = (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (J + 1) * ((z : ℚ) ^ (i + (J + 1)) / ((z : ℚ) ^ (i + (J + 1)) - 3)) := by
          rw [pow_succ, show i + 1 + J = i + (J + 1) by ring]
          ring

private theorem final_ineq {z S Pi N E J : ℕ} (hz : 4 ≤ z) (hN : 5 ≤ N) (hPi : 0 < Pi)
    (h : (2 ^ 30 + 1) * (z ^ 32 + 1) * S * (N + 1) ^ (E + (J + 1)) * z ^ (J + 1) <
      2 * 2 ^ 30 * z ^ 32 * Pi * (N - 1) ^ E * (N - 3) ^ (J + 1) * (z ^ (J + 1) - 3)) :
    (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((S : ℚ) / Pi) *
      (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ E *
      ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (J + 1) * ((z : ℚ) ^ (J + 1) / ((z : ℚ) ^ (J + 1) - 3))) < 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 3 := ⟨N - 3, by omega⟩
  have hz3 : 3 < z ^ (J + 1) := lt_of_lt_of_le (by omega) (Nat.le_self_pow (by omega) z)
  obtain ⟨w, hw⟩ : ∃ w, z ^ (J + 1) = w + 3 := ⟨z ^ (J + 1) - 3, by omega⟩
  have e1 : k + 3 - 1 = k + 2 := by omega
  have e3 : k + 3 - 3 = k := by omega
  have ew : w + 3 - 3 = w := by omega
  rw [e1, e3, hw, ew] at h
  have hq := (Nat.cast_lt (α := ℚ)).mpr h
  push_cast at hq
  have hk : (0 : ℚ) < k := by exact_mod_cast (by omega : 0 < k)
  have hwq : (0 : ℚ) < w := by exact_mod_cast (by omega : 0 < w)
  have hPiq : (0 : ℚ) < Pi := by exact_mod_cast hPi
  have hzq : (0 : ℚ) < z := by exact_mod_cast (by omega : 0 < z)
  have hk2 : (0 : ℚ) < (k : ℚ) + 2 := by linarith
  have hwz : ((z : ℚ)) ^ (J + 1) = w + 3 := by exact_mod_cast hw
  have e : (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((S : ℚ) / Pi) *
      ((((k + 3 : ℕ) : ℚ) + 1) / (((k + 3 : ℕ) : ℚ) - 1)) ^ E *
      (((((k + 3 : ℕ) : ℚ) + 1) / (((k + 3 : ℕ) : ℚ) - 3)) ^ (J + 1) *
        ((z : ℚ) ^ (J + 1) / ((z : ℚ) ^ (J + 1) - 3))) =
      (((2 : ℚ) ^ 30 + 1) * ((z : ℚ) ^ 32 + 1) * S * ((k : ℚ) + 3 + 1) ^ (E + (J + 1)) * ((w : ℚ) + 3)) /
        (2 ^ 30 * (z : ℚ) ^ 32 * Pi * ((k : ℚ) + 2) ^ E * (k : ℚ) ^ (J + 1) * w) := by
    push_cast
    have e4 : (k : ℚ) + 3 - 1 = k + 2 := by ring
    have e5 : (k : ℚ) + 3 - 3 = k := by ring
    have e6 : (w : ℚ) + 3 - 3 = w := by ring
    rw [hwz, e4, e5, e6, div_pow, div_pow, pow_add]
    field_simp
    ring
  rw [e, div_lt_iff₀ (by positivity)]
  linarith

private theorem low_kill {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N : ℕ}
    (h : St P X Y N) (hchk : lowOk z X N = true) : False := by
  obtain ⟨hXP, hXn, -, hcl⟩ := h
  simp only [lowOk, lowOkA, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at hchk
  obtain ⟨hN5, hnum⟩ := hchk
  have hz4 : 4 ≤ z := by
    have := C.hz5
    omega
  have hz2 : z ≠ 2 := by
    have := C.hz5
    omega
  classical
  obtain ⟨g, hg⟩ := exists_child ({z} : Finset ℕ)
  have hnz : ∀ {c : ℕ}, c ∉ ({z} : Finset ℕ) → c ≠ z := fun h h' => h (Finset.mem_singleton.mpr h')
  have hQP : ∀ q ∈ P.filter (fun p => p ∉ X), q ∈ P := fun q hq => (Finset.mem_filter.mp hq).1
  have hQX : ∀ q ∈ P.filter (fun p => p ∉ X), q ∉ X := fun q hq => (Finset.mem_filter.mp hq).2
  have hQN : ∀ q ∈ P.filter (fun p => p ∉ X), N ≤ q := fun q hq => by
    by_contra hlt
    exact hQX q hq (hcl q (hQP q hq) (by omega))
  have hgp : ∀ p ∈ P, g p ≠ 1 → (g p).Prime ∧ g p ≠ 2 ∧ g p ≠ z ∧ g p ∈ P ∧ 2 * g p ≤ p + 1 :=
    fun p hp h1 => by
      obtain ⟨hc, hc2, hcN⟩ := (hg p).2.2.1 h1
      exact ⟨hc, hc2, hnz hcN, C.s1 _ hc hc2 (hnz hcN) p hp (hg p).1,
        two_mul_le hc hc2 (C.hP p hp).1 (C.hP p hp).2 (hg p).1⟩
  have hg1 : ∀ q ∈ P.filter (fun p => p ∉ X), g q ∈ P.filter (fun p => p ∉ X) → g q ≠ 1 :=
    fun q _ hgq h1 => by
      have := (C.hP _ (hQP _ hgq)).1
      rw [h1] at this
      exact Nat.not_prime_one this
  have hpath := path_bound g (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1)) (P.filter (fun p => p ∉ X)).card
    (P.filter (fun p => p ∉ X)) rfl
    (fun q hq => (C.hP q (hQP q hq)).1.pos)
    (fun q hq hgq => by
      obtain ⟨hc, -, -, -, h2⟩ := hgp q (hQP q hq) (hg1 q hq hgq)
      have := hc.two_le
      omega)
    (fun q hq q' hq' hgq he => by
      obtain ⟨hc, hc2, hcz, -, -⟩ := hgp q (hQP q hq) (hg1 q hq hgq)
      exact C.s3 _ hc hc2 hcz q (hQP q hq) q' (hQP q' hq') (hg q).1 (he ▸ (hg q').1))
    (fun q hq => one_add_le_B (C.hP q (hQP q hq)).1.two_le)
    (fun q hq hgq => by
      obtain ⟨hc, -, -, -, h2⟩ := hgp q (hQP q hq) (hg1 q hq hgq)
      exact B_step hc.two_le h2)
  generalize hRdef : (P.filter (fun p => p ∉ X)).filter (fun q => g q ∉ P.filter (fun p => p ∉ X)) = R at hpath
  have hRQ : ∀ q ∈ R, q ∈ P.filter (fun p => p ∉ X) := fun q hq => by
    rw [← hRdef] at hq
    exact (Finset.mem_filter.mp hq).1
  have hRg : ∀ q ∈ R, g q ∉ P.filter (fun p => p ∉ X) := fun q hq => by
    rw [← hRdef] at hq
    exact (Finset.mem_filter.mp hq).2
  have hRP : ∀ q ∈ R, q ∈ P := fun q hq => hQP q (hRQ q hq)
  have hA : ∀ q ∈ R, g q ≠ 1 → g q ∈ opens X := fun q hq h1 => by
    have hqP := hRP q hq
    obtain ⟨hc, hc2, hcz, hcP, -⟩ := hgp q hqP h1
    have hcX : g q ∈ X := by
      by_contra hcX
      exact hRg q hq (Finset.mem_filter.mpr ⟨hcP, hcX⟩)
    refine mem_opens hcX (fun e => C.hc5 q hqP (e ▸ (hg q).1)) (fun e => C.hc13 q hqP (e ▸ (hg q).1))
      fun x hx hcx => ?_
    exact hQX q (hRQ q hq) ((C.s3 _ hc hc2 hcz q hqP x (hXP x hx) (hg q).1 hcx) ▸ hx)
  have hβN : ∀ q ∈ R, ((q : ℚ) + 1) / ((q : ℚ) - 1) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 1) := fun q hq =>
    B_anti (by omega) (hQN q (hRQ q hq))
  have hβ0 : ∀ q ∈ R, (0 : ℚ) ≤ ((q : ℚ) + 1) / ((q : ℚ) - 1) := fun q hq =>
    B_nonneg (C.hP q (hRP q hq)).1.pos
  have hN5q : (5 : ℚ) ≤ N := by exact_mod_cast hN5
  have hBN1 : (1 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 1) := by
    rw [le_div_iff₀ (by linarith)]
    linarith
  have hcardA : (R.filter (fun q => g q ≠ 1)).card ≤ (opens X).length := by
    refine (Finset.card_le_card_of_injOn g (t := (opens X).toFinset) ?_ ?_).trans (List.toFinset_card_le _)
    · intro q hq
      obtain ⟨hqR, h1⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hq)
      exact Finset.mem_coe.mpr (List.mem_toFinset.mpr (hA q hqR h1))
    · intro q hq q' hq' he
      obtain ⟨hqR, h1⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hq)
      obtain ⟨hqR', -⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hq')
      obtain ⟨hc, hc2, hcz, -, -⟩ := hgp q (hRP q hqR) h1
      exact C.s3 _ hc hc2 hcz q (hRP q hqR) q' (hRP q' hqR') (hg q).1 (he ▸ (hg q').1)
  -- the leaves with z | q + 1, fiber by fiber
  have hprodB : ∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => z ∣ q + 1),
      (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ jOf z N * ((z : ℚ) ^ (1 + jOf z N) / ((z : ℚ) ^ (1 + jOf z N) - 3)) := by
    refine zfib hz4 hN5 (jOf z N) 1 _ le_rfl (fun q hq => ?_)
      (fun q hq => hQN q (hRQ q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1))
    obtain ⟨hq1, hzq⟩ := Finset.mem_filter.mp hq
    obtain ⟨hqR, hg1'⟩ := Finset.mem_filter.mp hq1
    have hqP := hRP q hqR
    refine zleaf_form C.hz hz2 (C.hP q hqP).1 (C.hP q hqP).2 ((hg q).2.1 (not_not.mp hg1')) ?_
    rintro ⟨k, hk⟩
    rw [hk] at hzq
    have := (Nat.prime_dvd_prime_iff_eq C.hz Nat.prime_two).mp (C.hz.dvd_of_dvd_pow hzq)
    exact hz2 this
  have hpow : ∀ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => ¬ z ∣ q + 1), ∃ k, q + 1 = 2 ^ k :=
    fun q hq => by
      obtain ⟨hq1, hzq⟩ := Finset.mem_filter.mp hq
      obtain ⟨-, hg1'⟩ := Finset.mem_filter.mp hq1
      refine two_pow_of_no_odd_prime fun c hc hc2 hcd => ?_
      have := (hg q).2.1 (not_not.mp hg1') c hc hc2 hcd
      rw [Finset.mem_singleton] at this
      exact hzq (this ▸ hcd)
  have hprodC : ∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => ¬ z ∣ q + 1),
      (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 3) := by
    refine tail_bound _ _ N rfl (by omega)
      (fun q hq => hQN q (hRQ q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1))
      (fun q hq q' hq' hlt => ?_)
    obtain ⟨k, hk⟩ := hpow q hq
    obtain ⟨k', hk'⟩ := hpow q' hq'
    have hkk : k < k' := by
      by_contra hge
      have := Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hge)
      omega
    have := Nat.pow_le_pow_right (by norm_num : 0 < 2) (Nat.succ_le_of_lt hkk)
    rw [pow_succ] at this
    omega
  have hprodA : ∏ q ∈ R.filter (fun q => g q ≠ 1), (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length := by
    refine le_trans ?_ (pow_le_pow_right₀ hBN1 hcardA)
    rw [← Finset.prod_const]
    exact Finset.prod_le_prod (fun q hq => hβ0 q (Finset.mem_filter.mp hq).1)
      (fun q hq => hβN q (Finset.mem_filter.mp hq).1)
  have hsplit1 := Finset.prod_filter_mul_prod_filter_not R (fun q => g q ≠ 1)
    (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1))
  have hsplit2 := Finset.prod_filter_mul_prod_filter_not (R.filter (fun q => ¬ g q ≠ 1)) (fun q => z ∣ q + 1)
    (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1))
  have hT0 : (0 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 3) := div_nonneg (by linarith) (by linarith)
  have hB0 : (0 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 1) := le_trans zero_le_one hBN1
  have hz3 : (3 : ℚ) < (z : ℚ) ^ (1 + jOf z N) := by
    have h1 : 3 < z ^ (1 + jOf z N) := lt_of_lt_of_le (by omega) (Nat.le_self_pow (by omega) z)
    exact_mod_cast h1
  have hZ0 : (0 : ℚ) ≤ (z : ℚ) ^ (1 + jOf z N) / ((z : ℚ) ^ (1 + jOf z N) - 3) :=
    div_nonneg (by linarith) (by linarith)
  have hRbound : ∏ q ∈ R, (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
        ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
          ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3))) := by
    rw [← hsplit1, ← hsplit2]
    have hBC : (∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => z ∣ q + 1),
          (((q : ℚ) + 1) / ((q : ℚ) - 1))) *
        ∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => ¬ z ∣ q + 1), (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
        (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
          ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3)) := by
      have h := mul_le_mul hprodB hprodC
        (Finset.prod_nonneg fun q hq => hβ0 q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1)
        (mul_nonneg (pow_nonneg hT0 _) hZ0)
      refine le_trans h (le_of_eq ?_)
      rw [pow_succ, add_comm 1 (jOf z N)]
      ring
    exact mul_le_mul hprodA hBC
      (mul_nonneg
        (Finset.prod_nonneg fun q hq => hβ0 q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1)
        (Finset.prod_nonneg fun q hq => hβ0 q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1))
      (pow_nonneg hB0 _)
  have hXpos : ∀ x ∈ X, 0 < x := fun x hx => (C.hP x (hXP x hx)).1.pos
  have hfil : P.filter (fun p => p ∈ X) = X.toFinset := by
    ext x
    rw [Finset.mem_filter, List.mem_toFinset]
    exact ⟨fun h => h.2, fun h => ⟨hXP x h, h⟩⟩
  have hsplitP := Finset.prod_filter_mul_prod_filter_not P (fun p => p ∈ X) (fun p => 1 + 1 / (p : ℚ))
  rw [hfil, List.prod_toFinset _ hXn, weight_list X hXpos] at hsplitP
  have hbal := balance_q C
  rw [← hsplitP] at hbal
  have hPipos : 0 < X.prod := List.prod_pos hXpos
  have hfin := final_ineq hz4 hN5 hPipos hnum
  have hm30 : (1 : ℚ) / 2 ^ m ≤ 1 / 2 ^ 30 :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) C.hm)
  have hSq : (0 : ℚ) ≤ (succProd X : ℚ) / (X.prod : ℚ) := div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  have hQle := hpath.trans hRbound
  have hQ0 : (0 : ℚ) ≤ ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ)) :=
    Finset.prod_nonneg fun p _ => by positivity
  have hKq0 : (0 : ℚ) ≤ (K' : ℚ) / K := div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  have hzq : (0 : ℚ) < (z : ℚ) := by exact_mod_cast (by omega : 0 < z)
  have hchain : (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) *
      ((succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ))) ≤
      (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((succProd X : ℚ) / (X.prod : ℚ)) *
        (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
        ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
          ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3))) := by
    have h1 : (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) ≤
        (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) :=
      mul_le_mul (by linarith) C.hKq hKq0 (by positivity)
    have h2 : (succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ)) ≤
        (succProd X : ℚ) / (X.prod : ℚ) * ((((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
          ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
            ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3)))) := mul_le_mul_of_nonneg_left hQle hSq
    calc (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) *
        ((succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ)))
        ≤ (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((succProd X : ℚ) / (X.prod : ℚ) *
          ((((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
            ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
              ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3))))) :=
          mul_le_mul h1 h2 (mul_nonneg hSq hQ0) (by positivity)
      _ = _ := by ring
  have hbal' : (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) *
      ((succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ))) = 2 := hbal
  linarith

-- Section 6. The search, run by the kernel.

/-- The search with fuel `f` from the state `X`, `Y`, `N`. `O`, `S`, `Pi` are the open members of `X`, the product of
the `x + 1` and the product of `X`, kept up to date; `l` holds the candidates of the window `[N, 2 * N - 1)` that
are still to be looked at. A step is a contradiction of one of the two kinds, a hole (a state proved in another
evaluation), the next window when `l` has no live member, or a split on the least live member `y` of `l`: with `y`
the closure moves to `y`, without `y` the search goes on in the same window. -/
private def search (z : ℕ) (holes : List (List ℕ × List ℕ × ℕ)) :
    ℕ → List ℕ → List ℕ → ℕ → List ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, _, _, _, _, _, _, _ => false
  | f + 1, X, Y, N, O, S, Pi, l =>
    upOkA Pi S || lowOkA z O S Pi N || holes.any (fun h => h.1 == X && h.2.1 == Y && h.2.2 == N) ||
      match firstLive X Y (l.length + 1) l with
      | none => search z holes f X Y (2 * N - 1) O S Pi (candsA z O (2 * N - 1))
      | some (y, r) =>
        search z holes f (y :: X) Y y (opensCons y X O) ((y + 1) * S) (y * Pi)
            (candsA z (opensCons y X O) y) &&
          search z holes f X (y :: Y) N O S Pi r

private theorem sound {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') (holes : List (List ℕ × List ℕ × ℕ))
    (hh : ∀ X Y N, (X, Y, N) ∈ holes → St P X Y N → False) :
    ∀ (f : ℕ) (X Y : List ℕ) (N : ℕ) (O : List ℕ) (S Pi : ℕ) (l : List ℕ),
      O = opens X → S = succProd X → Pi = X.prod → 1 ≤ N →
      (∀ v ∈ cands z X N, dead X Y v = false → v ∈ l) → (∀ v ∈ l, v ∈ cands z X N) →
      search z holes f X Y N O S Pi l = true → St P X Y N → False
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, _, h, _ => by simp [search] at h
  | f + 1, X, Y, N, O, S, Pi, l, hO, hS, hPi, hN1, hI, hII, h, hs => by
    subst hO hS hPi
    unfold search at h
    rw [Bool.or_eq_true, Bool.or_eq_true, Bool.or_eq_true] at h
    rcases h with ((h | h) | h) | h
    · exact up_kill C hs h
    · exact low_kill C hs h
    · rw [List.any_eq_true] at h
      obtain ⟨⟨hx, hy, hn⟩, hmem, heq⟩ := h
      rw [Bool.and_eq_true, Bool.and_eq_true, beq_iff_eq, beq_iff_eq, beq_iff_eq] at heq
      obtain ⟨⟨rfl, rfl⟩, rfl⟩ := heq
      exact hh _ _ _ hmem hs
    · split at h
      · rename_i hnone
        have hall := firstLive_none X Y _ _ (Nat.lt_succ_self _) hnone
        refine sound C holes hh f X Y (2 * N - 1) _ _ _ _ rfl rfl rfl (by omega) (fun _ hv _ => hv)
          (fun _ hv => hv) h (extend C hs (by omega) fun v hv hd => ?_)
        rw [hall v (hI v hv hd)] at hd
        exact absurd hd (by simp)
      · rename_i y r hsome
        obtain ⟨hymem, hyd, hymin, hrest, hsub⟩ := firstLive_some X Y _ _ y r hsome
        have hylt : y + 1 < 2 * N := by
          have hyc := hII y hymem
          unfold cands candsA at hyc
          have := (List.mem_filter.mp hyc).2
          rwa [Nat.blt_eq] at this
        have hyd' := hyd
        unfold dead at hyd'
        rw [Bool.or_eq_false_iff, Bool.or_eq_false_iff, Bool.or_eq_false_iff, beq_eq_false_iff_ne] at hyd'
        have hyX : y ∉ X := fun hm => by
          rw [(memB_iff y X).mpr hm] at hyd'
          exact absurd hyd'.1.2 (by simp)
        rw [Bool.and_eq_true] at h
        have hs' : St P X Y y := extend C hs (by omega) fun v hv hd => hymin v (hI v hv hd) hd
        have hy1 : 1 ≤ y := Nat.pos_of_ne_zero hyd'.1.1.1
        by_cases hy : y ∈ P
        · have hl : candsA z (opensCons y X (opens X)) y = cands z (y :: X) y := by
            unfold cands
            rw [opens_cons]
          exact sound C holes hh f (y :: X) Y y _ _ _ _ (opens_cons y X).symm rfl rfl hy1
            (fun v hv _ => hl ▸ hv) (fun v hv => hl ▸ hv) h.1 (incl hs' hy hyX)
        · exact sound C holes hh f X (y :: Y) N _ _ _ _ rfl rfl rfl hN1
            (fun v hv hd => hrest v (hI v hv (dead_cons hd).1) (dead_cons hd).1 (dead_cons hd).2)
            (fun v hv => hII v (hsub v hv)) h.2 (excl hs hy)

/-- One evaluation of the search, started at a state with the candidates of its window. -/
private theorem chunk_sound {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') (holes : List (List ℕ × List ℕ × ℕ))
    (hh : ∀ X Y N, (X, Y, N) ∈ holes → St P X Y N → False) (f : ℕ) (X Y : List ℕ) (N : ℕ) (hN : 1 ≤ N)
    (h : search z holes f X Y N (opens X) (succProd X) X.prod (cands z X N) = true) : St P X Y N → False :=
  sound C holes hh f X Y N _ _ _ _ rfl rfl rfl hN (fun _ hv _ => hv) (fun _ hv => hv) h

-- Section 7. The evaluations.

/-- A list of states each refuted on its own gives the holes hypothesis of `chunk_sound`. -/
private theorem holes_ok {P : Finset ℕ} {L : List (List ℕ × List ℕ × ℕ)}
    (h : ∀ t ∈ L, St P t.1 t.2.1 t.2.2 → False) : ∀ X Y N, (X, Y, N) ∈ L → St P X Y N → False :=
  fun X Y N hm => h (X, Y, N) hm





set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem cert0 :
    let X : List ℕ := [3,5,7,13,67,2311]
    search 17 [] 128 X [8191, 4621] 3899 (opens X) (succProd X) X.prod (cands 17 X 3899) = true := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem cert1 :
    let X : List ℕ := [3,5,7,13,67,2311,8191]
    search 17 [] 128 X [16381, 4621] 3899 (opens X) (succProd X) X.prod (cands 17 X 3899) = true := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem cert2 :
    let X : List ℕ := [3,5,7,13,67,2311,8191,16381]
    search 17 [] 128 X [18223, 34303, 4621] 3899 (opens X) (succProd X) X.prod (cands 17 X 3899) = true := by
  decide +kernel

theorem forced (n : ℕ) (h : Erdos1052.IsUnitaryPerfect n)
    (uniq : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=17)
    (he : 32 ≤ n.factorization 17) (hmod : padicValNat 2 n % 4 = 2)
    (hX : ∀ c ∈ ([3,5,7,13,67,2311] : List ℕ), c∣n)
    (h46 : ¬4621∣n)
    (no13 : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → ¬13∣p+1)
    (gap : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → p∉([3,5,7,13,67,2311] : List ℕ) → 3899≤p) (hlarge : 30 ≤ padicValNat 2 n) : 8191∣n ∧ 16381∣n ∧ (18223∣n ∨ 34303∣n) := by
  classical
  have hz : Nat.Prime 17 := by decide
  obtain ⟨hzn,hs⟩ := simple_of_unique_repeated h.2.ne' uniq
  let P := (n.primeFactors.erase 2).filter (fun r => r ∉ ({17} : Finset ℕ))
  obtain ⟨primes,E⟩ := kernel_balance_one h (Nat.mem_primeFactors.mpr ⟨hz,hzn,h.2.ne'⟩) (by decide) hs
  change ∀ p ∈ P, p.Prime ∧ p ≠ 2 at primes
  rw [Nat.factorization_def n Nat.prime_two] at E
  have mem (p : ℕ) (hp : p.Prime) (h2 : p≠2) (hz' : p≠17) (hd : p∣n) : p∈P :=
    Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨h2,Nat.mem_primeFactors.mpr ⟨hp,hd,h.2.ne'⟩⟩,by simpa using hz'⟩
  have den {p} (hp : p∈P) := Nat.dvd_of_mem_primeFactors (Finset.mem_of_mem_erase (Finset.mem_filter.mp hp).1)
  have exc {p} (hp : p∈P) : p≠17 := by simpa using (Finset.mem_filter.mp hp).2
  have hnz : ∀ {c : ℕ}, c ≠ 17 → c ∉ ({17} : Finset ℕ) := fun h h' => h (Finset.mem_singleton.mp h')
  obtain ⟨S1, _, S3, S4, _, S6, _, _⟩ := facts primes (prime_dvd_prime_pow (e := n.factorization 17) hz) E
  have hpow : (17 : ℚ)^32 ≤ (17 : ℚ)^(n.factorization 17) := pow_le_pow_right₀ (by norm_num) (by omega)
  have C : Ctx 17 P (padicValNat 2 n) (17^(n.factorization 17)) (1+17^(n.factorization 17)) := {
    hz := hz
    hz5 := by decide
    hP := primes
    E := E
    hK0 := by positivity
    hKK := by omega
    hKq := by
      push_cast
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      linarith
    s1 := fun c hc h2 h17 p hp hd => S1 c hc h2 (hnz h17) p hp hd
    s3 := fun c hc h2 h17 p hp q hq hd hd' => S3 c hc h2 (hnz h17) p hp q hq hd hd'
    s6 := fun c hc h2 h17 p hp => S6 c hc h2 (hnz h17) p hp
    hc5 := S4 5 (by decide) (by decide) (hnz (by decide)) (five_dvd_two_pow_add_one hmod)
    hc13 := fun p hp => no13 p (primes p hp).1 (primes p hp).2 (exc hp) (den hp)
    hm := by omega }
  have h46P : 4621 ∉ P := fun hp => h46 (den hp)
  have hx0 : ∀ c ∈ ([3,5,7,13,67,2311] : List ℕ), c ∈ P := by
    intro c hc
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hc
    rcases hc with rfl|rfl|rfl|rfl|rfl|rfl <;> first | assumption | exact mem _ (by norm_num) (by decide) (by decide) (hX _ (by decide))
  have hf0 : 8191 ∈ P := by
    by_contra hneg
    apply chunk_sound C [] (by simp) 128 [3,5,7,13,67,2311] [8191, 4621] 3899 (by decide) cert0
    refine ⟨hx0, by decide, ?_, fun p hp hlt => ?_⟩
    · simp only [List.mem_cons,List.mem_nil_iff,or_false,forall_eq_or_imp,forall_eq] 
      tauto
    · by_contra hn
      apply (not_le_of_gt hlt) (gap p (primes p hp).1 (primes p hp).2 (exc hp) (den hp) ?_)
      intro H
      apply hn
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at H ⊢
      tauto
  have hx1 : ∀ c ∈ ([3,5,7,13,67,2311,8191] : List ℕ), c ∈ P := by
    intro c hc
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hc
    rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> first | assumption | exact mem _ (by norm_num) (by decide) (by decide) (hX _ (by decide))
  have hf1 : 16381 ∈ P := by
    by_contra hneg
    apply chunk_sound C [] (by simp) 128 [3,5,7,13,67,2311,8191] [16381, 4621] 3899 (by decide) cert1
    refine ⟨hx1, by decide, ?_, fun p hp hlt => ?_⟩
    · simp only [List.mem_cons,List.mem_nil_iff,or_false,forall_eq_or_imp,forall_eq] 
      tauto
    · by_contra hn
      apply (not_le_of_gt hlt) (gap p (primes p hp).1 (primes p hp).2 (exc hp) (den hp) ?_)
      intro H
      apply hn
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at H ⊢
      tauto
  have hx2 : ∀ c ∈ ([3,5,7,13,67,2311,8191,16381] : List ℕ), c ∈ P := by
    intro c hc
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hc
    rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> first | assumption | exact mem _ (by norm_num) (by decide) (by decide) (hX _ (by decide))
  have hf2 : 18223 ∈ P ∨ 34303 ∈ P := by
    by_contra hneg
    apply chunk_sound C [] (by simp) 128 [3,5,7,13,67,2311,8191,16381] [18223, 34303, 4621] 3899 (by decide) cert2
    refine ⟨hx2, by decide, ?_, fun p hp hlt => ?_⟩
    · simp only [List.mem_cons,List.mem_nil_iff,or_false,forall_eq_or_imp,forall_eq] 
      tauto
    · by_contra hn
      apply (not_le_of_gt hlt) (gap p (primes p hp).1 (primes p hp).2 (exc hp) (den hp) ?_)
      intro H
      apply hn
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at H ⊢
      tauto
  exact ⟨den hf0, den hf1, (hf2).imp (fun h => den h) (fun h => den h)⟩

end OMA.Support34303

/-! The dyadic frontier and its soundness adapt @aroth01's and @cristian-frunze's
search, in the z=11 implementation (#60813) by @ChristFollower873461. For the fixed base
17 we exclude both saturated divisors 5 and 13, use m ≥ 30, as in #100752, which starts at 1451
with the five ordinary primes from @sarrazola's reduction #78946. -/
-- Credit: @PianothShaveck
namespace OMA.Bound34303


open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts path_bound tail_bound exists_child two_mul_le B_step B_anti
  B_nonneg one_add_le_B kernel_balance_one two_pow_of_no_odd_prime five_dvd_two_pow_add_one prime_dvd_prime_pow
  zleaf_form zleaf_bound)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1 (simple_of_unique_repeated)

-- Section 1. The checks, as computable functions on lists of numbers. The repeated prime `z` is a parameter.

/-- The products of the sublists of a list that are at most `N`. -/
private def subProdsLe (N : ℕ) : List ℕ → List ℕ
  | [] => [1]
  | c :: t => subProdsLe N t ++ ((subProdsLe N t).map (fun d => c * d)).filter (fun d => decide (d ≤ N))

/-- Proper divisor witnesses for the composites occurring in the finite search. -/
private def comp (v : ℕ) : Bool :=
  [3,5,7,11,13,17,19,23,31,41,43,47,53,59,71,73,79,83,97,101,157,167,
   179,181,223,229,233,251,257,271,347,379,397,439,613,1069,1117,1429,1471,
   1483,1879,2111,7247,7607].any (fun q => 1 < q && q < v && v % q == 0)

/-- The open members of `X`: not closed, and dividing no `x + 1` with `x` in `X`. -/
private def opens (X : List ℕ) : List ℕ :=
  X.filter (fun c => (c != 5 && c != 13) && X.all (fun x => (x + 1) % c != 0))

/-- The open members of `y :: X` from those of `X`. -/
private def opensCons (y : ℕ) (X O : List ℕ) : List ℕ :=
  (if (y != 5 && y != 13) && (y :: X).all (fun x => (x + 1) % y != 0) then [y] else []) ++
    O.filter (fun c => (y + 1) % c != 0)

/-- The product of the `x + 1`. -/
private def succProd (X : List ℕ) : ℕ := (X.map (fun x => x + 1)).prod

/-- The candidates of the window `[N, 2 * N - 1)`: for `z ^ j ≤ N` and `d` a product of distinct open members of
`X` with `z ^ j * d ≤ N`, the only number `2 ^ i * z ^ j * d - 1` in `[N, 2 * N)`. -/
private def candsA (z : ℕ) (O : List ℕ) (N : ℕ) : List ℕ :=
  (((List.range (Nat.log2 N + 2)).filter (fun j => Nat.ble (z ^ j) N)).flatMap (fun j =>
    (subProdsLe (N / z ^ j) O).map (fun d =>
      2 ^ (Nat.log2 (N / (z ^ j * d)) + 1) * (z ^ j * d) - 1))).filter (fun v => Nat.blt (v + 1) (2 * N))

/-- The candidates of the state `X`. -/
private def cands (z : ℕ) (X : List ℕ) (N : ℕ) : List ℕ := candsA z (opens X) N

/-- Membership in a list, as a computation on numerals. -/
private def memB (v : ℕ) : List ℕ → Bool
  | [] => false
  | x :: t => Nat.beq v x || memB v t

/-- A candidate that needs no attention: zero, certainly not prime, known, or excluded. -/
private def dead (X Y : List ℕ) (v : ℕ) : Bool :=
  v == 0 || comp v || memB v X || memB v Y

/-- The least member of a list, if any. -/
private def minOpt : List ℕ → Option ℕ
  | [] => none
  | v :: t => match minOpt t with
    | none => some v
    | some u => some (min v u)

/-- The least member of `l` that is not dead, with the members of `l` above it (the candidates are looked at in
increasing order, so that the expensive test `comp` is run on few of them). -/
private def firstLive (X Y : List ℕ) : ℕ → List ℕ → Option (ℕ × List ℕ)
  | 0, _ => none
  | f + 1, l => match minOpt l with
    | none => none
    | some v => if dead X Y v then firstLive X Y f (l.filter (fun u => u != v))
      else some (v, l.filter (fun u => u != v))

/-- The weight of `X` alone is already too large. -/
private def upOkA (Pi S : ℕ) : Bool := Nat.ble (2 * Pi) S

/-- The weight of `X` alone is already too large. -/
private def upOk (X : List ℕ) : Bool := upOkA X.prod (succProd X)

/-- The number of `j ≥ 1` with `z ^ j ≤ N`: the fibers `2 ^ k * z ^ j - 1` that are bounded one by one. -/
private def jOf (z N : ℕ) : ℕ := ((List.range (Nat.log2 N + 1)).filter (fun j => Nat.ble (z ^ (j + 1)) N)).length

/-- The weight of `X` together with everything that can still come above `N` is too small. -/
private def lowOkA (z : ℕ) (O : List ℕ) (S Pi N : ℕ) : Bool :=
  Nat.ble 5 N &&
    Nat.blt ((2 ^ 30 + 1) * (z ^ 32 + 1) * S * (N + 1) ^ (O.length + (jOf z N + 1)) * z ^ (jOf z N + 1))
      (2 * 2 ^ 30 * z ^ 32 * Pi * (N - 1) ^ O.length * (N - 3) ^ (jOf z N + 1) * (z ^ (jOf z N + 1) - 3))

/-- The weight of `X` together with everything that can still come above `N` is too small. -/
private def lowOk (z : ℕ) (X : List ℕ) (N : ℕ) : Bool := lowOkA z (opens X) (succProd X) X.prod N

-- Section 2. The setting and the state of the search.

/-- What is known about the set `P` of simple odd primes of `n = 2 ^ m * z ^ e * ∏ P` (`K = z ^ e`, `K' = 1 + z ^ e`,
`32 ≤ e`, `m = 2 mod 4`). -/
private structure Ctx (z : ℕ) (P : Finset ℕ) (m K K' : ℕ) : Prop where
  hz : z.Prime
  hz5 : 5 ≤ z
  hP : ∀ p ∈ P, p.Prime ∧ p ≠ 2
  E : (2 ^ m + 1) * K' * ∏ p ∈ P, (p + 1) = 2 ^ (m + 1) * K * ∏ p ∈ P, p
  hK0 : 0 < K
  hKK : K ≤ K'
  hKq : (K' : ℚ) / K ≤ ((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32
  s1 : ∀ c : ℕ, c.Prime → c ≠ 2 → c ≠ z → ∀ p ∈ P, c ∣ p + 1 → c ∈ P
  s3 : ∀ c : ℕ, c.Prime → c ≠ 2 → c ≠ z → ∀ p ∈ P, ∀ p' ∈ P, c ∣ p + 1 → c ∣ p' + 1 → p = p'
  s6 : ∀ c : ℕ, c.Prime → c ≠ 2 → c ≠ z → ∀ p ∈ P, ¬ c * c ∣ p + 1
  hc13 : ∀ p ∈ P, ¬ 13 ∣ p + 1
  hc5 : ∀ p ∈ P, ¬ 5 ∣ p + 1
  hm : 30 ≤ m

/-- The state: the members of `X` are simple primes, those of `Y` are not, and every simple prime below `N` is
in `X`. -/
private def St (P : Finset ℕ) (X Y : List ℕ) (N : ℕ) : Prop :=
  (∀ x ∈ X, x ∈ P) ∧ X.Nodup ∧ (∀ y ∈ Y, y ∉ P) ∧ ∀ p ∈ P, p < N → p ∈ X

private theorem incl {P : Finset ℕ} {X Y : List ℕ} {N y : ℕ} (h : St P X Y N) (hy : y ∈ P) (hyX : y ∉ X) :
    St P (y :: X) Y N := by
  obtain ⟨hXP, hXn, hY, hcl⟩ := h
  refine ⟨fun x hx => ?_, List.nodup_cons.mpr ⟨hyX, hXn⟩, hY, fun p hp hpN => List.mem_cons_of_mem _ (hcl p hp hpN)⟩
  rcases List.mem_cons.mp hx with rfl | hx
  · exact hy
  · exact hXP x hx

private theorem excl {P : Finset ℕ} {X Y : List ℕ} {N y : ℕ} (h : St P X Y N) (hy : y ∉ P) : St P X (y :: Y) N := by
  obtain ⟨hXP, hXn, hY, hcl⟩ := h
  refine ⟨hXP, hXn, fun x hx => ?_, hcl⟩
  rcases List.mem_cons.mp hx with rfl | hx
  · exact hy
  · exact hY x hx

-- Section 3. Elementary lemmas.

private theorem mem_subProdsLe (N : ℕ) : ∀ (l : List ℕ), (∀ c ∈ l, c.Prime) → ∀ d : ℕ, d ∣ l.prod → d ≤ N →
    d ∈ subProdsLe N l
  | [], _, d, hd, _ => by
    rw [List.prod_nil, Nat.dvd_one] at hd
    rw [hd]
    exact List.mem_singleton.mpr rfl
  | c :: t, hl, d, hd, hdN => by
    have hc : c.Prime := hl c List.mem_cons_self
    have ht : ∀ x ∈ t, x.Prime := fun x hx => hl x (List.mem_cons_of_mem _ hx)
    rw [List.prod_cons] at hd
    unfold subProdsLe
    rw [List.mem_append, List.mem_filter, List.mem_map]
    by_cases hcd : c ∣ d
    · obtain ⟨d', rfl⟩ := hcd
      have hd'N : d' ≤ N := (Nat.le_mul_of_pos_left d' hc.pos).trans hdN
      exact Or.inr ⟨⟨d', mem_subProdsLe N t ht d' (Nat.dvd_of_mul_dvd_mul_left hc.pos hd) hd'N, rfl⟩,
        decide_eq_true hdN⟩
    · have hcop : Nat.Coprime d c := ((Nat.Prime.coprime_iff_not_dvd hc).mpr hcd).symm
      rw [mul_comm] at hd
      exact Or.inl (mem_subProdsLe N t ht d (Nat.Coprime.dvd_of_dvd_mul_right hcop hd) hdN)

private theorem not_comp {p : ℕ} (hp : p.Prime) (_hp2 : p ≠ 2) : comp p = false := by
  unfold comp
  apply List.any_eq_false.mpr
  intro q _ h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  rcases (Nat.dvd_prime hp).mp (Nat.dvd_of_mod_eq_zero h.2) with he | he <;> omega

private theorem minOpt_none : ∀ l : List ℕ, minOpt l = none → l = []
  | [], _ => rfl
  | v :: t, h => by
    unfold minOpt at h
    split at h <;> exact absurd h (by simp)

private theorem minOpt_some : ∀ (l : List ℕ) (y : ℕ), minOpt l = some y → y ∈ l ∧ ∀ v ∈ l, y ≤ v
  | [], y, h => by simp [minOpt] at h
  | v :: t, y, h => by
    unfold minOpt at h
    split at h
    · rename_i hn
      have ht := minOpt_none t hn
      rw [Option.some.injEq] at h
      subst h
      subst ht
      exact ⟨List.mem_cons_self, fun w hw => by rw [List.mem_singleton.mp hw]⟩
    · rename_i u hu
      obtain ⟨hut, hmin⟩ := minOpt_some t u hu
      rw [Option.some.injEq] at h
      subst h
      refine ⟨?_, fun w hw => ?_⟩
      · rcases Nat.le_total v u with hvu | huv
        · rw [Nat.min_eq_left hvu]
          exact List.mem_cons_self
        · rw [Nat.min_eq_right huv]
          exact List.mem_cons_of_mem _ hut
      · rcases List.mem_cons.mp hw with rfl | hw
        · exact Nat.min_le_left _ _
        · exact (Nat.min_le_right _ _).trans (hmin w hw)

private theorem memB_iff (v : ℕ) : ∀ l : List ℕ, memB v l = true ↔ v ∈ l
  | [] => by simp [memB]
  | x :: t => by
    unfold memB
    rw [Bool.or_eq_true, memB_iff v t, List.mem_cons]
    constructor
    · rintro (h | h)
      · exact Or.inl (Nat.eq_of_beq_eq_true h)
      · exact Or.inr h
    · rintro (h | h)
      · exact Or.inl (h ▸ Nat.beq_refl v)
      · exact Or.inr h

private theorem dead_cons {X Y : List ℕ} {y v : ℕ} (h : dead X (y :: Y) v = false) : dead X Y v = false ∧ v ≠ y := by
  unfold dead at h ⊢
  rw [Bool.or_eq_false_iff, Bool.or_eq_false_iff, Bool.or_eq_false_iff] at h ⊢
  have h2 : ¬ v ∈ y :: Y := fun hm => by
    rw [(memB_iff v (y :: Y)).mpr hm] at h
    exact absurd h.2 (by simp)
  refine ⟨⟨h.1, ?_⟩, fun hvy => h2 (hvy ▸ List.mem_cons_self)⟩
  by_contra hc
  rw [Bool.not_eq_false, memB_iff] at hc
  exact h2 (List.mem_cons_of_mem _ hc)

private theorem firstLive_some (X Y : List ℕ) : ∀ (f : ℕ) (l : List ℕ) (y : ℕ) (r : List ℕ),
    firstLive X Y f l = some (y, r) →
    y ∈ l ∧ dead X Y y = false ∧ (∀ v ∈ l, dead X Y v = false → y ≤ v) ∧
      (∀ v ∈ l, dead X Y v = false → v ≠ y → v ∈ r) ∧ ∀ v ∈ r, v ∈ l
  | 0, _, _, _, h => by simp [firstLive] at h
  | f + 1, l, y, r, h => by
    unfold firstLive at h
    split at h
    · exact absurd h (by simp)
    · rename_i v hv
      obtain ⟨hvl, hvmin⟩ := minOpt_some l v hv
      split_ifs at h with hd
      · obtain ⟨hy, hyd, hymin, hrest, hsub⟩ := firstLive_some X Y f _ y r h
        have hne : ∀ w ∈ l, dead X Y w = false → (w != v) = true := fun w _ hwd => by
          rw [bne_iff_ne]
          rintro rfl
          rw [hd] at hwd
          exact absurd hwd (by simp)
        exact ⟨(List.mem_filter.mp hy).1, hyd,
          fun w hw hwd => hymin w (List.mem_filter.mpr ⟨hw, hne w hw hwd⟩) hwd,
          fun w hw hwd hwy => hrest w (List.mem_filter.mpr ⟨hw, hne w hw hwd⟩) hwd hwy,
          fun w hw => (List.mem_filter.mp (hsub w hw)).1⟩
      · rw [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        exact ⟨hvl, by simpa using hd, fun w hw _ => hvmin w hw,
          fun w hw _ hwy => List.mem_filter.mpr ⟨hw, by rw [bne_iff_ne]; exact hwy⟩,
          fun w hw => (List.mem_filter.mp hw).1⟩

private theorem firstLive_none (X Y : List ℕ) : ∀ (f : ℕ) (l : List ℕ), l.length < f → firstLive X Y f l = none →
    ∀ v ∈ l, dead X Y v = true
  | 0, _, hf, _ => absurd hf (Nat.not_lt_zero _)
  | f + 1, l, hf, h => by
    unfold firstLive at h
    split at h
    · rename_i hn
      rw [minOpt_none l hn]
      intro v hv
      exact absurd hv List.not_mem_nil
    · rename_i v hv
      obtain ⟨hvl, -⟩ := minOpt_some l v hv
      split_ifs at h with hd
      · have hlen : (l.filter (fun u => u != v)).length < l.length :=
          List.length_filter_lt_length_iff_exists.mpr ⟨v, hvl, by simp⟩
        have ih := firstLive_none X Y f _ (by omega) h
        intro w hw
        by_cases hwv : w = v
        · rw [hwv]
          exact hd
        · exact ih w (List.mem_filter.mpr ⟨hw, by rw [bne_iff_ne]; exact hwv⟩)

private theorem dvd_of_primes {d D : ℕ} (hsq : ∀ c : ℕ, c.Prime → ¬ c * c ∣ d)
    (h : ∀ c : ℕ, c.Prime → c ∣ d → c ∣ D) : d ∣ D := by
  refine (Nat.dvd_iff_prime_pow_dvd_dvd D d).mpr fun c k hc hck => ?_
  rcases k with _ | _ | k
  · rw [pow_zero]
    exact one_dvd _
  · rw [zero_add, pow_one] at hck ⊢
    exact h c hc hck
  · exact absurd ((Dvd.intro (c ^ k) (by ring) : c * c ∣ c ^ (k + 1 + 1)).trans hck) (hsq c hc)

private theorem mem_opens {X : List ℕ} {c : ℕ} (hc : c ∈ X) (h5 : c ≠ 5) (h13 : c ≠ 13)
    (h : ∀ x ∈ X, ¬ c ∣ x + 1) : c ∈ opens X := by
  refine List.mem_filter.mpr ⟨hc, ?_⟩
  simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, List.all_eq_true]
  exact ⟨⟨h5,h13⟩, fun x hx hmod => h x hx (Nat.dvd_of_mod_eq_zero hmod)⟩

private theorem opens_cons (y : ℕ) (X : List ℕ) : opens (y :: X) = opensCons y X (opens X) := by
  unfold opens opensCons
  rw [List.filter_cons, List.filter_filter]
  have hrest : List.filter (fun c => (c != 5 && c != 13) && (y :: X).all (fun x => (x + 1) % c != 0)) X =
      List.filter (fun c => ((y + 1) % c != 0) && ((c != 5 && c != 13) && X.all (fun x => (x + 1) % c != 0))) X := by
    refine List.filter_congr fun c _ => ?_
    rw [List.all_cons]
    cases ((y + 1) % c != 0) <;> simp
  rw [hrest]
  split_ifs <;> rfl

private theorem succProd_eq {X : List ℕ} (hn : X.Nodup) : ∏ x ∈ X.toFinset, (x + 1) = succProd X :=
  List.prod_toFinset _ hn

private theorem prod_eq {X : List ℕ} (hn : X.Nodup) : ∏ x ∈ X.toFinset, x = X.prod := by
  rw [List.prod_toFinset _ hn, List.map_id']

/-- The only `2 ^ i * w` in `(N, 2 * N)` is the one given by the binary logarithm of `N / w`. -/
private theorem pow_window {N w i t : ℕ} (hw : 0 < w) (hwN : w ≤ N) (ht : t = 2 ^ i * w) (h1 : N < t) (h2 : t < 2 * N) :
    2 ^ (Nat.log2 (N / w) + 1) * w = t := by
  have hq0 : N / w ≠ 0 := Nat.pos_iff_ne_zero.mp (Nat.div_pos hwN hw)
  have hk1 : 2 ^ Nat.log2 (N / w) * w ≤ N :=
    (Nat.mul_le_mul_right _ (Nat.log2_self_le hq0)).trans (Nat.div_mul_le_self _ _)
  have hk2 : N < 2 ^ (Nat.log2 (N / w) + 1) * w := (Nat.div_lt_iff_lt_mul hw).mp Nat.lt_log2_self
  have hgt : Nat.log2 (N / w) < i := by
    by_contra hle
    have h3 := Nat.mul_le_mul_right w (Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hle))
    omega
  have hlt : i < Nat.log2 (N / w) + 2 := by
    by_contra hge
    have h3 := Nat.mul_le_mul_right w (Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hge))
    have e : 2 ^ (Nat.log2 (N / w) + 2) * w = 2 * (2 ^ (Nat.log2 (N / w) + 1) * w) := by ring
    omega
  have hi : i = Nat.log2 (N / w) + 1 := by omega
  rw [ht, hi]

-- Section 4. The window lemma: a simple prime of the window `[N, 2 * N - 1)` outside `X` is a candidate.

private theorem cand_mem {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N : ℕ} (h : St P X Y N)
    {p : ℕ} (hp : p ∈ P) (hpN : ¬ p < N) (hpN' : p + 1 < 2 * N) (hpX : p ∉ X) :
    p ∈ cands z X N ∧ dead X Y p = false := by
  obtain ⟨hXP, hXn, hY, hcl⟩ := h
  have hpp := (C.hP p hp).1
  have hp2 := (C.hP p hp).2
  have hz1 : z ≠ 1 := by
    have := C.hz5
    omega
  have hpodd : p % 2 = 1 := by
    rcases hpp.eq_two_or_odd with h2 | h2
    · exact absurd h2 hp2
    · exact h2
  obtain ⟨i, u, hu, hiu⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := p + 1) (by omega) 2 (by norm_num)
  have hu0 : u ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hiu
    omega
  obtain ⟨j, d, hd, hjd⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n := u) hu0 z hz1
  have hdvd : d ∣ p + 1 := ⟨2 ^ i * z ^ j, by rw [hiu, hjd]; ring⟩
  have hprime : ∀ c : ℕ, c.Prime → c ∣ d → c ≠ 2 ∧ c ≠ z := fun c _ hcd =>
    ⟨fun h2 => hu (by rw [hjd]; exact (h2 ▸ hcd).mul_left _), fun hz => hd (hz ▸ hcd)⟩
  have hopen : ∀ c : ℕ, c.Prime → c ∣ d → c ∈ opens X := fun c hc hcd => by
    obtain ⟨hc2, hcz⟩ := hprime c hc hcd
    have hcp : c ∣ p + 1 := hcd.trans hdvd
    have hcP : c ∈ P := C.s1 c hc hc2 hcz p hp hcp
    have h2c := two_mul_le hc hc2 hpp hp2 hcp
    have hcX : c ∈ X := hcl c hcP (by omega)
    refine mem_opens hcX (fun e => C.hc5 p hp (e ▸ hcp)) (fun e => C.hc13 p hp (e ▸ hcp)) fun x hx hcx => ?_
    exact hpX ((C.s3 c hc hc2 hcz p hp x (hXP x hx) hcp hcx) ▸ hx)
  have hdD : d ∣ (opens X).prod := dvd_of_primes
    (fun c hc hcc => by
      obtain ⟨hc2, hcz⟩ := hprime c hc ((Dvd.intro c rfl : c ∣ c * c).trans hcc)
      exact C.s6 c hc hc2 hcz p hp (hcc.trans hdvd))
    (fun c hc hcd => List.dvd_prod (hopen c hc hcd))
  have hjdvd : z ^ j ∣ p + 1 := ⟨2 ^ i * d, by rw [hiu, hjd]; ring⟩
  have hi1 : 1 ≤ i := by
    by_contra hi
    have hi0 : i = 0 := by omega
    rw [hi0, pow_zero, one_mul] at hiu
    exact hu ⟨(p + 1) / 2, by omega⟩
  have hw0 : 0 < z ^ j * d := Nat.pos_of_ne_zero (by rw [← hjd]; exact hu0)
  have hpw : p + 1 = 2 ^ i * (z ^ j * d) := by rw [hiu, hjd]
  have hwN : z ^ j * d ≤ N := by
    by_contra hNw
    have h2 : 2 ^ 1 * (z ^ j * d) ≤ 2 ^ i * (z ^ j * d) :=
      Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) hi1)
    omega
  have hzj : 0 < z ^ j := Nat.pos_of_ne_zero (by
    intro h0
    rw [h0, zero_mul] at hw0
    exact absurd hw0 (lt_irrefl 0))
  have hd0 : 0 < d := Nat.pos_of_ne_zero (by
    rintro rfl
    rw [mul_zero] at hw0
    exact absurd hw0 (lt_irrefl 0))
  have hzjN : z ^ j ≤ N := (Nat.le_mul_of_pos_right _ hd0).trans hwN
  have hjlt : j < Nat.log2 N + 2 := by
    have h1 : 2 ^ j ≤ z ^ j := Nat.pow_le_pow_left (by have := C.hz5; omega) j
    have h2 : N < 2 ^ (Nat.log2 N + 1) := Nat.lt_log2_self
    by_contra hge
    have h3 : 2 ^ (Nat.log2 N + 2) ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (not_lt.mp hge)
    rw [pow_succ] at h3
    omega
  have hmem : d ∈ subProdsLe (N / z ^ j) (opens X) := mem_subProdsLe _ _
    (fun c hc => (C.hP c (hXP c (List.mem_filter.mp hc).1)).1) d hdD
    ((Nat.le_div_iff_mul_le hzj).mpr (by rw [mul_comm]; exact hwN))
  have hv : 2 ^ (Nat.log2 (N / (z ^ j * d)) + 1) * (z ^ j * d) - 1 = p := by
    rw [pow_window hw0 hwN hpw (by omega) (by omega), Nat.add_sub_cancel]
  refine ⟨?_, ?_⟩
  · unfold cands candsA
    rw [List.mem_filter, List.mem_flatMap, Nat.blt_eq]
    refine ⟨⟨j, List.mem_filter.mpr ⟨List.mem_range.mpr hjlt, ?_⟩, List.mem_map.mpr ⟨d, hmem, hv⟩⟩, hpN'⟩
    rw [Nat.ble_eq]
    exact hzjN
  · unfold dead
    rw [Bool.or_eq_false_iff, Bool.or_eq_false_iff, Bool.or_eq_false_iff, beq_eq_false_iff_ne]
    refine ⟨⟨⟨hpp.ne_zero, not_comp hpp hp2⟩, ?_⟩, ?_⟩
    · by_contra hc
      rw [Bool.not_eq_false, memB_iff] at hc
      exact hpX hc
    · by_contra hc
      rw [Bool.not_eq_false, memB_iff] at hc
      exact hY p hc hp

private theorem extend {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N N' : ℕ}
    (h : St P X Y N) (hN' : N' < 2 * N) (hchk : ∀ v ∈ cands z X N, dead X Y v = false → N' ≤ v) :
    St P X Y N' := by
  refine ⟨h.1, h.2.1, h.2.2.1, fun p hp hpN' => ?_⟩
  by_cases hpN : p < N
  · exact h.2.2.2 p hp hpN
  by_contra hpX
  obtain ⟨hc, hd⟩ := cand_mem C h hp hpN (by omega) hpX
  have := hchk p hc hd
  omega

-- Section 5. The two contradictions.

private theorem up_kill {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N : ℕ}
    (h : St P X Y N) (hchk : upOk X = true) : False := by
  obtain ⟨hXP, hXn, -, -⟩ := h
  simp only [upOk, upOkA, Nat.ble_eq] at hchk
  have hF : X.toFinset ⊆ P := fun x hx => hXP x (List.mem_toFinset.mp hx)
  have h1 := Finset.prod_sdiff hF (f := fun p => p + 1)
  have h2 := Finset.prod_sdiff hF (f := fun p => p)
  rw [succProd_eq hXn] at h1
  rw [prod_eq hXn] at h2
  have hQ : ∏ p ∈ P \ X.toFinset, p ≤ ∏ p ∈ P \ X.toFinset, (p + 1) :=
    Finset.prod_le_prod (fun i _ => Nat.zero_le _) (fun i _ => Nat.le_succ i)
  have hpos : 0 < ∏ p ∈ P \ X.toFinset, (p + 1) := Finset.prod_pos fun p _ => Nat.succ_pos p
  have hSpos : 0 < succProd X := by
    unfold succProd
    exact List.prod_pos (fun a ha => by
      obtain ⟨x, -, rfl⟩ := List.mem_map.mp ha
      exact Nat.succ_pos x)
  have E := C.E
  rw [← h1, ← h2] at E
  have hK' : 0 < K' := lt_of_lt_of_le C.hK0 C.hKK
  have key : 2 ^ (m + 1) * K * ((∏ p ∈ P \ X.toFinset, p) * X.prod) <
      (2 ^ m + 1) * K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X) :=
    calc 2 ^ (m + 1) * K * ((∏ p ∈ P \ X.toFinset, p) * X.prod)
        = 2 ^ m * (K * ((∏ p ∈ P \ X.toFinset, p) * (2 * X.prod))) := by ring
      _ ≤ 2 ^ m * (K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X)) :=
          Nat.mul_le_mul_left _ (Nat.mul_le_mul C.hKK (Nat.mul_le_mul hQ hchk))
      _ < (2 ^ m + 1) * (K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X)) :=
          Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self _) (Nat.mul_pos hK' (Nat.mul_pos hpos hSpos))
      _ = (2 ^ m + 1) * K' * ((∏ p ∈ P \ X.toFinset, (p + 1)) * succProd X) := by ring
  exact absurd E.symm (Nat.ne_of_lt key)

private theorem balance_q {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') :
    (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) * ∏ p ∈ P, (1 + 1 / (p : ℚ)) = 2 := by
  have hpos : ∀ p ∈ P, 0 < p := fun p hp => (C.hP p hp).1.pos
  have hY : (0 : ℚ) < ∏ p ∈ P, (p : ℚ) := Finset.prod_pos fun p hp => by exact_mod_cast hpos p hp
  have hKq : (0 : ℚ) < K := by exact_mod_cast C.hK0
  have hcast : ((2 : ℚ) ^ m + 1) * K' * ∏ p ∈ P, ((p : ℚ) + 1) = 2 ^ (m + 1) * K * ∏ p ∈ P, (p : ℚ) := by
    have h := congrArg (Nat.cast : ℕ → ℚ) C.E
    push_cast at h
    exact h
  have e : ∏ p ∈ P, (1 + 1 / (p : ℚ)) = (∏ p ∈ P, ((p : ℚ) + 1)) / ∏ p ∈ P, (p : ℚ) := by
    rw [← Finset.prod_div_distrib]
    refine Finset.prod_congr rfl fun p hp => ?_
    have : (0 : ℚ) < p := by exact_mod_cast hpos p hp
    field_simp
  have h2 : (0 : ℚ) < (2 : ℚ) ^ m := by positivity
  rw [e]
  field_simp
  rw [pow_succ] at hcast
  linarith

private theorem weight_list : ∀ X : List ℕ, (∀ x ∈ X, 0 < x) →
    (X.map (fun x : ℕ => 1 + 1 / (x : ℚ))).prod = (succProd X : ℚ) / (X.prod : ℚ)
  | [], _ => by simp [succProd]
  | x :: t, h => by
    have hx : (0 : ℚ) < x := by exact_mod_cast h x List.mem_cons_self
    have ht : (0 : ℚ) < (t.prod : ℚ) := by
      exact_mod_cast List.prod_pos (fun a ha => h a (List.mem_cons_of_mem _ ha))
    have ih := weight_list t (fun a ha => h a (List.mem_cons_of_mem _ ha))
    unfold succProd at ih ⊢
    rw [List.map_cons, List.prod_cons, ih, List.map_cons, List.prod_cons, List.prod_cons]
    push_cast
    field_simp

/-- The leaves `2 ^ k * z ^ j - 1` that are at least `N`: the fibers `j = i, ..., i + J - 1` one by one, the
others together. -/
private theorem zfib {z N : ℕ} (hz : 4 ≤ z) (hN : 5 ≤ N) : ∀ (J i : ℕ) (L : Finset ℕ), 1 ≤ i →
    (∀ q ∈ L, ∃ k j, 1 ≤ k ∧ i ≤ j ∧ q + 1 = 2 ^ k * z ^ j) → (∀ q ∈ L, N ≤ q) →
    ∏ q ∈ L, (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ J * ((z : ℚ) ^ (i + J) / ((z : ℚ) ^ (i + J) - 3))
  | 0, i, L, hi, hL, _ => by
    rw [pow_zero, one_mul, add_zero]
    exact zleaf_bound hz i hi L hL
  | J + 1, i, L, hi, hL, hLN => by
    classical
    have hN5 : (5 : ℚ) ≤ N := by exact_mod_cast hN
    have hT0 : (0 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 3) := div_nonneg (by linarith) (by linarith)
    have hsplit := Finset.prod_filter_mul_prod_filter_not L (fun q => ∃ k, q + 1 = 2 ^ k * z ^ i)
      (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1))
    have h1 : ∏ q ∈ L.filter (fun q => ∃ k, q + 1 = 2 ^ k * z ^ i), (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
        ((N : ℚ) + 1) / ((N : ℚ) - 3) := by
      refine tail_bound _ _ N rfl (by omega) (fun q hq => hLN q (Finset.mem_filter.mp hq).1)
        (fun q hq q' hq' hlt => ?_)
      obtain ⟨k, hk⟩ := (Finset.mem_filter.mp hq).2
      obtain ⟨k', hk'⟩ := (Finset.mem_filter.mp hq').2
      have hzi : 0 < z ^ i := Nat.pos_of_ne_zero (by positivity)
      have hkk : k < k' := by
        by_contra hge
        have := Nat.mul_le_mul_right (z ^ i) (Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hge))
        omega
      have h3 : 2 ^ (k + 1) * z ^ i ≤ 2 ^ k' * z ^ i :=
        Nat.mul_le_mul_right (z ^ i) (Nat.pow_le_pow_right (by norm_num : 0 < 2) hkk)
      have e : 2 ^ (k + 1) * z ^ i = 2 * (2 ^ k * z ^ i) := by ring
      omega
    have h2 := zfib hz hN J (i + 1) (L.filter (fun q => ¬ ∃ k, q + 1 = 2 ^ k * z ^ i)) (by omega)
      (fun q hq => by
        obtain ⟨hqL, hne⟩ := Finset.mem_filter.mp hq
        obtain ⟨k, j, hk, hj, hkj⟩ := hL q hqL
        refine ⟨k, j, hk, ?_, hkj⟩
        by_contra hlt
        have hji : j = i := by omega
        exact hne ⟨k, hji ▸ hkj⟩)
      (fun q hq => hLN q (Finset.mem_filter.mp hq).1)
    have h0 : (0 : ℚ) ≤ ∏ q ∈ L.filter (fun q => ¬ ∃ k, q + 1 = 2 ^ k * z ^ i),
        (((q : ℚ) + 1) / ((q : ℚ) - 1)) := Finset.prod_nonneg fun q hq => by
      have : (5 : ℚ) ≤ q := by exact_mod_cast hN.trans (hLN q (Finset.mem_filter.mp hq).1)
      exact div_nonneg (by linarith) (by linarith)
    rw [← hsplit]
    calc (∏ q ∈ L.filter (fun q => ∃ k, q + 1 = 2 ^ k * z ^ i), (((q : ℚ) + 1) / ((q : ℚ) - 1))) *
          ∏ q ∈ L.filter (fun q => ¬ ∃ k, q + 1 = 2 ^ k * z ^ i), (((q : ℚ) + 1) / ((q : ℚ) - 1))
        ≤ (((N : ℚ) + 1) / ((N : ℚ) - 3)) * ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ J *
            ((z : ℚ) ^ (i + 1 + J) / ((z : ℚ) ^ (i + 1 + J) - 3))) := mul_le_mul h1 h2 h0 hT0
      _ = (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (J + 1) * ((z : ℚ) ^ (i + (J + 1)) / ((z : ℚ) ^ (i + (J + 1)) - 3)) := by
          rw [pow_succ, show i + 1 + J = i + (J + 1) by ring]
          ring

private theorem final_ineq {z S Pi N E J : ℕ} (hz : 4 ≤ z) (hN : 5 ≤ N) (hPi : 0 < Pi)
    (h : (2 ^ 30 + 1) * (z ^ 32 + 1) * S * (N + 1) ^ (E + (J + 1)) * z ^ (J + 1) <
      2 * 2 ^ 30 * z ^ 32 * Pi * (N - 1) ^ E * (N - 3) ^ (J + 1) * (z ^ (J + 1) - 3)) :
    (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((S : ℚ) / Pi) *
      (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ E *
      ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (J + 1) * ((z : ℚ) ^ (J + 1) / ((z : ℚ) ^ (J + 1) - 3))) < 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 3 := ⟨N - 3, by omega⟩
  have hz3 : 3 < z ^ (J + 1) := lt_of_lt_of_le (by omega) (Nat.le_self_pow (by omega) z)
  obtain ⟨w, hw⟩ : ∃ w, z ^ (J + 1) = w + 3 := ⟨z ^ (J + 1) - 3, by omega⟩
  have e1 : k + 3 - 1 = k + 2 := by omega
  have e3 : k + 3 - 3 = k := by omega
  have ew : w + 3 - 3 = w := by omega
  rw [e1, e3, hw, ew] at h
  have hq := (Nat.cast_lt (α := ℚ)).mpr h
  push_cast at hq
  have hk : (0 : ℚ) < k := by exact_mod_cast (by omega : 0 < k)
  have hwq : (0 : ℚ) < w := by exact_mod_cast (by omega : 0 < w)
  have hPiq : (0 : ℚ) < Pi := by exact_mod_cast hPi
  have hzq : (0 : ℚ) < z := by exact_mod_cast (by omega : 0 < z)
  have hk2 : (0 : ℚ) < (k : ℚ) + 2 := by linarith
  have hwz : ((z : ℚ)) ^ (J + 1) = w + 3 := by exact_mod_cast hw
  have e : (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((S : ℚ) / Pi) *
      ((((k + 3 : ℕ) : ℚ) + 1) / (((k + 3 : ℕ) : ℚ) - 1)) ^ E *
      (((((k + 3 : ℕ) : ℚ) + 1) / (((k + 3 : ℕ) : ℚ) - 3)) ^ (J + 1) *
        ((z : ℚ) ^ (J + 1) / ((z : ℚ) ^ (J + 1) - 3))) =
      (((2 : ℚ) ^ 30 + 1) * ((z : ℚ) ^ 32 + 1) * S * ((k : ℚ) + 3 + 1) ^ (E + (J + 1)) * ((w : ℚ) + 3)) /
        (2 ^ 30 * (z : ℚ) ^ 32 * Pi * ((k : ℚ) + 2) ^ E * (k : ℚ) ^ (J + 1) * w) := by
    push_cast
    have e4 : (k : ℚ) + 3 - 1 = k + 2 := by ring
    have e5 : (k : ℚ) + 3 - 3 = k := by ring
    have e6 : (w : ℚ) + 3 - 3 = w := by ring
    rw [hwz, e4, e5, e6, div_pow, div_pow, pow_add]
    field_simp
    ring
  rw [e, div_lt_iff₀ (by positivity)]
  linarith

private theorem low_kill {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') {X Y : List ℕ} {N : ℕ}
    (h : St P X Y N) (hchk : lowOk z X N = true) : False := by
  obtain ⟨hXP, hXn, -, hcl⟩ := h
  simp only [lowOk, lowOkA, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at hchk
  obtain ⟨hN5, hnum⟩ := hchk
  have hz4 : 4 ≤ z := by
    have := C.hz5
    omega
  have hz2 : z ≠ 2 := by
    have := C.hz5
    omega
  classical
  obtain ⟨g, hg⟩ := exists_child ({z} : Finset ℕ)
  have hnz : ∀ {c : ℕ}, c ∉ ({z} : Finset ℕ) → c ≠ z := fun h h' => h (Finset.mem_singleton.mpr h')
  have hQP : ∀ q ∈ P.filter (fun p => p ∉ X), q ∈ P := fun q hq => (Finset.mem_filter.mp hq).1
  have hQX : ∀ q ∈ P.filter (fun p => p ∉ X), q ∉ X := fun q hq => (Finset.mem_filter.mp hq).2
  have hQN : ∀ q ∈ P.filter (fun p => p ∉ X), N ≤ q := fun q hq => by
    by_contra hlt
    exact hQX q hq (hcl q (hQP q hq) (by omega))
  have hgp : ∀ p ∈ P, g p ≠ 1 → (g p).Prime ∧ g p ≠ 2 ∧ g p ≠ z ∧ g p ∈ P ∧ 2 * g p ≤ p + 1 :=
    fun p hp h1 => by
      obtain ⟨hc, hc2, hcN⟩ := (hg p).2.2.1 h1
      exact ⟨hc, hc2, hnz hcN, C.s1 _ hc hc2 (hnz hcN) p hp (hg p).1,
        two_mul_le hc hc2 (C.hP p hp).1 (C.hP p hp).2 (hg p).1⟩
  have hg1 : ∀ q ∈ P.filter (fun p => p ∉ X), g q ∈ P.filter (fun p => p ∉ X) → g q ≠ 1 :=
    fun q _ hgq h1 => by
      have := (C.hP _ (hQP _ hgq)).1
      rw [h1] at this
      exact Nat.not_prime_one this
  have hpath := path_bound g (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1)) (P.filter (fun p => p ∉ X)).card
    (P.filter (fun p => p ∉ X)) rfl
    (fun q hq => (C.hP q (hQP q hq)).1.pos)
    (fun q hq hgq => by
      obtain ⟨hc, -, -, -, h2⟩ := hgp q (hQP q hq) (hg1 q hq hgq)
      have := hc.two_le
      omega)
    (fun q hq q' hq' hgq he => by
      obtain ⟨hc, hc2, hcz, -, -⟩ := hgp q (hQP q hq) (hg1 q hq hgq)
      exact C.s3 _ hc hc2 hcz q (hQP q hq) q' (hQP q' hq') (hg q).1 (he ▸ (hg q').1))
    (fun q hq => one_add_le_B (C.hP q (hQP q hq)).1.two_le)
    (fun q hq hgq => by
      obtain ⟨hc, -, -, -, h2⟩ := hgp q (hQP q hq) (hg1 q hq hgq)
      exact B_step hc.two_le h2)
  generalize hRdef : (P.filter (fun p => p ∉ X)).filter (fun q => g q ∉ P.filter (fun p => p ∉ X)) = R at hpath
  have hRQ : ∀ q ∈ R, q ∈ P.filter (fun p => p ∉ X) := fun q hq => by
    rw [← hRdef] at hq
    exact (Finset.mem_filter.mp hq).1
  have hRg : ∀ q ∈ R, g q ∉ P.filter (fun p => p ∉ X) := fun q hq => by
    rw [← hRdef] at hq
    exact (Finset.mem_filter.mp hq).2
  have hRP : ∀ q ∈ R, q ∈ P := fun q hq => hQP q (hRQ q hq)
  have hA : ∀ q ∈ R, g q ≠ 1 → g q ∈ opens X := fun q hq h1 => by
    have hqP := hRP q hq
    obtain ⟨hc, hc2, hcz, hcP, -⟩ := hgp q hqP h1
    have hcX : g q ∈ X := by
      by_contra hcX
      exact hRg q hq (Finset.mem_filter.mpr ⟨hcP, hcX⟩)
    refine mem_opens hcX (fun e => C.hc5 q hqP (e ▸ (hg q).1)) (fun e => C.hc13 q hqP (e ▸ (hg q).1))
      fun x hx hcx => ?_
    exact hQX q (hRQ q hq) ((C.s3 _ hc hc2 hcz q hqP x (hXP x hx) (hg q).1 hcx) ▸ hx)
  have hβN : ∀ q ∈ R, ((q : ℚ) + 1) / ((q : ℚ) - 1) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 1) := fun q hq =>
    B_anti (by omega) (hQN q (hRQ q hq))
  have hβ0 : ∀ q ∈ R, (0 : ℚ) ≤ ((q : ℚ) + 1) / ((q : ℚ) - 1) := fun q hq =>
    B_nonneg (C.hP q (hRP q hq)).1.pos
  have hN5q : (5 : ℚ) ≤ N := by exact_mod_cast hN5
  have hBN1 : (1 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 1) := by
    rw [le_div_iff₀ (by linarith)]
    linarith
  have hcardA : (R.filter (fun q => g q ≠ 1)).card ≤ (opens X).length := by
    refine (Finset.card_le_card_of_injOn g (t := (opens X).toFinset) ?_ ?_).trans (List.toFinset_card_le _)
    · intro q hq
      obtain ⟨hqR, h1⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hq)
      exact Finset.mem_coe.mpr (List.mem_toFinset.mpr (hA q hqR h1))
    · intro q hq q' hq' he
      obtain ⟨hqR, h1⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hq)
      obtain ⟨hqR', -⟩ := Finset.mem_filter.mp (Finset.mem_coe.mp hq')
      obtain ⟨hc, hc2, hcz, -, -⟩ := hgp q (hRP q hqR) h1
      exact C.s3 _ hc hc2 hcz q (hRP q hqR) q' (hRP q' hqR') (hg q).1 (he ▸ (hg q').1)
  -- the leaves with z | q + 1, fiber by fiber
  have hprodB : ∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => z ∣ q + 1),
      (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ jOf z N * ((z : ℚ) ^ (1 + jOf z N) / ((z : ℚ) ^ (1 + jOf z N) - 3)) := by
    refine zfib hz4 hN5 (jOf z N) 1 _ le_rfl (fun q hq => ?_)
      (fun q hq => hQN q (hRQ q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1))
    obtain ⟨hq1, hzq⟩ := Finset.mem_filter.mp hq
    obtain ⟨hqR, hg1'⟩ := Finset.mem_filter.mp hq1
    have hqP := hRP q hqR
    refine zleaf_form C.hz hz2 (C.hP q hqP).1 (C.hP q hqP).2 ((hg q).2.1 (not_not.mp hg1')) ?_
    rintro ⟨k, hk⟩
    rw [hk] at hzq
    have := (Nat.prime_dvd_prime_iff_eq C.hz Nat.prime_two).mp (C.hz.dvd_of_dvd_pow hzq)
    exact hz2 this
  have hpow : ∀ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => ¬ z ∣ q + 1), ∃ k, q + 1 = 2 ^ k :=
    fun q hq => by
      obtain ⟨hq1, hzq⟩ := Finset.mem_filter.mp hq
      obtain ⟨-, hg1'⟩ := Finset.mem_filter.mp hq1
      refine two_pow_of_no_odd_prime fun c hc hc2 hcd => ?_
      have := (hg q).2.1 (not_not.mp hg1') c hc hc2 hcd
      rw [Finset.mem_singleton] at this
      exact hzq (this ▸ hcd)
  have hprodC : ∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => ¬ z ∣ q + 1),
      (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 3) := by
    refine tail_bound _ _ N rfl (by omega)
      (fun q hq => hQN q (hRQ q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1))
      (fun q hq q' hq' hlt => ?_)
    obtain ⟨k, hk⟩ := hpow q hq
    obtain ⟨k', hk'⟩ := hpow q' hq'
    have hkk : k < k' := by
      by_contra hge
      have := Nat.pow_le_pow_right (by norm_num : 0 < 2) (not_lt.mp hge)
      omega
    have := Nat.pow_le_pow_right (by norm_num : 0 < 2) (Nat.succ_le_of_lt hkk)
    rw [pow_succ] at this
    omega
  have hprodA : ∏ q ∈ R.filter (fun q => g q ≠ 1), (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length := by
    refine le_trans ?_ (pow_le_pow_right₀ hBN1 hcardA)
    rw [← Finset.prod_const]
    exact Finset.prod_le_prod (fun q hq => hβ0 q (Finset.mem_filter.mp hq).1)
      (fun q hq => hβN q (Finset.mem_filter.mp hq).1)
  have hsplit1 := Finset.prod_filter_mul_prod_filter_not R (fun q => g q ≠ 1)
    (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1))
  have hsplit2 := Finset.prod_filter_mul_prod_filter_not (R.filter (fun q => ¬ g q ≠ 1)) (fun q => z ∣ q + 1)
    (fun q => ((q : ℚ) + 1) / ((q : ℚ) - 1))
  have hT0 : (0 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 3) := div_nonneg (by linarith) (by linarith)
  have hB0 : (0 : ℚ) ≤ ((N : ℚ) + 1) / ((N : ℚ) - 1) := le_trans zero_le_one hBN1
  have hz3 : (3 : ℚ) < (z : ℚ) ^ (1 + jOf z N) := by
    have h1 : 3 < z ^ (1 + jOf z N) := lt_of_lt_of_le (by omega) (Nat.le_self_pow (by omega) z)
    exact_mod_cast h1
  have hZ0 : (0 : ℚ) ≤ (z : ℚ) ^ (1 + jOf z N) / ((z : ℚ) ^ (1 + jOf z N) - 3) :=
    div_nonneg (by linarith) (by linarith)
  have hRbound : ∏ q ∈ R, (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
      (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
        ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
          ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3))) := by
    rw [← hsplit1, ← hsplit2]
    have hBC : (∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => z ∣ q + 1),
          (((q : ℚ) + 1) / ((q : ℚ) - 1))) *
        ∏ q ∈ (R.filter (fun q => ¬ g q ≠ 1)).filter (fun q => ¬ z ∣ q + 1), (((q : ℚ) + 1) / ((q : ℚ) - 1)) ≤
        (((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
          ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3)) := by
      have h := mul_le_mul hprodB hprodC
        (Finset.prod_nonneg fun q hq => hβ0 q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1)
        (mul_nonneg (pow_nonneg hT0 _) hZ0)
      refine le_trans h (le_of_eq ?_)
      rw [pow_succ, add_comm 1 (jOf z N)]
      ring
    exact mul_le_mul hprodA hBC
      (mul_nonneg
        (Finset.prod_nonneg fun q hq => hβ0 q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1)
        (Finset.prod_nonneg fun q hq => hβ0 q (Finset.mem_filter.mp (Finset.mem_filter.mp hq).1).1))
      (pow_nonneg hB0 _)
  have hXpos : ∀ x ∈ X, 0 < x := fun x hx => (C.hP x (hXP x hx)).1.pos
  have hfil : P.filter (fun p => p ∈ X) = X.toFinset := by
    ext x
    rw [Finset.mem_filter, List.mem_toFinset]
    exact ⟨fun h => h.2, fun h => ⟨hXP x h, h⟩⟩
  have hsplitP := Finset.prod_filter_mul_prod_filter_not P (fun p => p ∈ X) (fun p => 1 + 1 / (p : ℚ))
  rw [hfil, List.prod_toFinset _ hXn, weight_list X hXpos] at hsplitP
  have hbal := balance_q C
  rw [← hsplitP] at hbal
  have hPipos : 0 < X.prod := List.prod_pos hXpos
  have hfin := final_ineq hz4 hN5 hPipos hnum
  have hm30 : (1 : ℚ) / 2 ^ m ≤ 1 / 2 ^ 30 :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) C.hm)
  have hSq : (0 : ℚ) ≤ (succProd X : ℚ) / (X.prod : ℚ) := div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  have hQle := hpath.trans hRbound
  have hQ0 : (0 : ℚ) ≤ ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ)) :=
    Finset.prod_nonneg fun p _ => by positivity
  have hKq0 : (0 : ℚ) ≤ (K' : ℚ) / K := div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  have hzq : (0 : ℚ) < (z : ℚ) := by exact_mod_cast (by omega : 0 < z)
  have hchain : (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) *
      ((succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ))) ≤
      (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((succProd X : ℚ) / (X.prod : ℚ)) *
        (((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
        ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
          ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3))) := by
    have h1 : (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) ≤
        (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) :=
      mul_le_mul (by linarith) C.hKq hKq0 (by positivity)
    have h2 : (succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ)) ≤
        (succProd X : ℚ) / (X.prod : ℚ) * ((((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
          ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
            ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3)))) := mul_le_mul_of_nonneg_left hQle hSq
    calc (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) *
        ((succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ)))
        ≤ (1 + 1 / (2 : ℚ) ^ 30) * (((z : ℚ) ^ 32 + 1) / (z : ℚ) ^ 32) * ((succProd X : ℚ) / (X.prod : ℚ) *
          ((((N : ℚ) + 1) / ((N : ℚ) - 1)) ^ (opens X).length *
            ((((N : ℚ) + 1) / ((N : ℚ) - 3)) ^ (jOf z N + 1) *
              ((z : ℚ) ^ (jOf z N + 1) / ((z : ℚ) ^ (jOf z N + 1) - 3))))) :=
          mul_le_mul h1 h2 (mul_nonneg hSq hQ0) (by positivity)
      _ = _ := by ring
  have hbal' : (1 + 1 / (2 : ℚ) ^ m) * ((K' : ℚ) / K) *
      ((succProd X : ℚ) / (X.prod : ℚ) * ∏ p ∈ P.filter (fun p => p ∉ X), (1 + 1 / (p : ℚ))) = 2 := hbal
  linarith

-- Section 6. The search, run by the kernel.

/-- The search with fuel `f` from the state `X`, `Y`, `N`. `O`, `S`, `Pi` are the open members of `X`, the product of
the `x + 1` and the product of `X`, kept up to date; `l` holds the candidates of the window `[N, 2 * N - 1)` that
are still to be looked at. A step is a contradiction of one of the two kinds, a hole (a state proved in another
evaluation), the next window when `l` has no live member, or a split on the least live member `y` of `l`: with `y`
the closure moves to `y`, without `y` the search goes on in the same window. -/
private def search (z : ℕ) (holes : List (List ℕ × List ℕ × ℕ)) :
    ℕ → List ℕ → List ℕ → ℕ → List ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, _, _, _, _, _, _, _ => false
  | f + 1, X, Y, N, O, S, Pi, l =>
    upOkA Pi S || lowOkA z O S Pi N || holes.any (fun h => h.1 == X && h.2.1 == Y && h.2.2 == N) ||
      match firstLive X Y (l.length + 1) l with
      | none => search z holes f X Y (2 * N - 1) O S Pi (candsA z O (2 * N - 1))
      | some (y, r) =>
        search z holes f (y :: X) Y y (opensCons y X O) ((y + 1) * S) (y * Pi)
            (candsA z (opensCons y X O) y) &&
          search z holes f X (y :: Y) N O S Pi r

private theorem sound {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') (holes : List (List ℕ × List ℕ × ℕ))
    (hh : ∀ X Y N, (X, Y, N) ∈ holes → St P X Y N → False) :
    ∀ (f : ℕ) (X Y : List ℕ) (N : ℕ) (O : List ℕ) (S Pi : ℕ) (l : List ℕ),
      O = opens X → S = succProd X → Pi = X.prod → 1 ≤ N →
      (∀ v ∈ cands z X N, dead X Y v = false → v ∈ l) → (∀ v ∈ l, v ∈ cands z X N) →
      search z holes f X Y N O S Pi l = true → St P X Y N → False
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, _, h, _ => by simp [search] at h
  | f + 1, X, Y, N, O, S, Pi, l, hO, hS, hPi, hN1, hI, hII, h, hs => by
    subst hO hS hPi
    unfold search at h
    rw [Bool.or_eq_true, Bool.or_eq_true, Bool.or_eq_true] at h
    rcases h with ((h | h) | h) | h
    · exact up_kill C hs h
    · exact low_kill C hs h
    · rw [List.any_eq_true] at h
      obtain ⟨⟨hx, hy, hn⟩, hmem, heq⟩ := h
      rw [Bool.and_eq_true, Bool.and_eq_true, beq_iff_eq, beq_iff_eq, beq_iff_eq] at heq
      obtain ⟨⟨rfl, rfl⟩, rfl⟩ := heq
      exact hh _ _ _ hmem hs
    · split at h
      · rename_i hnone
        have hall := firstLive_none X Y _ _ (Nat.lt_succ_self _) hnone
        refine sound C holes hh f X Y (2 * N - 1) _ _ _ _ rfl rfl rfl (by omega) (fun _ hv _ => hv)
          (fun _ hv => hv) h (extend C hs (by omega) fun v hv hd => ?_)
        rw [hall v (hI v hv hd)] at hd
        exact absurd hd (by simp)
      · rename_i y r hsome
        obtain ⟨hymem, hyd, hymin, hrest, hsub⟩ := firstLive_some X Y _ _ y r hsome
        have hylt : y + 1 < 2 * N := by
          have hyc := hII y hymem
          unfold cands candsA at hyc
          have := (List.mem_filter.mp hyc).2
          rwa [Nat.blt_eq] at this
        have hyd' := hyd
        unfold dead at hyd'
        rw [Bool.or_eq_false_iff, Bool.or_eq_false_iff, Bool.or_eq_false_iff, beq_eq_false_iff_ne] at hyd'
        have hyX : y ∉ X := fun hm => by
          rw [(memB_iff y X).mpr hm] at hyd'
          exact absurd hyd'.1.2 (by simp)
        rw [Bool.and_eq_true] at h
        have hs' : St P X Y y := extend C hs (by omega) fun v hv hd => hymin v (hI v hv hd) hd
        have hy1 : 1 ≤ y := Nat.pos_of_ne_zero hyd'.1.1.1
        by_cases hy : y ∈ P
        · have hl : candsA z (opensCons y X (opens X)) y = cands z (y :: X) y := by
            unfold cands
            rw [opens_cons]
          exact sound C holes hh f (y :: X) Y y _ _ _ _ (opens_cons y X).symm rfl rfl hy1
            (fun v hv _ => hl ▸ hv) (fun v hv => hl ▸ hv) h.1 (incl hs' hy hyX)
        · exact sound C holes hh f X (y :: Y) N _ _ _ _ rfl rfl rfl hN1
            (fun v hv hd => hrest v (hI v hv (dead_cons hd).1) (dead_cons hd).1 (dead_cons hd).2)
            (fun v hv => hII v (hsub v hv)) h.2 (excl hs hy)

/-- One evaluation of the search, started at a state with the candidates of its window. -/
private theorem chunk_sound {z m K K' : ℕ} {P : Finset ℕ} (C : Ctx z P m K K') (holes : List (List ℕ × List ℕ × ℕ))
    (hh : ∀ X Y N, (X, Y, N) ∈ holes → St P X Y N → False) (f : ℕ) (X Y : List ℕ) (N : ℕ) (hN : 1 ≤ N)
    (h : search z holes f X Y N (opens X) (succProd X) X.prod (cands z X N) = true) : St P X Y N → False :=
  sound C holes hh f X Y N _ _ _ _ rfl rfl rfl hN (fun _ hv _ => hv) (fun _ hv => hv) h

-- Section 7. The evaluations.

/-- A list of states each refuted on its own gives the holes hypothesis of `chunk_sound`. -/
private theorem holes_ok {P : Finset ℕ} {L : List (List ℕ × List ℕ × ℕ)}
    (h : ∀ t ∈ L, St P t.1 t.2.1 t.2.2 → False) : ∀ X Y N, (X, Y, N) ∈ L → St P X Y N → False :=
  fun X Y N hm => h (X, Y, N) hm






set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run0 :
    let X : List ℕ := [35645047,33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4621] 35645047 (opens X) (succProd X) X.prod (cands 17 X 35645047) = true := by
  decide +kernel

private theorem block0 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [35645047,33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 35645047 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run1 :
    let X : List ℕ := [33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [35645047,4621] 33554167 (opens X) (succProd X) X.prod (cands 17 X 33554167) = true := by
  decide +kernel

private theorem block1 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [35645047,4621] 33554167 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run2 :
    let X : List ℕ := [35645047,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [33554167,4621] 35645047 (opens X) (succProd X) X.prod (cands 17 X 35645047) = true := by
  decide +kernel

private theorem block2 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [35645047,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [33554167,4621] 35645047 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run3 :
    let X : List ℕ := [20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [35645047,33554167,4621] 40229341 (opens X) (succProd X) X.prod (cands 17 X 40229341) = true := by
  decide +kernel

private theorem block3 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [35645047,33554167,4621] 40229341 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run3

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run4 :
    let X : List ℕ := [20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([35645047,33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 35645047), ([33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [35645047,4621], 33554167), ([35645047,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [33554167,4621], 35645047), ([20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [35645047,33554167,4621], 40229341)] 192 X [4621] 20114671 (opens X) (succProd X) X.prod (cands 17 X 20114671) = true := by
  decide +kernel

private theorem block4 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 20114671 → False :=
  chunk_sound C [([35645047,33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 35645047), ([33554167,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [35645047,4621], 33554167), ([35645047,20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [33554167,4621], 35645047), ([20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [35645047,33554167,4621], 40229341)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block0 C
      · cases h
        exact block1 C
      · cases h
        exact block2 C
      · cases h
        exact block3 C
) 192 _ _ _ (by decide) run4

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run5 :
    let X : List ℕ := [35645047,33554167,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [20114671,4621] 35645047 (opens X) (succProd X) X.prod (cands 17 X 35645047) = true := by
  decide +kernel

private theorem block5 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [35645047,33554167,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [20114671,4621] 35645047 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run5

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run6 :
    let X : List ℕ := [17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [33554167,20114671,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block6 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [33554167,20114671,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run6

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run7 :
    let X : List ℕ := [17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([35645047,33554167,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,4621], 35645047), ([17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [33554167,20114671,4621], 17825791)] 192 X [20114671,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block7 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [20114671,4621] 17825791 → False :=
  chunk_sound C [([35645047,33554167,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,4621], 35645047), ([17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [33554167,20114671,4621], 17825791)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block5 C
      · cases h
        exact block6 C
) 192 _ _ _ (by decide) run7

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run8 :
    let X : List ℕ := [33554167,20114671,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,4621] 33554167 (opens X) (succProd X) X.prod (cands 17 X 33554167) = true := by
  decide +kernel

private theorem block8 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [33554167,20114671,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,4621] 33554167 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run8

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run9 :
    let X : List ℕ := [17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [20114671,17825791,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block9 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [20114671,17825791,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run9

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run10 :
    let X : List ℕ := [17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 20114671), ([17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,4621], 17825791), ([33554167,20114671,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,4621], 33554167), ([17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,17825791,4621], 17825767)] 192 X [4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block10 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 17825767 → False :=
  chunk_sound C [([20114671,17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 20114671), ([17825791,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,4621], 17825791), ([33554167,20114671,17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,4621], 33554167), ([17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,17825791,4621], 17825767)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block4 C
      · cases h
        exact block7 C
      · cases h
        exact block8 C
      · cases h
        exact block9 C
) 192 _ _ _ (by decide) run10

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run11 :
    let X : List ℕ := [35645047,33554167,20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,4621] 35645047 (opens X) (succProd X) X.prod (cands 17 X 35645047) = true := by
  decide +kernel

private theorem block11 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [35645047,33554167,20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4621] 35645047 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run11

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run12 :
    let X : List ℕ := [20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [33554167,17825767,4621] 20114671 (opens X) (succProd X) X.prod (cands 17 X 20114671) = true := by
  decide +kernel

private theorem block12 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [33554167,17825767,4621] 20114671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run12

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run13 :
    let X : List ℕ := [33554167,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [20114671,17825767,4621] 33554167 (opens X) (succProd X) X.prod (cands 17 X 33554167) = true := by
  decide +kernel

private theorem block13 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [33554167,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [20114671,17825767,4621] 33554167 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run13

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run14 :
    let X : List ℕ := [17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([35645047,33554167,20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4621], 35645047), ([20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [33554167,17825767,4621], 20114671), ([33554167,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,17825767,4621], 33554167)] 192 X [17825767,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block14 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4621] 17825791 → False :=
  chunk_sound C [([35645047,33554167,20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4621], 35645047), ([20114671,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [33554167,17825767,4621], 20114671), ([33554167,17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [20114671,17825767,4621], 33554167)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block11 C
      · cases h
        exact block12 C
      · cases h
        exact block13 C
) 192 _ _ _ (by decide) run14

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run15 :
    let X : List ℕ := [20114671,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,17825767,4621] 20114671 (opens X) (succProd X) X.prod (cands 17 X 20114671) = true := by
  decide +kernel

private theorem block15 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [20114671,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,17825767,4621] 20114671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run15

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run16 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 17825767), ([17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4621], 17825791), ([20114671,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,4621], 20114671)] 192 X [4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block16 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 17822521 → False :=
  chunk_sound C [([17825767,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 17825767), ([17825791,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4621], 17825791), ([20114671,4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,4621], 20114671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block10 C
      · cases h
        exact block14 C
      · cases h
        exact block15 C
) 192 _ _ _ (by decide) run16

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run17 :
    let X : List ℕ := [17825791,17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block17 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run17

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run18 :
    let X : List ℕ := [17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,4455631,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block18 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,4455631,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run18

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run19 :
    let X : List ℕ := [17825791,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,4455631,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block19 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4455631,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run19

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run20 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,17825767,4455631,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block20 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,17825767,4455631,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run20

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run21 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4621], 17825791), ([17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,4455631,4621], 17825767), ([17825791,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,4621], 17825791), ([4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,4455631,4621], 16777081)] 192 X [4455631,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block21 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,4621] 16777081 → False :=
  chunk_sound C [([17825791,17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4621], 17825791), ([17825767,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,4455631,4621], 17825767), ([17825791,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,4621], 17825791), ([4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,4455631,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block17 C
      · cases h
        exact block18 C
      · cases h
        exact block19 C
      · cases h
        exact block20 C
) 192 _ _ _ (by decide) run21

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run22 :
    let X : List ℕ := [17825791,17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block22 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run22

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run23 :
    let X : List ℕ := [17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,4194271,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block23 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,4194271,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run23

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run24 :
    let X : List ℕ := [17825791,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,4194271,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block24 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4194271,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run24

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run25 :
    let X : List ℕ := [4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,17825767,4194271,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block25 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,17825767,4194271,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run25

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run26 :
    let X : List ℕ := [4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,4621], 17825791), ([17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,4194271,4621], 17825767), ([17825791,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4194271,4621], 17825791), ([4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,4194271,4621], 17822521)] 192 X [4194271,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block26 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,4621] 17822521 → False :=
  chunk_sound C [([17825791,17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,4621], 17825791), ([17825767,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,4194271,4621], 17825767), ([17825791,4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4194271,4621], 17825791), ([4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,4194271,4621], 17822521)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block22 C
      · cases h
        exact block23 C
      · cases h
        exact block24 C
      · cases h
        exact block25 C
) 192 _ _ _ (by decide) run26

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run27 :
    let X : List ℕ := [17825791,17825767,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,4194271,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block27 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,4194271,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run27

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run28 :
    let X : List ℕ := [17825791,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,4455631,4194271,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block28 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4455631,4194271,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run28

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run29 :
    let X : List ℕ := [2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,17825767,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4194271,4621], 17825791), ([17825791,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,4194271,4621], 17825791)] 192 X [4455631,4194271,4621] 10690681 (opens X) (succProd X) X.prod (cands 17 X 10690681) = true := by
  decide +kernel

private theorem block29 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,4194271,4621] 10690681 → False :=
  chunk_sound C [([17825791,17825767,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4194271,4621], 17825791), ([17825791,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,4194271,4621], 17825791)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block27 C
      · cases h
        exact block28 C
) 192 _ _ _ (by decide) run29

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run30 :
    let X : List ℕ := [2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 17822521), ([4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4621], 16777081), ([4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,4621], 17822521), ([2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4194271,4621], 10690681)] 192 X [4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block30 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 2672671 → False :=
  chunk_sound C [([4455631,4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 17822521), ([4194271,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4621], 16777081), ([4455631,2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,4621], 17822521), ([2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4194271,4621], 10690681)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block16 C
      · cases h
        exact block21 C
      · cases h
        exact block26 C
      · cases h
        exact block29 C
) 192 _ _ _ (by decide) run30

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run31 :
    let X : List ℕ := [17825791,17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block31 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run31

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run32 :
    let X : List ℕ := [17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,2672671,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block32 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,2672671,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run32

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run33 :
    let X : List ℕ := [17825791,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,2672671,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block33 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,2672671,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run33

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run34 :
    let X : List ℕ := [4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,17825767,2672671,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block34 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,17825767,2672671,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run34

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run35 :
    let X : List ℕ := [4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,4621], 17825791), ([17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2672671,4621], 17825767), ([17825791,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,2672671,4621], 17825791), ([4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,2672671,4621], 17822521)] 192 X [2672671,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block35 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,4621] 17822521 → False :=
  chunk_sound C [([17825791,17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,4621], 17825791), ([17825767,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2672671,4621], 17825767), ([17825791,4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,2672671,4621], 17825791), ([4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,2672671,4621], 17822521)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block31 C
      · cases h
        exact block32 C
      · cases h
        exact block33 C
      · cases h
        exact block34 C
) 192 _ _ _ (by decide) run35

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run36 :
    let X : List ℕ := [17825767,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2672671,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block36 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2672671,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run36

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run37 :
    let X : List ℕ := [4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,4455631,2672671,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block37 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4455631,2672671,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run37

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run38 :
    let X : List ℕ := [4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,4621], 17822521), ([17825767,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,4621], 17825767), ([4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,2672671,4621], 16777081)] 192 X [2672671,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block38 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,4621] 4194271 → False :=
  chunk_sound C [([4455631,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,4621], 17822521), ([17825767,4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,4621], 17825767), ([4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,2672671,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block35 C
      · cases h
        exact block36 C
      · cases h
        exact block37 C
) 192 _ _ _ (by decide) run38

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run39 :
    let X : List ℕ := [4455631,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2672671,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block39 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2672671,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run39

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run40 :
    let X : List ℕ := [2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 2672671), ([4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,4621], 4194271), ([4455631,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,4621], 17822521)] 192 X [4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block40 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 2367487 → False :=
  chunk_sound C [([2672671,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 2672671), ([4194271,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,4621], 4194271), ([4455631,2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,4621], 17822521)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block30 C
      · cases h
        exact block38 C
      · cases h
        exact block39 C
) 192 _ _ _ (by decide) run40

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run41 :
    let X : List ℕ := [17825791,17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block41 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run41

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run42 :
    let X : List ℕ := [17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,2367487,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block42 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,2367487,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run42

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run43 :
    let X : List ℕ := [17825791,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,2367487,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block43 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,2367487,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run43

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run44 :
    let X : List ℕ := [4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 17825791), ([17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2367487,4621], 17825767), ([17825791,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,2367487,4621], 17825791)] 192 X [2367487,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block44 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,4621] 17822521 → False :=
  chunk_sound C [([17825791,17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 17825791), ([17825767,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2367487,4621], 17825767), ([17825791,4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,2367487,4621], 17825791)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block41 C
      · cases h
        exact block42 C
      · cases h
        exact block43 C
) 192 _ _ _ (by decide) run44

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run45 :
    let X : List ℕ := [17825767,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2367487,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block45 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2367487,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run45

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run46 :
    let X : List ℕ := [4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 17822521), ([17825767,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,4621], 17825767)] 192 X [2367487,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block46 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,4621] 4194271 → False :=
  chunk_sound C [([4455631,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 17822521), ([17825767,4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,4621], 17825767)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block44 C
      · cases h
        exact block45 C
) 192 _ _ _ (by decide) run46

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run47 :
    let X : List ℕ := [4455631,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2367487,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block47 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2367487,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run47

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run48 :
    let X : List ℕ := [4455631,4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2367487,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block48 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2367487,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run48

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run49 :
    let X : List ℕ := [4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2672671,2367487,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block49 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2672671,2367487,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run49

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run50 :
    let X : List ℕ := [2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2672671,2367487,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block50 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2672671,2367487,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run50

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run51 :
    let X : List ℕ := [2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,4621], 17822521), ([4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,2367487,4621], 16777081), ([2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,2367487,4621], 2228221)] 192 X [2672671,2367487,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block51 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2367487,4621] 2228221 → False :=
  chunk_sound C [([4455631,4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,4621], 17822521), ([4194271,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,2367487,4621], 16777081), ([2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,2367487,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block48 C
      · cases h
        exact block49 C
      · cases h
        exact block50 C
) 192 _ _ _ (by decide) run51

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run52 :
    let X : List ℕ := [2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 4194271), ([4455631,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2367487,4621], 17822521), ([2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,4621], 2228221)] 192 X [2367487,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block52 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,4621] 2228221 → False :=
  chunk_sound C [([4194271,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 4194271), ([4455631,2672671,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2367487,4621], 17822521), ([2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block46 C
      · cases h
        exact block47 C
      · cases h
        exact block51 C
) 192 _ _ _ (by decide) run52

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run53 :
    let X : List ℕ := [17825791,8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block53 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run53

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run54 :
    let X : List ℕ := [8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,2228221,4621] 17825773 (opens X) (succProd X) X.prod (cands 17 X 17825773) = true := by
  decide +kernel

private theorem block54 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,2228221,4621] 17825773 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run54

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run55 :
    let X : List ℕ := [17825791,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [8912887,2228221,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block55 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [8912887,2228221,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run55

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run56 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,8912887,2228221,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block56 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,8912887,2228221,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run56

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run57 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 17825791), ([8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2228221,4621], 17825773), ([17825791,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [8912887,2228221,4621], 17825791), ([4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,8912887,2228221,4621], 17822521)] 192 X [2228221,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block57 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,4621] 8911261 → False :=
  chunk_sound C [([17825791,8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 17825791), ([8912887,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2228221,4621], 17825773), ([17825791,4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [8912887,2228221,4621], 17825791), ([4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,8912887,2228221,4621], 17822521)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block53 C
      · cases h
        exact block54 C
      · cases h
        exact block55 C
      · cases h
        exact block56 C
) 192 _ _ _ (by decide) run57

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run58 :
    let X : List ℕ := [17825791,8912887,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2228221,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block58 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,8912887,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2228221,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run58

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run59 :
    let X : List ℕ := [4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [8912887,4455631,2228221,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block59 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [8912887,4455631,2228221,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run59

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run60 :
    let X : List ℕ := [4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 8911261), ([17825791,8912887,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2228221,4621], 17825791), ([4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [8912887,4455631,2228221,4621], 16777081)] 192 X [2228221,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block60 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,4621] 4194271 → False :=
  chunk_sound C [([4455631,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 8911261), ([17825791,8912887,4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2228221,4621], 17825791), ([4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [8912887,4455631,2228221,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block57 C
      · cases h
        exact block58 C
      · cases h
        exact block59 C
) 192 _ _ _ (by decide) run60

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run61 :
    let X : List ℕ := [4455631,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2228221,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block61 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2228221,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run61

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run62 :
    let X : List ℕ := [4455631,4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2228221,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block62 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2228221,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run62

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run63 :
    let X : List ℕ := [4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2672671,2228221,4621] 8388541 (opens X) (succProd X) X.prod (cands 17 X 8388541) = true := by
  decide +kernel

private theorem block63 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2672671,2228221,4621] 8388541 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run63

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run64 :
    let X : List ℕ := [2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2672671,2228221,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block64 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2672671,2228221,4621] 2367487 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run64

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run65 :
    let X : List ℕ := [2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,4621], 8911261), ([4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,2228221,4621], 8388541), ([2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,2228221,4621], 2367487)] 192 X [2672671,2228221,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block65 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2228221,4621] 2367487 → False :=
  chunk_sound C [([4455631,4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,4621], 8911261), ([4194271,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,2228221,4621], 8388541), ([2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,2228221,4621], 2367487)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block62 C
      · cases h
        exact block63 C
      · cases h
        exact block64 C
) 192 _ _ _ (by decide) run65

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run66 :
    let X : List ℕ := [2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 4194271), ([4455631,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2228221,4621], 8911261), ([2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,4621], 2367487)] 192 X [2228221,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block66 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,4621] 2367487 → False :=
  chunk_sound C [([4194271,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 4194271), ([4455631,2672671,2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2228221,4621], 8911261), ([2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,4621], 2367487)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block60 C
      · cases h
        exact block61 C
      · cases h
        exact block65 C
) 192 _ _ _ (by decide) run66

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run67 :
    let X : List ℕ := [4455631,4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,2228221,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block67 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2228221,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run67

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run68 :
    let X : List ℕ := [4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2367487,2228221,4621] 8388541 (opens X) (succProd X) X.prod (cands 17 X 8388541) = true := by
  decide +kernel

private theorem block68 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2367487,2228221,4621] 8388541 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run68

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run69 :
    let X : List ℕ := [2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2367487,2228221,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block69 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2367487,2228221,4621] 2672671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run69

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run70 :
    let X : List ℕ := [2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,4621], 8911261), ([4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,2228221,4621], 8388541), ([2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2367487,2228221,4621], 2672671)] 192 X [2367487,2228221,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block70 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2228221,4621] 2672671 → False :=
  chunk_sound C [([4455631,4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,4621], 8911261), ([4194271,2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,2228221,4621], 8388541), ([2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2367487,2228221,4621], 2672671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block67 C
      · cases h
        exact block68 C
      · cases h
        exact block69 C
) 192 _ _ _ (by decide) run70

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run71 :
    let X : List ℕ := [4455631,4194271,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2367487,2228221,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block71 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2367487,2228221,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run71

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run72 :
    let X : List ℕ := [2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2228221,4621], 8911261)] 192 X [2672671,2367487,2228221,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block72 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2367487,2228221,4621] 2195383 → False :=
  chunk_sound C [([4455631,4194271,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2228221,4621], 8911261)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block71 C
) 192 _ _ _ (by decide) run72

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run73 :
    let X : List ℕ := [2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 2367487), ([2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,4621], 2672671), ([2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2228221,4621], 2195383)] 192 X [2228221,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block73 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,4621] 2195383 → False :=
  chunk_sound C [([2367487,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 2367487), ([2672671,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,4621], 2672671), ([2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2228221,4621], 2195383)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block66 C
      · cases h
        exact block70 C
      · cases h
        exact block72 C
) 192 _ _ _ (by decide) run73

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run74 :
    let X : List ℕ := [2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 2367487), ([2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 2228221), ([2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 2195383)] 192 X [4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block74 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 2195383 → False :=
  chunk_sound C [([2367487,2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 2367487), ([2228221,2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,4621], 2228221), ([2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,4621], 2195383)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block40 C
      · cases h
        exact block52 C
      · cases h
        exact block73 C
) 192 _ _ _ (by decide) run74

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run75 :
    let X : List ℕ := [17825791,17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block75 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run75

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run76 :
    let X : List ℕ := [17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,2195383,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block76 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,2195383,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run76

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run77 :
    let X : List ℕ := [17825791,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,2195383,4621] 17825791 (opens X) (succProd X) X.prod (cands 17 X 17825791) = true := by
  decide +kernel

private theorem block77 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825791,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,2195383,4621] 17825791 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run77

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run78 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825791,17825767,2195383,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block78 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825791,17825767,2195383,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run78

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run79 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([17825791,17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 17825791), ([17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2195383,4621], 17825767), ([17825791,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,2195383,4621], 17825791), ([4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,2195383,4621], 17822521)] 192 X [2195383,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block79 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,4621] 17822521 → False :=
  chunk_sound C [([17825791,17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 17825791), ([17825767,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,2195383,4621], 17825767), ([17825791,4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,2195383,4621], 17825791), ([4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825791,17825767,2195383,4621], 17822521)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block75 C
      · cases h
        exact block76 C
      · cases h
        exact block77 C
      · cases h
        exact block78 C
) 192 _ _ _ (by decide) run79

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run80 :
    let X : List ℕ := [17825767,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2195383,4621] 17825767 (opens X) (succProd X) X.prod (cands 17 X 17825767) = true := by
  decide +kernel

private theorem block80 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [17825767,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2195383,4621] 17825767 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run80

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run81 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [17825767,4455631,2195383,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block81 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [17825767,4455631,2195383,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run81

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run82 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 17822521), ([17825767,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2195383,4621], 17825767), ([4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,2195383,4621], 16777081)] 192 X [2195383,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block82 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,4621] 4194271 → False :=
  chunk_sound C [([4455631,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 17822521), ([17825767,4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2195383,4621], 17825767), ([4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [17825767,4455631,2195383,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block79 C
      · cases h
        exact block80 C
      · cases h
        exact block81 C
) 192 _ _ _ (by decide) run82

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run83 :
    let X : List ℕ := [4455631,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2195383,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block83 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2195383,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run83

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run84 :
    let X : List ℕ := [4455631,4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2195383,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block84 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2195383,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run84

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run85 :
    let X : List ℕ := [4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2672671,2195383,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block85 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2672671,2195383,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run85

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run86 :
    let X : List ℕ := [2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2672671,2195383,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block86 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2672671,2195383,4621] 2367487 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run86

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run87 :
    let X : List ℕ := [2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2195383,4621], 17822521), ([4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,2195383,4621], 16777081), ([2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,2195383,4621], 2367487)] 192 X [2672671,2195383,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block87 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2195383,4621] 2367487 → False :=
  chunk_sound C [([4455631,4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2195383,4621], 17822521), ([4194271,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,2195383,4621], 16777081), ([2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,2195383,4621], 2367487)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block84 C
      · cases h
        exact block85 C
      · cases h
        exact block86 C
) 192 _ _ _ (by decide) run87

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run88 :
    let X : List ℕ := [2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 4194271), ([4455631,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2195383,4621], 17822521), ([2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2195383,4621], 2367487)] 192 X [2195383,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block88 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,4621] 2367487 → False :=
  chunk_sound C [([4194271,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 4194271), ([4455631,2672671,2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2195383,4621], 17822521), ([2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2195383,4621], 2367487)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block82 C
      · cases h
        exact block83 C
      · cases h
        exact block87 C
) 192 _ _ _ (by decide) run88

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run89 :
    let X : List ℕ := [4455631,4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,2195383,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block89 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2195383,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run89

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run90 :
    let X : List ℕ := [4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2367487,2195383,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block90 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2367487,2195383,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run90

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run91 :
    let X : List ℕ := [2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2367487,2195383,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block91 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2367487,2195383,4621] 2672671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run91

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run92 :
    let X : List ℕ := [2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2195383,4621], 17822521), ([4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,2195383,4621], 16777081), ([2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2367487,2195383,4621], 2672671)] 192 X [2367487,2195383,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block92 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2195383,4621] 2672671 → False :=
  chunk_sound C [([4455631,4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2195383,4621], 17822521), ([4194271,2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,2195383,4621], 16777081), ([2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2367487,2195383,4621], 2672671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block89 C
      · cases h
        exact block90 C
      · cases h
        exact block91 C
) 192 _ _ _ (by decide) run92

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run93 :
    let X : List ℕ := [4455631,4194271,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2367487,2195383,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block93 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2367487,2195383,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run93

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run94 :
    let X : List ℕ := [2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2195383,4621], 17822521)] 192 X [2672671,2367487,2195383,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block94 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2367487,2195383,4621] 2228221 → False :=
  chunk_sound C [([4455631,4194271,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2195383,4621], 17822521)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block93 C
) 192 _ _ _ (by decide) run94

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run95 :
    let X : List ℕ := [2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 2367487), ([2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2195383,4621], 2672671), ([2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2195383,4621], 2228221)] 192 X [2195383,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block95 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,4621] 2228221 → False :=
  chunk_sound C [([2367487,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 2367487), ([2672671,2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2195383,4621], 2672671), ([2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2367487,2195383,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block88 C
      · cases h
        exact block92 C
      · cases h
        exact block94 C
) 192 _ _ _ (by decide) run95

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run96 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,2195383,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block96 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,2195383,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run96

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run97 :
    let X : List ℕ := [4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2228221,2195383,4621] 8388541 (opens X) (succProd X) X.prod (cands 17 X 8388541) = true := by
  decide +kernel

private theorem block97 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2228221,2195383,4621] 8388541 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run97

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run98 :
    let X : List ℕ := [2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2228221,2195383,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block98 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2228221,2195383,4621] 2672671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run98

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run99 :
    let X : List ℕ := [2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,4621], 8911261), ([4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2228221,2195383,4621], 8388541), ([2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2228221,2195383,4621], 2672671)] 192 X [2228221,2195383,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block99 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,2195383,4621] 2672671 → False :=
  chunk_sound C [([4455631,4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,4621], 8911261), ([4194271,2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2228221,2195383,4621], 8388541), ([2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2228221,2195383,4621], 2672671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block96 C
      · cases h
        exact block97 C
      · cases h
        exact block98 C
) 192 _ _ _ (by decide) run99

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run100 :
    let X : List ℕ := [4455631,4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2228221,2195383,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block100 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2228221,2195383,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run100

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run101 :
    let X : List ℕ := [4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,2195383,4621], 8911261)] 192 X [2672671,2228221,2195383,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block101 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2228221,2195383,4621] 4194271 → False :=
  chunk_sound C [([4455631,4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,2195383,4621], 8911261)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block100 C
) 192 _ _ _ (by decide) run101

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run102 :
    let X : List ℕ := [2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,4621], 2672671), ([4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,2195383,4621], 4194271)] 192 X [2228221,2195383,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block102 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,2195383,4621] 2367487 → False :=
  chunk_sound C [([2672671,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,4621], 2672671), ([4194271,2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,2195383,4621], 4194271)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block99 C
      · cases h
        exact block101 C
) 192 _ _ _ (by decide) run102

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run103 :
    let X : List ℕ := [4455631,4194271,2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,2228221,2195383,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block103 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2228221,2195383,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run103

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run104 :
    let X : List ℕ := [2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4455631,4194271,2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,2195383,4621], 8911261)] 192 X [2367487,2228221,2195383,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block104 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2228221,2195383,4621] 2672671 → False :=
  chunk_sound C [([4455631,4194271,2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,2195383,4621], 8911261)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block103 C
) 192 _ _ _ (by decide) run104

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run105 :
    let X : List ℕ := [1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 2228221), ([2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,4621], 2367487), ([2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,2195383,4621], 2672671)] 192 X [2195383,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block105 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,4621] 2228221 → False :=
  chunk_sound C [([2228221,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 2228221), ([2367487,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,4621], 2367487), ([2672671,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,2195383,4621], 2672671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block95 C
      · cases h
        exact block102 C
      · cases h
        exact block104 C
) 192 _ _ _ (by decide) run105

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run106 :
    let X : List ℕ := [2672671,2367487,2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1114111,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block106 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1114111,4621] 2672671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run106

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run107 :
    let X : List ℕ := [2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2672671,2367487,2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,4621], 2672671)] 192 X [1114111,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block107 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1114111,4621] 2195383 → False :=
  chunk_sound C [([2672671,2367487,2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,4621], 2672671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block106 C
) 192 _ _ _ (by decide) run107

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run108 :
    let X : List ℕ := [1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,1114111,4621] 2097145 (opens X) (succProd X) X.prod (cands 17 X 2097145) = true := by
  decide +kernel

private theorem block108 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1114111,4621] 2097145 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run108

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run109 :
    let X : List ℕ := [1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 2195383), ([1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 2228221), ([2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,4621], 2195383), ([1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1114111,4621], 2097145)] 192 X [4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block109 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 1048573 → False :=
  chunk_sound C [([2195383,1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 2195383), ([1114111,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,4621], 2228221), ([2195383,1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,4621], 2195383), ([1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1114111,4621], 2097145)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block74 C
      · cases h
        exact block105 C
      · cases h
        exact block107 C
      · cases h
        exact block108 C
) 192 _ _ _ (by decide) run109

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run110 :
    let X : List ℕ := [16777183,4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1048573,4621] 16777183 (opens X) (succProd X) X.prod (cands 17 X 16777183) = true := by
  decide +kernel

private theorem block110 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [16777183,4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,4621] 16777183 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run110

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run111 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [16777183,1048573,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block111 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [16777183,1048573,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run111

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run112 :
    let X : List ℕ := [16777183,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,1048573,4621] 16777183 (opens X) (succProd X) X.prod (cands 17 X 16777183) = true := by
  decide +kernel

private theorem block112 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [16777183,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,1048573,4621] 16777183 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run112

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run113 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [16777183,4455631,1048573,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block113 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [16777183,4455631,1048573,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run113

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run114 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([16777183,4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 16777183), ([4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,1048573,4621], 17822521), ([16777183,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,1048573,4621], 16777183), ([4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,4455631,1048573,4621], 16777081)] 192 X [1048573,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block114 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,4621] 4194271 → False :=
  chunk_sound C [([16777183,4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 16777183), ([4455631,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,1048573,4621], 17822521), ([16777183,4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,1048573,4621], 16777183), ([4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,4455631,1048573,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block110 C
      · cases h
        exact block111 C
      · cases h
        exact block112 C
      · cases h
        exact block113 C
) 192 _ _ _ (by decide) run114

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run115 :
    let X : List ℕ := [4455631,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,1048573,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block115 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,1048573,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run115

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run116 :
    let X : List ℕ := [2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,4194271,1048573,4621] 10690681 (opens X) (succProd X) X.prod (cands 17 X 10690681) = true := by
  decide +kernel

private theorem block116 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,4194271,1048573,4621] 10690681 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run116

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run117 :
    let X : List ℕ := [2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 4194271), ([4455631,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,1048573,4621], 8911261), ([2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4194271,1048573,4621], 10690681)] 192 X [1048573,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block117 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,4621] 2672671 → False :=
  chunk_sound C [([4194271,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 4194271), ([4455631,2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,1048573,4621], 8911261), ([2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,4194271,1048573,4621], 10690681)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block114 C
      · cases h
        exact block115 C
      · cases h
        exact block116 C
) 192 _ _ _ (by decide) run117

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run118 :
    let X : List ℕ := [16777183,4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,1048573,4621] 16777183 (opens X) (succProd X) X.prod (cands 17 X 16777183) = true := by
  decide +kernel

private theorem block118 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [16777183,4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,1048573,4621] 16777183 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run118

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run119 :
    let X : List ℕ := [4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [16777183,2672671,1048573,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block119 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [16777183,2672671,1048573,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run119

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run120 :
    let X : List ℕ := [4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2672671,1048573,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block120 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2672671,1048573,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run120

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run121 :
    let X : List ℕ := [4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([16777183,4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,1048573,4621], 16777183), ([4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,2672671,1048573,4621], 17822521), ([4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,1048573,4621], 16777081)] 192 X [2672671,1048573,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block121 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,1048573,4621] 4194271 → False :=
  chunk_sound C [([16777183,4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,1048573,4621], 16777183), ([4455631,4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,2672671,1048573,4621], 17822521), ([4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2672671,1048573,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block118 C
      · cases h
        exact block119 C
      · cases h
        exact block120 C
) 192 _ _ _ (by decide) run121

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run122 :
    let X : List ℕ := [4455631,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2672671,1048573,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block122 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2672671,1048573,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run122

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run123 :
    let X : List ℕ := [2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 2672671), ([4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,1048573,4621], 4194271), ([4455631,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,1048573,4621], 8911261)] 192 X [1048573,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block123 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,4621] 2367487 → False :=
  chunk_sound C [([2672671,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 2672671), ([4194271,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,1048573,4621], 4194271), ([4455631,2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2672671,1048573,4621], 8911261)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block117 C
      · cases h
        exact block121 C
      · cases h
        exact block122 C
) 192 _ _ _ (by decide) run123

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run124 :
    let X : List ℕ := [16777183,4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,1048573,4621] 16777183 (opens X) (succProd X) X.prod (cands 17 X 16777183) = true := by
  decide +kernel

private theorem block124 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [16777183,4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,1048573,4621] 16777183 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run124

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run125 :
    let X : List ℕ := [4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [16777183,2367487,1048573,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block125 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [16777183,2367487,1048573,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run125

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run126 :
    let X : List ℕ := [4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2367487,1048573,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block126 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2367487,1048573,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run126

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run127 :
    let X : List ℕ := [4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([16777183,4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,1048573,4621], 16777183), ([4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,2367487,1048573,4621], 17822521), ([4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,1048573,4621], 16777081)] 192 X [2367487,1048573,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block127 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,1048573,4621] 4194271 → False :=
  chunk_sound C [([16777183,4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,1048573,4621], 16777183), ([4455631,4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,2367487,1048573,4621], 17822521), ([4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2367487,1048573,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block124 C
      · cases h
        exact block125 C
      · cases h
        exact block126 C
) 192 _ _ _ (by decide) run127

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run128 :
    let X : List ℕ := [2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,1048573,4621], 4194271)] 192 X [2367487,1048573,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block128 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,1048573,4621] 2228221 → False :=
  chunk_sound C [([4194271,2672671,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,1048573,4621], 4194271)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block127 C
) 192 _ _ _ (by decide) run128

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run129 :
    let X : List ℕ := [8912887,4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,1048573,4621] 8912887 (opens X) (succProd X) X.prod (cands 17 X 8912887) = true := by
  decide +kernel

private theorem block129 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [8912887,4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,1048573,4621] 8912887 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run129

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run130 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [8912887,2228221,1048573,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block130 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [8912887,2228221,1048573,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run130

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run131 :
    let X : List ℕ := [4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2228221,1048573,4621] 8388541 (opens X) (succProd X) X.prod (cands 17 X 8388541) = true := by
  decide +kernel

private theorem block131 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2228221,1048573,4621] 8388541 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run131

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run132 :
    let X : List ℕ := [4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([8912887,4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,4621], 8912887), ([4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [8912887,2228221,1048573,4621], 8911261), ([4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2228221,1048573,4621], 8388541)] 192 X [2228221,1048573,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block132 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,1048573,4621] 4194271 → False :=
  chunk_sound C [([8912887,4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,4621], 8912887), ([4455631,4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [8912887,2228221,1048573,4621], 8911261), ([4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2228221,1048573,4621], 8388541)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block129 C
      · cases h
        exact block130 C
      · cases h
        exact block131 C
) 192 _ _ _ (by decide) run132

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run133 :
    let X : List ℕ := [4455631,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2228221,1048573,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block133 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2228221,1048573,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run133

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run134 :
    let X : List ℕ := [2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2672671,2228221,1048573,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block134 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2672671,2228221,1048573,4621] 2367487 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run134

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run135 :
    let X : List ℕ := [2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,4621], 4194271), ([4455631,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2228221,1048573,4621], 8911261), ([2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,1048573,4621], 2367487)] 192 X [2228221,1048573,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block135 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,1048573,4621] 2367487 → False :=
  chunk_sound C [([4194271,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,4621], 4194271), ([4455631,2672671,2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2228221,1048573,4621], 8911261), ([2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2672671,2228221,1048573,4621], 2367487)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block132 C
      · cases h
        exact block133 C
      · cases h
        exact block134 C
) 192 _ _ _ (by decide) run135

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run136 :
    let X : List ℕ := [2672671,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,2228221,1048573,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block136 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2228221,1048573,4621] 2672671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run136

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run137 :
    let X : List ℕ := [2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 2367487), ([2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,1048573,4621], 2228221), ([2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,4621], 2367487), ([2672671,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,1048573,4621], 2672671)] 192 X [1048573,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block137 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,4621] 2195383 → False :=
  chunk_sound C [([2367487,2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 2367487), ([2228221,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,1048573,4621], 2228221), ([2367487,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,4621], 2367487), ([2672671,2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,1048573,4621], 2672671)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block123 C
      · cases h
        exact block128 C
      · cases h
        exact block135 C
      · cases h
        exact block136 C
) 192 _ _ _ (by decide) run137

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run138 :
    let X : List ℕ := [16777183,4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,1048573,4621] 16777183 (opens X) (succProd X) X.prod (cands 17 X 16777183) = true := by
  decide +kernel

private theorem block138 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [16777183,4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1048573,4621] 16777183 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run138

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run139 :
    let X : List ℕ := [4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [16777183,2195383,1048573,4621] 17822521 (opens X) (succProd X) X.prod (cands 17 X 17822521) = true := by
  decide +kernel

private theorem block139 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [16777183,2195383,1048573,4621] 17822521 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run139

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run140 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4455631,2195383,1048573,4621] 16777081 (opens X) (succProd X) X.prod (cands 17 X 16777081) = true := by
  decide +kernel

private theorem block140 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4455631,2195383,1048573,4621] 16777081 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run140

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run141 :
    let X : List ℕ := [4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([16777183,4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 16777183), ([4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,2195383,1048573,4621], 17822521), ([4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2195383,1048573,4621], 16777081)] 192 X [2195383,1048573,4621] 4194271 (opens X) (succProd X) X.prod (cands 17 X 4194271) = true := by
  decide +kernel

private theorem block141 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1048573,4621] 4194271 → False :=
  chunk_sound C [([16777183,4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 16777183), ([4455631,4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [16777183,2195383,1048573,4621], 17822521), ([4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4455631,2195383,1048573,4621], 16777081)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block138 C
      · cases h
        exact block139 C
      · cases h
        exact block140 C
) 192 _ _ _ (by decide) run141

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run142 :
    let X : List ℕ := [4455631,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [4194271,2195383,1048573,4621] 8911261 (opens X) (succProd X) X.prod (cands 17 X 8911261) = true := by
  decide +kernel

private theorem block142 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [4455631,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4194271,2195383,1048573,4621] 8911261 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run142

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run143 :
    let X : List ℕ := [2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 4194271), ([4455631,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2195383,1048573,4621], 8911261)] 192 X [2195383,1048573,4621] 2367487 (opens X) (succProd X) X.prod (cands 17 X 2367487) = true := by
  decide +kernel

private theorem block143 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1048573,4621] 2367487 → False :=
  chunk_sound C [([4194271,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 4194271), ([4455631,2672671,2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4194271,2195383,1048573,4621], 8911261)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block141 C
      · cases h
        exact block142 C
) 192 _ _ _ (by decide) run143

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run144 :
    let X : List ℕ := [2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 2367487)] 192 X [2195383,1048573,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block144 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1048573,4621] 2228221 → False :=
  chunk_sound C [([2367487,2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 2367487)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block143 C
) 192 _ _ _ (by decide) run144

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run145 :
    let X : List ℕ := [2672671,2367487,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,2195383,1048573,4621] 2672671 (opens X) (succProd X) X.prod (cands 17 X 2672671) = true := by
  decide +kernel

private theorem block145 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2672671,2367487,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,2195383,1048573,4621] 2672671 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run145

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run146 :
    let X : List ℕ := [1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2367487,2228221,2195383,1048573,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block146 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2367487,2228221,2195383,1048573,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run146

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run147 :
    let X : List ℕ := [1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 2228221), ([2672671,2367487,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,1048573,4621], 2672671), ([1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,2195383,1048573,4621], 2228221)] 192 X [2195383,1048573,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block147 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1048573,4621] 2228221 → False :=
  chunk_sound C [([2228221,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 2228221), ([2672671,2367487,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,1048573,4621], 2672671), ([1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2367487,2228221,2195383,1048573,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block144 C
      · cases h
        exact block145 C
      · cases h
        exact block146 C
) 192 _ _ _ (by decide) run147

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run148 :
    let X : List ℕ := [2195383,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1114111,1048573,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block148 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1114111,1048573,4621] 2195383 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run148

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run149 :
    let X : List ℕ := [524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,1114111,1048573,4621] 2097145 (opens X) (succProd X) X.prod (cands 17 X 2097145) = true := by
  decide +kernel

private theorem block149 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,1114111,1048573,4621] 2097145 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run149

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run150 :
    let X : List ℕ := [524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 2195383), ([1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 2228221), ([2195383,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,1048573,4621], 2195383), ([524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1114111,1048573,4621], 2097145)] 192 X [1048573,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block150 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,4621] 1048573 → False :=
  chunk_sound C [([2195383,1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 2195383), ([1114111,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1048573,4621], 2228221), ([2195383,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,1048573,4621], 2195383), ([524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,1114111,1048573,4621], 2097145)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block137 C
      · cases h
        exact block147 C
      · cases h
        exact block148 C
      · cases h
        exact block149 C
) 192 _ _ _ (by decide) run150

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run151 :
    let X : List ℕ := [2228221,2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [524287,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block151 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [524287,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run151

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run152 :
    let X : List ℕ := [2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,524287,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block152 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,524287,4621] 2195383 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run152

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run153 :
    let X : List ℕ := [2228221,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,524287,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block153 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2195383,524287,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run153

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run154 :
    let X : List ℕ := [1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,2195383,524287,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block154 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,2195383,524287,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run154

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run155 :
    let X : List ℕ := [1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2228221,2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,4621], 2228221), ([2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,524287,4621], 2195383), ([2228221,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,524287,4621], 2228221), ([1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,524287,4621], 2228221)] 192 X [524287,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block155 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [524287,4621] 1114111 → False :=
  chunk_sound C [([2228221,2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,4621], 2228221), ([2195383,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,524287,4621], 2195383), ([2228221,1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2195383,524287,4621], 2228221), ([1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,2195383,524287,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block151 C
      · cases h
        exact block152 C
      · cases h
        exact block153 C
      · cases h
        exact block154 C
) 192 _ _ _ (by decide) run155

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run156 :
    let X : List ℕ := [274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1114111,524287,4621] 2195377 (opens X) (succProd X) X.prod (cands 17 X 2195377) = true := by
  decide +kernel

private theorem block156 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1114111,524287,4621] 2195377 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run156

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run157 :
    let X : List ℕ := [274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 1048573), ([524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 1048573), ([1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,4621], 1114111), ([274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,524287,4621], 2195377)] 192 X [4621] 274423 (opens X) (succProd X) X.prod (cands 17 X 274423) = true := by
  decide +kernel

private theorem block157 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 274423 → False :=
  chunk_sound C [([1048573,524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 1048573), ([524287,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,4621], 1048573), ([1114111,274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,4621], 1114111), ([274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,524287,4621], 2195377)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h|h
      · cases h
        exact block109 C
      · cases h
        exact block150 C
      · cases h
        exact block155 C
      · cases h
        exact block156 C
) 192 _ _ _ (by decide) run157

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run158 :
    let X : List ℕ := [2228221,1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [274423,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block158 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2228221,1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [274423,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run158

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run159 :
    let X : List ℕ := [1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,274423,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block159 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,274423,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run159

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run160 :
    let X : List ℕ := [1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1114111,274423,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block160 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1114111,274423,4621] 1048573 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run160

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run161 :
    let X : List ℕ := [1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2228221,1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,4621], 2228221), ([1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,274423,4621], 2228221), ([1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,274423,4621], 1048573)] 192 X [274423,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block161 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [274423,4621] 1048573 → False :=
  chunk_sound C [([2228221,1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,4621], 2228221), ([1114111,1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,274423,4621], 2228221), ([1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1114111,274423,4621], 1048573)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block158 C
      · cases h
        exact block159 C
      · cases h
        exact block160 C
) 192 _ _ _ (by decide) run161

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run162 :
    let X : List ℕ := [1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2228221,1048573,274423,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block162 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [2228221,1048573,274423,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run162

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run163 :
    let X : List ℕ := [1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,274423,4621], 2228221)] 192 X [1048573,274423,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block163 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,274423,4621] 2228221 → False :=
  chunk_sound C [([1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [2228221,1048573,274423,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block162 C
) 192 _ _ _ (by decide) run163

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run164 :
    let X : List ℕ := [524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,274423,4621], 2228221)] 192 X [1048573,274423,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block164 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,274423,4621] 1048573 → False :=
  chunk_sound C [([1114111,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,274423,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block163 C
) 192 _ _ _ (by decide) run164

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run165 :
    let X : List ℕ := [1114111,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [524287,274423,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block165 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [524287,274423,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run165

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run166 :
    let X : List ℕ := [131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,4621], 1048573), ([524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,274423,4621], 1048573), ([1114111,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,274423,4621], 2228221)] 192 X [274423,4621] 524281 (opens X) (succProd X) X.prod (cands 17 X 524281) = true := by
  decide +kernel

private theorem block166 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [274423,4621] 524281 → False :=
  chunk_sound C [([1048573,524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,4621], 1048573), ([524287,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,274423,4621], 1048573), ([1114111,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,274423,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block161 C
      · cases h
        exact block164 C
      · cases h
        exact block165 C
) 192 _ _ _ (by decide) run166

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run167 :
    let X : List ℕ := [1114111,1048573,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [131071,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block167 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [131071,4621] 1114111 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run167

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run168 :
    let X : List ℕ := [1114111,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1048573,131071,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block168 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [1048573,131071,4621] 1114111 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run168

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run169 :
    let X : List ℕ := [524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1114111,1048573,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [131071,4621], 1114111), ([1114111,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,131071,4621], 1114111)] 192 X [131071,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block169 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [131071,4621] 1048573 → False :=
  chunk_sound C [([1114111,1048573,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [131071,4621], 1114111), ([1114111,524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [1048573,131071,4621], 1114111)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block167 C
      · cases h
        exact block168 C
) 192 _ _ _ (by decide) run169

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run170 :
    let X : List ℕ := [1114111,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [524287,131071,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block170 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [524287,131071,4621] 1114111 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run170

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run171 :
    let X : List ℕ := [1048573,524287,78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [274423,131071,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block171 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1048573,524287,78607,73951,3,5,7,13,67,2311,8191,16381,34303] [274423,131071,4621] 1048573 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run171

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run172 :
    let X : List ℕ := [78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1048573,524287,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,131071,4621], 1048573)] 192 X [274423,131071,4621] 314425 (opens X) (succProd X) X.prod (cands 17 X 314425) = true := by
  decide +kernel

private theorem block172 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [78607,73951,3,5,7,13,67,2311,8191,16381,34303] [274423,131071,4621] 314425 → False :=
  chunk_sound C [([1048573,524287,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,131071,4621], 1048573)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block171 C
) 192 _ _ _ (by decide) run172

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run173 :
    let X : List ℕ := [78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [131071,4621], 1048573), ([1114111,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,131071,4621], 1114111), ([78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,131071,4621], 314425)] 192 X [131071,4621] 157213 (opens X) (succProd X) X.prod (cands 17 X 157213) = true := by
  decide +kernel

private theorem block173 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [78607,73951,3,5,7,13,67,2311,8191,16381,34303] [131071,4621] 157213 → False :=
  chunk_sound C [([524287,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [131071,4621], 1048573), ([1114111,274423,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [524287,131071,4621], 1114111), ([78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,131071,4621], 314425)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block169 C
      · cases h
        exact block170 C
      · cases h
        exact block172 C
) 192 _ _ _ (by decide) run173

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run174 :
    let X : List ℕ := [78607,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 274423), ([131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,4621], 524281), ([78607,73951,3,5,7,13,67,2311,8191,16381,34303], [131071,4621], 157213)] 192 X [4621] 78607 (opens X) (succProd X) X.prod (cands 17 X 78607) = true := by
  decide +kernel

private theorem block174 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [78607,73951,3,5,7,13,67,2311,8191,16381,34303] [4621] 78607 → False :=
  chunk_sound C [([274423,131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 274423), ([131071,78607,73951,3,5,7,13,67,2311,8191,16381,34303], [274423,4621], 524281), ([78607,73951,3,5,7,13,67,2311,8191,16381,34303], [131071,4621], 157213)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block157 C
      · cases h
        exact block166 C
      · cases h
        exact block173 C
) 192 _ _ _ (by decide) run174

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run175 :
    let X : List ℕ := [1114111,1048573,524287,274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [78607,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block175 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,524287,274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303] [78607,4621] 1114111 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run175

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run176 :
    let X : List ℕ := [274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1114111,1048573,524287,274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303], [78607,4621], 1114111)] 192 X [78607,4621] 274423 (opens X) (succProd X) X.prod (cands 17 X 274423) = true := by
  decide +kernel

private theorem block176 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303] [78607,4621] 274423 → False :=
  chunk_sound C [([1114111,1048573,524287,274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303], [78607,4621], 1114111)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block175 C
) 192 _ _ _ (by decide) run176

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run177 :
    let X : List ℕ := [73951,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303], [78607,4621], 274423)] 192 X [78607,4621] 73951 (opens X) (succProd X) X.prod (cands 17 X 73951) = true := by
  decide +kernel

private theorem block177 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [73951,3,5,7,13,67,2311,8191,16381,34303] [78607,4621] 73951 → False :=
  chunk_sound C [([274423,131071,73951,3,5,7,13,67,2311,8191,16381,34303], [78607,4621], 274423)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block176 C
) 192 _ _ _ (by decide) run177

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run178 :
    let X : List ℕ := [2195383,1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [73951,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block178 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [73951,4621] 2195383 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run178

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run179 :
    let X : List ℕ := [1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,73951,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block179 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [2195383,73951,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run179

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run180 :
    let X : List ℕ := [2195383,1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [1048573,73951,4621] 2195383 (opens X) (succProd X) X.prod (cands 17 X 2195383) = true := by
  decide +kernel

private theorem block180 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [2195383,1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [1048573,73951,4621] 2195383 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run180

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run181 :
    let X : List ℕ := [1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2195383,1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [1048573,73951,4621], 2195383)] 192 X [1048573,73951,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block181 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [1048573,73951,4621] 1114111 → False :=
  chunk_sound C [([2195383,1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [1048573,73951,4621], 2195383)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block180 C
) 192 _ _ _ (by decide) run181

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run182 :
    let X : List ℕ := [628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([2195383,1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 2195383), ([1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [2195383,73951,4621], 2228221), ([1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [1048573,73951,4621], 1114111)] 192 X [73951,4621] 628591 (opens X) (succProd X) X.prod (cands 17 X 628591) = true := by
  decide +kernel

private theorem block182 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [73951,4621] 628591 → False :=
  chunk_sound C [([2195383,1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 2195383), ([1114111,1048573,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [2195383,73951,4621], 2228221), ([1114111,628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [1048573,73951,4621], 1114111)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block178 C
      · cases h
        exact block179 C
      · cases h
        exact block181 C
) 192 _ _ _ (by decide) run182

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run183 :
    let X : List ℕ := [1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [2195383,628591,73951,4621] 2228221 (opens X) (succProd X) X.prod (cands 17 X 2228221) = true := by
  decide +kernel

private theorem block183 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [2195383,628591,73951,4621] 2228221 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run183

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run184 :
    let X : List ℕ := [1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [2195383,628591,73951,4621], 2228221)] 192 X [628591,73951,4621] 1114111 (opens X) (succProd X) X.prod (cands 17 X 1114111) = true := by
  decide +kernel

private theorem block184 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [628591,73951,4621] 1114111 → False :=
  chunk_sound C [([1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [2195383,628591,73951,4621], 2228221)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block183 C
) 192 _ _ _ (by decide) run184

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run185 :
    let X : List ℕ := [524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [628591,73951,4621], 1114111)] 192 X [628591,73951,4621] 1048573 (opens X) (succProd X) X.prod (cands 17 X 1048573) = true := by
  decide +kernel

private theorem block185 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303] [628591,73951,4621] 1048573 → False :=
  chunk_sound C [([1114111,1048573,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [628591,73951,4621], 1114111)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block184 C
) 192 _ _ _ (by decide) run185

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run186 :
    let X : List ℕ := [131071,78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 628591), ([524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [628591,73951,4621], 1048573)] 192 X [73951,4621] 262141 (opens X) (succProd X) X.prod (cands 17 X 262141) = true := by
  decide +kernel

private theorem block186 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [131071,78607,3,5,7,13,67,2311,8191,16381,34303] [73951,4621] 262141 → False :=
  chunk_sound C [([628591,524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 628591), ([524287,274423,131071,78607,3,5,7,13,67,2311,8191,16381,34303], [628591,73951,4621], 1048573)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h
      · cases h
        exact block182 C
      · cases h
        exact block185 C
) 192 _ _ _ (by decide) run186

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run187 :
    let X : List ℕ := [78607,3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [131071,73951,4621] 157213 (opens X) (succProd X) X.prod (cands 17 X 157213) = true := by
  decide +kernel

private theorem block187 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [78607,3,5,7,13,67,2311,8191,16381,34303] [131071,73951,4621] 157213 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run187

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run188 :
    let X : List ℕ := [3,5,7,13,67,2311,8191,16381,34303]
    search 17 [] 192 X [78607,73951,4621] 124737 (opens X) (succProd X) X.prod (cands 17 X 124737) = true := by
  decide +kernel

private theorem block188 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [3,5,7,13,67,2311,8191,16381,34303] [78607,73951,4621] 124737 → False :=
  chunk_sound C [] (by simp) 192 _ _ _ (by decide) run188

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run189 :
    let X : List ℕ := [3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([131071,78607,3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 262141), ([78607,3,5,7,13,67,2311,8191,16381,34303], [131071,73951,4621], 157213), ([3,5,7,13,67,2311,8191,16381,34303], [78607,73951,4621], 124737)] 192 X [73951,4621] 62369 (opens X) (succProd X) X.prod (cands 17 X 62369) = true := by
  decide +kernel

private theorem block189 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [3,5,7,13,67,2311,8191,16381,34303] [73951,4621] 62369 → False :=
  chunk_sound C [([131071,78607,3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 262141), ([78607,3,5,7,13,67,2311,8191,16381,34303], [131071,73951,4621], 157213), ([3,5,7,13,67,2311,8191,16381,34303], [78607,73951,4621], 124737)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block186 C
      · cases h
        exact block187 C
      · cases h
        exact block188 C
) 192 _ _ _ (by decide) run189

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run190 :
    let X : List ℕ := [3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 78607), ([73951,3,5,7,13,67,2311,8191,16381,34303], [78607,4621], 73951), ([3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 62369)] 192 X [4621] 62369 (opens X) (succProd X) X.prod (cands 17 X 62369) = true := by
  decide +kernel

private theorem block190 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [3,5,7,13,67,2311,8191,16381,34303] [4621] 62369 → False :=
  chunk_sound C [([78607,73951,3,5,7,13,67,2311,8191,16381,34303], [4621], 78607), ([73951,3,5,7,13,67,2311,8191,16381,34303], [78607,4621], 73951), ([3,5,7,13,67,2311,8191,16381,34303], [73951,4621], 62369)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h|h|h
      · cases h
        exact block174 C
      · cases h
        exact block177 C
      · cases h
        exact block189 C
) 192 _ _ _ (by decide) run190

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem run191 :
    let X : List ℕ := [3,5,7,13,67,2311,8191,16381,34303]
    search 17 [([3,5,7,13,67,2311,8191,16381,34303], [4621], 62369)] 192 X [4621] 3899 (opens X) (succProd X) X.prod (cands 17 X 3899) = true := by
  decide +kernel

private theorem block191 {P : Finset ℕ} {m K K' : ℕ} (C : Ctx 17 P m K K') :
    St P [3,5,7,13,67,2311,8191,16381,34303] [4621] 3899 → False :=
  chunk_sound C [([3,5,7,13,67,2311,8191,16381,34303], [4621], 62369)] (by
      intro a b c h
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
      rcases h with h
      · cases h
        exact block190 C
) 192 _ _ _ (by decide) run191

theorem bound (n : ℕ) (h : Erdos1052.IsUnitaryPerfect n)
    (uniq : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=17)
    (he : 32 ≤ n.factorization 17) (hmod : padicValNat 2 n % 4 = 2)
    (hX : ∀ c ∈ ([3,5,7,13,67,2311,8191,16381,34303] : List ℕ), c∣n)
    (h46 : ¬4621∣n)
    (no13 : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → ¬13∣p+1)
    (gap : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → p∉([3,5,7,13,67,2311] : List ℕ) → 3899≤p) : padicValNat 2 n < 30 := by
  classical
  by_contra hlarge
  have hz : Nat.Prime 17 := by decide
  obtain ⟨hzn,hs⟩ := simple_of_unique_repeated h.2.ne' uniq
  let P := (n.primeFactors.erase 2).filter (fun r => r ∉ ({17} : Finset ℕ))
  obtain ⟨primes,E⟩ := kernel_balance_one h (Nat.mem_primeFactors.mpr ⟨hz,hzn,h.2.ne'⟩) (by decide) hs
  change ∀ p ∈ P, p.Prime ∧ p ≠ 2 at primes
  rw [Nat.factorization_def n Nat.prime_two] at E
  have mem (p : ℕ) (hp : p.Prime) (h2 : p≠2) (hz' : p≠17) (hd : p∣n) : p∈P :=
    Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨h2,Nat.mem_primeFactors.mpr ⟨hp,hd,h.2.ne'⟩⟩,by simpa using hz'⟩
  have den {p} (hp : p∈P) := Nat.dvd_of_mem_primeFactors (Finset.mem_of_mem_erase (Finset.mem_filter.mp hp).1)
  have exc {p} (hp : p∈P) : p≠17 := by simpa using (Finset.mem_filter.mp hp).2
  have hnz : ∀ {c : ℕ}, c ≠ 17 → c ∉ ({17} : Finset ℕ) := fun h h' => h (Finset.mem_singleton.mp h')
  obtain ⟨S1, _, S3, S4, _, S6, _, _⟩ := facts primes (prime_dvd_prime_pow (e := n.factorization 17) hz) E
  have hpow : (17 : ℚ)^32 ≤ (17 : ℚ)^(n.factorization 17) := pow_le_pow_right₀ (by norm_num) (by omega)
  have C : Ctx 17 P (padicValNat 2 n) (17^(n.factorization 17)) (1+17^(n.factorization 17)) := {
    hz := hz
    hz5 := by decide
    hP := primes
    E := E
    hK0 := by positivity
    hKK := by omega
    hKq := by
      push_cast
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      linarith
    s1 := fun c hc h2 h17 p hp hd => S1 c hc h2 (hnz h17) p hp hd
    s3 := fun c hc h2 h17 p hp q hq hd hd' => S3 c hc h2 (hnz h17) p hp q hq hd hd'
    s6 := fun c hc h2 h17 p hp => S6 c hc h2 (hnz h17) p hp
    hc5 := S4 5 (by decide) (by decide) (hnz (by decide)) (five_dvd_two_pow_add_one hmod)
    hc13 := fun p hp => no13 p (primes p hp).1 (primes p hp).2 (exc hp) (den hp)
    hm := by omega }
  have h46P : 4621 ∉ P := fun hp => h46 (den hp)
  apply block191 C
  refine ⟨?_, by decide, ?_, fun p hp hlt => ?_⟩
  · intro c hc
    have hd := hX c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> exact mem _ (by norm_num) (by decide) (by decide) hd
  · simpa using h46P
  · by_contra hn
    apply (not_le_of_gt hlt) (gap p (primes p hp).1 (primes p hp).2 (exc hp) (den hp) ?_)
    intro H
    apply hn
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at H ⊢
    tauto
/-- Original H3 with the 34303 supplier. Only the six original support primes are inputs. -/
theorem of_dvd (n : ℕ) (h : Erdos1052.IsUnitaryPerfect n)
    (uniq : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=17)
    (he : 32 ≤ n.factorization 17) (hmod : padicValNat 2 n % 4 = 2)
    (hX : ∀ c ∈ ([3,5,7,13,67,2311] : List ℕ), c∣n)
    (h46 : ¬4621∣n)
    (no13 : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → ¬13∣p+1)
    (gap : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → p∉([3,5,7,13,67,2311] : List ℕ) → 3899≤p) (hd : 34303∣n) : padicValNat 2 n < 30 := by
  by_contra hn
  obtain ⟨ha,hb,_⟩ := OMA.Support34303.forced n h uniq he hmod hX h46 no13 gap (by omega)
  apply hn
  apply bound n h uniq he hmod _ h46 no13 gap
  intro c hc
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
  rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> first | exact hX _ (by decide) | assumption
end OMA.Bound34303
#print axioms OMA.Bound34303.of_dvd
