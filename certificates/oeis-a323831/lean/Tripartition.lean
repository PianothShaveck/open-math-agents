import Boundary
import OMAStatements.S_oeis_a323831

namespace A323831Bridge

local notation "realPass" => OMA.S_oeis_a323831.pass

theorem localPass_eq_pass (w : List ℕ) : localPass w = realPass w := by
  rw [localPass, ← indexedPass_eq_scan]
  unfold indexedPass OMA.S_oeis_a323831.pass
  congr 1
  apply congrArg (fun f => List.filter f (List.range w.length))
  funext i
  by_cases h₁ : i = 0 <;> by_cases h₂ : i + 1 = w.length <;> simp [h₁, h₂]

theorem localPass_iterate_stable (w : List ℕ) {i : ℕ} (hi : w.length ≤ i) :
    localPass (localPass^[i] w) = localPass^[i] w := by
  induction i generalizing w with
  | zero =>
    have hw : w = [] := List.length_eq_zero_iff.mp (by omega)
    simp [hw, localPass, scan]
  | succ i ih =>
    rw [Function.iterate_succ_apply]
    by_cases hw : localPass w = w
    · rw [hw, Function.iterate_fixed hw]
      exact hw
    · have short := (scan_sublist none none w).length_le
      change (localPass w).length ≤ w.length at short
      have ne : (localPass w).length ≠ w.length := fun h =>
        hw ((scan_sublist none none w).eq_of_length h)
      exact ih _ (by omega)

private structure Parts where
  head : List ℕ
  middle : List ℕ
  tail : List ℕ

private def Parts.join (p : Parts) : List ℕ := p.head ++ p.middle ++ p.tail

private def Parts.step (p : Parts) : Parts :=
  ⟨scan none p.head (p.middle.head?.or p.tail.head?),
    scan p.head.getLast? p.middle p.tail.head?,
    scan (p.middle.getLast?.or p.head.getLast?) p.tail none⟩

private theorem Parts.step_join (p : Parts) : p.step.join = localPass p.join := by
  simp only [Parts.step, Parts.join, localPass, List.append_assoc]
  rw [scan_append, scan_append]
  simp only [List.head?_append, Option.or_none]

private theorem Parts.step_middle (p : Parts) :
    p.step.middle.length ≤ p.middle.length :=
  (scan_sublist p.head.getLast? p.tail.head? p.middle).length_le

private theorem move_of_scan_right (u : List ℕ) (o : Option ℕ) :
    BoundaryMove u (scan none u o) := by
  rcases scan_change_right none o u with h | ⟨v,a,keep,last,_,eq⟩
  · exact Or.inl h
  · exact Or.inr ⟨a, by rw [eq]; exact keep, last⟩

private theorem Parts.step_head (p : Parts) : BoundaryMove p.head p.step.head :=
  move_of_scan_right _ _

private theorem Parts.step_tail (p : Parts) :
    BoundaryMove p.tail.reverse p.step.tail.reverse := by
  unfold Parts.step
  rw [← scan_reverse]
  exact move_of_scan_right _ _

/-- A stable iterate of the real pass preserves a middle of at most its original
size. Each outside piece is covered by a terminal of its local recursion. -/
theorem simultaneous_terminal (h m c : List ℕ) (i : ℕ) (hi : (h ++ m ++ c).length ≤ i) :
    ∃ h' m' c' u v : List ℕ,
      realPass^[i] (h ++ m ++ c) = h' ++ m' ++ c' ∧ m'.length ≤ m.length ∧
        StripTerminal h u ∧ h' <+: u ∧ StripTerminal c.reverse v ∧ c'.reverse <+: v := by
  let p : Parts := ⟨h,m,c⟩
  let x (j : ℕ) := Parts.step^[j] p
  have next (j : ℕ) : x (j + 1) = (x j).step := Function.iterate_succ_apply' _ _ _
  have joined (j : ℕ) : (x j).join = localPass^[j] p.join := by
    induction j with
    | zero => rfl
    | succ j ih => rw [next, Parts.step_join, ih, Function.iterate_succ_apply']
  have middle (j : ℕ) : (x j).middle.length ≤ m.length := by
    induction j with
    | zero => exact le_rfl
    | succ j ih => rw [next]; exact (Parts.step_middle _).trans ih
  have stable : localPass (x i).join = (x i).join := by
    rw [joined]
    exact localPass_iterate_stable _ hi
  have headStable : localPass (x i).head = (x i).head := by
    apply fixed_prefix _ stable
    exact ⟨(x i).middle ++ (x i).tail, by simp [Parts.join, List.append_assoc]⟩
  have revStable : localPass (x i).join.reverse = (x i).join.reverse := by
    exact (scan_reverse none none _).trans (congrArg List.reverse stable)
  have tailStable : localPass (x i).tail.reverse = (x i).tail.reverse := by
    apply fixed_prefix _ revStable
    exact ⟨(x i).middle.reverse ++ (x i).head.reverse, by simp [Parts.join, List.reverse_append, List.append_assoc]⟩
  obtain ⟨u, hu, prefixH⟩ := trace_terminal (fun j => (x j).head)
    (fun j => by rw [next]; exact Parts.step_head _) i headStable
  obtain ⟨v, hv, prefixC⟩ := trace_terminal (fun j => (x j).tail.reverse)
    (fun j => by rw [next]; exact Parts.step_tail _) i tailStable
  refine ⟨(x i).head, (x i).middle, (x i).tail, u, v, ?_, middle i,
    hu, prefixH, hv, prefixC⟩
  have same : localPass = realPass := funext localPass_eq_pass
  rw [← same]
  exact (joined i).symm

end A323831Bridge
