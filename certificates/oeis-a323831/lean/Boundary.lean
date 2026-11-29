import Mathlib

namespace A323831Bridge

/-- Keep each digit whose two neighbors differ from it. The neighbors just
outside the list are supplied separately. -/
def scan (left : Option ℕ) (w : List ℕ) (right : Option ℕ) : List ℕ :=
  match w with
  | [] => []
  | a :: rest =>
    let next := rest.head?.or right
    let kept := scan (some a) rest right
    if left = some a ∨ next = some a then kept else a :: kept

theorem scan_append (left right : Option ℕ) (u v : List ℕ) :
    scan left (u ++ v) right =
      scan left u (v.head?.or right) ++ scan (u.getLast?.or left) v right := by
  induction u generalizing left with
  | nil => simp [scan, Option.or]
  | cons a u ih =>
    cases u with
    | nil =>
      simp only [List.cons_append, List.nil_append, scan, List.head?_nil,
        Option.none_or, List.getLast?_singleton, Option.some_or]
      split <;> rename_i h <;> simp only [h, if_true, if_false, List.nil_append, List.cons_append]
    | cons b u =>
      rw [List.cons_append, scan.eq_2 left right a, scan.eq_2 left (v.head?.or right) a, ih]
      simp only [List.cons_append, List.head?_cons, Option.some_or, List.getLast?_cons_cons]
      have same : (b :: u).getLast?.or (some a) = (b :: u).getLast?.or left := by
        cases e : (b :: u).getLast? <;> simp_all
      rw [same]
      let p := scan (some a) (b :: u) (v.head?.or right)
      let q := scan ((b :: u).getLast?.or left) v right
      change (if left = some a ∨ some b = some a then p ++ q else a :: (p ++ q)) =
        (if left = some a ∨ some b = some a then p else a :: p) ++ q
      by_cases h : left = some a ∨ some b = some a
      · simp only [if_pos h]
      · simp only [if_neg h, List.cons_append]

theorem scan_sublist (left right : Option ℕ) (u : List ℕ) :
    (scan left u right).Sublist u := by
  induction u generalizing left with
  | nil => simp [scan]
  | cons a u ih =>
    rw [scan]
    split
    · exact (ih (some a)).cons a
    · exact (ih (some a)).cons_cons a

def LastSingleton (u : List ℕ) (a : ℕ) : Prop :=
  ∃ r, u = r ++ [a] ∧ r.getLast? ≠ some a

theorem scan_change_right (left right : Option ℕ) (u : List ℕ) :
    scan left u right = scan left u none ∨
      ∃ v a, scan left u none = v ++ [a] ∧ LastSingleton u a ∧
        right = some a ∧ scan left u right = v := by
  induction u using List.reverseRecOn with
  | nil => exact Or.inl rfl
  | append_singleton u a ih =>
    rw [scan_append, scan_append]
    simp only [List.head?_cons, Option.some_or, scan, List.head?_nil, Option.or_none,
      Option.none_or]
    by_cases h : u.getLast?.or left = some a
    · left
      simp [h]
    · by_cases hr : right = some a
      · right
        refine ⟨scan left u (some a), a, ?_⟩
        have hs : u.getLast? ≠ some a := fun e => h (by simp [e])
        simp [h, hr, LastSingleton, hs]
      · left
        simp [h, hr]

def localPass (u : List ℕ) : List ℕ := scan none u none

theorem fixed_prefix {u v : List ℕ} (pref : u <+: v) (hv : localPass v = v) :
    localPass u = u := by
  obtain ⟨w, rfl⟩ := pref
  unfold localPass at *
  rw [scan_append] at hv
  have sizes := congrArg List.length hv
  simp only [List.length_append] at sizes
  have le₁ := (scan_sublist none (w.head?.or none) u).length_le
  have le₂ := (scan_sublist (u.getLast?.or none) none w).length_le
  have l := (scan_sublist none none u).length_le
  rcases scan_change_right none (w.head?.or none) u with h | ⟨v, a, h₁, _, _, h₂⟩
  · rw [h] at sizes
    exact (scan_sublist none none u).eq_of_length (by omega)
  · rw [h₂] at sizes
    rw [h₁] at l
    simp at l
    omega

