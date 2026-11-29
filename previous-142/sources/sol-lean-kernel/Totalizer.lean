module

public import Std.Sat.CNF.Basic
import Mathlib.Tactic.ByContra

@[expose] public section

/-! Soundness of the bounded totalizer encoding used in the Erdős #142 SAT certificates.
The encoding and its proof are adapted from the local Gemini `SatCertificates.lean`. -/

namespace Erdos142Kernel

open Std.Sat
inductive TotTree where
  | leaf (lit : Literal Nat)
  | node (left right : TotTree) (base : Nat) (ub : Nat)
  deriving Repr, Inhabited

def TotTree.outLen : TotTree → Nat
  | .leaf _ => 1
  | .node l r _ ub => min (l.outLen + r.outLen) ub

def TotTree.outLit : TotTree → Nat → Literal Nat
  | .leaf lit, _ => lit
  | .node _ _ base _, j => (base + j, true)

def TotTree.leafCount (env : Nat → Bool) : TotTree → Nat
  | .leaf (v, pol) => if env v == pol then 1 else 0
  | .node l r _ _ => l.leafCount env + r.leafCount env

def negLit (l : Literal Nat) : Literal Nat := (l.1, !l.2)

def mergeClauses (l r : TotTree) (base ub : Nat) : List (CNF.Clause Nat) :=
  let nl := l.outLen
  let nr := r.outLen
  (List.range (nl + 1)).flatMap fun a =>
    (List.range (nr + 1)).filterMap fun b =>
      let s := a + b
      if s == 0 then none
      else if s ≤ ub then
        let negL : List (Literal Nat) := if a > 0 then [negLit (l.outLit (a - 1))] else []
        let negR : List (Literal Nat) := if b > 0 then [negLit (r.outLit (b - 1))] else []
        some (negL ++ negR ++ [(base + (s - 1), true)])
      else if s == ub + 1 then
        let negL : List (Literal Nat) := if a > 0 then [negLit (l.outLit (a - 1))] else []
        let negR : List (Literal Nat) := if b > 0 then [negLit (r.outLit (b - 1))] else []
        some (negL ++ negR)
      else none

def TotTree.clauses : TotTree → List (CNF.Clause Nat)
  | .leaf _ => []
  | .node l r base ub => l.clauses ++ r.clauses ++ mergeClauses l r base ub

def mergeForestFuel : Nat → List TotTree → Nat → Nat → TotTree × Nat
  | 0, ts, _, nv => (ts.headD (.leaf (0, false)), nv)
  | _ + 1, [], _, nv => (.leaf (0, false), nv)
  | _ + 1, [t], _, nv => (t, nv)
  | fuel + 1, ts, ub, nv =>
    let mid := ts.length / 2
    let (lt, nv1) := mergeForestFuel fuel (ts.take mid) ub nv
    let (rt, nv2) := mergeForestFuel fuel (ts.drop mid) ub nv1
    let ol := min (lt.outLen + rt.outLen) ub
    (.node lt rt nv2 ub, nv2 + ol)

def mergeForest (trees : List TotTree) (ub : Nat) (nextVar : Nat) : TotTree × Nat :=
  mergeForestFuel (trees.length + 1) trees ub nextVar

def TotTree.allRanges : TotTree → List (Nat × Nat)
  | .leaf _ => []
  | .node l r base ub =>
    (base, base + min (l.outLen + r.outLen) ub) :: (l.allRanges ++ r.allRanges)

def inRanges (v : Nat) (rs : List (Nat × Nat)) : Bool :=
  rs.any fun r => decide (r.1 ≤ v ∧ v < r.2)

def rangesDisjoint (a b : Nat × Nat) : Bool :=
  decide (a.2 ≤ b.1 ∨ b.2 ≤ a.1)

