module

public import BandedCounter
public import Window
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Finset.SuccPred
import Mathlib.Order.Monotone.Basic
import Mathlib.Order.SuccPred.Basic

@[expose] public section

/-! Ordered clauses of `sol-cnc-sat/encode.py::interval_counter(internal=True)`,
under its feasible prefix bands. The total and window hypotheses imply feasibility
at every row. Clause lists use emission order, so zero-based index i in a returned
list has one-based DIMACS clause ID priorClauseCount+i+1. On the w32/n108 root,
the global call begins after clause 1722 and variable 161. -/

namespace Erdos142Kernel.InternalWindows
open BandedCounter Std.Sat

private abbrev Small (v : Nat) (cs : List Clause) := ∀ c ∈ cs, ∀ l ∈ c, l.1 ≤ v
private abbrev Sat (e : Env) (cs : List Clause) := ∀ c ∈ cs, c.eval e = true
private abbrev Keeps (v : Nat) (f e : Env) := ∀ i ≤ v, f i = e i

private theorem transport {cs : List Clause} {e f : Env} {v : Nat}
    (hs : Small v cs) (h : Sat e cs) (keep : Keeps v f e) : Sat f cs := by
  intro c hc
  rw [clause_eval_congr f e c (fun l hl => keep _ (hs c hc l hl))]
  exact h c hc

private def atomID : Atom → Nat
  | .const _ => 0
  | .lit l => l.1

private theorem negID (a : Atom) : atomID a.neg = atomID a := by cases a <;> rfl

private theorem foldedID {as : List Atom} {c : Clause} {v : Nat}
    (h : ∀ a ∈ as, atomID a ≤ v) (hc : foldClause as = some c) : ∀ l ∈ c, l.1 ≤ v := by
  simp only [foldClause] at hc
  split at hc
  · contradiction
  cases hc
  intro l hl
  obtain ⟨a, ha, he⟩ := List.mem_filterMap.mp (List.mem_eraseDups.mp hl)
  cases a with
  | const => contradiction
  | lit x => cases he; exact h _ ha

private theorem monoID (b : Band) (v : Nat) : Monotone (lastId b v) :=
  monotone_nat_of_le_succ fun k => by simp [lastId]

private theorem thresholdID (b : Band) (v n i j : Nat) (hi : i ≤ n) (hz : b.high 0 = 0) :
    atomID (threshold b v i j) ≤ lastId b v n := by
  refine Nat.le_trans ?_ (monoID b v hi)
  unfold threshold
  split <;> try exact Nat.zero_le _
  split <;> try exact Nat.zero_le _
  cases i with
  | zero => omega
  | succ k => simp only [atomID, Nat.add_one_sub_one, lastId]; omega