/-- When the global word is fixed, its outside prefix is fixed locally. When
the global word takes a pass, the tracked prefix follows either the local
pass or the branch that deletes its last surviving digit. -/
theorem prefix_step (u v : List ℕ) :
    ∃ u' v', localPass (u ++ v) = u' ++ v' ∧
      (u' = localPass u ∨
        ∃ a, localPass u = u' ++ [a] ∧ LastSingleton u a ∧ v.head? = some a) := by
  unfold localPass
  rw [scan_append]
  have h := scan_change_right none (v.head?.or none) u
  rcases h with h | ⟨w, a, h₁, h₂, h₃, h₄⟩
  · exact ⟨_, _, rfl, Or.inl h⟩
  · refine ⟨_, _, rfl, Or.inr ⟨a, ?_, h₂, ?_⟩⟩
    · rw [h₄, h₁]
    · simpa only [Option.or_none] using h₃

/-- The boundary-drop move is allowed only if the last position survives the
local pass. This is the consequence of boundarySingle used by the trace. -/
def BoundaryMove (u v : List ℕ) : Prop :=
  v = localPass u ∨ ∃ a, localPass u = v ++ [a] ∧ LastSingleton u a

/-- Recursive calls in strip before the first locally stable word. -/
inductive StripTerminal : List ℕ → List ℕ → Prop
  | stop {u} : localPass u = u → StripTerminal u u
  | next {u v w} : localPass u ≠ u → BoundaryMove u v →
      StripTerminal v w → StripTerminal u w

/-- The completed global run ends with a prefix of a local terminal. This
includes further erosion from the interior after local stabilization. -/
theorem trace_terminal (x : ℕ → List ℕ)
    (step : ∀ i, BoundaryMove (x i) (x (i + 1)))
    (n : ℕ) (last : localPass (x n) = x n) :
    ∃ w, StripTerminal (x 0) w ∧ x n <+: w := by
  have stable_step {u v : List ℕ} (h : localPass u = u) (move : BoundaryMove u v) :
      v <+: u := by
    rcases move with eq | ⟨a, eq, _⟩
    · rw [h] at eq
      subst v
      exact List.prefix_rfl
    · exact ⟨[a], eq.symm.trans h⟩
  have persist {i : ℕ} (stable : localPass (x i) = x i) :
      ∀ j, x (i + j) <+: x i := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have p := stable_step (fixed_prefix ih stable) (step (i + j))
      exact (show x (i + (j + 1)) <+: x (i+j) by simpa [Nat.add_assoc] using p).trans ih
  have aux : ∀ m i, localPass (x (i + m)) = x (i + m) →
      ∃ w, StripTerminal (x i) w ∧ x (i + m) <+: w := by
    intro m
    induction m with
    | zero =>
      intro i h
      exact ⟨x i, .stop (by simpa using h), by simp⟩
    | succ m ih =>
      intro i h
      by_cases stable : localPass (x i) = x i
      · exact ⟨x i, .stop stable, persist stable (m+1)⟩
      · rw [show i + (m + 1) = i + 1 + m by omega] at h ⊢
        obtain ⟨w, hw, pw⟩ := ih (i + 1) h
        exact ⟨w, .next stable (step i) hw, pw⟩
  simpa using aux n 0 (by simpa using last)

/-- Reversal interchanges the two exterior neighbors and reverses the survivors. -/
theorem scan_reverse (left right : Option ℕ) (u : List ℕ) :
    scan right u.reverse left = (scan left u right).reverse := by
  induction u generalizing left right with
  | nil => simp [scan]
  | cons a u ih =>
    rw [List.reverse_cons, scan_append]
    simp only [List.head?_cons, Option.some_or, List.getLast?_reverse]
    rw [ih (some a) right, scan.eq_2 left right a, scan.eq_2 (u.head?.or right) left a]
    simp only [List.head?_nil, Option.none_or, scan.eq_1]
    by_cases h : left = some a ∨ u.head?.or right = some a
    · rw [if_pos h, if_pos (or_comm.mp h), List.append_nil]
    · rw [if_neg h, if_neg (fun hh => h (or_comm.mp hh)), List.reverse_cons]

/-- The indexed presentation uses the same tests as the neighbor scan. -/
def indexedPass (left right : Option ℕ) (u : List ℕ) : List ℕ :=
  ((List.range u.length).filter fun i => decide (
    (if i = 0 then left ≠ some (u.getD i 0) else u.getD (i - 1) 0 ≠ u.getD i 0) ∧
    (if i + 1 = u.length then right ≠ some (u.getD i 0) else u.getD (i + 1) 0 ≠ u.getD i 0)
  )).map fun i => u.getD i 0

theorem indexedPass_cons (left right : Option ℕ) (a : ℕ) (u : List ℕ) :
    indexedPass left right (a :: u) =
      if left = some a ∨ u.head?.or right = some a then indexedPass (some a) right u
      else a :: indexedPass (some a) right u := by
  have prev (i : ℕ) :
      ((a :: u).getD i 0 ≠ u.getD i 0) =
        (if i = 0 then some a ≠ some (u.getD i 0) else u.getD (i - 1) 0 ≠ u.getD i 0) := by
    cases i <;> simp [List.getD]
  have first :
      (if 0 = u.length then right ≠ some a else u.getD 0 0 ≠ a) =
        (u.head?.or right ≠ some a) := by
    cases u <;> simp [List.getD]
  unfold indexedPass
  simp only [List.length_cons, List.range_succ_eq_map (n := u.length),
    List.filter_cons, List.filter_map, List.getD_cons_zero, List.getD_cons_succ,
    first, Function.comp_def, Nat.succ_ne_zero, if_false, Nat.add_sub_cancel,
    Nat.succ_eq_add_one, Nat.add_left_inj, prev, ite_true]
  by_cases h : left = some a ∨ u.head?.or right = some a
  · have hn : ¬(left ≠ some a ∧ u.head?.or right ≠ some a) := by tauto
    rw [if_pos h, if_neg (fun hh => hn (of_decide_eq_true hh)), List.map_map]
    rfl
  · have hp : left ≠ some a ∧ u.head?.or right ≠ some a := not_or.mp h
    rw [if_neg h, if_pos (decide_eq_true hp), List.map_cons, List.map_map]
    rfl

theorem indexedPass_eq_scan (left right : Option ℕ) (u : List ℕ) :
    indexedPass left right u = scan left u right := by
  induction u generalizing left with
  | nil => simp [indexedPass, scan]
  | cons a u ih =>
    rw [indexedPass_cons, scan.eq_2 left right a, ih]

end A323831Bridge
