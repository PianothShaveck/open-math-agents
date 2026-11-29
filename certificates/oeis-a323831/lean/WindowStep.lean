import Decimal

namespace A323831Bridge

open OMA.S_oeis_a323831

/-- Windows are stored from the outside toward the unknown interior. -/
def outside (front : Bool) (n : ℕ) : List ℕ :=
  if front then (Nat.digits 10 n).reverse else Nat.digits 10 n

def doubledWindow (front : Bool) (carry : ℕ) (w : List ℕ) : List ℕ :=
  if front then (doubleHeadLE carry w.reverse).reverse else (doubleColumns carry w).1

def normalizePiece (front : Bool) (w : List ℕ) : List ℕ :=
  if front then trimLeading w else w

theorem stripTerminal_sublist {x y : List ℕ} (h : StripTerminal x y) : y.Sublist x := by
  induction h with
  | stop => exact List.Sublist.refl _
  | @next u v w _ move _ ih =>
    have sub : (localPass u).Sublist u := scan_sublist none none _
    rcases move with e | ⟨a, e, _⟩
    · exact ih.trans (e ▸ sub)
    · exact ih.trans ((List.prefix_append v [a]).sublist.trans (e ▸ sub))

private theorem inputParts (w : List ℕ) (a b : ℕ) (hab : a + b ≤ w.length) :
    ∃ m, w = w.take b ++ m ++ (w.reverse.take a).reverse := by
  refine ⟨(w.drop b).take (w.length - a - b), ?_⟩
  rw [List.reverse_take, List.reverse_reverse, List.length_reverse, List.append_assoc]
  have sum : b + (w.length - a - b) = w.length - a := by omega
  have dropEq : w.drop (w.length - a) = (w.drop b).drop (w.length - a - b) := by
    rw [List.drop_drop, sum]
  rw [dropEq, List.take_append_drop, List.take_append_drop]

private theorem take_eight_of_prefix {p w : List ℕ} (hp : p <+: w) :
    p.take 8 <+: w.take 8 :=
  List.prefix_take_iff.mpr ⟨(List.take_prefix _ _).trans hp, by simp⟩

/-- One genuine large-to-large step has a local terminal and a surviving
prefix on each end. Both charges count distinct positions. -/
theorem actual_window_step (n a b : ℕ)
    (ha : a ≤ 8) (hb : b ≤ 8)
    (hn : 16 ≤ decimalLength n) (hn' : 16 ≤ decimalLength (T n)) :
    ∃ carry ≤ 1, ∃ uh uc sh sc : List ℕ,
      StripTerminal (doubledWindow true carry ((outside true n).take a)) uh ∧
      StripTerminal (doubledWindow false 0 ((outside false n).take b)) uc ∧
      sh <+: uh ∧ sc <+: uc ∧
      (trimLeading sh).take 8 <+: (outside true (T n)).take 8 ∧
      sc.take 8 <+: (outside false (T n)).take 8 ∧
      (decimalLength (T n) : ℤ) + ((a : ℤ) - (trimLeading sh).length) +
        ((b : ℤ) - sc.length) ≤ decimalLength n := by
  let w := Nat.digits 10 n
  change 16 ≤ w.length at hn
  let h := (w.reverse.take a).reverse
  let c := w.take b
  have aLen : h.length = a := by
    simp [h, List.length_take, min_eq_left (show a ≤ w.length from by omega)]
  have bLen : c.length = b := by
    simp [c, List.length_take, min_eq_left (show b ≤ w.length from by omega)]
  obtain ⟨m, hm⟩ := inputParts w a b (by omega)
  change w = c ++ m ++ h at hm
  let dc := doubleColumns 0 c
  let dm := doubleColumns dc.2 m
  let dh := doubleHeadLE dm.2 h
  have cBound : dc.2 ≤ 1 :=
    doubleColumns_carry (by decide : 0 ≤ 1) (fun _ hx =>
      Nat.digits_lt_base (by decide) ((List.take_prefix b w).sublist.subset hx))
  have mBound : dm.2 ≤ 1 := by
    apply doubleColumns_carry cBound
    intro x hx
    apply Nat.digits_lt_base (by decide : 1 < 10)
    change x ∈ w
    rw [hm]
    simp [hx]
  have doubled : Nat.digits 10 (2*n) = dc.1 ++ dm.1 ++ dh := by
    rw [digits_double]
    change doubleHeadLE 0 w = _
    rw [hm, List.append_assoc, doubleHeadLE_append, doubleHeadLE_append]
    exact (List.append_assoc _ _ _).symm
  have dcl : dc.1.length = b := (doubleColumns_length _ _).trans bLen
  have dml : dm.1.length = m.length := doubleColumns_length _ _
  let k := (Nat.digits 10 (2*n)).length
  obtain ⟨c', m', h', uc, uh, joined, middle, tc, pc, th, ph⟩ :=
    simultaneous_terminal dc.1 dm.1 dh k (by rw [← doubled])
  have stripEq : strip (Nat.digits 10 (2*n)) = c' ++ m' ++ h' := by
    unfold strip
    change OMA.S_oeis_a323831.pass^[k] _ = _
    rw [doubled]
    exact joined
  have norm : outside true (T n) = trimLeading (h'.reverse ++ m'.reverse ++ c'.reverse) := by
    have hd : ∀ x ∈ strip (Nat.digits 10 (2*n)), x < 10 := fun _ hx =>
      Nat.digits_lt_base (by decide) (OMA.R_oeis_a323831_R1.iter_pass_mem hx)
    have eq := digits_of_bigEndian (strip (Nat.digits 10 (2*n))).reverse
      (fun x hx => hd x (List.mem_reverse.mp hx))
    rw [List.reverse_reverse, stripEq] at eq
    simpa [outside, T, stripEq, List.reverse_append, List.append_assoc] using eq
  have cb : c'.reverse.length ≤ 8 := by
    rw [List.length_reverse]
    exact pc.length_le.trans ((stripTerminal_sublist tc).length_le.trans (dcl.le.trans hb))
  obtain ⟨m'', normEq, mid⟩ := trimLeading_split h'.reverse m'.reverse c'.reverse cb
    (by rw [← norm]; simpa [outside, decimalLength] using hn')
  have dec : outside true (T n) = trimLeading h'.reverse ++ m'' ++ c'.reverse :=
    norm.trans normEq
  have rev : outside false (T n) = c' ++ (m''.reverse ++ (trimLeading h'.reverse).reverse) := by
    have eq := congrArg List.reverse dec
    simpa [outside, List.reverse_append, List.append_assoc] using eq
  refine ⟨dm.2, mBound, uh, uc, h'.reverse, c', ?_, ?_, ph, pc, ?_, ?_, ?_⟩
  · exact th
  · exact tc
  · apply take_eight_of_prefix
    rw [dec, List.append_assoc]
    exact List.prefix_append _ _
  · apply take_eight_of_prefix
    rw [rev]
    exact List.prefix_append _ _
  · have hs := congrArg List.length hm
    have ht := congrArg List.length dec
    simp only [List.length_append, aLen, bLen] at hs
    simp only [outside, if_true, List.length_reverse, List.length_append] at ht
    rw [dml] at middle
    rw [List.length_reverse] at mid
    change (decimalLength (T n) : ℤ) + _ + _ ≤ w.length
    change decimalLength (T n) = _ at ht
    omega

end A323831Bridge
