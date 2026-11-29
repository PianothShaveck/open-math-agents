import OMAReductions.R_OeisA249609_conjecture_R1_H2_R1_H2_R1_H1_R1_H3_R1_H2_R1
import Mathlib.Tactic

/-!
# Two binomial witnesses above 33 modulo 105

Column 20 settles seven of the fifteen lifts modulo 9450. Column 21 settles
76 further lifts modulo 198450. The three residual hypotheses are grouped
by the original residues 33, 1398 and 1818 modulo 1890.

The periodicity lemma comes from the ancestor reduction. The digit division
adapts the method used in the sibling reduction for 3240*q+209.
-/

namespace OMA.R_OeisA249609_conjecture_R1_H2_R1_H2_R1_H1_R1_H3_R1_H2_R1_H1_R1

open OMA.R_OeisA249609_conjecture_R1_H2_R1_H2_R1_H1_R1

private theorem weight_half (n : ℕ) :
    (Nat.digits 2 n).count 1 = (Nat.digits 2 (n/2)).count 1 + n%2 := by
  have hh := count_ones_append (n/2) 1 (n%2) (by simpa using Nat.mod_lt n (by decide : 0 < 2))
  rw [pow_one, Nat.div_add_mod'] at hh
  change (Nat.digits 2 n).count 1 = (Nat.digits 2 (n / 2)).count 1 + (Nat.digits 2 (n % 2)).count 1 at hh
  rw [hh]
  have h : n%2 = 0 ∨ n%2 = 1 := by omega
  rcases h with h | h <;> rw [h] <;> rfl

private theorem xor_weight (a b : ℕ) : (Nat.digits 2 (a ^^^ b)).count 1 % 2 = ((Nat.digits 2 a).count 1 + (Nat.digits 2 b).count 1) % 2 := by
  induction h : a+b using Nat.strong_induction_on generalizing a b with
  | h n ih =>
    by_cases hzero : n = 0
    · have ha : a = 0 := by omega
      have hb : b = 0 := by omega
      subst a; subst b; rfl
    have half := ih (a/2+b/2) (by omega) (a/2) (b/2) rfl
    have ha := weight_half a
    have hb := weight_half b
    have hab := weight_half (a ^^^ b)
    rw [Nat.xor_div_two] at hab
    have hmod := Nat.xor_mod_two_eq (m := a) (n := b)
    omega

private def fastParity : ℕ → ℕ → ℕ
  | 0, v => (Nat.digits 2 v).count 1 % 2
  | j+1, v => let w := 8 * 2^j; fastParity j ((v >>> w) ^^^ (v &&& ((1 <<< w)-1)))

private theorem fastParity_spec (j v : ℕ) :
    fastParity j v = (Nat.digits 2 v).count 1 % 2 := by
  induction j generalizing v with
  | zero => rfl
  | succ j ih =>
    simp only [fastParity, ih, xor_weight, Nat.shiftRight_eq_div_pow,
      Nat.shiftLeft_eq, Nat.one_mul, Nat.and_two_pow_sub_one_eq_mod]
    have h := count_ones_append (v / 2^(8*2^j)) (8*2^j) (v % 2^(8*2^j)) (Nat.mod_lt _ (by positivity))
    rw [Nat.div_add_mod'] at h
    exact congrArg (· % 2) h.symm

private def appendDigit (w t : ℕ) (s : Bool × ℕ) (v : ℕ) : ℕ :=
  (((v <<< w) + (if s.1 then (1 <<< w) - 1 else 0)) <<< t) + s.2

private def divisionStep (w t d : ℕ) (s : Bool × ℕ) (state : ℕ × ℕ) : ℕ × ℕ :=
  let v := appendDigit w t s state.1
  (v % d, state.2 ^^^ (v / d))

/-- Concatenating a digit adds the quotient parity from dividing that digit with
the incoming remainder. Accumulating the quotient blocks by xor makes the
final parity certificate use only one digit's width. -/
private theorem divisionFold (w t d : ℕ) (hd : 0 < d) (ds : List (Bool × ℕ))
    (hc : ∀ s ∈ ds, s.2 < 2^t) :
    let word := ds.foldr (appendDigit w t) 0
    let state := ds.foldr (divisionStep w t d) (0, 0)
    state.1 = word % d ∧
      (Nat.digits 2 state.2).count 1 % 2 = (Nat.digits 2 (word / d)).count 1 % 2 := by
  induction ds with
  | nil => simp [Nat.digits]
  | cons s ds ih =>
    obtain ⟨b, c⟩ := s
    have hsmall := hc (b, c) (by simp)
    have ⟨hrem, hpar⟩ := ih (fun s hs => hc s (List.mem_cons_of_mem _ hs))
    let word := ds.foldr (appendDigit w t) 0
    let state := ds.foldr (divisionStep w t d) (0, 0)
    change state.1 = word % d at hrem
    change (Nat.digits 2 state.2).count 1 % 2 = (Nat.digits 2 (word / d)).count 1 % 2 at hpar
    let fill : ℕ := if b then 2^w - 1 else 0
    let suffix := fill * 2^t + c
    have hf : fill < 2^w := by
      cases b
      · exact Nat.two_pow_pos w
      · exact Nat.sub_lt (Nat.two_pow_pos w) (by decide)
    have hsuffix : suffix < 2^(w+t) := by
      rw [pow_add]
      have hm := Nat.mul_le_mul_right (2^t) (Nat.succ_le_of_lt hf)
      rw [Nat.succ_mul] at hm
      dsimp only [suffix]
      omega
    have hjoin (v : ℕ) : appendDigit w t (b,c) v = v * 2^(w+t) + suffix := by
      simp only [appendDigit, Nat.shiftLeft_eq, Nat.one_mul, pow_add, fill, suffix,
        Nat.add_mul, Nat.mul_assoc, Nat.add_assoc]
    let part := word % d * 2^(w+t) + suffix
    have hword : word * 2^(w+t) + suffix = part + (word/d * 2^(w+t))*d := by
      dsimp only [part]
      calc
        word * 2^(w+t) + suffix = (word%d+d*(word/d))*2^(w+t)+suffix := by
          rw [Nat.mod_add_div]
        _ = _ := by ring
    have hpart : part / d < 2^(w+t) := by
      apply (Nat.div_lt_iff_lt_mul hd).mpr
      have hm := Nat.mul_le_mul_right (2^(w+t)) (Nat.succ_le_of_lt (Nat.mod_lt word hd))
      rw [Nat.succ_mul, Nat.mul_comm d] at hm
      dsimp only [part]
      omega
    change appendDigit w t (b,c) state.1 % d = appendDigit w t (b,c) word % d ∧
      (Nat.digits 2 (state.2 ^^^ (appendDigit w t (b,c) state.1 / d))).count 1 % 2 =
        (Nat.digits 2 (appendDigit w t (b,c) word / d)).count 1 % 2
    rw [hjoin word, hjoin state.1, hrem]
    change part % d = (word * 2^(w+t) + suffix) % d ∧
      (Nat.digits 2 (state.2 ^^^ (part / d))).count 1 % 2 =
        (Nat.digits 2 ((word * 2^(w+t) + suffix) / d)).count 1 % 2
    rw [hword, Nat.add_mul_mod_self_right, Nat.add_mul_div_right _ _ hd, xor_weight]
    rw [Nat.add_comm (part / d), count_ones_append _ _ _ hpart]
    exact ⟨rfl, by omega⟩

/-- A run of identical bits, with the remainder and xor of quotient blocks. -/
private def pushBits (w d c : ℕ) (st : ℕ × ℕ) : ℕ × ℕ :=
  let v := (st.1 <<< w) + c
  (v % d, st.2 ^^^ (v / d))

private def fill (b : Bool) (w : ℕ) := if b then (1 <<< w) - 1 else 0

private lemma fill_lt (b : Bool) (w : ℕ) : fill b w < 2^w := by
  cases b <;> simp [fill, Nat.shiftLeft_eq]

private lemma fill_add (b : Bool) (u w : ℕ) :
    fill b (u+w) = fill b u * 2^w + fill b w := by
  cases b <;> simp only [fill, Bool.false_eq_true, if_false, if_true, Nat.shiftLeft_eq,
    Nat.one_mul, Nat.zero_mul, Nat.add_zero, pow_add]
  have ha := Nat.two_pow_pos u
  have hb := Nat.two_pow_pos w
  have he := congrArg (· * 2^w) (Nat.sub_add_cancel (show 1 ≤ 2^u by omega))
  simp only [Nat.add_mul, Nat.one_mul] at he
  omega

private def represents (d n : ℕ) (st : ℕ × ℕ) : Prop :=
  st.1 = n % d ∧ (Nat.digits 2 st.2).count 1 % 2 = (Nat.digits 2 (n/d)).count 1 % 2

private lemma push_spec {d n w c : ℕ} {st : ℕ × ℕ} (hd : 0 < d) (hc : c < 2^w)
    (h : represents d n st) : represents d (n*2^w+c) (pushBits w d c st) := by
  obtain ⟨hr,hp⟩ := h
  let part := n%d * 2^w + c
  have he : n*2^w+c = part+(n/d*2^w)*d := by
    dsimp only [part]
    conv_lhs => rw [← Nat.mod_add_div n d]
    ring
  have hlt : part/d < 2^w := by
    apply (Nat.div_lt_iff_lt_mul hd).mpr
    have hm := Nat.mul_le_mul_right (2^w) (Nat.succ_le_of_lt (Nat.mod_lt n hd))
    rw [Nat.succ_mul, Nat.mul_comm d] at hm
    dsimp only [part]
    omega
  simp only [represents, pushBits, Nat.shiftLeft_eq, hr]
  change part % d = _ ∧ _ = _
  rw [he, Nat.add_mul_mod_self_right, Nat.add_mul_div_right _ _ hd, xor_weight]
  change _ ∧ _ = (Nat.digits 2 (part / d + n / d * 2 ^ w)).count 1 % 2
  rw [Nat.add_comm (part / d), count_ones_append _ _ _ hlt]
  dsimp only [part] at *
  exact ⟨rfl, by omega⟩

/-- Divide long runs in blocks of four mebibits. The xor accumulator has
the width of a single block, even for exponents in the hundreds of millions. -/
private def width : ℕ := 4194304

private def blocks (d : ℕ) (b : Bool) (st : ℕ × ℕ) : ℕ → ℕ × ℕ
  | 0 => st
  | j+1 => pushBits width d (fill b width) (blocks d b st j)

private theorem blocks_spec {n d : ℕ} (b : Bool) {st : ℕ × ℕ} (j : ℕ)
    (hd : 0 < d) (h : represents d n st) :
    represents d (n*2^(j*width)+fill b (j*width)) (blocks d b st j) := by
  induction j with
  | zero => simpa [blocks, fill] using h
  | succ j ih =>
    have hh := push_spec hd (fill_lt b width) ih
    simpa only [blocks, Nat.succ_mul, pow_add, fill_add, Nat.add_mul,
      Nat.mul_assoc, Nat.add_assoc] using hh

private def divideDigit (w t d : ℕ) (s : Bool × ℕ) (r : ℕ) : ℕ × ℕ :=
  let start := blocks d s.1 (r,0) (w/width)
  let middle := pushBits (w%width) d (fill s.1 (w%width)) start
  pushBits t d s.2 middle

private theorem digit_spec {w t d r : ℕ} (s : Bool × ℕ) (hr : r < d) (hc : s.2 < 2^t) :
    represents d (appendDigit w t s r) (divideDigit w t d s r) := by
  have hd : 0 < d := by omega
  have init : represents d r (r,0) := by
    simp [represents, Nat.mod_eq_of_lt hr, Nat.div_eq_of_lt hr]
  have hh := blocks_spec s.1 (w/width) hd init
  have hm := push_spec hd (fill_lt s.1 (w%width)) hh
  have he : w/width*width + w%width = w := Nat.div_add_mod' w width
  have hj : (r*2^(w/width*width)+fill s.1 (w/width*width))*2^(w%width)+fill s.1 (w%width)
      = r*2^w + fill s.1 w := by
    conv_rhs => rw [← he, pow_add, fill_add]
    ring
  rw [hj] at hm
  exact (by simpa only [divideDigit, appendDigit, fill, Nat.shiftLeft_eq, Nat.one_mul]
            using push_spec hd hc hm)

private def traceOK (w t d : ℕ) :
    List (Bool × ℕ) → List (ℕ × ℕ) → ℕ → ℕ → Prop
  | [], [], r, p => r = 0 ∧ p = 0
  | s::ss, (u,b)::cs, r, p =>
    let v := divideDigit w t d s u
    u < d ∧ v.1 = r ∧ (b + fastParity 19 v.2) % 2 = p ∧ traceOK w t d ss cs u b
  | _, _, _, _ => False

private theorem readTrace {w t d : ℕ} {ss : List (Bool × ℕ)}
    {cs : List (ℕ × ℕ)} {r p : ℕ} (hc : ∀ s ∈ ss, s.2 < 2^t) (h : traceOK w t d ss cs r p) :
    let state := ss.foldr (divisionStep w t d) (0, 0)
    state.1 = r ∧ (Nat.digits 2 state.2).count 1 % 2 = p := by
  induction ss generalizing cs r p with
  | nil =>
    cases cs with
    | nil => obtain ⟨rfl,rfl⟩ := h; exact ⟨rfl,rfl⟩
    | cons => exact False.elim h
  | cons s ss ih =>
    cases cs with
    | nil => exact False.elim h
    | cons c cs =>
      obtain ⟨u,b⟩ := c
      obtain ⟨hlt,hr,hp,ht⟩ := h
      have ⟨hu,hb⟩ := ih (fun s hs => hc s (List.mem_cons_of_mem _ hs)) ht
      have ⟨hx,hy⟩ := digit_spec s hlt (hc s (List.mem_cons_self ..)) (w:=w)
      rw [fastParity_spec, hy] at hp
      simp only [List.foldr_cons, divisionStep, hu, xor_weight]
      exact ⟨hx.symm.trans hr, by omega⟩

private theorem divideCertificate {w t d k : ℕ} {ds : List (Bool × ℕ)}
    (hd : 0 < d) (hc : ∀ s ∈ ds, s.2 < 2^t)
    (hw : ds.foldr (fun s n => (n * 2^w + (if s.1 then 2^w-1 else 0))*2^t+s.2) 0 =
      (2^(w+t)).descFactorial k)
    (h : (Nat.digits 2 (ds.foldr (divisionStep w t d) (0, 0)).2).count 1 % 2 = 0) :
    (Nat.digits 2 ((2^(w+t)).descFactorial k / d)).count 1 % 2 = 0 := by
  have hp := (divisionFold w t d hd ds hc).2
  unfold appendDigit at hp
  simp only [Nat.shiftLeft_eq, Nat.one_mul, hw] at hp
  exact hp.symm.trans h

private theorem certifyColumn {q k t d z l m : ℕ} {ds : List (Bool × ℕ)} {rs : List ℕ}
    (ht : t ≤ 2705) (hd : 0 < d) (hm : 2^l%d=1%d) (hc : ∀ s ∈ ds, s.2 < 2^t)
    (hw : ∀ w : ℕ, ds.foldr (fun s n => (n * 2^w + (if s.1 then 2^w-1 else 0))*2^t+s.2) 0 =
      (2^(w+t)).descFactorial k)
    (hf : k.factorial = d * 2^z) (hperiod : l+l = 3240*m) (hpos : 0 < m) (hr : q%m ∈ rs)
    (hpar : ∀ r ∈ rs,
      (Nat.digits 2 (ds.foldr (divisionStep (3240*r+2705-t) t d) (0, 0)).2).count 1 % 2 = 0) :
    OeisA249609.isEvil ((2^(3240*q+2705)).choose k) = true := by
  apply (periodic_column (ds := ds) (by omega) hd hm hc hw hf).2
  rw [show (3240*q+2705-t)%(l+l) = 3240*(q%m)+2705-t by
    have hlt := Nat.mod_lt q hpos
    have hdecomp := Nat.mod_add_div q m
    have he : (3240*q+2705-t) = (3240*(q%m)+2705-t) + (l+l)*(q/m) := by
      rw [hperiod, mul_assoc]
      omega
    rw [he, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]]
  exact divideCertificate hd hc (hw _) (hpar _ hr)

