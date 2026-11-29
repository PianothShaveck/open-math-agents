import Decimal

namespace A323831Bridge

open OMA.S_oeis_a323831

local notation "value" => Nat.ofDigits 10
private abbrev Decimal (xs : List ℕ) := ∀ a ∈ xs, a < 10

private theorem value_sublist {xs ys : List ℕ} (h : xs.Sublist ys) :
    value xs ≤ value ys := by
  induction h with
  | slnil => exact le_rfl
  | cons a h ih => rw [Nat.ofDigits_cons]; omega
  | cons_cons a h ih => simp only [Nat.ofDigits_cons]; omega

/-- If a singleton at the cut disappears from the suffix, the units digit
of the higher part also disappears in that same simultaneous pass. -/
theorem suffix_pass_split (lo hi : List ℕ) :
    ∃ lo' hi', localPass (lo ++ hi) = lo' ++ hi' ∧
      ((lo' = localPass lo ∧ value hi' ≤ value hi) ∨
        (∃ a, LastSingleton lo a ∧ localPass lo = lo' ++ [a] ∧
          10 * value hi' ≤ value hi)) := by
  unfold localPass
  rw [scan_append, Option.or_none, Option.or_none]
  have h := scan_change_right none hi.head? lo
  refine ⟨_, _, rfl, ?_⟩
  rcases h with eq | ⟨r, a, kept, sing, head, eq⟩
  · exact Or.inl ⟨eq, value_sublist (scan_sublist _ _ _)⟩
  · refine Or.inr ⟨a, sing, eq ▸ kept, ?_⟩
    have last : lo.getLast? = some a := by
      obtain ⟨p, rfl, _⟩ := sing
      simp
    cases hi with
    | nil => simp at head
    | cons b hi =>
      have e : b = a := Option.some.inj head
      subst b
      rw [last, scan.eq_2, if_pos (Or.inl rfl), Nat.ofDigits_cons]
      have sub := value_sublist (scan_sublist (some a) none hi)
      omega

/-- After the low piece is locally stable, each further loss of its last
digit divides the upper bound for the higher part by ten. -/
theorem stable_suffix_iterate {lo : List ℕ} (fixed : localPass lo = lo)
    (hi : List ℕ) (k : ℕ) :
    ∃ lo' hi', localPass^[k] (lo ++ hi) = lo' ++ hi' ∧
      lo' <+: lo ∧ 10^(lo.length - lo'.length) * value hi' ≤ value hi := by
  induction k with
  | zero => exact ⟨lo, hi, rfl, List.prefix_rfl, by simp⟩
  | succ k ih =>
    obtain ⟨u, v, eq, pref, cost⟩ := ih
    obtain ⟨u', v', pass, step⟩ := suffix_pass_split u v
    have st := fixed_prefix pref fixed
    refine ⟨u', v', by rw [Function.iterate_succ_apply', eq, pass], ?_, ?_⟩
    · rcases step with ⟨e, _⟩ | ⟨a, _, e, _⟩
      · rw [e, st]
        exact pref
      · exact (show u' <+: u from ⟨[a], e.symm.trans st⟩).trans pref
    · rcases step with ⟨e, le⟩ | ⟨a, _, e, le⟩
      · rw [e, st]
        exact (Nat.mul_le_mul_left _ le).trans cost
      · have len : u.length = u'.length + 1 := by
          rw [← st, e]
          simp
        have up := pref.length_le
        have exp : lo.length - u'.length = (lo.length - u.length) + 1 := by omega
        rw [exp, pow_succ, Nat.mul_assoc]
        exact (Nat.mul_le_mul_left _ le).trans cost

private theorem digits_append_higher (lo : List ℕ) (hd : Decimal lo)
    (hi : ℕ) (hh : 0 < hi) :
    Nat.digits 10 (value lo + 10^lo.length * hi) = lo ++ Nat.digits 10 hi := by
  have ne := Nat.ne_of_gt hh
  have notNil : Nat.digits 10 hi ≠ [] := Nat.digits_ne_nil_iff_ne_zero.mpr ne
  have v : value (lo ++ Nat.digits 10 hi) = value lo + 10^lo.length * hi := by
    rw [Nat.ofDigits_append, Nat.ofDigits_digits]
  rw [← v]
  apply Nat.digits_ofDigits 10 (by decide)
  · intro a ha
    rcases List.mem_append.mp ha with h | h
    · exact hd a h
    · exact Nat.digits_lt_base (by decide) h
  · intro h
    rw [List.getLast_append_right notNil]
    exact Nat.getLast_digit_ne_zero 10 ne

def SuffixDrops (bound n : ℕ) : Prop := ∃ k : ℕ, T^[k] n < bound

/-- Replay of successful calls. The boolean is true during a deletion
cascade and false between ordinary updates. -/
inductive SuffixReplay (depth suffix : ℕ) :
    Bool → ℕ → ℕ → ℕ → List ℕ → Prop where
  | smaller {j den off lo} :
      2^j * 10^lo.length ≤ 10^depth * den →
      2^j * 10^lo.length + off * 10^lo.length + value lo * den <
        10^depth * den + suffix * den →
      SuffixReplay depth suffix false j den off lo
  | double {j den off lo} :
      SuffixReplay depth suffix true (j+1) den
        (2*off + (doubleColumns 0 lo).2 * den) (doubleColumns 0 lo).1 →
      SuffixReplay depth suffix false j den off lo
  | unstable {j den off lo} :
      localPass lo ≠ lo →
      SuffixReplay depth suffix true j den off (localPass lo) →
      (∀ pre a, LastSingleton lo a → localPass lo = pre ++ [a] →
        SuffixReplay depth suffix true j (den*10) off pre) →
      SuffixReplay depth suffix true j den off lo
  | stable {j den off lo} :
      localPass lo = lo →
      (∀ pre, pre <+: lo →
        SuffixReplay depth suffix false j (den * 10^(lo.length-pre.length)) off pre) →
      SuffixReplay depth suffix true j den off lo

private theorem affine_smaller {depth suffix j den off H high : ℕ} {lo : List ℕ}
    (slope : 2^j * 10^lo.length ≤ 10^depth * den)
    (intercept : 2^j * 10^lo.length + off*10^lo.length + value lo*den <
      10^depth * den + suffix*den)
    (hH : 1 ≤ H) (upper : den*high ≤ 2^j*H+off) :
    value lo + 10^lo.length * high < 10^depth * H + suffix := by
  let A := 2^j * 10^lo.length
  let B := 10^depth * den
  let C := off*10^lo.length + value lo*den
  let D := suffix*den
  have slope' : A ≤ B := slope
  have intercept' : A + C < B + D := by
    dsimp [A,B,C,D]
    omega
  have lin : A*H+C < B*H+D := by
    have le := Nat.mul_le_mul_right (H-1) slope'
    have hsplit : H = (H-1)+1 := by omega
    conv_lhs => rw [hsplit, Nat.mul_add, Nat.mul_one]
    conv_rhs => rw [hsplit, Nat.mul_add, Nat.mul_one]
    omega
  have bound := Nat.mul_le_mul_right (10^lo.length) upper
  have left : den*(value lo+10^lo.length*high) ≤ A*H+C := by
    dsimp [A,C]
    rw [Nat.mul_add]
    calc
      _ = (den*high)*10^lo.length + value lo*den := by ac_rfl
      _ ≤ (2^j*H+off)*10^lo.length + value lo*den :=
        Nat.add_le_add_right bound _
      _ = _ := by rw [Nat.add_mul]; ac_rfl
  have right : B*H+D = den*(10^depth*H+suffix) := by
    dsimp [B,D]
    rw [Nat.mul_add]
    ac_rfl
  exact Nat.lt_of_mul_lt_mul_left (left.trans_lt (lin.trans_eq right))


private def ReplaySound (depth suffix : ℕ) (midPass : Bool) (j den off : ℕ)
    (lo : List ℕ) : Prop :=
  ∀ H, 1 ≤ H → Decimal lo → lo.length ≤ depth →
    if midPass then
      ∀ hi k, den * value hi ≤ 2^j * H + off →
        let out := localPass^[k] (lo ++ hi)
        localPass out = out → SuffixDrops (10^depth * H + suffix) (value out)
    else
      ∀ high, den * high ≤ 2^j * H + off →
        SuffixDrops (10^depth * H + suffix) (value lo + 10^lo.length * high)

private theorem zero_higher_drops {lo : List ℕ} (hd : Decimal lo) {depth suffix H : ℕ}
    (hlen : lo.length ≤ depth) (hH : 1 ≤ H) :
    SuffixDrops (10^depth * H + suffix) (value lo) := by
  have loVal := Nat.ofDigits_lt_base_pow_length (by decide : 1 < 10) hd
  have lenBound := Nat.pow_le_pow_right (by decide : 0 < 10) hlen
  have headBound := Nat.mul_le_mul_left (10^depth) hH
  simp only [Nat.mul_one] at headBound
  exact ⟨0, by simpa using show value lo < 10^depth * H + suffix by omega⟩

private theorem pass_sublist (w : List ℕ) : (localPass w).Sublist w :=
  scan_sublist none none w

private theorem localPass_pow (w : List ℕ) (k : ℕ) :
    localPass^[k] w = OMA.S_oeis_a323831.pass^[k] w := by
  rw [show localPass = OMA.S_oeis_a323831.pass from funext localPass_eq_pass]

private theorem double_step_bound {j den off H c high : ℕ}
    (upper : den * high ≤ 2^j * H + off) :
    den * (2*high+c) ≤ 2^(j+1)*H + (2*off+c*den) := by
  calc
    _ = 2*(den*high) + c*den := by ring
    _ ≤ 2*(2^j*H+off) + c*den := Nat.add_le_add_right (Nat.mul_le_mul_left 2 upper) _
    _ = _ := by rw [pow_succ]; ring

private theorem replay_sound {depth suffix : ℕ} {midPass : Bool} {j den off : ℕ}
    {lo : List ℕ} (r : SuffixReplay depth suffix midPass j den off lo) :
    ReplaySound depth suffix midPass j den off lo := by
  induction r with
  | @smaller j den off lo slope intercept =>
    intro H hH _ _
    simp only [if_false, Bool.false_eq_true]
    intro high upper
    exact ⟨0, affine_smaller slope intercept hH upper⟩
  | @double j den off lo next ih =>
    intro H hH hd hlen
    simp only [if_false, Bool.false_eq_true]
    intro high upper
    by_cases zero : high = 0
    · simpa [zero] using (zero_higher_drops (suffix := suffix) hd hlen hH)
    have highPos : 0 < high := Nat.pos_of_ne_zero zero
    let n := value lo + 10^lo.length * high
    let c := (doubleColumns 0 lo).2
    let dl := (doubleColumns 0 lo).1
    let dh := doubleHeadLE c (Nat.digits 10 high)
    have doubled : Nat.digits 10 (2*n) = dl ++ dh := by
      change Nat.digits 10 (2*(value lo + 10^lo.length*high)) = _
      rw [digits_double, digits_append_higher lo hd high highPos, doubleHeadLE_append]
    have upper' : den * value dh ≤ 2^(j+1)*H+(2*off+c*den) := by
      dsimp [dh]
      rw [doubleHeadLE_value, Nat.ofDigits_digits]
      exact double_step_bound upper
    let k := (dl ++ dh).length
    have st : localPass (localPass^[k] (dl ++ dh)) = localPass^[k] (dl ++ dh) :=
      localPass_iterate_stable _ le_rfl
    have dropped : SuffixDrops (10^depth*H+suffix) (value (localPass^[k] (dl ++ dh))) :=
      ih H hH (doubleColumns_digits _ _) (by rw [doubleColumns_length]; exact hlen)
        dh k upper' st
    have eq : T n = value (localPass^[k] (dl ++ dh)) := by
      unfold T strip
      rw [doubled, localPass_pow]
    obtain ⟨s, hs⟩ := dropped
    refine ⟨s+1, ?_⟩
    change T^[s+1] n < _
    rwa [Function.iterate_succ_apply, eq]
  | @unstable j den off lo unfixed next alternate ih ihAlt =>
    intro H hH hd hlen
    simp only [if_true]
    intro hi k upper st
    cases k with
    | zero =>
      exact (unfixed (fixed_prefix (List.prefix_append lo hi) st)).elim
    | succ k =>
      obtain ⟨l, h, eq, opt⟩ := suffix_pass_split lo hi
      rw [Function.iterate_succ_apply, eq] at st ⊢
      have passSub := pass_sublist lo
      have d₁ : Decimal (localPass lo) := fun a ha => hd a (passSub.subset ha)
      have l₁ := passSub.length_le.trans hlen
      rcases opt with ⟨same, smaller⟩ | ⟨a, single, kept, smaller⟩
      · subst l
        exact ih H hH d₁ l₁ h k ((Nat.mul_le_mul_left _ smaller).trans upper) st
      · have sub : l <+: localPass lo := ⟨[a], kept.symm⟩
        have upper' : (den*10)*value h ≤ 2^j*H+off := by
          rw [Nat.mul_assoc]
          exact (Nat.mul_le_mul_left _ smaller).trans upper
        exact ihAlt l a single kept H hH (fun b hb => d₁ b (sub.sublist.subset hb))
          (sub.length_le.trans l₁) h k upper' st
  | @stable j den off lo fixed all ih =>
    intro H hH hd hlen
    simp only [if_true]
    intro hi k upper _
    obtain ⟨l, h, eq, pref, cost⟩ := stable_suffix_iterate fixed hi k
    rw [eq, Nat.ofDigits_append]
    have upper' : (den * 10^(lo.length-l.length))*value h ≤ 2^j*H+off := by
      rw [Nat.mul_assoc]
      exact (Nat.mul_le_mul_left _ cost).trans upper
    exact ih l pref H hH (fun a ha => hd a (pref.sublist.subset ha))
      (pref.length_le.trans hlen) (value h) upper'

/-- A successful replay at the root proves strict descent for all positive
higher parts, without enumerating them. -/
theorem skip_suffix (lo : List ℕ) (hd : ∀ a ∈ lo, a < 10)
    (r : SuffixReplay lo.length (Nat.ofDigits 10 lo) false 0 1 0 lo)
    (H : ℕ) (hH : 0 < H) :
    SuffixDrops (10^lo.length * H + Nat.ofDigits 10 lo)
      (10^lo.length * H + Nat.ofDigits 10 lo) := by
  have sound := replay_sound r H hH hd le_rfl
  have d := sound H (by simp)
  simpa [Nat.add_comm] using d


/-- The direct test is needed for a visited canonical word itself. A
successful replay at that node covers only its proper extensions. -/
def DirectSuffixCheck (base steps : ℕ) (lo : List ℕ) : Prop :=
  lo.getLast? ≠ some 0 → base < value lo →
    ∃ k : Fin (steps+1), T^[k.val] (value lo) < value lo

/-- A finite traversal of the suffix tree. The final level can omit zero
extensions, which cannot be canonical integers of that final length. -/
inductive SuffixCover (depth base steps : ℕ) : List ℕ → Prop where
  | prune {lo} :
      DirectSuffixCheck base steps lo →
      SuffixReplay lo.length (value lo) false 0 1 0 lo →
      SuffixCover depth base steps lo
  | finish {lo} :
      depth ≤ lo.length →
      DirectSuffixCheck base steps lo →
      SuffixCover depth base steps lo
  | branch {lo} :
      DirectSuffixCheck base steps lo →
      (∀ a : Fin 10, lo.getLast? ≠ some a.val →
        (lo.length+1 = depth → a.val ≠ 0) →
        SuffixCover depth base steps (lo ++ [a.val])) →
      SuffixCover depth base steps lo

private theorem value_pos_of_last {hi : List ℕ} (hne : hi ≠ [])
    (last : hi.getLast? ≠ some 0) : 0 < value hi := by
  induction hi using List.reverseRecOn with
  | nil => exact (hne rfl).elim
  | append_singleton u a ih =>
    have pos : 0 < a := by
      simp at last
      omega
    rw [Nat.ofDigits_append, Nat.ofDigits_singleton]
    positivity

private theorem fixed_no_repeat_at_end {lo : List ℕ} {a : ℕ}
    (fixed : localPass (lo ++ [a]) = lo ++ [a]) : lo.getLast? ≠ some a := by
  intro eq
  induction lo using List.reverseRecOn with
  | nil => simp at eq
  | append_singleton r b ih =>
    have e : b = a := by simpa using eq
    subst b
    rw [List.append_assoc] at fixed
    have h : scan r.getLast? [a,a] none = [] := by simp [scan]
    unfold localPass at fixed
    rw [scan_append] at fixed
    simp only [Option.or_none] at fixed
    change scan none r (some a) ++ scan r.getLast? [a,a] none = r ++ [a,a] at fixed
    rw [h, List.append_nil] at fixed
    have len := (scan_sublist none (some a) r).length_le
    rw [fixed] at len
    simp at len

private theorem cover_word {depth base steps : ℕ} {lo : List ℕ}
    (cover : SuffixCover depth base steps lo) :
    ∀ hi, (lo ++ hi).length ≤ depth → Decimal (lo ++ hi) →
      localPass (lo ++ hi) = lo ++ hi → (lo ++ hi).getLast? ≠ some 0 →
      base < value (lo ++ hi) → SuffixDrops (value (lo ++ hi)) (value (lo ++ hi)) := by
  have direct {w : List ℕ} (check : DirectSuffixCheck base steps w)
      (can : w.getLast? ≠ some 0) (gt : base < value w) :
      SuffixDrops (value w) (value w) := by
    obtain ⟨k, hk⟩ := check can gt
    exact ⟨k.val, hk⟩
  induction cover with
  | @prune lo check replay =>
    intro hi len dig fixed can gt
    by_cases emp : hi = []
    · subst hi
      simpa using direct check (by simpa using can) (by simpa using gt)
    · have hiLast : hi.getLast? ≠ some 0 := by
        intro h
        apply can
        simp [List.getLast?_append, h]
      have hiPos := value_pos_of_last emp hiLast
      have loDigits : Decimal lo := fun a ha => dig a (List.mem_append_left _ ha)
      rw [Nat.ofDigits_append, Nat.add_comm]
      exact skip_suffix lo loDigits replay (value hi) hiPos
  | @finish lo done check =>
    intro hi len dig fixed can gt
    have emp : hi = [] := by
      apply List.length_eq_zero_iff.mp
      simp only [List.length_append] at len
      omega
    subst hi
    simpa using direct check (by simpa using can) (by simpa using gt)
  | @branch lo check children ih =>
    intro hi len digits fixed can gt
    cases hi with
    | nil => simpa using direct check (by simpa using can) (by simpa using gt)
    | cons a rest =>
      have eq : lo ++ a :: rest = (lo ++ [a]) ++ rest := by simp [List.append_assoc]
      have ha := digits a (List.mem_append_right _ (by simp))
      have pre : lo ++ [a] <+: lo ++ a :: rest := ⟨rest, eq.symm⟩
      have distinct := fixed_no_repeat_at_end (fixed_prefix pre fixed)
      have nonzero : lo.length+1 = depth → a ≠ 0 := by
        intro atDepth
        have e : rest = [] := by
          apply List.length_eq_zero_iff.mp
          simp only [List.length_append, List.length_cons] at len
          omega
        subst rest
        simpa [List.getLast?_append] using can
      rw [eq] at len digits fixed can gt ⊢
      exact ih ⟨a,ha⟩ distinct nonzero rest len digits fixed can gt

/-- A successful finite traversal proves a genuine smaller iterate for every
stable canonical word in the target digit range. -/
theorem suffix_cover_descent {depth base steps : ℕ}
    (cover : SuffixCover depth base steps []) (n : ℕ) (large : base < n)
    (digits : decimalLength n ≤ depth) (fixed : fixedDigits n) :
    SuffixDrops n n := by
  let w := Nat.digits 10 n
  change w.length ≤ depth at digits
  change localPass w = w at fixed
  have nz : n ≠ 0 := by omega
  have hn : w ≠ [] := Nat.digits_ne_nil_iff_ne_zero.mpr nz
  have last : w.getLast? ≠ some 0 := by
    rw [List.getLast?_eq_some_getLast hn]
    exact fun e => Nat.getLast_digit_ne_zero 10 nz (Option.some.inj e)
  have d : Decimal w := fun a h => Nat.digits_lt_base (by decide) h
  have val : value w = n := Nat.ofDigits_digits _ _
  have got := cover_word cover w (by simpa only [List.nil_append] using digits)
    (by simpa only [List.nil_append] using d) (by simpa only [List.nil_append] using fixed)
    (by simpa only [List.nil_append] using last) (by simpa only [List.nil_append, val] using large)
  simpa only [List.nil_append, val] using got

/-- Combine the finite traversal with entry below 10^15 and the basin
already verified in R1. -/
theorem convergence_of_suffix_cover {steps : ℕ}
    (cover : SuffixCover 15 100 steps [])
    (enters : ∀ n : ℕ, ∃ k : ℕ, T^[k] n < 10^15) :
    ∀ n : ℕ, ∃ k : ℕ, T^[k] n = 0 ∨ T^[k] n = 1 ∨ T^[k] n = 5 := by
  have stable_small (n : ℕ) (inside : n < 10^15) (fixed : fixedDigits n) :
      ∃ k : ℕ, T^[k] n = 0 ∨ T^[k] n = 1 ∨ T^[k] n = 5 := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases small : n ≤ 100
      · exact OMA.R_oeis_a323831_R1.small_convergence n small
      · have d := (Nat.digits_length_le_iff (by decide : 1 < 10) n).mpr inside
        obtain ⟨k, hk⟩ := suffix_cover_descent cover n (by omega) d fixed
        have stable : fixedDigits (T^[k] n) := by
          cases k with
          | zero => exact fixed
          | succ k => rw [Function.iterate_succ_apply']; exact T_fixedDigits _
        obtain ⟨l, hl⟩ := ih _ hk (hk.trans inside) stable
        exact ⟨l+k, by simpa only [Function.iterate_add_apply] using hl⟩
  intro n
  obtain ⟨i, hi⟩ := enters (T n)
  have fixed : fixedDigits (T^[i] (T n)) := by
    cases i with
    | zero => exact T_fixedDigits _
    | succ i => rw [Function.iterate_succ_apply']; exact T_fixedDigits _
  obtain ⟨j, hj⟩ := stable_small _ hi fixed
  exact ⟨j + (i+1), by simpa only [Function.iterate_add_apply, Function.iterate_succ_apply] using hj⟩

end A323831Bridge
