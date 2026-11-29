module

public import Std.Sat.CNF.Basic
import Init.Data.Nat.Bitwise.Lemmas

@[expose] public section

/-! A kernel-reducible checker for deletion-free, ordered RUP certificates.
The clause table is immutable. Each hint must refer to a strictly earlier clause. -/

namespace Erdos142Kernel.Rup

open Std.Sat

abbrev Clause := CNF.Clause Nat

/-- An immutable clause table. Certificates generate its lookup function directly. -/
abbrev Database := Nat → Clause

def clauseAt (db : Database) (i : Nat) : Clause := db i

/-- The two masks record positive and negative literals already known to be false. -/
abbrev Falsified := Nat × Nat

def bit (x i : Nat) : Bool := decide (x / 2 ^ i % 2 = 1)

private theorem bit_spec (x i : Nat) : bit x i = x.testBit i :=
  Nat.testBit_eq_decide_div_mod_eq.symm

def markBit (x i : Nat) : Nat :=
  if bit x i then x else x + 2 ^ i

private theorem markBit_spec (x i : Nat) : markBit x i = x ||| 2 ^ i := by
  simp only [markBit, bit_spec]
  cases h : x.testBit i with
  | true =>
    simp only [↓reduceIte]
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_or, Nat.testBit_two_pow]
    by_cases hj : i = j
    · subst j
      simp [h]
    · simp [hj]
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte]
    have hm : x / 2^i % 2 = 0 := by
      rw [Nat.testBit_eq_decide_div_mod_eq, decide_eq_false_iff_not] at h
      omega
    let a := x / 2^(i+1)
    let b := x % 2^i
    have hb : b < 2^i := Nat.mod_lt _ (Nat.two_pow_pos _)
    have hx : x = 2^(i+1)*a + b := by
      have hdiv : 2 * a = x / 2^i := by
        simpa [a, Nat.pow_succ, ← Nat.div_div_eq_div_mul, hm] using
          Nat.mod_add_div (x / 2^i) 2
      rw [Nat.pow_succ, Nat.mul_assoc, hdiv]
      exact (Nat.div_add_mod _ _).symm
    have hx' : x + 2^i = 2^(i+1)*a + (b + 2^i) := by rw [hx, Nat.add_assoc]
    have hb' : b + 2^i < 2^(i+1) := by rw [Nat.pow_succ]; omega
    have hb₀ : b < 2^(i+1) := by omega
    apply Nat.eq_of_testBit_eq
    intro j
    rw [hx', Nat.testBit_two_pow_mul_add _ hb', Nat.testBit_or,
      show x.testBit j = (2^(i+1)*a+b).testBit j from congrArg (fun k => k.testBit j) hx,
      Nat.testBit_two_pow_mul_add _ hb₀]
    split
    · rw [← Nat.or_two_pow_eq_add_of_lt hb, Nat.testBit_or]
    · have hji : i ≠ j := by omega
      simp [hji]

def Falsified.has (s : Falsified) (l : Literal Nat) : Bool :=
  bit (if l.2 then s.1 else s.2) l.1

def Falsified.mark (s : Falsified) (l : Literal Nat) : Falsified :=
  if l.2 then (markBit s.1 l.1, s.2)
  else (s.1, markBit s.2 l.1)

def neg (l : Literal Nat) : Literal Nat := (l.1, !l.2)

def Consistent (env : Nat → Bool) (s : Falsified) : Prop :=
  ∀ l : Literal Nat, s.has l = true → env l.1 ≠ l.2

private theorem consistent_empty (env : Nat → Bool) : Consistent env (0, 0) := by
  rintro ⟨v, p⟩ h
  cases p <;> simp [Falsified.has, bit_spec] at h

private theorem Consistent.mark {env : Nat → Bool} {s : Falsified} {l : Literal Nat}
    (hs : Consistent env s) (hl : env l.1 ≠ l.2) : Consistent env (s.mark l) := by
  rcases l with ⟨v, p⟩
  rintro ⟨w, q⟩ h
  cases p <;> cases q <;>
    simp [Falsified.mark, Falsified.has, bit_spec, markBit_spec, Nat.testBit_two_pow] at h
  · rcases h with h | h
    · exact hs (w, false) (by simpa [Falsified.has, bit_spec] using h)
    · obtain rfl : w = v := by omega
      exact hl
  · exact hs (w, true) (by simpa [Falsified.has, bit_spec] using h)
  · exact hs (w, false) (by simpa [Falsified.has, bit_spec] using h)
  · rcases h with h | h
    · exact hs (w, true) (by simpa [Falsified.has, bit_spec] using h)
    · obtain rfl : w = v := by omega
      exact hl

