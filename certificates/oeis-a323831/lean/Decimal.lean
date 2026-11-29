import Orbit

namespace A323831Bridge

/-- One column per input digit, in units-first order, followed by the carry. -/
def doubleColumns (carry : ℕ) : List ℕ → List ℕ × ℕ
  | [] => ([], carry)
  | d :: w =>
    let s := 2*d + carry
    let r := doubleColumns (s/10) w
    (s%10 :: r.1, r.2)

theorem doubleColumns_append (c : ℕ) (u v : List ℕ) :
    doubleColumns c (u ++ v) =
      ((doubleColumns c u).1 ++ (doubleColumns (doubleColumns c u).2 v).1,
        (doubleColumns (doubleColumns c u).2 v).2) := by
  induction u generalizing c with
  | nil => simp [doubleColumns]
  | cons d u ih => simp [doubleColumns, ih]

theorem doubleColumns_length (c : ℕ) (w : List ℕ) :
    (doubleColumns c w).1.length = w.length := by
  induction w generalizing c with
  | nil => rfl
  | cons d w ih => simp [doubleColumns, ih]

theorem doubleColumns_digits (c : ℕ) (w : List ℕ) :
    ∀ a ∈ (doubleColumns c w).1, a < 10 := by
  induction w generalizing c with
  | nil => simp [doubleColumns]
  | cons d w ih =>
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact Nat.mod_lt _ (by decide)
    · exact ih _ _ ha

theorem doubleColumns_carry {c : ℕ} (hc : c ≤ 1) {w : List ℕ}
    (hw : ∀ a ∈ w, a < 10) : (doubleColumns c w).2 ≤ 1 := by
  induction w generalizing c with
  | nil => exact hc
  | cons d w ih =>
    have hd := hw d (by simp)
    exact ih (by omega) (fun a ha => hw a (List.mem_cons_of_mem _ ha))

theorem doubleColumns_value (c : ℕ) (w : List ℕ) :
    Nat.ofDigits 10 (doubleColumns c w).1 + 10^w.length * (doubleColumns c w).2 =
      2*Nat.ofDigits 10 w + c := by
  induction w generalizing c with
  | nil => simp [doubleColumns]
  | cons d w ih =>
    have ihc := ih ((2*d+c)/10)
    have mod := Nat.mod_add_div (2*d+c) 10
    simp only [doubleColumns, Nat.ofDigits_cons, List.length_cons, pow_succ]
    simp only [Nat.mul_right_comm (10^w.length) 10]
    omega

/-- Little-endian result of the most significant columns, including any
extra digit. Calling code proves the carry is at most one. -/
def doubleHeadLE (c : ℕ) (w : List ℕ) : List ℕ :=
  let r := doubleColumns c w
  r.1 ++ if r.2 = 0 then [] else [r.2]

theorem doubleHeadLE_value (c : ℕ) (w : List ℕ) :
    Nat.ofDigits 10 (doubleHeadLE c w) = 2*Nat.ofDigits 10 w + c := by
  have h := doubleColumns_value c w
  by_cases z : (doubleColumns c w).2 = 0
  · simpa [doubleHeadLE, z] using h
  · simpa [doubleHeadLE, z, Nat.ofDigits_append, doubleColumns_length] using h

theorem doubleHeadLE_digits {c : ℕ} (hc : c ≤ 1) {w : List ℕ}
    (hw : ∀ a ∈ w, a < 10) : ∀ a ∈ doubleHeadLE c w, a < 10 := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · exact doubleColumns_digits _ _ _ h
  · have hb := doubleColumns_carry hc hw
    split at h
    · simp at h
    · simp only [List.mem_singleton] at h
      omega

theorem doubleHeadLE_append (c : ℕ) (u v : List ℕ) :
    doubleHeadLE c (u ++ v) =
      (doubleColumns c u).1 ++ doubleHeadLE (doubleColumns c u).2 v := by
  simp only [doubleHeadLE, doubleColumns_append, List.append_assoc]