def TotTree.wf (leafBound : Nat) : TotTree → Bool
  | .leaf (v, _) => decide (v < leafBound)
  | .node l r base ub =>
    let myR := (base, base + min (l.outLen + r.outLen) ub)
    decide (leafBound ≤ base) &&
    l.wf leafBound && r.wf leafBound &&
    l.allRanges.all (rangesDisjoint myR) &&
    r.allRanges.all (rangesDisjoint myR) &&
    l.allRanges.all (fun rl => r.allRanges.all (rangesDisjoint rl))

def TotTree.assign (baseEnv : Nat → Bool) : TotTree → Nat → Bool
  | .leaf _, v => baseEnv v
  | .node l r base ub, v =>
    let ol := min (l.outLen + r.outLen) ub
    if base ≤ v ∧ v < base + ol then
      decide (v - base + 1 ≤ l.leafCount baseEnv + r.leafCount baseEnv)
    else if inRanges v l.allRanges then
      l.assign baseEnv v
    else
      r.assign baseEnv v

theorem inRanges_nil (v : Nat) : inRanges v [] = false := rfl

theorem inRanges_cons (v : Nat) (a : Nat × Nat) (rs : List (Nat × Nat)) :
    inRanges v (a :: rs) = (decide (a.1 ≤ v ∧ v < a.2) || inRanges v rs) := rfl

theorem inRanges_append (v : Nat) (xs ys : List (Nat × Nat)) :
    inRanges v (xs ++ ys) = (inRanges v xs || inRanges v ys) := by
  simp [inRanges, List.any_append]

theorem not_inRanges_of_disjoint (v : Nat) (r0 : Nat × Nat) (rs : List (Nat × Nat))
    (hdisj : rs.all (rangesDisjoint r0) = true) (hv : r0.1 ≤ v ∧ v < r0.2) :
    inRanges v rs = false := by
  simp only [inRanges, Bool.eq_false_iff, ne_eq, List.any_eq_true, decide_eq_true_eq, not_exists,
    not_and]
  intro r hr
  have hd := List.all_eq_true.mp hdisj r hr
  simp only [rangesDisjoint, decide_eq_true_eq] at hd
  omega

theorem not_inRanges_of_all_disjoint (v : Nat) (xs ys : List (Nat × Nat))
    (hdisj : xs.all (fun a => ys.all (rangesDisjoint a)) = true) (hv : inRanges v xs = true) :
    inRanges v ys = false := by
  simp only [inRanges, List.any_eq_true, decide_eq_true_eq] at hv
  rcases hv with ⟨a, ha, hva⟩
  have h1 := List.all_eq_true.mp hdisj a ha
  exact not_inRanges_of_disjoint v a ys h1 hva

theorem TotTree.allRanges_ge_leafBound (t : TotTree) (leafBound : Nat)
    (hwf : t.wf leafBound = true) :
    ∀ r ∈ t.allRanges, leafBound ≤ r.1 := by
  induction t with
  | leaf _ => simp [allRanges]
  | node l r base ub ihl ihr =>
    simp only [wf, Bool.and_eq_true, decide_eq_true_eq] at hwf
    rcases hwf with ⟨⟨⟨⟨⟨hge, hl⟩, hr⟩, _⟩, _⟩, _⟩
    intro rg hrg
    simp only [allRanges, List.mem_cons, List.mem_append] at hrg
    rcases hrg with rfl | hrg | hrg
    · exact hge
    · exact ihl hl rg hrg
    · exact ihr hr rg hrg

theorem TotTree.not_inRanges_lt_leafBound (t : TotTree) (leafBound v : Nat)
    (hwf : t.wf leafBound = true) (hv : v < leafBound) :
    inRanges v t.allRanges = false := by
  simp only [inRanges, Bool.eq_false_iff, ne_eq, List.any_eq_true, decide_eq_true_eq, not_exists,
    not_and]
  intro r hr
  have := t.allRanges_ge_leafBound leafBound hwf r hr
  omega