private theorem fold_mark_consistent (env : Nat → Bool) (s : Falsified) (c : Clause)
    (hs : Consistent env s) (hc : c.eval env = false) :
    Consistent env (c.foldl Falsified.mark s) := by
  induction c generalizing s with
  | nil => exact hs
  | cons lit c ih =>
    have h' : (env lit.1 == lit.2) = false ∧ CNF.Clause.eval env c = false := by
      simpa only [CNF.Clause.eval_cons, Bool.or_eq_false_iff] using hc
    exact ih _ (hs.mark (by simpa using h'.1)) h'.2

def remaining (s : Falsified) (c : Clause) : Clause := c.filter (fun l => !s.has l)

private theorem remaining_eval {env : Nat → Bool} {s : Falsified} (hs : Consistent env s)
    (c : Clause) : (remaining s c).eval env = c.eval env := by
  induction c with
  | nil => rfl
  | cons lit c ih =>
    cases heq : s.has lit
    · simp [remaining, heq, CNF.Clause.eval_cons, ← ih]
    · have h : (env lit.1 == lit.2) = false := by simpa using hs lit heq
      simp [remaining, heq, CNF.Clause.eval_cons, h, ← ih]

/-- Ordered propagation succeeds when an earlier clause is fully falsified. -/
def propagate (db : Database) (before : Nat) (s : Falsified) : List Nat → Bool
  | [] => false
  | j :: js =>
    if j < before then
      match remaining s (clauseAt db j) with
      | [] => true
      | [l] => propagate db before (s.mark (neg l)) js
      | _ :: _ :: _ => false
    else false

def PrefixSat (db : Database) (env : Nat → Bool) (n : Nat) : Prop :=
  ∀ j < n, (clauseAt db j).eval env = true

private theorem propagate_sound {db : Database} {env : Nat → Bool} {i : Nat}
    (pref : PrefixSat db env i) (s : Falsified) (hs : Consistent env s) (hints : List Nat)
    (checked : propagate db i s hints = true) : False := by
  induction hints generalizing s with
  | nil => simp [propagate] at checked
  | cons j js ih =>
    by_cases hj : j < i
    · have h := (remaining_eval hs (clauseAt db j)).trans (pref j hj)
      simp only [propagate, hj, ↓reduceIte] at checked
      cases hrem : remaining s (clauseAt db j) with
      | nil => simp [hrem, CNF.Clause.eval] at h
      | cons l rest =>
        cases rest with
        | nil =>
          have hl : env l.1 ≠ (neg l).2 := by
            have he : env l.1 = l.2 := by
              simpa [hrem, CNF.Clause.eval_cons, CNF.Clause.eval_nil] using h
            simp [neg, he]
          exact ih _ (hs.mark hl) (by simpa only [hrem] using checked)
        | cons a as => simp [hrem] at checked
    · simp [propagate, hj] at checked

def checkStep (db : Database) (i : Nat) (hints : List Nat) : Bool :=
  propagate db i ((clauseAt db i).foldl Falsified.mark (0, 0)) hints

theorem checkStep_sound {db : Database} {env : Nat → Bool} {i : Nat}
    (pref : PrefixSat db env i) (hints : List Nat)
    (checked : checkStep db i hints = true) : (clauseAt db i).eval env = true := by
  cases he : (clauseAt db i).eval env
  · exact (propagate_sound pref _
      (fold_mark_consistent env _ _ (consistent_empty env) he) hints checked).elim
  · rfl

def checkBlock (db : Database) (start : Nat) : List (List Nat) → Bool
  | [] => true
  | hints :: rest => checkStep db start hints && checkBlock db (start + 1) rest

theorem checkBlock_sound {db : Database} {env : Nat → Bool} {start : Nat}
    (pref : PrefixSat db env start) (steps : List (List Nat))
    (checked : checkBlock db start steps = true) : PrefixSat db env (start + steps.length) := by
  induction steps generalizing start with
  | nil => simpa using pref
  | cons hints rest ih =>
    obtain ⟨hstep, hrest⟩ := Bool.and_eq_true_iff.mp checked
    have hnext : PrefixSat db env (start + 1) := by
      intro j hj
      by_cases hj' : j < start
      · exact pref j hj'
      · obtain rfl : j = start := by omega
        exact checkStep_sound pref hints hstep
    intro j hj
    exact ih hnext hrest j (by simp only [List.length_cons] at hj; omega)

def inputsMatch (db : Database) (cnf : CNF Nat) : Prop :=
  (List.range cnf.clauses.size).map (clauseAt db) = cnf.clauses.toList

theorem inputs_of_cnf {db : Database} {cnf : CNF Nat} {env : Nat → Bool}
    (matching : inputsMatch db cnf) (sat : cnf.eval env = true) :
    PrefixSat db env cnf.clauses.size := by
  intro j hj
  have hmem : clauseAt db j ∈ cnf.clauses.toList := by
    rw [← matching]
    exact List.mem_map.mpr ⟨j, List.mem_range.mpr hj, rfl⟩
  exact Array.all_eq_true_iff_forall_mem.mp sat _ (Array.mem_toList_iff.mp hmem)

theorem refute {db : Database} {cnf : CNF Nat} {idx : Nat}
    (empty : clauseAt db idx = [])
    (derive : ∀ env, cnf.eval env = true → PrefixSat db env (idx + 1)) : cnf.Unsat := by
  intro env
  cases h : cnf.eval env
  · rfl
  · have contra := derive env h idx (Nat.lt_succ_self idx)
    simp [empty, CNF.Clause.eval] at contra

end Erdos142Kernel.Rup

#print axioms Erdos142Kernel.Rup.checkBlock_sound
#print axioms Erdos142Kernel.Rup.inputs_of_cnf
#print axioms Erdos142Kernel.Rup.refute
