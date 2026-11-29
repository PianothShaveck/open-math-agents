module

public import Totalizer
import Mathlib.Order.Monotone.Basic
import Mathlib.Order.SuccPred.Basic

@[expose] public section

/-! The sequential prefix rows of sol-cnc-sat/encode.py. Variable numbers are
one-based DIMACS IDs. `base` is Formula.nvars immediately before the call.
Input k (zero-based) is consumed by row k+1. -/

namespace Erdos142Kernel.BandedCounter
open Std.Sat

abbrev Lit := Literal Nat
abbrev Clause := CNF.Clause Nat
abbrev Env := Nat → Bool

inductive Atom where
  | const (b : Bool)
  | lit (l : Lit)
  deriving DecidableEq

def Atom.val (e : Env) : Atom → Bool
  | .const b => b
  | .lit l => e l.1 == l.2

def Atom.neg : Atom → Atom
  | .const b => .const (!b)
  | .lit l => .lit (negLit l)

@[simp] theorem Atom.val_neg (e : Env) (a : Atom) : a.neg.val e = !(a.val e) := by
  cases a with
  | const => rfl
  | lit l => rcases l with ⟨v, b⟩; cases b <;> cases h : e v <;> simp [neg, val, negLit, h]

def literal? : Atom → Option Lit
  | .const _ => none
  | .lit l => some l

/-- Formula.add drops tautologies, then keeps first occurrences in input order. -/
def foldClause (xs : List Atom) : Option Clause :=
  let ls := xs.filterMap literal?
  if .const true ∈ xs ∨ ls.any (fun l => ls.contains (negLit l)) then none
  else some ls.eraseDups

theorem foldClause_sound {xs : List Atom} {c : Clause} {e : Env}
    (h : xs.any (Atom.val e) = true) (hc : foldClause xs = some c) :
    c.eval e = true := by
  simp only [foldClause] at hc
  split at hc
  · contradiction
  next hskip =>
    cases hc
    obtain ⟨a, ha, hv⟩ := List.any_eq_true.mp h
    cases a with
    | const b =>
      change b = true at hv
      subst b
      exact False.elim (hskip (Or.inl ha))
    | lit l =>
      apply List.any_eq_true.mpr
      exact ⟨l, List.mem_eraseDups.mpr (List.mem_filterMap.mpr ⟨_, ha, rfl⟩), hv⟩

structure Band where
  low : Nat → Nat
  high : Nat → Nat

def count (bit : Nat → Bool) : Nat → Nat
  | 0 => 0
  | i+1 => count bit i + (bit i).toNat

/-- Last allocated ID after i rows. Row zero has no variables. -/
def lastId (b : Band) (base : Nat) : Nat → Nat
  | 0 => base
  | i+1 => lastId b base i + (b.high (i+1) - b.low (i+1))

def threshold (b : Band) (base i j : Nat) : Atom :=
  if j ≤ b.low i then .const true
  else if b.high i < j then .const false
  else .lit (lastId b base (i-1) + (j - b.low i), true)

/-- Assign each newly allocated row its thresholds and extend the old environment. -/
def assign (b : Band) (base : Nat) (e : Env) (bit : Nat → Bool) : Nat → Env
  | 0 => e
  | i+1 => fun v =>
    if lastId b base i < v ∧ v ≤ lastId b base (i+1) then
      decide (b.low (i+1) + (v - lastId b base i) ≤ count bit (i+1))
    else assign b base e bit i v

theorem assign_old (b : Band) (base : Nat) (e : Env) (bit : Nat → Bool)
    {i n v : Nat} (hin : i ≤ n) (hv : v ≤ lastId b base i) :
    assign b base e bit n v = assign b base e bit i v := by
  induction n with
  | zero => have : i = 0 := by omega
            subst i; rfl
  | succ n ih =>
    by_cases h : i = n+1
    · subst i; rfl
    have hi : i ≤ n := by omega
    have hm : Monotone (lastId b base) := monotone_nat_of_le_succ (fun k => by simp [lastId])
    have hle := hv.trans (hm hi)
    simp [assign, Nat.not_lt_of_ge hle, ih hi]

theorem assign_input (b : Band) (base : Nat) (e : Env) (bit : Nat → Bool)
    (n : Nat) {v : Nat} (hv : v ≤ base) : assign b base e bit n v = e v :=
  assign_old b base e bit (i := 0) (Nat.zero_le _) hv

