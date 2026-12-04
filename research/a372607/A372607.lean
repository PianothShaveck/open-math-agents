import OMAStatements.S_oeis_a372607
namespace LudicSieve

open OMA.S_oeis_a372607

theorem dropEvery_append (k i : ℕ) (xs ys : List ℕ) :
    dropEvery k i (xs ++ ys) =
      dropEvery k i xs ++ dropEvery k (i + xs.length) ys := by
  induction xs generalizing i with
  | nil => simp [dropEvery]
  | cons x xs ih =>
    simp only [List.cons_append, List.length_cons, dropEvery]
    rw [show i + (xs.length + 1) = i + 1 + xs.length by omega, ih]
    split <;> simp_all

theorem dropEvery_congr (k i j : ℕ) (h : i % k = j % k) (xs : List ℕ) :
    dropEvery k i xs = dropEvery k j xs := by
  induction xs generalizing i j with
  | nil => rfl
  | cons x xs ih =>
    have hh : (i + 1) % k = (j + 1) % k := by
      rw [Nat.add_mod i 1 k, Nat.add_mod j 1 k, h]
    simp only [dropEvery, ih _ _ hh, h]

theorem dropEvery_tail (k : ℕ) (xs : List ℕ) (i : ℕ)
    (hi : 0 < i) (h : i + xs.length ≤ k) :
    dropEvery k i xs = xs := by
  induction xs generalizing i with
  | nil => rfl
  | cons x xs ih =>
    have hik : i < k := by simpa using Nat.lt_of_lt_of_le (Nat.lt_add_of_pos_right (show 0 < (x :: xs).length by simp)) h
    simp only [dropEvery, Nat.mod_eq_of_lt hik, if_neg hi.ne']
    rw [ih (i+1) (by omega) (by simp only [List.length_cons] at h; omega)]

theorem dropEvery_only_head (k : ℕ) (xs : List ℕ) (h : (k :: xs).length ≤ k) :
    dropEvery k 0 (k :: xs) = xs := by
  simp only [dropEvery, Nat.zero_mod, ite_true, Nat.zero_add]
  exact dropEvery_tail _ _ _ (by decide) (by simpa [Nat.add_comm] using h)

private def cuts (k i : ℕ) : ℕ := (i + (k - 1)) / k

private theorem cuts_succ (k i : ℕ) (hk : 0 < k) :
    cuts k (i+1) = cuts k i + if i % k = 0 then 1 else 0 := by
  let r := i % k
  let q := i / k
  have hr : r < k := Nat.mod_lt _ hk
  have hi : i = k*q+r := by simpa [r,q,Nat.add_comm] using (Nat.mod_add_div i k).symm
  have h1 : i+1+(k-1) = k*q+(r+k) := by rw [hi]; omega
  have h2 : i+(k-1) = k*q+(r+(k-1)) := by rw [hi, Nat.add_assoc]
  simp only [cuts, h1, h2, Nat.mul_add_div hk]
  change q + (r+k)/k = q + (r+(k-1))/k + if r = 0 then 1 else 0
  have hh : (r+k)/k = 1 := by
    conv_lhs => congr; rw [← Nat.mul_one k]
    rw [Nat.add_mul_div_left _ _ hk, Nat.div_eq_of_lt hr, Nat.zero_add]
  rw [hh]
  by_cases h : r = 0
  · rw [if_pos h, h, Nat.zero_add, Nat.div_eq_of_lt (by omega : k - 1 < k), Nat.add_zero]
  · rw [if_neg h]
    have : r + (k-1) = (r-1) + k := by omega
    have hy : ((r-1)+k)/k = 1 := by
      conv_lhs => congr; rw [← Nat.mul_one k]
      rw [Nat.add_mul_div_left _ _ hk, Nat.div_eq_of_lt (by omega : r-1 < k), Nat.zero_add]
    rw [this, hy, Nat.add_zero]

theorem dropEvery_length_add_cuts (k i : ℕ) (hk : 0 < k) (xs : List ℕ) :
    (dropEvery k i xs).length + cuts k (i+xs.length) = xs.length + cuts k i := by
  induction xs generalizing i with
  | nil => simp [dropEvery]
  | cons x xs ih =>
    simp only [List.length_cons, dropEvery]
    rw [show i + (xs.length + 1) = i + 1 + xs.length by omega]
    have hs := cuts_succ k i hk
    have hh := ih (i+1)
    by_cases hb : i % k = 0
    · simp only [hb, if_true] at hs ⊢
      omega
    · simp only [hb, if_false, List.length_cons] at hs ⊢
      omega

theorem dropEvery_length (k : ℕ) (hk : 0 < k) (xs : List ℕ) :
    (dropEvery k 0 xs).length =
      xs.length - (xs.length + (k - 1))/k := by
  have h := dropEvery_length_add_cuts k 0 hk xs
  simp only [cuts, Nat.zero_add, Nat.div_eq_of_lt (by omega : k-1 < k), Nat.add_zero] at h
  omega

theorem dropEvery_length_of_mul (k t : ℕ) (hk : 0 < k) (xs : List ℕ)
    (hx : xs.length = k*t) :
    (dropEvery k 0 xs).length = (k-1)*t := by
  rw [dropEvery_length k hk, hx, Nat.mul_add_div hk,
    Nat.div_eq_of_lt (by omega : k-1 < k), Nat.add_zero]
  simpa only [Nat.one_mul] using (Nat.sub_mul k 1 t).symm

theorem dropEvery_sublist (k i : ℕ) (xs : List ℕ) : List.Sublist (dropEvery k i xs) xs := by
  induction xs generalizing i with
  | nil => simp [dropEvery]
  | cons x xs ih =>
    simp only [dropEvery]
    split
    · exact (ih (i+1)).cons x
    · exact (ih (i+1)).cons_cons x

theorem sieveHeads_sublist (fuel : ℕ) (xs : List ℕ) : List.Sublist (sieveHeads fuel xs) xs := by
  induction fuel generalizing xs with
  | zero => simp [sieveHeads]
  | succ fuel ih =>
    cases xs with
    | nil => simp [sieveHeads]
    | cons k xs =>
      simp only [sieveHeads]
      change List.Sublist (k :: sieveHeads fuel (dropEvery k 1 xs)) (k :: xs)
      exact ((ih _).trans (dropEvery_sublist k 1 xs)).cons_cons _

theorem sieveHeads_fuel (fuel extra : ℕ) (xs : List ℕ) (h : xs.length ≤ fuel) :
    sieveHeads (fuel+extra) xs = sieveHeads fuel xs := by
  induction fuel generalizing xs with
  | zero =>
    have : xs = [] := List.eq_nil_of_length_eq_zero (by omega)
    cases extra <;> simp [this, sieveHeads]
  | succ fuel ih =>
    cases xs with
    | nil => cases extra <;> simp [sieveHeads]
    | cons k xs =>
      rw [show fuel + 1 + extra = (fuel+extra)+1 by omega]
      simp only [sieveHeads, dropEvery, Nat.zero_mod, ite_true, Nat.zero_add]
      rw [ih _ ((dropEvery_sublist k 1 xs).length_le.trans (by simpa using h))]

theorem sieveHeads_append_single (fuel : ℕ) (xs : List ℕ) (y : ℕ) :
    sieveHeads fuel (xs ++ [y]) = sieveHeads fuel xs ∨
      sieveHeads fuel (xs ++ [y]) = sieveHeads fuel xs ++ [y] := by
  induction fuel generalizing xs with
  | zero => exact Or.inl rfl
  | succ fuel ih =>
    cases xs with
    | nil => exact Or.inr (by cases fuel <;> simp [sieveHeads, dropEvery])
    | cons k xs =>
      simp only [List.cons_append, sieveHeads, dropEvery, Nat.zero_mod, ite_true, Nat.zero_add]
      rw [dropEvery_append]
      by_cases h : (1+xs.length) % k = 0
      · simp [dropEvery, h]
      · simp only [dropEvery, h, if_false]
        rcases ih (dropEvery k 1 xs) with h' | h'
        · exact Or.inl (congrArg (k :: ·) h')
        · exact Or.inr (congrArg (k :: ·) h')

def heads (x : ℕ) : List ℕ := sieveHeads x (List.range' 2 (x-1))

def headCount (x : ℕ) : ℕ := (heads x).length

theorem heads_succ (x : ℕ) (hx : 1 ≤ x) :
    heads (x+1) = heads x ∨ heads (x+1) = heads x ++ [x+1] := by
  unfold heads
  have hh : List.range' 2 (x+1-1) = List.range' 2 (x-1) ++ [x+1] := by
    have hg : x+1-1 = (x-1)+1 := by omega
    rw [hg]
    have h := List.range'_append_1 (s := 2) (m := x-1) (n := 1)
    have h2 : 2 + (x-1) = x+1 := by omega
    simpa [h2, List.range'_succ] using h.symm
  rw [hh]
  have hf : sieveHeads (x+1) (List.range' 2 (x-1)) =
      sieveHeads x (List.range' 2 (x-1)) :=
    sieveHeads_fuel x 1 _ (by simp)
  simpa only [hf] using sieveHeads_append_single (x+1) (List.range' 2 (x-1)) (x+1)

theorem isLudic_iff_count_succ (x : ℕ) (hx : 1 ≤ x) :
    IsLudic (x+1) ↔ headCount (x+1) = headCount x + 1 := by
  have hm : x+1 ∉ heads x := by
    intro hy
    have hr := (sieveHeads_sublist x (List.range' 2 (x-1))).subset hy
    simp only [List.mem_range'_1] at hr
    omega
  unfold IsLudic headCount
  change x+1 = 1 ∨ (2 ≤ x+1 ∧ x+1 ∈ heads (x+1)) ↔ _
  rcases heads_succ x hx with h | h <;> simp [h, hm] <;> omega

/-- Execute specified deletion factors, independently of the current head. -/
def run : List ℕ → List ℕ → List ℕ
  | [], xs => xs
  | k :: ks, xs => run ks (dropEvery k 0 xs)

/-- Each specified factor is the head at its deletion stage. -/
def agrees : List ℕ → List ℕ → Prop
  | [], _ => True
  | k :: ks, xs => ∃ tl, xs = k :: tl ∧ agrees ks (dropEvery k 0 xs)

theorem agrees_append (ks xs ys : List ℕ) (h : agrees ks xs) : agrees ks (xs++ys) := by
  induction ks generalizing xs ys with
  | nil => trivial
  | cons k ks ih =>
    obtain ⟨tl, rfl, htl⟩ := h
    refine ⟨tl++ys, rfl, ?_⟩
    rw [dropEvery_append]
    exact ih _ _ htl

theorem sieveHeads_split (ks xs : List ℕ) (fuel : ℕ) (h : agrees ks xs) :
    sieveHeads (ks.length+fuel) xs = ks ++ sieveHeads fuel (run ks xs) := by
  induction ks generalizing xs with
  | nil => simp [run]
  | cons k ks ih =>
    obtain ⟨tl, rfl, htl⟩ := h
    rw [show (k :: ks).length + fuel = ks.length + fuel + 1 by simp; omega]
    simp only [sieveHeads, run, List.cons_append]
    rw [ih _ htl]

theorem run_sublist (ks xs : List ℕ) : List.Sublist (run ks xs) xs := by
  induction ks generalizing xs with
  | nil => simp [run]
  | cons k ks ih =>
    exact (ih (dropEvery k 0 xs)).trans (dropEvery_sublist k 0 xs)

theorem dropEvery_map (f : ℕ → ℕ) (k i : ℕ) (xs : List ℕ) :
    dropEvery k i (xs.map f) = (dropEvery k i xs).map f := by
  induction xs generalizing i with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, dropEvery, ih]
    split <;> rfl

theorem run_map (f : ℕ → ℕ) (ks xs : List ℕ) :
    run ks (xs.map f) = (run ks xs).map f := by
  induction ks generalizing xs with
  | nil => rfl
  | cons k ks ih => simp only [run, dropEvery_map, ih]

theorem run_append_of_dvd (ks xs ys : List ℕ) (hk : ∀ k ∈ ks, 0 < k)
    (h : ks.prod ∣ xs.length) :
    run ks (xs++ys) = run ks xs ++ run ks ys := by
  induction ks generalizing xs ys with
  | nil => rfl
  | cons k ks ih =>
    have hpos := hk k (by simp)
    obtain ⟨q, hq⟩ := h
    simp only [List.prod_cons, mul_assoc] at hq
    have hmod : (0 + xs.length) % k = 0 := by simp [hq]
    simp only [run, dropEvery_append, dropEvery_congr k _ 0 (hmod.trans (Nat.zero_mod _).symm)]
    refine ih _ _ (fun j hj => hk j (by simp [hj])) ?_
    rw [dropEvery_length_of_mul k _ hpos _ hq]
    exact ⟨(k-1)*q, by ac_rfl⟩

/-- A left-hand length preserves the phase of a prescribed series of sieves
when each stage divides the live length at the start of that stage. -/
def PhaseStable : List ℕ → ℕ → Prop
  | [], _ => True
  | k :: ks, len => k ∣ len ∧ PhaseStable ks ((k-1)*(len/k))

instance (ks : List ℕ) (len : ℕ) : Decidable (PhaseStable ks len) :=
  match ks with
  | [] => isTrue True.intro
  | k :: ks =>
    letI : Decidable (PhaseStable ks ((k-1)*(len/k))) := instDecidablePhaseStable ks _
    inferInstanceAs (Decidable (k ∣ len ∧ PhaseStable ks ((k-1)*(len/k))))

theorem phase_scale (ks : List ℕ) (len q : ℕ)
    (hk : ∀ k ∈ ks, 0 < k) (h : PhaseStable ks len) : PhaseStable ks (len*q) := by
  induction ks generalizing len with
  | nil => trivial
  | cons k ks ih =>
    have hpos := hk k (by simp)
    obtain ⟨hl, hh⟩ := h
    obtain ⟨u, rfl⟩ := hl
    have hr : (k*u*q)/k = u*q := by
      rw [mul_assoc, Nat.mul_div_cancel_left _ hpos]
    refine ⟨⟨u*q, mul_assoc _ _ _⟩, ?_⟩
    rw [hr, ← mul_assoc]
    have hu : (k*u)/k = u := Nat.mul_div_cancel_left _ hpos
    rw [hu] at hh
    exact ih _ (fun j hj => hk j (by simp [hj])) hh

theorem run_append_of_phase (ks xs ys : List ℕ) (hk : ∀ k ∈ ks, 0 < k)
    (h : PhaseStable ks xs.length) :
    run ks (xs++ys) = run ks xs ++ run ks ys := by
  induction ks generalizing xs ys with
  | nil => rfl
  | cons k ks ih =>
    have hpos := hk k (by simp)
    obtain ⟨hl, hp⟩ := h
    obtain ⟨q, hq⟩ := hl
    have hmod : (0 + xs.length) % k = 0 := by simp [hq]
    simp only [run, dropEvery_append, dropEvery_congr k _ 0 (hmod.trans (Nat.zero_mod _).symm)]
    refine ih _ _ (fun j hj => hk j (by simp [hj])) ?_
    rw [dropEvery_length_of_mul k _ hpos _ hq]
    rwa [hq, Nat.mul_div_cancel_left _ hpos] at hp

theorem translate_ludic_of_wheel
    (wheel : List ℕ) {base limit f d : ℕ}
    (hlarge : base ≤ f) (hhead : ∀ k ∈ wheel, k ≤ base+1)
    (hsize : wheel.length ≤ f+d) (hphase : PhaseStable wheel f)
    (hpositive : ∀ k ∈ wheel, 0 < k)
    (hagree : agrees wheel (List.range' 2 base))
    (hsurvive : ∀ j : Fin (limit+1),
      j.val ∈ run wheel (List.range' 2 (j.val-1)) → IsLudic j.val)
    (hd : 2 ≤ d) (hd' : d ≤ limit) (hh : IsLudic (f+d)) : IsLudic d := by
  let xs := List.range' 2 f
  let ys := List.range' 2 (d-1)
  have hl : List.range' 2 (f+d-1) = xs ++ ys.map (· + f) := by
    have h0 : f+d-1 = f+(d-1) := by omega
    rw [h0, ← List.range'_append_1]
    simp [xs, ys, List.map_add_range', Nat.add_comm]
  have hag : agrees wheel xs := by
    have he : f = base+(f-base) := by omega
    have : xs = List.range' 2 base ++ List.range' (2+base) (f-base) := by
      unfold xs
      symm
      simpa only [← he] using
        (List.range'_append_1 (s := 2) (m := base) (n := f-base))
    rw [this]
    exact agrees_append _ _ _ hagree
  have hsplitPhase : PhaseStable wheel xs.length := by simpa [xs] using hphase
  have hm : f+d ∈ sieveHeads (f+d) (List.range' 2 (f+d-1)) := by
    rcases hh with h | h
    · omega
    · exact h.2
  have hsplit : f+d = wheel.length+(f+d-wheel.length) := by omega
  rw [hl, hsplit, sieveHeads_split _ _ _ (agrees_append _ _ _ hag)] at hm
  rcases List.mem_append.1 hm with hk | ht
  · have := hhead _ hk
    omega
  · have hz := (sieveHeads_sublist _ _).subset ht
    rw [run_append_of_phase _ _ _ hpositive hsplitPhase, run_map] at hz
    rcases List.mem_append.1 hz with hx | hy
    · have hxx := (run_sublist _ _).subset hx
      simp only [xs, List.mem_range'_1] at hxx
      omega
    · obtain ⟨x, hmem, heq⟩ := List.mem_map.1 hy
      have : x = d := by omega
      subst x
      exact hsurvive ⟨d, by omega⟩ hmem

private def wheel : List ℕ := [2,3,5,7,11,13,17,23,25,29]

private theorem wheel_agrees : agrees wheel (List.range' 2 28) := by
  unfold wheel
  repeat' first | exact True.intro | refine ⟨_, rfl, ?_⟩

private theorem wheel_pos : ∀ k ∈ wheel, 0 < k := by decide

private theorem wheel_phase : PhaseStable wheel 1702550850 := by decide

private theorem wheel_length : wheel.length = 10 := rfl

private theorem wheel_bound : ∀ k ∈ wheel, k ≤ 29 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem wheel_survivors (d : Fin 253) :
    d.val ∈ run wheel (List.range' 2 (d.val-1)) → IsLudic d.val := by
  have hh : ∀ j : Fin 253, j.val ∈ run wheel (List.range' 2 (j.val-1)) →
      j.val = 1 ∨ (2 ≤ j.val ∧ j.val ∈ sieveHeads j.val (List.range' 2 (j.val-1))) := by
    decide
  exact hh d

theorem translate_ludic_window {f d : ℕ} (hf : 0 < f) (hperiod : 1702550850 ∣ f)
    (hd : 2 ≤ d) (hd' : d ≤ 252) (hh : IsLudic (f+d)) : IsLudic d := by
  have hbound := Nat.le_of_dvd hf hperiod
  exact translate_ludic_of_wheel wheel (base := 28) (limit := 252) (by omega) wheel_bound
    (by rw [wheel_length]; omega) (by obtain ⟨q, rfl⟩ := hperiod; exact phase_scale wheel _ q wheel_pos wheel_phase)
    wheel_pos wheel_agrees wheel_survivors hd hd' hh

private def wheelExtended : List ℕ := [2,3,5,7,11,13,17,23,25,29,37]

private theorem wheelExtended_agrees : agrees wheelExtended (List.range' 2 36) := by
  unfold wheelExtended
  repeat' first | exact True.intro | refine ⟨_, rfl, ?_⟩

private theorem wheelExtended_pos : ∀ k ∈ wheelExtended, 0 < k := by decide

private theorem wheelExtended_phase : PhaseStable wheelExtended 62994381450 := by decide

private theorem wheelExtended_length : wheelExtended.length = 11 := rfl

private theorem wheelExtended_bound : ∀ k ∈ wheelExtended, k ≤ 37 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem wheelExtended_survivors (d : Fin 293) :
    d.val ∈ run wheelExtended (List.range' 2 (d.val-1)) → IsLudic d.val := by
  have hh : ∀ j : Fin 293, j.val ∈ run wheelExtended (List.range' 2 (j.val-1)) →
      j.val = 1 ∨ (2 ≤ j.val ∧ j.val ∈ sieveHeads j.val (List.range' 2 (j.val-1))) := by
    decide
  exact hh d

theorem translate_ludic_window_extended {f d : ℕ} (hf : 0 < f) (hperiod : 62994381450 ∣ f)
    (hd : 2 ≤ d) (hd' : d ≤ 292) (hh : IsLudic (f+d)) : IsLudic d := by
  have hbound := Nat.le_of_dvd hf hperiod
  exact translate_ludic_of_wheel wheelExtended (base := 36) (limit := 292) (by omega) wheelExtended_bound
    (by rw [wheelExtended_length]; omega) (by obtain ⟨q, rfl⟩ := hperiod; exact phase_scale wheelExtended _ q wheelExtended_pos wheelExtended_phase)
    wheelExtended_pos wheelExtended_agrees wheelExtended_survivors hd hd' hh

theorem agrees_sieveHeads (fuel : ℕ) (xs : List ℕ) : agrees (sieveHeads fuel xs) xs := by
  induction fuel generalizing xs with
  | zero => trivial
  | succ fuel ih =>
    cases xs with
    | nil => trivial
    | cons k tl => exact ⟨tl, rfl, ih _⟩

theorem run_length_of_multiple (ks xs : List ℕ) (q : ℕ)
    (hpos : ∀ k ∈ ks, 0 < k) (hm : xs.length = ks.prod*q) :
    (run ks xs).length = ((ks.map (· - 1)).prod)*q := by
  induction ks generalizing xs q with
  | nil => simpa [run] using hm
  | cons k ks ih =>
    have hk := hpos k (by simp)
    have hks : ∀ j ∈ ks, 0 < j := fun j hj => hpos _ (by simp [hj])
    have hm' : xs.length = k*(ks.prod*q) := by simpa [mul_assoc] using hm
    simp only [run, List.map_cons, List.prod_cons]
    rw [ih _ ((k-1)*q) hks]
    · ac_rfl
    · rw [dropEvery_length_of_mul k _ hk _ hm']
      ac_rfl

theorem heads_mem_bounds {x y : ℕ} (h : y ∈ heads x) : 2 ≤ y ∧ y ≤ x := by
  have hh := (sieveHeads_sublist x (List.range' 2 (x-1))).subset h
  simp only [List.mem_range'_1] at hh
  omega

theorem heads_unchanged_between {n m : ℕ} (hn : 1 ≤ n) (hnm : n ≤ m)
    (h : ∀ k : ℕ, n < k → k ≤ m → ¬ IsLudic k) : heads m = heads n := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have hmn : n < m+1 := by omega
    have hc := h (m+1) hmn (by omega)
    rw [← ih (fun k hk hk' => h k hk (by omega))]
    rcases heads_succ m (hn.trans hm) with hs | hs
    · exact hs
    · exfalso
      apply hc
      right
      refine ⟨by omega, ?_⟩
      change m+1 ∈ heads (m+1)
      rw [hs]
      simp

/-- Ludic numbers, as defined by the exact registered finite-list sieve, are unbounded. -/
theorem exists_ludic_larger (n : ℕ) : ∃ k : ℕ, n < k ∧ IsLudic k := by
  by_cases hn : n = 0
  · exact ⟨1, by omega, Or.inl rfl⟩
  let ks := heads n
  let m := ks.prod*(n+1)+1
  have hks : ∀ k ∈ ks, 2 ≤ k := fun k hk => (heads_mem_bounds hk).1
  have hkpos : ∀ k ∈ ks, 0 < k := fun k hk => by have := hks k hk; omega
  have hprod : 0 < ks.prod := List.prod_pos hkpos
  have hmpl : n+1 ≤ m := by
    have : n+1 ≤ ks.prod*(n+1) := by simpa using Nat.mul_le_mul_right (n+1) hprod
    dsimp [m]
    omega
  have hm : n ≤ m := by omega
  let ys := List.range' 2 (m-1)
  have hyappend : ys = List.range' 2 (n-1) ++ List.range' (2+(n-1)) (m-n) := by
    have hl : m-1 = (n-1)+(m-n) := by omega
    simp [ys, hl]
  have hag : agrees ks ys := by
    rw [hyappend]
    exact agrees_append _ _ _ (agrees_sieveHeads n (List.range' 2 (n-1)))
  have hylen : ys.length = ks.prod*(n+1) := by simp [ys, m]
  have hlarge : 0 < (run ks ys).length := by
    rw [run_length_of_multiple _ _ _ hkpos hylen]
    refine Nat.mul_pos (List.prod_pos ?_) (by omega)
    intro k hk
    obtain ⟨j, hj, hj'⟩ := List.mem_map.1 hk
    have := hks j hj
    omega
  have hlen : ks.length ≤ n-1 :=
    (sieveHeads_sublist n (List.range' 2 (n-1))).length_le.trans_eq (by simp)
  have hsplit : m = ks.length+(m-ks.length) := by omega
  have hgt : (heads n).length < (heads m).length := by
    change ks.length < (sieveHeads m ys).length
    rw [hsplit, sieveHeads_split _ _ _ hag, List.length_append]
    obtain ⟨k, tl, heq⟩ := List.exists_cons_of_ne_nil (l := run ks ys)
      (by intro h; simp [h] at hlarge)
    obtain ⟨fuel, hfuel⟩ := Nat.exists_eq_succ_of_ne_zero (show m-ks.length ≠ 0 by omega)
    rw [heq, hfuel]
    simp [sieveHeads]
  by_contra! h
  have hsame := heads_unchanged_between (by omega : 1 ≤ n) hm (fun k hk _ => h k hk)
  rw [hsame] at hgt
  omega

theorem nextLudic_gt (x : ℕ) : x < nextLudic x := by
  obtain ⟨y, hy, hly⟩ := exists_ludic_larger x
  exact (Nat.sInf_mem ⟨y, hy, hly⟩ : sInf {y : ℕ | x < y ∧ IsLudic y} ∈ _).1

theorem isLudic_nextLudic (x : ℕ) : IsLudic (nextLudic x) := by
  obtain ⟨y, hy, hly⟩ := exists_ludic_larger x
  exact (Nat.sInf_mem ⟨y, hy, hly⟩ : sInf {y : ℕ | x < y ∧ IsLudic y} ∈ _).2

theorem ludic_gap_of_wheel {f : ℕ} (hf : 0 < f) (hperiod : 62994381450 ∣ f)
    (hgap : nextLudic (f+1) - f ≤ 292) : IsLudic (nextLudic (f+1) - f) := by
  have hgt := nextLudic_gt (f+1)
  have hl := isLudic_nextLudic (f+1)
  apply translate_ludic_window_extended hf hperiod (by omega) hgap
  simpa only [Nat.add_sub_of_le (by omega : f ≤ nextLudic (f+1))] using hl

/-- Product of the first `n` terms, using the registered zero-based recursion. -/
noncomputable def preceding (n : ℕ) : ℕ := ∏ i : Fin n, seq i

theorem preceding_succ (n : ℕ) : preceding (n+1) = preceding n * seq n := by
  exact Fin.prod_univ_castSucc (fun i : Fin (n+1) => seq i)

theorem preceding_dvd {m n : ℕ} (hmn : m ≤ n) : preceding m ∣ preceding n := by
  induction n, hmn using Nat.le_induction with
  | base => exact dvd_rfl
  | succ n _ ih =>
    rw [preceding_succ]
    exact ih.trans (Nat.dvd_mul_right _ _)

theorem seq_positive (n : ℕ) : 0 < seq n := by
  cases n with
  | zero => rw [seq.eq_1]; decide
  | succ n =>
    rw [seq.eq_2]
    have h := nextLudic_gt (preceding (n+1)+1)
    change 0 < nextLudic (preceding (n+1)+1) - preceding (n+1)
    omega

theorem preceding_positive (n : ℕ) : 0 < preceding n := by
  exact Finset.prod_pos (fun i _ => seq_positive i)

/-- Once the product contains the extended wheel, every later term at most
292 belongs to the ludic numbers. -/
theorem later_term_ludic_of_wheel
    (seed n : ℕ) (hseed : 62994381450 ∣ preceding seed)
    (hn : seed ≤ n+1) (hsmall : a (n+2) ≤ 292) : IsLudic (a (n+2)) := by
  have hdvd := hseed.trans (preceding_dvd hn)
  have heq : a (n+2) = nextLudic (preceding (n+1)+1) - preceding (n+1) := seq.eq_2 n
  rw [heq] at hsmall ⊢
  exact ludic_gap_of_wheel (preceding_positive _) hdvd hsmall

/-- The arithmetic update for the number of live positions. -/
def liveAfter : List ℕ → ℕ → ℕ
  | [], r => r
  | k :: ks, r => liveAfter ks (r - ((r-1)/k + 1))

theorem run_length_eq_liveAfter (ks xs : List ℕ) (h : ∀ k ∈ ks, 0 < k) :
    (run ks xs).length = liveAfter ks xs.length := by
  induction ks generalizing xs with
  | nil => rfl
  | cons k ks ih =>
    have hk := h k (by simp)
    simp only [run, liveAfter]
    rw [ih _ (fun j hj => h j (by simp [hj])), dropEvery_length k hk]
    by_cases hz : xs.length = 0
    · simp [hz]
    · have he : xs.length + (k-1) = (xs.length-1)+k := by omega
      have hh : ((xs.length-1)+k)/k = (xs.length-1)/k+1 := by
        simpa [Nat.mul_one] using Nat.add_mul_div_left (xs.length-1) 1 hk
      rw [he, hh]

theorem quotient_at_least_iff (r k q : ℕ) (hk : 0 < k) (hq : 0 < q) :
    q ≤ (r-1)/k ↔ k ≤ (r-1)/q := by
  rw [Nat.le_div_iff_mul_le hk, Nat.le_div_iff_mul_le hq, Nat.mul_comm q k]

theorem stops_deleting_tail (fuel : ℕ) (xs : List ℕ) (hf : xs.length ≤ fuel)
    (h : ∀ k ∈ xs, xs.length ≤ k) : sieveHeads fuel xs = xs := by
  induction fuel generalizing xs with
  | zero =>
    have hh : xs = [] := List.eq_nil_of_length_eq_zero (by omega)
    simp [hh, sieveHeads]
  | succ fuel ih =>
    cases xs with
    | nil => simp [sieveHeads]
    | cons k xs =>
      simp only [sieveHeads]
      rw [dropEvery_only_head _ _ (h k (by simp))]
      rw [ih _ (by simpa using hf)]
      exact fun j hj => Nat.le_succ xs.length |>.trans (h j (by simp [hj]))

theorem ludic_mem_heads {y x : ℕ} (hy : 2 ≤ y) (hxy : y ≤ x) (h : IsLudic y) :
    y ∈ heads x := by
  induction x, hxy using Nat.le_induction with
  | base =>
    rcases h with hyone | h
    · omega
    · exact h.2
  | succ x hxy ih =>
    rcases heads_succ x (by omega) with hs | hs
    · rwa [hs]
    · rw [hs]
      exact List.mem_append_left _ ih

theorem nextLudic_of_heads_check (x y : ℕ) (hx : 1 ≤ x) (hxy : x < y)
    (h : (heads y).filter (fun k => decide (x < k)) = [y]) : nextLudic x = y := by
  have hy : y ∈ heads y := by
    have hh : y ∈ (heads y).filter (fun k => decide (x < k)) := by simp [h]
    exact (List.mem_filter.1 hh).1
  have hly : IsLudic y := Or.inr ⟨by omega, hy⟩
  have hle : nextLudic x ≤ y := Nat.sInf_le ⟨hxy, hly⟩
  have hgt := nextLudic_gt x
  have hm := ludic_mem_heads (by omega) hle (isLudic_nextLudic x)
  have hg : nextLudic x ∈ (heads y).filter (fun k => decide (x < k)) :=
    List.mem_filter.2 ⟨hm, by simpa using hgt⟩
  simpa [h] using hg

private theorem next3 : nextLudic 3 = 5 :=
  nextLudic_of_heads_check 3 5 (by decide) (by decide) (by decide)
private theorem next7 : nextLudic 7 = 11 :=
  nextLudic_of_heads_check 7 11 (by decide) (by decide) (by decide)
private theorem next31 : nextLudic 31 = 37 :=
  nextLudic_of_heads_check 31 37 (by decide) (by decide) (by decide)
private theorem next211 : nextLudic 211 = 221 :=
  nextLudic_of_heads_check 211 221 (by decide) (by decide) (by decide)
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem next2311 : nextLudic 2311 = 2333 :=
  nextLudic_of_heads_check 2311 2333 (by decide) (by decide) (by decide +kernel)

theorem preceding_five : preceding 5 = 2310 := by
  have hs0 : seq 0 = 2 := seq.eq_1
  have h0 : preceding 0 = 1 := Finset.prod_empty
  have h1 : preceding 1 = 2 := by rw [preceding_succ, h0, hs0]
  have hs1 : seq 1 = 3 := by
    rw [seq.eq_2]
    change nextLudic (preceding 1+1) - preceding 1 = 3
    rw [h1, next3]
  have h2 : preceding 2 = 6 := by rw [preceding_succ, h1, hs1]
  have hs2 : seq 2 = 5 := by
    rw [seq.eq_2]
    change nextLudic (preceding 2+1) - preceding 2 = 5
    rw [h2, next7]
  have h3 : preceding 3 = 30 := by rw [preceding_succ, h2, hs2]
  have hs3 : seq 3 = 7 := by
    rw [seq.eq_2]
    change nextLudic (preceding 3+1) - preceding 3 = 7
    rw [h3, next31]
  have h4 : preceding 4 = 210 := by rw [preceding_succ, h3, hs3]
  have hs4 : seq 4 = 11 := by
    rw [seq.eq_2]
    change nextLudic (preceding 4+1) - preceding 4 = 11
    rw [h4, next211]
  rw [preceding_succ, h4, hs4]

theorem preceding_six : preceding 6 = 53130 := by
  have hs5 : seq 5 = 23 := by
    rw [seq.eq_2]
    change nextLudic (preceding 5+1) - preceding 5 = 23
    rw [preceding_five, next2311]
  rw [preceding_succ, preceding_five, hs5]

private def smallWheel : List ℕ := [2,3,5,7,11]
private theorem smallWheel_agrees : agrees smallWheel (List.range' 2 10) := by
  unfold smallWheel
  repeat' first | exact True.intro | refine ⟨_, rfl, ?_⟩
private theorem smallWheel_pos : ∀ k ∈ smallWheel, 0 < k := by decide
private theorem smallWheel_phase : PhaseStable smallWheel 2310 := by decide
private theorem smallWheel_bound : ∀ k ∈ smallWheel, k ≤ 11 := by decide

private theorem smallWheel_survivors (d : Fin 73) :
    d.val ∈ run smallWheel (List.range' 2 (d.val-1)) → IsLudic d.val := by
  have hh : ∀ j : Fin 73, j.val ∈ run smallWheel (List.range' 2 (j.val-1)) →
      j.val = 1 ∨ (2 ≤ j.val ∧ j.val ∈ sieveHeads j.val (List.range' 2 (j.val-1))) := by
    decide
  exact hh d

/-- An unconditional consequence for the actual registered sequence. -/
theorem later_term_le_72_ludic (n : ℕ) (hn : 6 ≤ n) (hsmall : a n ≤ 72) : IsLudic (a n) := by
  let f := preceding (n-1)
  have hf : 0 < f := preceding_positive _
  have hperiod : 2310 ∣ f := by
    rw [← preceding_five]
    exact preceding_dvd (by omega)
  have hlarge := Nat.le_of_dvd hf hperiod
  have heq : a n = nextLudic (f+1) - f := by
    have h : n-1 = (n-2)+1 := by omega
    have hb := seq.eq_2 (n-2)
    change seq ((n-2)+1) = nextLudic (preceding ((n-2)+1)+1) - preceding ((n-2)+1) at hb
    simpa [a, f, ← h] using hb
  have hd : 2 ≤ a n := by
    have hh := nextLudic_gt (f+1)
    rw [heq]
    omega
  have hl : IsLudic (f+a n) := by
    have hh := nextLudic_gt (f+1)
    rw [heq, Nat.add_sub_of_le (by omega : f ≤ nextLudic (f+1))]
    exact isLudic_nextLudic _
  exact translate_ludic_of_wheel smallWheel (base := 10) (limit := 72) (by omega)
    smallWheel_bound (by change 5 ≤ f+a n; omega) (by
      obtain ⟨q, hq⟩ := hperiod
      rw [hq]
      exact phase_scale smallWheel _ q smallWheel_pos smallWheel_phase)
    smallWheel_pos smallWheel_agrees smallWheel_survivors hd hsmall hl

#print axioms LudicSieve.exists_ludic_larger
#print axioms LudicSieve.ludic_gap_of_wheel
#print axioms LudicSieve.later_term_ludic_of_wheel
#print axioms LudicSieve.later_term_le_72_ludic
#print axioms LudicSieve.preceding_six
#print axioms LudicSieve.run_length_eq_liveAfter
#print axioms LudicSieve.stops_deleting_tail
#print axioms LudicSieve.translate_ludic_window
#print axioms LudicSieve.translate_ludic_window_extended
#print axioms LudicSieve.isLudic_iff_count_succ

end LudicSieve