theorem digits_double (n : ℕ) :
    Nat.digits 10 (2*n) = doubleHeadLE 0 (Nat.digits 10 n) := by
  let w := Nat.digits 10 n
  have hd : ∀ a ∈ w, a < 10 := fun _ h => Nat.digits_lt_base (by decide) h
  have val : Nat.ofDigits 10 (doubleHeadLE 0 w) = 2*n := by
    simp [doubleHeadLE_value, w, Nat.ofDigits_digits]
  rw [← val]
  by_cases z : (doubleColumns 0 w).2 = 0
  · have pref := canonical_prefix _ (doubleHeadLE_digits (c := 0) (by decide) hd)
    apply pref.eq_of_length_le
    rw [val]
    have le := Nat.le_length_digits_le 10 n (2*n) (by omega)
    have len : (doubleHeadLE 0 w).length = w.length := by
      simp [doubleHeadLE, z, doubleColumns_length]
    rw [len]
    exact le
  · apply Nat.digits_ofDigits 10 (by decide) _ (doubleHeadLE_digits (c := 0) (by decide) hd)
    simp [doubleHeadLE, z]

def trimLeading (w : List ℕ) : List ℕ := w.dropWhile (· == 0)

theorem trimLeading_prefix {u v : List ℕ} (h : u <+: v) :
    trimLeading u <+: trimLeading v := by
  obtain ⟨w, rfl⟩ := h
  unfold trimLeading
  rw [List.dropWhile_append]
  split
  · rename_i hempty
    rw [List.isEmpty_iff.mp hempty]
    exact List.nil_prefix
  · exact List.prefix_append _ _

theorem trimLeading_length (w : List ℕ) : (trimLeading w).length ≤ w.length :=
  (List.dropWhile_suffix (l := w) (· == 0)).length_le

theorem digits_of_bigEndian (w : List ℕ) (hd : ∀ a ∈ w, a < 10) :
    (Nat.digits 10 (Nat.ofDigits 10 w.reverse)).reverse = trimLeading w := by
  induction w with
  | nil => simp [trimLeading]
  | cons a w ih =>
    by_cases ha : a = 0
    · subst a
      simp only [List.reverse_cons, Nat.ofDigits_append_zero, trimLeading,
        List.dropWhile_cons, beq_self_eq_true, if_true]
      exact ih (fun a h => hd a (List.mem_cons_of_mem _ h))
    · have h : Nat.digits 10 (Nat.ofDigits 10 (a :: w).reverse) = (a :: w).reverse := by
        apply Nat.digits_ofDigits 10 (by decide)
        · intro l hl
          exact hd l (List.mem_reverse.mp hl)
        · simpa using ha
      rw [h, List.reverse_reverse]
      simp [trimLeading, ha]

theorem trimLeading_split (h m c : List ℕ) (hc : c.length ≤ 8)
    (long : 16 ≤ (trimLeading (h ++ m ++ c)).length) :
    ∃ m', trimLeading (h ++ m ++ c) = trimLeading h ++ m' ++ c ∧ m'.length ≤ m.length := by
  rw [List.append_assoc]
  by_cases hh : trimLeading h = []
  · by_cases hm : trimLeading m = []
    · have eq : trimLeading (h ++ (m ++ c)) = trimLeading c := by
        simp [trimLeading, List.dropWhile_append, show h.dropWhile (· == 0) = [] from hh,
          show m.dropWhile (· == 0) = [] from hm]
      rw [List.append_assoc, eq] at long
      have := trimLeading_length c
      omega
    · refine ⟨trimLeading m, ?_, trimLeading_length m⟩
      have h' : h.dropWhile (· == 0) = [] := hh
      have m' : (m.dropWhile (· == 0)).isEmpty = false := by rw [List.isEmpty_eq_false_iff]; exact hm
      simp [trimLeading, List.dropWhile_append, h', m']
  · refine ⟨m, ?_, le_rfl⟩
    have h' : (h.dropWhile (· == 0)).isEmpty = false := by rw [List.isEmpty_eq_false_iff]; exact hh
    simp [trimLeading, List.dropWhile_append, h', List.append_assoc]

end A323831Bridge