theorem threshold_val (b : Band) (base : Nat) (e : Env) (bit : Nat → Bool)
    {i n : Nat} (hi : i ≤ n) (hz : b.high 0 = 0)
    (hl : b.low i ≤ count bit i) (hu : count bit i ≤ b.high i) (j : Nat) :
    (threshold b base i j).val (assign b base e bit n) = decide (j ≤ count bit i) := by
  unfold threshold
  split
  · simp [Atom.val, show j ≤ count bit i by omega]
  split
  · simp [Atom.val, show ¬j ≤ count bit i by omega]
  cases i with
  | zero => omega
  | succ i =>
    let v := lastId b base i + (j - b.low (i+1))
    have hv : v ≤ lastId b base (i+1) := by dsimp [v, lastId]; omega
    have hgt : lastId b base i < v := by dsimp [v]; omega
    have heq : b.low (i+1) + (v - lastId b base i) = j := by dsimp [v]; omega
    change (assign b base e bit n v == true) = _
    rw [assign_old b base e bit hi hv]
    simp [assign, hgt, hv, heq]

def four (x p q t : Atom) : List (List Atom) :=
  [[p.neg,t], [x.neg,q.neg,t], [t.neg,q], [t.neg,x,p]]

/-- All four rows together express t = p ∨ (x ∧ q) when p implies q. -/
theorem four_iff (e : Env) (x p q t : Atom) (hpq : p.val e = true → q.val e = true) :
    ((four x p q t).all (fun c => c.any (Atom.val e)) = true) ↔
      t.val e = (p.val e || (x.val e && q.val e)) := by
  cases hx : x.val e <;> cases hp : p.val e <;> cases hq : q.val e <;>
    cases ht : t.val e <;> simp_all [four]

def row (b : Band) (base k : Nat) (x : Lit) : List Clause :=
  let i := k+1
  let start := max 1 (b.low i)
  let stop := min i (b.high i + 1)
  (List.range (stop+1-start)).flatMap fun d =>
    let j := start+d
    (four (.lit x) (threshold b base k j) (threshold b base k (j-1))
      (threshold b base i j)).filterMap foldClause

def counter (b : Band) (base n : Nat) (xs : Nat → Lit) : List Clause :=
  (List.range n).flatMap fun k => row b base k (xs k)


def inputBit (e : Env) (xs : Nat → Lit) (k : Nat) : Bool := (.lit (xs k) : Atom).val e

def Fits (b : Band) (bit : Nat → Bool) (n : Nat) : Prop :=
  ∀ i ≤ n, b.low i ≤ count bit i ∧ count bit i ≤ b.high i

theorem counter_sound (b : Band) (base n : Nat) (e : Env) (xs : Nat → Lit)
    (fresh : ∀ k < n, (xs k).1 ≤ base) (hz : b.high 0 = 0)
    (fits : Fits b (inputBit e xs) n) :
    ∀ c ∈ counter b base n xs, c.eval (assign b base e (inputBit e xs) n) = true := by
  let bit := inputBit e xs
  let env := assign b base e bit n
  intro c hc
  obtain ⟨k, hk, hc⟩ := List.mem_flatMap.mp hc
  have hkn := List.mem_range.mp hk
  obtain ⟨d, _, hd⟩ := List.mem_flatMap.mp hc
  obtain ⟨raw, hraw, hfold⟩ := List.mem_filterMap.mp hd
  let j := max 1 (b.low (k+1)) + d
  have hj : 1 ≤ j := by dsimp [j]; omega
  let p := threshold b base k j
  let q := threshold b base k (j-1)
  let t := threshold b base (k+1) j
  have atVal (i z : Nat) (hi : i ≤ n) :
      (threshold b base i z).val env = decide (z ≤ count bit i) :=
    threshold_val b base e bit hi hz (fits i hi).1 (fits i hi).2 z
  have hp : p.val env = decide (j ≤ count bit k) := atVal _ _ (by omega)
  have hq : q.val env = decide (j-1 ≤ count bit k) := atVal _ _ (by omega)
  have ht : t.val env = decide (j ≤ count bit (k+1)) := atVal _ _ (by omega)
  have hx : (Atom.lit (xs k)).val env = bit k := by
    simp [env, Atom.val, bit, inputBit, assign_input _ _ _ _ _ (fresh k hkn)]
  apply foldClause_sound (hc := hfold)
  apply (List.all_eq_true (l := four (.lit (xs k)) p q t)).mp _ raw hraw
  apply (four_iff env (.lit (xs k)) p q t ?_).mpr
  · rw [hp, hq, ht, hx, count]
    cases bit k <;> simp
    omega
  · simp [hp, hq]; omega

/-- Every prefix can gain at most one per remaining input. -/
theorem count_bounds (bit : Nat → Bool) {i n : Nat} (hi : i ≤ n) :
    count bit i ≤ count bit n ∧ count bit n ≤ count bit i + (n-i) := by
  induction n with
  | zero => have : i = 0 := by omega
            subst i; simp
  | succ n ih =>
    by_cases he : i = n+1
    · subst i; simp
    have h := ih (by omega)
    cases hx : bit n <;> simp [count, hx] <;> omega

/-- `interval_counter` uses upper[n-i] on the suffix and upper[i] on the prefix.
The cap hypotheses here can be supplied by interval bounds on the chosen inputs. -/
def intervalBand (lo hi n : Nat) (upper : Nat → Nat) : Band :=
  ⟨fun i => lo - upper (n-i), fun i => min hi (upper i)⟩