private theorem counterIDs (b : Band) (v n : Nat) (xs : Nat → Lit)
    (hf : ∀ i < n, (xs i).1 ≤ v) (hz : b.high 0 = 0) :
    Small (lastId b v n) (counter b v n xs) := by
  intro c hc
  obtain ⟨k, hk, hc⟩ := List.mem_flatMap.mp hc
  have hk' := List.mem_range.mp hk
  obtain ⟨d, _, hd⟩ := List.mem_flatMap.mp hc
  obtain ⟨raw, hr, he⟩ := List.mem_filterMap.mp hd
  apply foldedID _ he
  have hx := (hf k hk').trans (monoID b v (show 0 ≤ n by omega))
  simp only [four, List.mem_cons, List.not_mem_nil, or_false] at hr
  have ht (i j : Nat) (hi : i ≤ n) := thresholdID b v n i j hi hz
  have hx' : atomID (.lit (xs k)) ≤ lastId b v n := hx
  have hp (j : Nat) := ht k j (by omega)
  have hq (j : Nat) := ht (k+1) j hk'
  rcases hr with rfl | rfl | rfl | rfl <;> simp [negID, hx', hp, hq]

/-- Skip the window [s,s+d), keeping both pieces of the complement in input order. -/
def outside (xs : Nat → Lit) (s d i : Nat) : Lit := xs (if i < s then i else i+d)

private theorem count_congr {a b : Nat → Bool} (n : Nat) (h : ∀ i < n, a i = b i) :
    count a n = count b n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [count, count, h n (by omega), ih (fun i hi => h i (by omega))]

private theorem outsideCount (e : Env) (xs : Nat → Lit) (s d t : Nat) :
    count (inputBit e (outside xs s d)) (s+t) + count (inputBit e xs) (s+d) =
    count (inputBit e xs) (s+d+t) + count (inputBit e xs) s := by
  induction t with
  | zero =>
    simp only [Nat.add_zero]
    rw [count_congr s (a := inputBit e (outside xs s d)) (b := inputBit e xs)
      (fun i hi => by simp [inputBit, outside, hi]), Nat.add_comm]
  | succ t ih =>
    change count (inputBit e (outside xs s d)) (s+t) + (inputBit e (outside xs s d) (s+t)).toNat + _ = count (inputBit e xs) (s+d+t) + (inputBit e xs (s+d+t)).toNat + _
    have hx : inputBit e (outside xs s d) (s+t) = inputBit e xs (s+d+t) := by
      simp [inputBit, outside, Nat.not_lt_of_ge (Nat.le_add_right s t), Nat.add_right_comm]
    rw [hx]; omega

/-- Increasing index tuples in itertools.combinations order (include the head first). -/
def chooseLits : List Lit → Nat → List (List Lit)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => (chooseLits xs k).map (x :: ·) ++ chooseLits xs (k+1)

private theorem chooseMem {xs : List Lit} {k : Nat} {ys : List Lit} (h : ys ∈ chooseLits xs k) :
    ∀ l ∈ ys, l ∈ xs := by
  induction xs generalizing k ys with
  | nil => cases k <;> simp_all [chooseLits]
  | cons x xs ih =>
    cases k with
    | zero => simp_all [chooseLits]
    | succ k =>
      simp only [chooseLits, List.mem_append, List.mem_map] at h
      rcases h with ⟨zs,hz,rfl⟩ | h
      · intro l hl; simp only [List.mem_cons] at hl ⊢; exact hl.imp_right (ih hz l)
      · exact fun l hl => List.mem_cons_of_mem _ (ih h _ hl)

private theorem chooseTrue (p : Lit → Bool) {xs ys : List Lit} {k : Nat}
    (h : ys ∈ chooseLits xs k) (hk : xs.length < xs.countP p + k) : ys.any p = true := by
  induction xs generalizing k ys with
  | nil => cases k <;> simp_all [chooseLits]
  | cons x xs ih =>
    cases k with
    | zero => have := List.countP_le_length (p := p) (l := x :: xs); omega
    | succ k =>
      simp only [chooseLits, List.mem_append, List.mem_map] at h
      simp only [List.length_cons, List.countP_cons] at hk
      rcases h with ⟨zs,hz,rfl⟩ | h
      · cases he : p x <;> simp_all [List.any_cons]
        apply ih hz
        omega
      · apply ih h; split at hk <;> omega

def inputs (xs : Nat → Lit) (m : Nat) := (List.range m).map xs

private theorem inputsCount (e : Env) (xs : Nat → Lit) (m : Nat) :
    (inputs xs m).countP (fun l => (Atom.lit l).val e) = count (inputBit e xs) m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [inputs, List.range_succ, List.map_append, List.map_cons, List.map_nil,
      List.countP_append, List.countP_cons, List.countP_nil, count] at *
    rw [ih]; cases h : (Atom.lit (xs m)).val e <;> simp [inputBit, h]

/-- The interior length/start loops after Python's two skip tests. -/
def windows (b : Band) (n : Nat) (upper : Nat → Nat) : List (Nat × Nat) :=
  (List.range (n-1)).flatMap fun i =>
    let d := i+1
    ((List.range (n-d-1)).map (fun j => (j+1,d))).filter fun (s,_) =>
      upper d != d && b.low s + upper d < b.high (s+d) && upper d < b.high n

def implications (b : Band) (base s d cap : Nat) : List Clause :=
  let first := b.low s + cap + 1
  let stop := min (b.high (s+d)) (b.high s + cap + 1)
  (List.range (stop+1-first)).filterMap fun k =>
    let j := first+k
    foldClause [(threshold b base (s+d) j).neg, threshold b base s (j-cap)]

/-- A block returns the last used ID and the clauses in emission order. For a
nontrivial lower-only range_count Python always counts negated literals. -/
def extra (exact : Bool) (lo cap v m : Nat) (ys : Nat → Lit) : Nat × List Clause :=
  let need := lo-cap
  let k := m-need+1
  if exact && m ≤ 14 && 0 < need && need ≤ m then
    if k = 1 ∨ k = m ∨ m ≤ 7 then
      (v, (chooseLits (inputs ys m) k).filterMap fun ls => foldClause (ls.map Atom.lit))
    else (lastId (rangeBand 0 (m-need) m) v m, rangeCount need m v m ys)
  else (v, [])

def emit (b : Band) (base n lo : Nat) (upper : Nat → Nat) (xs : Nat → Lit)
    (exact : Bool) (v : Nat) : List (Nat × Nat) → Nat × List Clause
  | [] => (v, [])
  | (s,d)::ws =>
    let part := extra exact lo (upper d) v (n-d) (outside xs s d)
    let rest := emit b base n lo upper xs exact part.1 ws
    (rest.1, implications b base s d (upper d) ++ part.2 ++ rest.2)

/-- Complete internal=True call on the already ordered (possibly reversed or
strided) literal sequence. IDs base+1 through result.1 are its allocations. -/
def internalCounter (lo hi base n : Nat) (upper : Nat → Nat) (xs : Nat → Lit)
    (exact : Bool) : Nat × List Clause :=
  let b := intervalBand lo hi n upper
  let tail := emit b base n lo upper xs exact (lastId b base n) (windows b n upper)
  (tail.1, counter b base n xs ++ tail.2)

private theorem extra_sound (exact : Bool) (lo cap v m : Nat) (ys : Nat → Lit) (e : Env)
    (fresh : ∀ i < m, (ys i).1 ≤ v) (enough : lo-cap ≤ count (inputBit e ys) m) :
    let part := extra exact lo cap v m ys
    v ≤ part.1 ∧ Small part.1 part.2 ∧ ∃ f, Keeps v f e ∧ Sat f part.2 := by
  unfold extra
  dsimp only
  split
  next active =>
    simp only [Bool.and_eq_true, decide_eq_true_eq] at active
    split
    · refine ⟨Nat.le_refl _, ?_, e, fun _ _ => rfl, ?_⟩
      · intro c hc
        obtain ⟨ls, hm, he⟩ := List.mem_filterMap.mp hc
        apply foldedID _ he
        intro a ha
        obtain ⟨l,hl,rfl⟩ := List.mem_map.mp ha
        obtain ⟨i,hi,rfl⟩ := List.mem_map.mp (chooseMem hm l hl)
        exact fresh i (List.mem_range.mp hi)
      · intro c hc
        obtain ⟨ls, hm, he⟩ := List.mem_filterMap.mp hc
        apply foldClause_sound _ he
        rw [List.any_map]
        apply chooseTrue _ hm
        simp only [Function.comp_def]
        rw [inputsCount, show (inputs ys m).length = m by simp [inputs]]
        omega
    · have hr := rangeCount_sound (lo-cap) m v m e ys (Nat.le_refl _) fresh
          ⟨enough, by have h := count_bounds (inputBit e ys) (Nat.zero_le m)
                      simpa [count] using h.2⟩
      refine ⟨monoID _ _ (Nat.zero_le m), ?_, hr⟩
      simp [rangeCount, show 0 < lo-cap by omega,
        show lo-cap ≠ 0 by omega, show ¬lo-cap > m by omega]
      exact counterIDs _ _ _ _ fresh (by simp [rangeBand, intervalBand])
  · exact ⟨Nat.le_refl _, by simp [Small], e, fun _ _ => rfl, by simp [Sat]⟩

private theorem implicationIDs (b : Band) (base n s d cap : Nat) (h : s+d ≤ n)
    (hz : b.high 0 = 0) : Small (lastId b base n) (implications b base s d cap) := by
  intro c hc
  obtain ⟨k,_,he⟩ := List.mem_filterMap.mp hc
  apply foldedID _ he
  intro a ha
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl
  · rw [negID]; exact thresholdID _ _ _ _ _ h hz
  · exact thresholdID _ _ _ _ _ (by omega) hz

private theorem implicationSat (b : Band) (base n s d cap : Nat) (bit : Nat → Bool)
    (e : Env) (fits : Fits b bit n) (hz : b.high 0 = 0) (h : s+d ≤ n)
    (win : count bit (s+d) - count bit s ≤ cap) :
    Sat (assign b base e bit n) (implications b base s d cap) := by
  intro c hc
  obtain ⟨k,_,he⟩ := List.mem_filterMap.mp hc
  apply foldClause_sound _ he
  have valAt (i j : Nat) (hi : i ≤ n) := threshold_val b base e bit hi hz
    (fits i hi).1 (fits i hi).2 j
  simp only [List.any_cons, List.any_nil, Bool.or_false, Atom.val_neg, valAt _ _ h,
    valAt s _ (by omega), Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
    decide_eq_true_eq]
  omega

/-- Counts are in the order passed to interval_counter. Taking s=0 or s+d=n
supplies the prefix/suffix hypotheses of the underlying banded counter. -/
def WindowCaps (bit : Nat → Bool) (n : Nat) (upper : Nat → Nat) : Prop :=
  ∀ s d, s+d ≤ n → count bit (s+d) - count bit s ≤ upper d

private theorem emit_sound (b : Band) (base n lo : Nat) (upper : Nat → Nat) (xs : Nat → Lit)
    (exact : Bool) (e : Env) (fresh : ∀ i < n, (xs i).1 ≤ base)
    (hz : b.high 0 = 0) (fits : Fits b (inputBit e xs) n)
    (total : lo ≤ count (inputBit e xs) n) (caps : WindowCaps (inputBit e xs) n upper)
    (ws : List (Nat × Nat)) (hw : ∀ w ∈ ws, w.1+w.2 ≤ n)
    (v : Nat) (hv : lastId b base n ≤ v) (cur : Env)
    (rows : Keeps (lastId b base n) cur (assign b base e (inputBit e xs) n)) :
    v ≤ (emit b base n lo upper xs exact v ws).1 ∧
      Small (emit b base n lo upper xs exact v ws).1 (emit b base n lo upper xs exact v ws).2 ∧
      ∃ f, Keeps v f cur ∧ Sat f (emit b base n lo upper xs exact v ws).2 := by
  induction ws generalizing v cur with
  | nil => exact ⟨Nat.le_refl _, by simp [emit, Small], cur, fun _ _ => rfl, by simp [emit, Sat]⟩
  | cons w ws ih =>
    obtain ⟨s,d⟩ := w
    have hsd := hw (s,d) (by simp)
    change s+d ≤ n at hsd
    let ys := outside xs s d
    let m := n-d
    let part := extra exact lo (upper d) v m ys
    have hf (i : Nat) (hi : i < m) : (ys i).1 ≤ base := by
      dsimp [ys, outside]; split <;> apply fresh <;> dsimp [m] at hi <;> omega
    have hb : base ≤ lastId b base n := monoID b base (Nat.zero_le n)
    have counts : count (inputBit cur ys) m = count (inputBit e ys) m := by
      apply count_congr
      intro i hi
      simp only [inputBit, Atom.val, rows _ ((hf i hi).trans hb),
        assign_input _ _ _ _ _ (hf i hi)]
    have hc := outsideCount e xs s d (n-(s+d))
    rw [show s+(n-(s+d)) = m by dsimp [m]; omega, show s+d+(n-(s+d)) = n by omega] at hc
    have win := caps s d hsd
    have enough : lo-upper d ≤ count (inputBit cur ys) m := by
      rw [counts]; dsimp [ys]; omega
    obtain ⟨hv',hsmall,next,hkeep,hsat⟩ := extra_sound exact lo (upper d) v m ys cur
      (fun i hi => (hf i hi).trans (hb.trans hv)) enough
    change v ≤ part.1 at hv'
    obtain ⟨hl,smallRest,f,hnext,hrest⟩ := ih (fun w hm => hw w (by simp [hm])) part.1
      (hv.trans hv') next (fun i hi => (hkeep i (hi.trans hv)).trans (rows i hi))
    have hcur : Keeps v f cur := fun i hi => (hnext i (hi.trans hv')).trans (hkeep i hi)
    refine ⟨hv'.trans hl, ?_, f, hcur, ?_⟩
    · intro c hc' l hmem
      change c ∈ (implications b base s d (upper d) ++ part.2) ++ _ at hc'
      rcases List.mem_append.mp hc' with ha | ha
      · rcases List.mem_append.mp ha with ha | ha
        · exact (implicationIDs b base n s d _ hsd hz c ha l hmem).trans (hv.trans (hv'.trans hl))
        · exact (hsmall c ha l hmem).trans hl
      · exact smallRest c ha l hmem
    intro c hc'
    change c ∈ (implications b base s d (upper d) ++ part.2) ++ _ at hc'
    rcases List.mem_append.mp hc' with ha | ha
    · rcases List.mem_append.mp ha with ha | ha
      · exact transport (implicationIDs b base n s d _ hsd hz)
          (implicationSat b base n s d _ _ e fits hz hsd win)
          (fun i hi => (hcur i (hi.trans hv)).trans (rows i hi)) c ha
      · exact transport hsmall hsat hnext c ha
    · exact hrest c ha

/-- The one witness satisfies every ordered clause and agrees with the caller on
every old ID, including auxiliaries. The result can be chained at its returned ID. -/
theorem internalCounter_sound (lo hi base n : Nat) (upper : Nat → Nat) (xs : Nat → Lit)
    (exact : Bool) (e : Env) (fresh : ∀ i < n, (xs i).1 ≤ base) (hz : upper 0 = 0)
    (total : lo ≤ count (inputBit e xs) n ∧ count (inputBit e xs) n ≤ hi)
    (caps : WindowCaps (inputBit e xs) n upper) :
    base ≤ (internalCounter lo hi base n upper xs exact).1 ∧
    (∀ c ∈ (internalCounter lo hi base n upper xs exact).2, ∀ l ∈ c,
      l.1 ≤ (internalCounter lo hi base n upper xs exact).1) ∧
    ∃ f : Env, (∀ v ≤ base, f v = e v) ∧
      ∀ c ∈ (internalCounter lo hi base n upper xs exact).2, c.eval f = true := by
  let b := intervalBand lo hi n upper
  let bit := inputBit e xs
  have ends (i : Nat) (hi' : i ≤ n) :
      count bit i ≤ upper i ∧ count bit n - count bit i ≤ upper (n-i) := by
    have hp := caps 0 i (by omega)
    have hs := caps i (n-i) (by omega)
    simpa [bit, count, Nat.add_sub_of_le hi'] using And.intro hp hs
  have fits : Fits b bit n := by
    intro i hi'
    have := ends i hi'
    have := count_bounds bit hi'
    change lo - upper (n-i) ≤ count bit i ∧ count bit i ≤ min hi (upper i)
    change lo ≤ count bit n ∧ count bit n ≤ hi at total
    omega
  have bz : b.high 0 = 0 := by simp [b, intervalBand, hz]
  have valid : ∀ w ∈ windows b n upper, w.1+w.2 ≤ n := by
    intro w hw
    obtain ⟨i, hi', hj⟩ := List.mem_flatMap.mp hw
    obtain ⟨j,hj0,rfl⟩ := List.mem_map.mp (List.mem_filter.mp hj).1
    have := List.mem_range.mp hj0
    simp only
    omega
  obtain ⟨hl,smallTail,f,keep,hsat⟩ := emit_sound b base n lo upper xs exact e fresh bz fits
    total.1 caps _ valid _ (Nat.le_refl _) _ (fun _ _ => rfl)
  have hb : base ≤ lastId b base n := monoID b base (Nat.zero_le n)
  refine ⟨hb.trans hl, ?_, f, fun v hv => (keep v (hv.trans hb)).trans (assign_input _ _ _ _ _ hv), ?_⟩
  · intro c hc l hmem
    rcases List.mem_append.mp hc with h | h
    · exact (counterIDs b base n xs fresh bz c h l hmem).trans hl
    · exact smallTail c h l hmem
  intro c hc
  rcases List.mem_append.mp hc with h | h
  · exact transport (counterIDs b base n xs fresh bz)
      (intervalCounter_sound lo hi base n upper e xs fresh hz total ends) keep c h
  · exact hsat c h

open Finset

private theorem windowCard (T : Finset Nat) (bit : Nat → Bool) (n s d : Nat)
    (hb : ∀ i < n, bit i = decide (i+1 ∈ T)) (h : s+d ≤ n) :
    count bit (s+d) = count bit s + (T ∩ Icc (s+1) (s+d)).card := by
  induction d with
  | zero => simp
  | succ d ih =>
    have prev := ih (by omega)
    have ins : insert (s+d+1) (Icc (s+1) (s+d)) = Icc (s+1) (s+d+1) := by
      ext x
      simp only [mem_insert, mem_Icc]
      omega
    change count bit (s+d) + (bit (s+d)).toNat = count bit s + (T ∩ Icc (s+1) (s+d+1)).card
    rw [prev, ← ins, hb _ (by omega)]
    by_cases hx : s+d+1 ∈ T
    · simp [hx, inter_insert_of_mem]
      omega
    · simp [hx, inter_insert_of_notMem]

/-- Positive-stride windows inherit length caps from the finite 5-AP bound.
Use start=step=1 for the global sequence and start=r, step=q for residue r. -/
theorem affineWindowCaps (S : Finset Nat) (free : (S : Set Nat).IsAPOfLengthFree 5)
    (start step n : Nat) (pos : 0 < step) (upper : Nat → Nat)
    (bounds : ∀ d ≤ n, Set.IsAPOfLengthFree.maxCard 5 d ≤ upper d) :
    WindowCaps (fun i => decide (start+i*step ∈ S)) n upper := by
  let T := (Icc 1 n).filter fun j => start+(j-1)*step ∈ S
  have freeT : (T : Set Nat).IsAPOfLengthFree 5 := by
    apply free_of_no_five
    intro b d hd hall
    have h0 := (mem_Icc.mp (mem_filter.mp (hall 0)).1).1
    change 1 ≤ b+0*d at h0
    simp only [Nat.zero_mul, Nat.add_zero] at h0
    apply five_forbidden S free (start+(b-1)*step) (d*step) (Nat.mul_pos hd pos)
    intro j
    have hj := (mem_filter.mp (hall j)).2
    change start+(b+j.val*d-1)*step ∈ S at hj
    rwa [show b+j.val*d-1 = (b-1)+j.val*d by omega, Nat.add_mul, Nat.mul_assoc,
      ← Nat.add_assoc] at hj
  intro s d h
  have hc := windowCard T (fun i => decide (start+i*step ∈ S)) n s d
    (fun i hi => by simp [T, show i+1 ≤ n by omega]) h
  have hw := (card_inter_window_le_r T freeT s d).trans (bounds d (by omega))
  omega

/-- Python fixture: input IDs 1,3,...,11; IDs 14 and 15 already allocated.
The first 30 clauses are the shared prefix-counter block. -/
def six (exact : Bool) :=
  let r := internalCounter 2 3 15 6 (fun i => (i+1)/2) (fun i => (1+2*i,true)) exact
  (r.1, (r.2.drop 30).map (List.map dimacs))

theorem python_stride_six : six false =
    (23,[[-19,16],[-20,17],[-21,18],[-22,19],[-22,17],[-22,16]]) := by decide

theorem python_direct_six : six true =
    (23,[[-19,16],[1,7,9,11],[-20,17],[1,3,9,11],[-21,18],[-22,19],[1,3,5,11],
      [-22,17],[-22,16]]) := by decide

set_option maxRecDepth 8192 in
/-- First range_count complement in the 11-input fixture, after prefix ID 22.
This block allocates IDs 23 through 57 before the following window. -/
theorem python_range_extra :
    let r := extra true 5 1 22 9 (outside (fun i => (i+1,true)) 1 2)
    let clauses := r.2.map (List.map dimacs)
    (r.1, clauses.length, clauses.take 4, clauses.drop 126) =
      (57,130,[[1,23],[-23,-1],[-23,24],[4,24]],
        [[11,-51,57],[-57,51],[-57,-11,52],[11,-52]]) := by decide +kernel

end Erdos142Kernel.InternalWindows

#print axioms Erdos142Kernel.InternalWindows.internalCounter_sound
#print axioms Erdos142Kernel.InternalWindows.affineWindowCaps
#print axioms Erdos142Kernel.InternalWindows.python_stride_six
#print axioms Erdos142Kernel.InternalWindows.python_direct_six
#print axioms Erdos142Kernel.InternalWindows.python_range_extra