theorem TotTree.assign_outside (t : TotTree) (baseEnv : Nat → Bool) (v : Nat)
    (hout : inRanges v t.allRanges = false) :
    t.assign baseEnv v = baseEnv v := by
  induction t with
  | leaf _ => rfl
  | node l r base ub ihl ihr =>
    simp only [allRanges, inRanges_cons, inRanges_append, Bool.or_eq_false_iff,
      decide_eq_false_iff_not] at hout
    rcases hout with ⟨hnot, hL, hR⟩
    simp only [assign, hnot, ↓reduceIte, hL, Bool.false_eq_true]
    exact ihr hR

theorem TotTree.outLit_eval (t : TotTree) (baseEnv : Nat → Bool) (j : Nat)
    (hj : j < t.outLen) :
    ((t.assign baseEnv (t.outLit j).1) == (t.outLit j).2) =
      decide (j + 1 ≤ t.leafCount baseEnv) := by
  cases t with
  | leaf lit =>
    rcases lit with ⟨v, pol⟩
    simp only [outLen] at hj
    have hj0 : j = 0 := by omega
    subst hj0
    simp only [outLit, assign, leafCount]
    by_cases h : (baseEnv v == pol) = true <;> simp [h]
  | node l r base ub =>
    simp only [outLen] at hj
    simp only [outLit, assign, leafCount]
    have hcond : base ≤ base + j ∧ base + j < base + min (l.outLen + r.outLen) ub := by omega
    simp [hcond] <;> rfl

theorem TotTree.outLit_var_ok (t : TotTree) (leafBound j : Nat)
    (hwf : t.wf leafBound = true) (hj : j < t.outLen) :
    (t.outLit j).1 < leafBound ∨ inRanges (t.outLit j).1 t.allRanges = true := by
  cases t with
  | leaf lit =>
    left
    simpa [wf, outLit] using hwf
  | node l r base ub =>
    right
    simp only [outLen] at hj
    simp only [outLit, allRanges, inRanges_cons, Bool.or_eq_true, decide_eq_true_eq]
    left; omega

theorem TotTree.clauses_vars_ok (t : TotTree) (leafBound : Nat)
    (hwf : t.wf leafBound = true) :
    ∀ c ∈ t.clauses, ∀ lit ∈ c, lit.1 < leafBound ∨ inRanges lit.1 t.allRanges = true := by
  induction t with
  | leaf _ => simp [clauses]
  | node l r base ub ihl ihr =>
    simp only [wf, Bool.and_eq_true, decide_eq_true_eq] at hwf
    rcases hwf with ⟨⟨⟨⟨⟨_, hl⟩, hr⟩, _⟩, _⟩, _⟩
    intro c hc lit hlit
    simp only [clauses, List.mem_append] at hc
    rcases hc with (hc | hc) | hc
    · rcases ihl hl c hc lit hlit with h | h
      · exact Or.inl h
      · right; simp [allRanges, inRanges_cons, inRanges_append, h]
    · rcases ihr hr c hc lit hlit with h | h
      · exact Or.inl h
      · right; simp [allRanges, inRanges_cons, inRanges_append, h]
    · simp only [mergeClauses, List.mem_flatMap, List.mem_range, List.mem_filterMap] at hc
      rcases hc with ⟨a, ha, b, hb, hsome⟩
      by_cases h0 : (a + b == 0) = true
      · simp [h0] at hsome
      · simp only [h0, Bool.false_eq_true, ↓reduceIte] at hsome
        by_cases hle : a + b ≤ ub
        · simp only [hle, ↓reduceIte, Option.some.injEq] at hsome
          subst hsome
          simp only [List.mem_append, List.mem_singleton] at hlit
          rcases hlit with (hL | hR) | hO
          · by_cases hap : a > 0
            · simp only [hap, ↓reduceIte, List.mem_singleton] at hL
              subst hL
              rcases l.outLit_var_ok leafBound (a - 1) hl (by omega) with h | h
              · exact Or.inl h
              · right; simp [negLit, allRanges, inRanges_cons, inRanges_append, h]
            · simp [hap] at hL
          · by_cases hbp : b > 0
            · simp only [hbp, ↓reduceIte, List.mem_singleton] at hR
              subst hR
              rcases r.outLit_var_ok leafBound (b - 1) hr (by omega) with h | h
              · exact Or.inl h
              · right; simp [negLit, allRanges, inRanges_cons, inRanges_append, h]
            · simp [hbp] at hR
          · subst hO
            right
            have hab_pos : 0 < a + b := by simp only [beq_iff_eq] at h0; omega
            simp only [allRanges, inRanges_cons, Bool.or_eq_true, decide_eq_true_eq]
            left; omega
        · simp only [hle, ↓reduceIte] at hsome
          by_cases heq : (a + b == ub + 1) = true
          · simp only [heq, ↓reduceIte, Option.some.injEq] at hsome
            subst hsome
            simp only [List.mem_append] at hlit
            rcases hlit with hL | hR
            · by_cases hap : a > 0
              · simp only [hap, ↓reduceIte, List.mem_singleton] at hL
                subst hL
                rcases l.outLit_var_ok leafBound (a - 1) hl (by omega) with h | h
                · exact Or.inl h
                · right; simp [negLit, allRanges, inRanges_cons, inRanges_append, h]
              · simp [hap] at hL
            · by_cases hbp : b > 0
              · simp only [hbp, ↓reduceIte, List.mem_singleton] at hR
                subst hR
                rcases r.outLit_var_ok leafBound (b - 1) hr (by omega) with h | h
                · exact Or.inl h
                · right; simp [negLit, allRanges, inRanges_cons, inRanges_append, h]
              · simp [hbp] at hR
          · simp [heq] at hsome