theorem intervalCounter_sound (lo hi base n : Nat) (upper : Nat → Nat) (e : Env)
    (xs : Nat → Lit) (fresh : ∀ k < n, (xs k).1 ≤ base) (hz : upper 0 = 0)
    (total : lo ≤ count (inputBit e xs) n ∧ count (inputBit e xs) n ≤ hi)
    (caps : ∀ i ≤ n, count (inputBit e xs) i ≤ upper i ∧
      count (inputBit e xs) n - count (inputBit e xs) i ≤ upper (n-i)) :
    ∀ c ∈ counter (intervalBand lo hi n upper) base n xs,
      c.eval (assign (intervalBand lo hi n upper) base e (inputBit e xs) n) = true := by
  apply counter_sound _ _ _ _ _ fresh (by simp [intervalBand, hz])
  intro i hi'
  have h := caps i hi'
  have hm := count_bounds (inputBit e xs) hi'
  dsimp [intervalBand]
  omega

def rangeBand (lo hi n : Nat) : Band := intervalBand lo hi n id

theorem rangeBand_fits (bit : Nat → Bool) (lo hi n : Nat)
    (h : lo ≤ count bit n ∧ count bit n ≤ hi) : Fits (rangeBand lo hi n) bit n := by
  intro i hin
  have h₁ := count_bounds bit hin
  have h₂ := count_bounds bit (Nat.zero_le i)
  simp only [count, Nat.zero_add, Nat.sub_zero] at h₂
  dsimp [rangeBand, intervalBand]
  omega

theorem complement_count (e : Env) (xs : Nat → Lit) (n : Nat) :
    count (inputBit e (fun i => negLit (xs i))) n + count (inputBit e xs) n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [count]
    have hx := Atom.val_neg e (.lit (xs k))
    change inputBit e (fun i => negLit (xs i)) k = !(inputBit e xs k) at hx
    rw [hx]
    cases inputBit e xs k <;> simp <;> omega

/-- Normalized natural endpoints 0 ≤ lo, hi ≤ n, as used by the encoder's
cardinality calls. Also includes the contradictory and vacuous branches. -/
def rangeCount (lo hi base n : Nat) (xs : Nat → Lit) : List Clause :=
  if lo > hi ∨ lo > n then [[]]
  else if lo = 0 ∧ n ≤ hi then []
  else if n-hi < lo then counter (rangeBand (n-hi) (n-lo) n) base n (fun i => negLit (xs i))
  else counter (rangeBand lo hi n) base n xs

theorem rangeCount_sound (lo hi base n : Nat) (e : Env) (xs : Nat → Lit)
    (hu : hi ≤ n) (fresh : ∀ k < n, (xs k).1 ≤ base)
    (h : lo ≤ count (inputBit e xs) n ∧ count (inputBit e xs) n ≤ hi) :
    ∃ env : Env, (∀ v ≤ base, env v = e v) ∧
      ∀ c ∈ rangeCount lo hi base n xs, c.eval env = true := by
  unfold rangeCount
  split
  · omega
  split
  · exact ⟨e, fun _ _ => rfl, by simp⟩
  split
  · let ys := fun i => negLit (xs i)
    have hc := complement_count e xs n
    have fits := rangeBand_fits (inputBit e ys) (n-hi) (n-lo) n (by dsimp [ys]; omega)
    exact ⟨_, fun _ hv => assign_input _ _ _ _ _ hv,
      counter_sound _ _ _ _ ys fresh (by simp [rangeBand, intervalBand]) fits⟩
  · exact ⟨_, fun _ hv => assign_input _ _ _ _ _ hv,
      counter_sound _ _ _ _ xs fresh (by simp [rangeBand, intervalBand]) (rangeBand_fits _ _ _ _ h)⟩

/-- Ordered DIMACS clauses from Formula(3,None).range_count([1,2,3],2,2).
This counts one false input. Only IDs 4 and 5 are live. -/
def dimacs (l : Lit) : Int := if l.2 then l.1 else -(l.1 : Int)

theorem python_three_choose_two :
    ((rangeCount 2 2 3 3 (fun i => (i+1,true))).map (List.map dimacs)) =
      [[1,4],[-4,-1],[-4,5],[2,5],[-5,-2,4],[2,-4],[-3,5],[3,-5]] := by decide

end Erdos142Kernel.BandedCounter

#print axioms Erdos142Kernel.BandedCounter.threshold_val
#print axioms Erdos142Kernel.BandedCounter.four_iff
#print axioms Erdos142Kernel.BandedCounter.counter_sound
#print axioms Erdos142Kernel.BandedCounter.intervalCounter_sound
#print axioms Erdos142Kernel.BandedCounter.rangeCount_sound
#print axioms Erdos142Kernel.BandedCounter.python_three_choose_two