theorem clause_eval_congr (a b : Nat → Bool) (c : CNF.Clause Nat)
    (h : ∀ lit ∈ c, a lit.1 = b lit.1) : c.eval a = c.eval b := by
  induction c with
  | nil => rfl
  | cons lit cs ih =>
    simp only [CNF.Clause.eval_cons]
    rw [h lit (by simp), ih (fun l hl => h l (by simp [hl]))]

def TotTree.allUbGe (rootUb : Nat) : TotTree → Bool
  | .leaf _ => true
  | .node l r _ ub => decide (rootUb ≤ ub) && l.allUbGe rootUb && r.allUbGe rootUb

theorem TotTree.clauses_eval_true (t : TotTree) (baseEnv : Nat → Bool) (leafBound rootUb : Nat)
    (hwf : t.wf leafBound = true)
    (hge : t.allUbGe rootUb = true)
    (hcnt : t.leafCount baseEnv ≤ rootUb) :
    ∀ c ∈ t.clauses, c.eval (t.assign baseEnv) = true := by
  induction t with
  | leaf _ => simp [clauses]
  | node l r base ub ihl ihr =>
    simp only [wf, Bool.and_eq_true, decide_eq_true_eq] at hwf
    rcases hwf with ⟨⟨⟨⟨⟨hbase_ge, hl⟩, hr⟩, hdL⟩, hdR⟩, hdLR⟩
    simp only [allUbGe, Bool.and_eq_true, decide_eq_true_eq] at hge
    rcases hge with ⟨⟨hub, hgeL⟩, hgeR⟩
    simp only [leafCount] at hcnt
    have hEqL : ∀ v, v < leafBound ∨ inRanges v l.allRanges = true →
        (TotTree.node l r base ub).assign baseEnv v = l.assign baseEnv v := by
      intro v hv
      simp only [assign]
      rcases hv with hv | hv
      · have hnot : ¬ (base ≤ v ∧ v < base + min (l.outLen + r.outLen) ub) := by omega
        have hL0 := l.not_inRanges_lt_leafBound leafBound v hl hv
        have hR0 := r.not_inRanges_lt_leafBound leafBound v hr hv
        simp only [hnot, ↓reduceIte, hL0, Bool.false_eq_true]
        rw [r.assign_outside baseEnv v hR0, l.assign_outside baseEnv v hL0]
      · have hnot : ¬ (base ≤ v ∧ v < base + min (l.outLen + r.outLen) ub) := by
          intro hcond
          have := not_inRanges_of_disjoint v (base, base + min (l.outLen + r.outLen) ub)
            l.allRanges hdL hcond
          rw [hv] at this; exact Bool.noConfusion this
        simp only [hnot, ↓reduceIte, hv]
    have hEqR : ∀ v, v < leafBound ∨ inRanges v r.allRanges = true →
        (TotTree.node l r base ub).assign baseEnv v = r.assign baseEnv v := by
      intro v hv
      simp only [assign]
      rcases hv with hv | hv
      · have hnot : ¬ (base ≤ v ∧ v < base + min (l.outLen + r.outLen) ub) := by omega
        have hL0 := l.not_inRanges_lt_leafBound leafBound v hl hv
        simp only [hnot, ↓reduceIte, hL0, Bool.false_eq_true]
      · have hnot : ¬ (base ≤ v ∧ v < base + min (l.outLen + r.outLen) ub) := by
          intro hcond
          have := not_inRanges_of_disjoint v (base, base + min (l.outLen + r.outLen) ub)
            r.allRanges hdR hcond
          rw [hv] at this; exact Bool.noConfusion this
        have hL0 : inRanges v l.allRanges = false := by
          by_contra hcontra
          have hLt : inRanges v l.allRanges = true := by cases h : inRanges v l.allRanges <;> simp_all
          have hRf := not_inRanges_of_all_disjoint v l.allRanges r.allRanges hdLR hLt
          rw [hv] at hRf; exact Bool.noConfusion hRf
        simp only [hnot, ↓reduceIte, hL0, Bool.false_eq_true]
    have hOutL_eval : ∀ j < l.outLen,
        ((TotTree.node l r base ub).assign baseEnv (l.outLit j).1 == (l.outLit j).2) =
          decide (j + 1 ≤ l.leafCount baseEnv) := by
      intro j hj
      rw [hEqL _ (l.outLit_var_ok leafBound j hl hj)]
      exact l.outLit_eval baseEnv j hj
    have hOutR_eval : ∀ j < r.outLen,
        ((TotTree.node l r base ub).assign baseEnv (r.outLit j).1 == (r.outLit j).2) =
          decide (j + 1 ≤ r.leafCount baseEnv) := by
      intro j hj
      rw [hEqR _ (r.outLit_var_ok leafBound j hr hj)]
      exact r.outLit_eval baseEnv j hj
    intro c hc
    simp only [clauses, List.mem_append] at hc
    rcases hc with (hc | hc) | hc
    · rw [clause_eval_congr _ (l.assign baseEnv) c
            (fun lit hlit => hEqL lit.1 (l.clauses_vars_ok leafBound hl c hc lit hlit))]
      exact ihl hl hgeL (by omega) c hc
    · rw [clause_eval_congr _ (r.assign baseEnv) c
            (fun lit hlit => hEqR lit.1 (r.clauses_vars_ok leafBound hr c hc lit hlit))]
      exact ihr hr hgeR (by omega) c hc
    · simp only [mergeClauses, List.mem_flatMap, List.mem_range, List.mem_filterMap] at hc
      rcases hc with ⟨a, ha, b, hb, hsome⟩
      have hNegL : ∀ (hap : 0 < a),
          ((TotTree.node l r base ub).assign baseEnv (negLit (l.outLit (a - 1))).1 ==
            (negLit (l.outLit (a - 1))).2) = !decide (a ≤ l.leafCount baseEnv) := by
        intro hap
        have hE := hOutL_eval (a - 1) (by omega)
        have hsub : a - 1 + 1 = a := by omega
        rw [hsub] at hE
        simp only [negLit]
        cases h1 : (TotTree.node l r base ub).assign baseEnv (l.outLit (a - 1)).1 <;>
        cases h2 : (l.outLit (a - 1)).2 <;> simp_all
      have hNegR : ∀ (hbp : 0 < b),
          ((TotTree.node l r base ub).assign baseEnv (negLit (r.outLit (b - 1))).1 ==
            (negLit (r.outLit (b - 1))).2) = !decide (b ≤ r.leafCount baseEnv) := by
        intro hbp
        have hE := hOutR_eval (b - 1) (by omega)
        have hsub : b - 1 + 1 = b := by omega
        rw [hsub] at hE
        simp only [negLit]
        cases h1 : (TotTree.node l r base ub).assign baseEnv (r.outLit (b - 1)).1 <;>
        cases h2 : (r.outLit (b - 1)).2 <;> simp_all
      by_cases h0 : (a + b == 0) = true
      · simp [h0] at hsome
      · simp only [h0, Bool.false_eq_true, ↓reduceIte] at hsome
        by_cases hle : a + b ≤ ub
        · simp only [hle, ↓reduceIte, Option.some.injEq] at hsome
          subst hsome
          simp only [CNF.Clause.eval, List.any_append, List.any_cons, List.any_nil, Bool.or_false,
            Bool.or_eq_true]
          by_cases hLa : a ≤ l.leafCount baseEnv
          · by_cases hRb : b ≤ r.leafCount baseEnv
            · right
              have hab_pos : 0 < a + b := by
                simp only [beq_iff_eq] at h0; omega
              simp only [assign]
              have hcond : base ≤ base + (a + b - 1) ∧
                  base + (a + b - 1) < base + min (l.outLen + r.outLen) ub := by omega
              simp only [hcond, and_self, ↓reduceIte, beq_true, decide_eq_true_eq]
              omega
            · left; right
              have hbp : 0 < b := by omega
              simp only [hbp, ↓reduceIte, List.any_cons, List.any_nil, Bool.or_false]
              rw [hNegR hbp]
              simp [hRb]
          · left; left
            have hap : 0 < a := by omega
            simp only [hap, ↓reduceIte, List.any_cons, List.any_nil, Bool.or_false]
            rw [hNegL hap]
            simp [hLa]
        · simp only [hle, ↓reduceIte] at hsome
          by_cases heq : (a + b == ub + 1) = true
          · simp only [heq, ↓reduceIte, Option.some.injEq] at hsome
            subst hsome
            simp only [beq_iff_eq] at heq
            simp only [CNF.Clause.eval, List.any_append, Bool.or_eq_true]
            by_cases hLa : a ≤ l.leafCount baseEnv
            · right
              have hRb : ¬ (b ≤ r.leafCount baseEnv) := by omega
              have hbp : 0 < b := by omega
              simp only [hbp, ↓reduceIte, List.any_cons, List.any_nil, Bool.or_false]
              rw [hNegR hbp]
              simp [hRb]
            · left
              have hap : 0 < a := by omega
              simp only [hap, ↓reduceIte, List.any_cons, List.any_nil, Bool.or_false]
              rw [hNegL hap]
              simp [hLa]
          · simp [heq] at hsome

def TotTree.leaves : TotTree → List (Literal Nat)
  | .leaf lit => [lit]
  | .node l r _ _ => l.leaves ++ r.leaves

theorem TotTree.leafCount_eq_countP (t : TotTree) (env : Nat → Bool) :
    t.leafCount env = t.leaves.countP (fun lit => env lit.1 == lit.2) := by
  induction t with
  | leaf lit =>
    rcases lit with ⟨v, pol⟩
    simp only [leafCount, leaves, List.countP_cons, List.countP_nil]
    cases (env v == pol) <;> rfl
  | node l r _ _ ihl ihr =>
    simp only [leafCount, leaves, List.countP_append, ihl, ihr]

end Erdos142Kernel

#print axioms Erdos142Kernel.TotTree.clauses_eval_true
#print axioms Erdos142Kernel.TotTree.leafCount_eq_countP
