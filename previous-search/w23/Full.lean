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

private def digits20 : List (Bool × ℕ) :=
  [(false, 0), (true, 1031276404198014976),
   (false, 431565146817638399), (true, 484311774265693696),
   (false, 610116075740491775), (true, 781536717261618976),
   (false, 161429736530118959), (true, 1100660601244334256),
   (false, 12953636989943895), (true, 1150417645851379426),
   (false, 381922055502194), (true, 1152875223959095066),
   (false, 4465226757380), (true, 1152921162354335076),
   (false, 20692933629), (true, 1152921503632905076),
   (false, 34916945), (true, 1152921504605926426),
   (false, 16814), (true, 1152921504606846786),
   (false, 0)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem falling20 (x B : ℕ) (hx : 0 < x) (hB : B = 1152921504606846976) :
    digits20.foldr (fun s n => (n*x + (if s.1 then x-1 else 0))*B + s.2) 0 =
      (x*B).descFactorial 20 := by
  let low (n c : ℕ) := (n*x+0)*B+c
  let high (n c : ℕ) := (n*x+(x-1))*B+c
  calc
    _ = (low
        (high (low (high
        (low (high (low
        (high (low (high
        (low (high (low
        (high (low (high
        (low (high (low
        (high (low 0 0) 1152921504606846786) 16814) 1152921504605926426) 34916945) 1152921503632905076) 20692933629) 1152921162354335076) 4465226757380) 1152875223959095066) 381922055502194) 1150417645851379426) 12953636989943895) 1100660601244334256) 161429736530118959) 781536717261618976) 610116075740491775) 484311774265693696) 431565146817638399) 1031276404198014976) 0) := rfl
    _ = _ := by
      dsimp only [low, high]
      rw [hB]
      apply Int.ofNat_inj.mp
      norm_num [Nat.descFactorial]
      simp (disch := omega) only [Nat.cast_sub, Nat.cast_mul, Nat.cast_ofNat]
      ring

set_option maxRecDepth 20000 in
private theorem cert20_33 :
    (Nat.digits 2 (digits20.foldr (divisionStep 109565 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=109565) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 1),
      (7842925473777, 1), (2990680693460, 0), (4087562467068, 0), (8621753819833, 1),
      (1302950341784, 0), (7285149941211, 1), (2611787555156, 0), (1089915772737, 1),
      (8310102157526, 0), (2656750800092, 1), (1110853883734, 0), (1460949147736, 1),
      (8598440857288, 0), (1315081129108, 0), (1367382416242, 1), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert20_1398 :
    (Nat.digits 2 (digits20.foldr (divisionStep 4532165 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=4532165) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 0),
      (5986768546152, 1), (1134523765835, 0), (375248611818, 0), (990886450708, 0),
      (2540388293534, 1), (5016513696336, 1), (7767779020781, 0), (9133262459112, 0),
      (6247705571276, 1), (3481709434592, 0), (2967010811359, 0), (6204461296111, 1),
      (967573488163, 0), (8739708839608, 1), (8379530809492, 1), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert20_3813 :
    (Nat.digits 2 (digits20.foldr (divisionStep 12356765 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=12356765) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 1),
      (4130611618527, 0), (8559151476335, 1), (5943719394693, 1), (6765596892208, 1),
      (6871421124659, 0), (1716679158336, 1), (2611787555156, 0), (4802229627987, 1),
      (8310102157526, 1), (6369064655342, 0), (4823167738984, 0), (8885576858236, 0),
      (6742283929663, 0), (6883551911983, 1), (5079696271492, 0), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert20_5178 :
    (Nat.digits 2 (digits20.foldr (divisionStep 16779365 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=16779365) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 0),
      (2274454690902, 0), (6702994548710, 1), (2231405539443, 1), (8415514161208, 1),
      (8108859076409, 0), (8728827551586, 1), (7767779020781, 0), (3564791676237, 1),
      (6247705571276, 0), (7194023289842, 0), (6679324666609, 0), (4348304368486, 1),
      (8392201198663, 1), (5027394984358, 1), (2811060026617, 0), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert20_7488 :
    (Nat.digits 2 (digits20.foldr (divisionStep 24263765 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=24263765) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 0),
      (4130611618527, 1), (8559151476335, 0), (5943719394693, 0), (2640803719708, 0),
      (3777826245284, 0), (2747877451461, 1), (3642985848281, 1), (7895824507362, 0),
      (4185308985026, 1), (4306668069092, 1), (4823167738984, 0), (1667188806361, 0),
      (2617490757163, 0), (6883551911983, 1), (6110894564617, 1), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert20_7593 :
    (Nat.digits 2 (digits20.foldr (divisionStep 24603965 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=24603965) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 1),
      (418297763277, 1), (4846837621085, 0), (7799876322318, 1), (4909439964583, 0),
      (3159107269409, 1), (5428993013586, 1), (2611787555156, 0), (8514543483237, 1),
      (8310102157526, 0), (800593872467, 1), (8535481594234, 1), (7029419930611, 0),
      (4886127002038, 1), (3171238056733, 1), (8792010126742, 1), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert20_9378 :
    (Nat.digits 2 (digits20.foldr (divisionStep 30387365 60 9280784638125) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=30387365) (t:=60) (d:=9280784638125) (ss:=digits20) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (5568470782874, 1), (2172369298050, 1), (5853150567314, 0),
      (2274454690902, 0), (6702994548710, 1), (2231405539443, 1), (6353117574958, 0),
      (1921669317659, 0), (4604034379086, 0), (3642985848281, 0), (471196796862, 0),
      (4185308985026, 1), (6162824996717, 1), (6679324666609, 1), (5379502661611, 0),
      (6329804612413, 0), (5027394984358, 0), (7967051492242, 1), (0, 0),
      (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

private def residues20 : List ℕ :=
  [33, 1398, 3813, 5178, 7488, 7593, 9378]

set_option maxRecDepth 20000 in
private theorem hit20 (q : ℕ) (hr : q % 9450 ∈ residues20) :
    OeisA249609.isEvil ((2^(3240*q+2705)).choose 20) = true := by
  refine certifyColumn (t:=60) (d:=9280784638125) (l:=15309000) (z:=18) (ds:=digits20)
    (by decide) (by decide) (by decide +kernel) (by decide) ?_ (by decide) (by decide)
    (by decide) hr ?_
  · intro w
    rw [pow_add]
    exact falling20 (2^w) (2^60) (by positivity) (by decide)
  · intro r hrs
    simp only [residues20, List.mem_cons, List.not_mem_nil, or_false] at hrs
    rcases hrs with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact cert20_33
    · exact cert20_1398
    · exact cert20_3813
    · exact cert20_5178
    · exact cert20_7488
    · exact cert20_7593
    · exact cert20_9378

private def digits21 : List (Bool × ℕ) :=
  [(false, 0), (false, 2432902008176640000),
   (true, 65034028258076606464), (false, 13803759753640703999),
   (true, 60916045049687217664), (false, 8037811822645051775),
   (true, 70186996776890599264), (false, 1206647803780373359),
   (true, 73475642651676815824), (false, 63030812099294895),
   (true, 73776833994972695014), (false, 1307535010540394),
   (true, 73786840709655306934), (false, 11310276995380),
   (true, 73786975538727021964), (false, 40171771629),
   (true, 73786976293165925644), (false, 53327945),
   (true, 73786976294836949614), (false, 20614),
   (true, 73786976294838206254), (false, 0)]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem falling21 (x B : ℕ) (hx : 0 < x) (hB : B = 73786976294838206464) :
    digits21.foldr (fun s n => (n*x + (if s.1 then x-1 else 0))*B + s.2) 0 =
      (x*B).descFactorial 21 := by
  let low (n c : ℕ) := (n*x+0)*B+c
  let high (n c : ℕ) := (n*x+(x-1))*B+c
  calc
    _ = (low (low
        (high (low (high
        (low (high (low
        (high (low (high
        (low (high (low
        (high (low (high
        (low (high (low
        (high (low 0 0) 73786976294838206254) 20614) 73786976294836949614) 53327945) 73786976293165925644) 40171771629) 73786975538727021964) 11310276995380) 73786840709655306934) 1307535010540394) 73776833994972695014) 63030812099294895) 73475642651676815824) 1206647803780373359) 70186996776890599264) 8037811822645051775) 60916045049687217664) 13803759753640703999) 65034028258076606464) 2432902008176640000) 0) := rfl
    _ = _ := by
      dsimp only [low, high]
      rw [hB]
      apply Int.ofNat_inj.mp
      norm_num [Nat.descFactorial]
      simp (disch := omega) only [Nat.cast_sub, Nat.cast_mul, Nat.cast_ofNat]
      ring

set_option maxRecDepth 20000 in
private theorem cert21_1818 :
    (Nat.digits 2 (digits21.foldr (divisionStep 5892959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=5892959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (144971327819250, 0),
      (53171903130524, 1), (191185869123432, 0), (25184219299100, 1), (159161063966888, 1),
      (129405383925153, 0), (37915809742044, 0), (91373813189216, 1), (87026896292271, 1),
      (2148235767092, 1), (140790778918166, 1), (143575243097787, 1), (21595628657619, 1),
      (95953770945476, 1), (67267557628608, 1), (168657670546268, 1), (149034977991722, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_3288 :
    (Nat.digits 2 (digits21.foldr (divisionStep 10655759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=10655759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (144971327819250, 0),
      (53171903130524, 1), (9282490216182, 0), (103142810259350, 0), (69653052123638, 0),
      (74545634730903, 0), (123092788754169, 1), (157782983266466, 0), (94245284344146, 1),
      (90212569999967, 1), (10859793984416, 1), (29524711878162, 1), (1384142112369, 1),
      (185461782788726, 0), (99028465056858, 0), (15627843846518, 1), (56639610927722, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_3708 :
    (Nat.digits 2 (digits21.foldr (divisionStep 12016559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=12016559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (68679511900182, 0), (153259047305225, 0), (44079334454138, 1),
      (170240836332903, 1), (36059652814419, 0), (37545262288091, 0), (151992388759146, 0),
      (87531454437842, 1), (1579009346291, 1), (24781199729787, 0), (79136493413994, 1),
      (99666084800726, 1), (163787717865108, 1), (111116805789893, 1), (169452704195597, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_5598 :
    (Nat.digits 2 (digits21.foldr (divisionStep 18140159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=18140159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (141069632077557, 0), (86437397910725, 1), (123894082342013, 1),
      (16179811340028, 0), (34203495886794, 0), (178613188787591, 0), (22061403825396, 1),
      (172914673108592, 1), (57263717175041, 1), (100883633762412, 1), (136677358170369, 1),
      (103378398655976, 0), (65411400700983, 1), (53575941033518, 0), (189870430399472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_5703 :
    (Nat.digits 2 (digits21.foldr (divisionStep 18480359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=18480359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (117128973904875, 0),
      (136698964873649, 1), (155918887498557, 1), (147690576522350, 0), (117500652924638, 1),
      (40103611740528, 1), (109893450602169, 0), (99829639192841, 0), (36498179929146, 1),
      (26072036167592, 1), (103667640365666, 0), (50973636375162, 0), (107391326645619, 1),
      (81929474158976, 1), (179049452603358, 1), (126172300869518, 0), (71901345665972, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_11268 :
    (Nat.digits 2 (digits21.foldr (divisionStep 36510959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=36510959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (163343515209057, 1), (80868927127850, 0), (168441848605013, 1),
      (138686168563278, 1), (28635025103919, 0), (17127536084216, 1), (22061403825396, 1),
      (39271374319592, 0), (29421363260666, 1), (134294458459662, 1), (114403475038869, 0),
      (114515340221726, 1), (160075404009858, 1), (75849824165018, 0), (56227131610472, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_12738 :
    (Nat.digits 2 (digits21.foldr (divisionStep 41273759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=41273759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (176336613702432, 1), (158827518088100, 0), (78933836761763, 1),
      (83826419369028, 0), (113812004116044, 1), (83536706161466, 1), (29279791877271, 0),
      (127335708552467, 0), (94386855727541, 1), (20243927240037, 0), (94191988493619, 0),
      (9126874664351, 1), (191836311438108, 1), (117716474865893, 1), (158728241947097, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_13158 :
    (Nat.digits 2 (digits21.foldr (divisionStep 42634559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=42634559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (40837157985807, 0), (14047277733350, 1), (53360119092263, 1),
      (179521620971028, 1), (26778868176294, 0), (158195462583716, 0), (87026896292271, 0),
      (124654592990342, 1), (85106071089416, 0), (15500415091662, 1), (171944339795244, 1),
      (118227654076976, 0), (61699086845733, 0), (18308959408643, 0), (76644857814347, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_15048 :
    (Nat.digits 2 (digits21.foldr (divisionStep 48758159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=48758159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (144971327819250, 0),
      (53171903130524, 1), (113227278163182, 1), (142122105739475, 1), (133174866980138, 0),
      (25460595978153, 1), (24922711248669, 1), (104366911682591, 0), (151992388759146, 1),
      (15141334260467, 1), (140790778918166, 0), (91602849124287, 1), (34588727150994, 0),
      (121939967932226, 1), (158219247082233, 1), (155664572052893, 1), (97062584018222, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_15153 :
    (Nat.digits 2 (digits21.foldr (divisionStep 49098359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=49098359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (33601912161750, 1),
      (192383672702399, 0), (128076533584182, 0), (8478806950475, 0), (126781437562763, 0),
      (49384396378653, 0), (100612665964044, 1), (25583362087841, 0), (166429164862896, 1),
      (63195174720092, 1), (187194702108791, 1), (41692851737037, 0), (5302695626244, 0),
      (100491043435226, 1), (76960821583983, 0), (33364454488268, 1), (173989976685347, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_16518 :
    (Nat.digits 2 (digits21.foldr (divisionStep 53520959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=53520959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (144971327819250, 0),
      (53171903130524, 1), (126220376656557, 0), (25184219299100, 0), (43666855136888, 0),
      (165497324184528, 0), (110099690260794, 0), (170776081759841, 0), (159210776811021, 0),
      (103205668493342, 0), (10859793984416, 1), (172448795305287, 1), (14377240605744, 0),
      (16551502374851, 0), (189980154510483, 1), (2634745353143, 0), (4667216954222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_18408 :
    (Nat.digits 2 (digits21.foldr (divisionStep 59644559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=59644559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (3714019433307, 1), (153259047305225, 1), (123481603024763, 0),
      (11436299191653, 0), (108243533333169, 0), (116947530858716, 1), (29279791877271, 1),
      (188588887164092, 0), (66544501813166, 0), (53654751937287, 1), (71918105362119, 0),
      (20263816230101, 0), (91603837346358, 0), (139990357997393, 0), (25084943158097, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_20823 :
    (Nat.digits 2 (digits21.foldr (divisionStep 67469159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=67469159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (61444266076125, 0),
      (108856610959274, 1), (150350416715682, 0), (2910336167600, 0), (171329203825763, 1),
      (171890753601903, 1), (95044195181169, 1), (58994186785091, 1), (166429164862896, 1),
      (124448353331717, 1), (159352348194416, 1), (75103676434287, 1), (177925289895369, 0),
      (111627985000976, 0), (171624824892858, 0), (55638337619768, 0), (40346677896347, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_22608 :
    (Nat.digits 2 (digits21.foldr (divisionStep 73252559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=73252559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (12994804071432, 0), (69731985562100, 1), (62640903730388, 1),
      (188802405609153, 0), (17498083538169, 1), (83949185478716, 0), (22061403825396, 0),
      (161777731542842, 1), (168633132832541, 0), (6219630453537, 1), (69855708775869, 1),
      (136789223353226, 1), (154506933226983, 1), (120397590428018, 0), (178733488833722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_24498 :
    (Nat.digits 2 (digits21.foldr (divisionStep 79376159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=79376159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (85384924248807, 1), (2910336167600, 0), (142455651618263, 0),
      (34741380616278, 1), (15641926610544, 1), (30120634577591, 1), (87026896292271, 0),
      (52264472812967, 1), (29421363260666, 0), (82322064486162, 0), (127396573532244, 0),
      (140501537208476, 0), (56130616062858, 0), (62856725671643, 0), (4254737636972, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_27858 :
    (Nat.digits 2 (digits21.foldr (divisionStep 90262559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=90262559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (170768142919557, 1), (14047277733350, 0), (132762387662888, 0),
      (20717083829778, 0), (98962748695044, 1), (42701253753716, 1), (159210776811021, 1),
      (30815548315967, 0), (150071563556291, 1), (44373967299162, 0), (164725951743369, 0),
      (38825385506351, 0), (184411683727608, 1), (47182511616143, 1), (127173574177472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_30273 :
    (Nat.digits 2 (digits21.foldr (divisionStep 98087159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=98087159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (172813681733625, 1),
      (164541318788024, 1), (122508062801307, 1), (58595043996350, 1), (180609988463888, 1),
      (181171538240028, 1), (85763410543044, 0), (179644387080716, 0), (101463672396021, 0),
      (161571491884217, 0), (47982932536916, 1), (65822891796162, 0), (75836658875994, 0),
      (130189554277226, 0), (69536193873483, 1), (157726968639143, 1), (142435308915722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_32058 :
    (Nat.digits 2 (digits21.foldr (divisionStep 103870559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=103870559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (180048927557682, 0), (125416693390850, 1), (71921688368513, 0),
      (3186712846653, 0), (8217298900044, 0), (9702908373716, 1), (151992388759146, 0),
      (4004392694717, 1), (57263717175041, 1), (191835323216037, 0), (162663555157119, 1),
      (155350792629476, 0), (52418302207608, 1), (27589744046768, 1), (85925642452472, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_37308 :
    (Nat.digits 2 (digits21.foldr (divisionStep 120880559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=120880559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (142925789005182, 1), (69731985562100, 0), (142043172301013, 1),
      (29997868467903, 0), (89681964056919, 1), (163351454049341, 0), (94245284344146, 0),
      (67938686868467, 1), (38702147898791, 1), (35093182661037, 1), (62637320723994, 0),
      (57386954782601, 0), (82323052708233, 0), (149271142635518, 0), (34365727796222, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_39723 :
    (Nat.digits 2 (digits21.foldr (divisionStep 128705159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=128705159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (89286619990500, 1),
      (25329549216149, 0), (94665708886932, 1), (114279751825100, 1), (189890773102013, 1),
      (190452322878153, 0), (76482625904919, 1), (105398109975716, 1), (36498179929146, 0),
      (3798153036092, 0), (131509994280041, 1), (56542107158037, 1), (168644505257244, 1),
      (148751123553476, 0), (162344040254733, 1), (64919122257893, 0), (49627462534472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_41088 :
    (Nat.digits 2 (digits21.foldr (divisionStep 133127759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=133127759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (92809551959307, 1), (130985164173725, 1), (106776190676138, 1),
      (111668773283403, 1), (85969650201669, 0), (55694352247091, 1), (29279791877271, 1),
      (43808646809342, 0), (150071563556291, 0), (187298050726287, 0), (177719050236744, 0),
      (64811582493101, 0), (80466895780608, 0), (34189413122768, 1), (75201180203972, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_43398 :
    (Nat.digits 2 (digits21.foldr (divisionStep 140612159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=140612159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (29700216420057, 1), (114279751825100, 1), (161017220894513, 0),
      (53302949892528, 1), (191976834734919, 0), (76524557768216, 1), (151992388759146, 0),
      (126510749917967, 1), (1579009346291, 0), (63760495209912, 1), (118115788894119, 0),
      (177624675760976, 0), (46849831424733, 0), (72137510309768, 1), (13535522275097, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_44868 :
    (Nat.digits 2 (digits21.foldr (divisionStep 145374959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=145374959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (42693314913432, 0), (192238342785350, 0), (71509209051263, 0),
      (193339678098903, 0), (82257336346419, 1), (142933727845466, 1), (159210776811021, 1),
      (19678606750217, 1), (66544501813166, 1), (144606441390912, 1), (97904302348869, 0),
      (72236210203601, 0), (78610738852983, 1), (114004161010643, 0), (116036632611722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_49068 :
    (Nat.digits 2 (digits21.foldr (divisionStep 158982959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=158982959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (51974099551557, 0), (108711281042225, 1), (10668509756888, 0),
      (175809307115778, 0), (186408363952044, 1), (109935382465466, 0), (151992388759146, 0),
      (187763928529592, 0), (168633132832541, 1), (97171319907162, 1), (95841905762619, 1),
      (188761617326726, 0), (141513834733608, 1), (94411393441268, 0), (74788700886722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_49173 :
    (Nat.digits 2 (digits21.foldr (divisionStep 159323159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=159323159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (5759558247375, 1),
      (81014257044899, 1), (66823354972557, 0), (169964459653850, 1), (4275080339513, 0),
      (4836630115653, 0), (67201841266794, 1), (31151832870716, 1), (166429164862896, 0),
      (40921291588592, 1), (20140578622541, 1), (47261322519912, 0), (66555874237869, 1),
      (167312692829726, 0), (60255409235358, 1), (167007753277268, 1), (151716093553847, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_59988 :
    (Nat.digits 2 (digits21.foldr (divisionStep 194363759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=194363759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (37124844130557, 1), (47458102430600, 1), (125337759952388, 0),
      (130230342559653, 0), (67408080925419, 1), (102098275437716, 1), (94245284344146, 1),
      (118054923914342, 1), (122229209641916, 1), (168736481450037, 1), (168438265598619, 1),
      (101934721045601, 0), (71186111142483, 0), (43470197760893, 0), (84481964842097, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_69438 :
    (Nat.digits 2 (digits21.foldr (divisionStep 224981759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=224981759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (144971327819250, 0),
      (53171903130524, 1), (9282490216182, 0), (103142810259350, 0), (134618544590513, 1),
      (139511127197778, 0), (58127296287294, 1), (27851998332716, 1), (29279791877271, 1),
      (155178062466842, 1), (10859793984416, 1), (159455696811912, 0), (66349634579244, 1),
      (120496290321851, 0), (163993957523733, 1), (145558828780268, 1), (186570595861472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_69858 :
    (Nat.digits 2 (digits21.foldr (divisionStep 226342559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=226342559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (68679511900182, 0), (153259047305225, 0), (109044826921013, 0),
      (40309851399153, 0), (165990637748169, 1), (102510754754966, 0), (87026896292271, 1),
      (152496946904717, 1), (1579009346291, 1), (154712184663537, 1), (144101985880869, 0),
      (34700592333851, 0), (33856732931358, 1), (46151313323018, 1), (104487211728722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_71853 :
    (Nat.digits 2 (digits21.foldr (divisionStep 232806359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=232806359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (117128973904875, 0),
      (136698964873649, 1), (155918887498557, 1), (147690576522350, 0), (182466145391513, 1),
      (105069104207403, 0), (44927958135294, 0), (164795131659716, 0), (166429164862896, 0),
      (91037528634467, 1), (103667640365666, 1), (180904621308912, 1), (172356819112494, 1),
      (16963981692101, 0), (49118467669608, 1), (61206808402643, 0), (6935853199097, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_73218 :
    (Nat.digits 2 (digits21.foldr (divisionStep 237228959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=237228959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (154062730570932, 1), (164395988870975, 1), (99351562965638, 0),
      (26285554612653, 1), (54414982432044, 1), (115091373931091, 0), (159210776811021, 0),
      (131048022407717, 0), (122229209641916, 0), (116764087476537, 1), (181431364091994, 1),
      (127920918032351, 1), (162137800596108, 0), (30477099267518, 1), (32509570868597, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_75108 :
    (Nat.digits 2 (digits21.foldr (divisionStep 243352559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=243352559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (172813681733625, 0),
      (164541318788024, 0), (31556373347682, 1), (97574339476475, 1), (179166310853513, 1),
      (67121007020403, 1), (52558825504419, 0), (61262823029966, 0), (29279791877271, 1),
      (21534763677842, 0), (177913917470666, 0), (192866521509162, 0), (44075751447744, 1),
      (131633231887601, 0), (63761483431983, 1), (167832711911768, 0), (52927297072472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_77418 :
    (Nat.digits 2 (digits21.foldr (divisionStep 250836959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=250836959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (163343515209057, 1), (80868927127850, 0), (38510863671263, 0),
      (8755183629528, 1), (158566010037669, 0), (82093028551091, 1), (151992388759146, 1),
      (104236866786467, 0), (29421363260666, 0), (69328965992787, 0), (179368967505744, 1),
      (49549847754851, 0), (30144419076108, 1), (10884331698143, 1), (186158116544222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_78888 :
    (Nat.digits 2 (digits21.foldr (divisionStep 255599759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=255599759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (176336613702432, 1), (158827518088100, 0), (143899329228638, 1),
      (148791911835903, 0), (48846511649169, 0), (148502198628341, 1), (159210776811021, 0),
      (192301201019342, 0), (94386855727541, 1), (150174912173787, 0), (159157480960494, 0),
      (139057859598101, 0), (61905326504358, 0), (52750982399018, 0), (93762749480222, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_79308 :
    (Nat.digits 2 (digits21.foldr (divisionStep 256960559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=256960559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (40837157985807, 0), (14047277733350, 1), (118325611559138, 0),
      (49590636037278, 0), (156709853110044, 1), (28264477649966, 0), (22061403825396, 0),
      (189620085457217, 0), (85106071089416, 1), (145431400025412, 1), (42013354861494, 0),
      (53262161610101, 1), (126664579312608, 0), (148239944342393, 0), (11679365347472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_81303 :
    (Nat.digits 2 (digits21.foldr (divisionStep 263424359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=263424359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (33601912161750, 1),
      (192383672702399, 0), (128076533584182, 0), (8478806950475, 0), (191746930029638, 0),
      (114349888845528, 0), (35647173497169, 1), (90548854554716, 0), (101463672396021, 1),
      (128160667186967, 1), (187194702108791, 1), (171623836670787, 0), (70268188093119, 1),
      (35525550968351, 1), (141926314050858, 1), (163295439422018, 0), (109024484218472, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_96318 :
    (Nat.digits 2 (digits21.foldr (divisionStep 312072959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=312072959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (107658807380307, 1), (192238342785350, 1), (57072432947513, 0),
      (27316752905778, 1), (140004440761419, 0), (128496951741716, 0), (22061403825396, 0),
      (178483143891467, 1), (1579009346291, 1), (50767396716537, 0), (170088182867619, 0),
      (86672986307351, 0), (20863634437983, 0), (20165116336268, 1), (542423781722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_97788 :
    (Nat.digits 2 (digits21.foldr (divisionStep 316835759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=316835759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (120651905873682, 0), (75300456344975, 0), (162460898504888, 0),
      (167353481112153, 1), (30284942372919, 1), (9644418341, 1), (29279791877271, 1),
      (71651000723717, 0), (66544501813166, 1), (131613342897537, 0), (149876696322369, 1),
      (176180998150601, 1), (52624541866233, 0), (62031767037143, 0), (103043534118347, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_98208 :
    (Nat.digits 2 (digits21.foldr (divisionStep 318196559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=318196559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (180048927557682, 0), (125416693390850, 1), (136887180835388, 1),
      (68152205313528, 0), (138148283833794, 0), (74668400840591, 0), (87026896292271, 0),
      (68969885161592, 1), (57263717175041, 0), (126869830749162, 1), (32732570223369, 1),
      (90385300162601, 1), (117383794674483, 0), (157520728980518, 0), (20960149985597, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_100098 :
    (Nat.digits 2 (digits21.foldr (divisionStep 324320159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=324320159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (172813681733625, 0),
      (164541318788024, 0), (57542570334432, 1), (58595043996350, 1), (21805451322638, 1),
      (108987657721278, 1), (136292126906169, 1), (20839849939466, 1), (151992388759146, 1),
      (154353103832342, 0), (112948425003791, 0), (8075787381162, 0), (90273434979744, 0),
      (94097614017851, 0), (19007477510358, 0), (99979864224143, 1), (41377876189472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_100203 :
    (Nat.digits 2 (digits21.foldr (divisionStep 324660359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=324660359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (61444266076125, 0),
      (108856610959274, 1), (72391825755432, 1), (119848222607975, 1), (15412021905263, 1),
      (132911458121778, 0), (17085604220919, 1), (136952777745341, 0), (166429164862896, 1),
      (7510466891342, 1), (159352348194416, 1), (153062267394537, 0), (60987403454994, 1),
      (72648689520851, 1), (132645529412733, 0), (172576224060143, 1), (118305268856597, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_103458 :
    (Nat.digits 2 (digits21.foldr (divisionStep 335206559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=335206559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (142925789005182, 1), (69731985562100, 0), (12112187367263, 1),
      (94963360934778, 0), (24716471590044, 1), (33420469115591, 1), (29279791877271, 1),
      (132904179335342, 0), (38702147898791, 1), (165024167594787, 1), (127602813190869, 1),
      (187317939716351, 1), (147288545175108, 0), (84305650168643, 0), (164296712729972, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_105768 :
    (Nat.digits 2 (digits21.foldr (divisionStep 342690959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=342690959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (79816453465932, 1), (53026573213475, 0), (66353217585638, 1),
      (36597537543903, 0), (130723656123294, 0), (54250674636716, 1), (151992388759146, 0),
      (20709805043342, 0), (85106071089416, 1), (41486612078412, 0), (67999551848244, 0),
      (105234555583601, 1), (113671480819233, 0), (122253747355643, 1), (102631054801097, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_105873 :
    (Nat.digits 2 (digits21.foldr (divisionStep 343031159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=343031159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (89286619990500, 1),
      (25329549216149, 0), (94665708886932, 1), (114279751825100, 1), (59959788168263, 0),
      (60521337944403, 1), (11517133438044, 1), (170363602442591, 1), (166429164862896, 0),
      (68763645502967, 0), (131509994280041, 1), (186473092091787, 1), (38713520323494, 0),
      (83785631086601, 1), (32413055320983, 1), (194850107191643, 1), (179558447468222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_109548 :
    (Nat.digits 2 (digits21.foldr (divisionStep 354938159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=354938159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (29700216420057, 1), (114279751825100, 1), (31086235960763, 1),
      (118268442359403, 1), (127011342268044, 0), (141490050235091, 1), (87026896292271, 1),
      (191476242384842, 0), (1579009346291, 1), (193691480143662, 1), (183081281360994, 0),
      (112659183294101, 0), (111815323891608, 0), (7172017842893, 1), (143466507208847, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_111018 :
    (Nat.digits 2 (digits21.foldr (divisionStep 359700959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=359700959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (42693314913432, 0), (192238342785350, 0), (136474701518138, 1),
      (63408693165153, 1), (17291843879544, 1), (13002742911716, 0), (94245284344146, 0),
      (84644099217092, 1), (66544501813166, 0), (79640948924037, 0), (162869794815744, 1),
      (7270717736726, 1), (143576231319858, 0), (49038668543768, 1), (51071140144847, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_115323 :
    (Nat.digits 2 (digits21.foldr (divisionStep 373649159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=373649159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (5759558247375, 1),
      (81014257044899, 1), (66823354972557, 0), (169964459653850, 1), (69240572806388, 0),
      (69802122582528, 0), (2236348799919, 0), (96117325337591, 1), (101463672396021, 1),
      (105886784055467, 0), (20140578622541, 0), (177192307453662, 1), (131521366704744, 0),
      (102347200362851, 0), (125220901702233, 1), (102042260810393, 0), (86750601086972, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_116688 :
    (Nat.digits 2 (digits21.foldr (divisionStep 378071759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=378071759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (64967198044932, 1), (186669872002475, 1), (181022467781138, 1),
      (185915050388403, 0), (11723373096669, 0), (46413567608966, 1), (94245284344146, 1),
      (145897277828717, 1), (38702147898791, 1), (113051773621287, 1), (140595911684244, 0),
      (18407659302476, 0), (43343757228108, 0), (71312551675268, 0), (112324318756472, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_124773 :
    (Nat.digits 2 (digits21.foldr (divisionStep 404267159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=404267159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (117128973904875, 0),
      (136698964873649, 1), (38981001058182, 1), (30752690081975, 1), (78521357444513, 1),
      (79082907220653, 1), (187852041562419, 1), (21871048232591, 1), (36498179929146, 1),
      (143009922607967, 1), (103667640365666, 0), (167911522815537, 0), (29432735685369, 1),
      (120908769639101, 1), (23132270682858, 1), (9234414429143, 0), (188839232106347, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_126138 :
    (Nat.digits 2 (digits21.foldr (divisionStep 408689759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=408689759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (37124844130557, 1), (47458102430600, 1), (190303252419263, 1),
      (299357625903, 1), (2442588458544, 0), (167063767904591, 0), (29279791877271, 0),
      (183020416381217, 0), (122229209641916, 0), (103770988983162, 1), (38507280664869, 0),
      (36969228578726, 1), (136151603609358, 1), (173401182694643, 0), (19516472375222, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_128448 :
    (Nat.digits 2 (digits21.foldr (divisionStep 416174159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=416174159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (168911985991932, 0), (30752690081975, 0), (49647805237013, 1),
      (136830011635653, 0), (108449772991794, 1), (187893973425716, 0), (151992388759146, 0),
      (70826042089217, 0), (168633132832541, 0), (175129910867412, 1), (173800496722869, 0),
      (149782321846601, 1), (102534539253483, 1), (16452802481018, 0), (152747291846972, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_128553 :
    (Nat.digits 2 (digits21.foldr (divisionStep 416514359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=416514359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (5759558247375, 1),
      (81014257044899, 1), (183761241412932, 1), (92005868693600, 1), (43254375819638, 1),
      (160753812036153, 0), (184139727707169, 0), (109110423830966, 0), (166429164862896, 1),
      (118879882548842, 1), (20140578622541, 1), (125219913480162, 0), (144514465198119, 1),
      (128333397349601, 0), (21276113755233, 1), (89049162317018, 0), (34778207113472, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_131808 :
    (Nat.digits 2 (digits21.foldr (divisionStep 427060559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=427060559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (59398727262057, 1), (41889631647725, 1), (39954541281638, 1),
      (122805714849153, 1), (191770595076294, 1), (5578115201216, 1), (29279791877271, 0),
      (49377117592217, 1), (94386855727541, 0), (137181813680412, 1), (16233397533369, 1),
      (48106170144476, 1), (35919129517608, 1), (778588425518, 0), (80769650986847, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_138003 :
    (Nat.digits 2 (digits21.foldr (divisionStep 447132359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=447132359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (117128973904875, 0),
      (136698964873649, 1), (155918887498557, 1), (147690576522350, 0), (52535160457763, 0),
      (170034596674278, 0), (174858943069044, 0), (34864146725966, 0), (101463672396021, 0),
      (156003021101342, 0), (103667640365666, 0), (115939128842037, 1), (42425834178744, 0),
      (146894966625851, 1), (114083960136483, 0), (191137793336393, 1), (136866838132847, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_139368 :
    (Nat.digits 2 (digits21.foldr (divisionStep 451554959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=451554959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (154062730570932, 1), (164395988870975, 1), (164317055432513, 0),
      (91251047079528, 1), (184345967365794, 0), (180056866397966, 1), (94245284344146, 1),
      (1117037473967, 1), (122229209641916, 0), (51798595009662, 1), (51500379158244, 1),
      (62955425565476, 1), (32206815662358, 0), (160408084201268, 0), (162440555802347, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_145038 :
    (Nat.digits 2 (digits21.foldr (divisionStep 469925759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=469925759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (61444266076125, 1),
      (108856610959274, 0), (176336613702432, 1), (158827518088100, 0), (13968344294888, 1),
      (18860926902153, 0), (178777496582919, 1), (18571213694591, 0), (94245284344146, 1),
      (62370216085592, 0), (94386855727541, 1), (85209419706912, 0), (29226496026744, 0),
      (74092367131226, 1), (126870818971233, 1), (182681967332768, 0), (28797257013347, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_147453 :
    (Nat.digits 2 (digits21.foldr (divisionStep 477750359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=477750359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (33601912161750, 1),
      (192383672702399, 0), (128076533584182, 0), (8478806950475, 0), (61815945095888, 1),
      (179315381312403, 0), (165578158430919, 0), (155514347021591, 0), (36498179929146, 1),
      (193126159653842, 1), (187194702108791, 0), (106658344203912, 1), (135233680559994, 1),
      (165456535902101, 0), (11995329117108, 0), (98329946955143, 1), (44058991751597, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_153018 :
    (Nat.digits 2 (digits21.foldr (divisionStep 495780959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=495780959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (172813681733625, 0),
      (164541318788024, 0), (135501161294682, 1), (136553634956600, 0), (112757140776263, 1),
      (83001460734528, 0), (84319732932669, 0), (72812243912966, 1), (22061403825396, 0),
      (11429020405217, 0), (112948425003791, 1), (189979166288412, 0), (142245828953244, 1),
      (3145924564226, 1), (187917757924233, 0), (48007470250643, 1), (28384777696097, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_153123 :
    (Nat.digits 2 (digits21.foldr (divisionStep 496121159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=496121159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (61444266076125, 0),
      (108856610959274, 1), (150350416715682, 0), (2910336167600, 0), (106363711358888, 1),
      (106925261135028, 1), (160009687648044, 1), (188925171718841, 1), (36498179929146, 0),
      (59482860864842, 0), (159352348194416, 1), (140069168901162, 0), (112959797428494, 1),
      (176593477467851, 0), (106659332425983, 0), (120603830086643, 0), (105312170363222, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_154488 :
    (Nat.digits 2 (digits21.foldr (divisionStep 500543759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=500543759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (172813681733625, 0),
      (164541318788024, 0), (148494259788057, 1), (19615748516225, 0), (23249128933013, 1),
      (28141711540278, 1), (169496711944794, 1), (139221413990216, 1), (29279791877271, 0),
      (99493354638092, 0), (177913917470666, 0), (75928635068787, 1), (122034342407994, 1),
      (92653936407476, 1), (24782187951858, 0), (89874120951518, 1), (130885888032722, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_160158 :
    (Nat.digits 2 (digits21.foldr (divisionStep 518914559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=518914559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (170768142919557, 1), (14047277733350, 0), (67796895196013, 1),
      (150648068763528, 0), (163928241161919, 1), (172632238687466, 0), (29279791877271, 0),
      (160746533249717, 1), (150071563556291, 1), (109339459766037, 0), (99760459276494, 1),
      (103790877973226, 0), (119446191260733, 0), (112148004083018, 0), (192139066644347, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_162468 :
    (Nat.digits 2 (digits21.foldr (divisionStep 526398959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=526398959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (107658807380307, 1), (192238342785350, 1), (122037925414388, 0),
      (92282245372653, 0), (75038948294544, 1), (193462444208591, 0), (151992388759146, 1),
      (48552158957717, 0), (1579009346291, 0), (180698381650287, 1), (40157197933869, 0),
      (21707493840476, 0), (85829126904858, 0), (150096101270018, 0), (130473408715472, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_163938 :
    (Nat.digits 2 (digits21.foldr (divisionStep 531161759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=531161759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (120651905873682, 0), (75300456344975, 0), (32529913571138, 0),
      (37422496178403, 0), (160215927306669, 0), (64975136885216, 1), (159210776811021, 0),
      (136616493190592, 0), (66544501813166, 1), (66647850430662, 0), (19945711388619, 1),
      (111215505683726, 1), (117590034333108, 0), (191962751970893, 1), (38078041651472, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_167718 :
    (Nat.digits 2 (digits21.foldr (divisionStep 543408959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=543408959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (172813681733625, 0),
      (164541318788024, 0), (70535668827807, 1), (136553634956600, 1), (192159409346888, 0),
      (119093400993903, 0), (156503613451419, 0), (152214512483591, 0), (94245284344146, 0),
      (112486453131467, 1), (177913917470666, 1), (23956241095287, 1), (135027440901369, 1),
      (118640133394226, 0), (115733877405483, 0), (76881022458143, 1), (78913494059222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_169608 :
    (Nat.digits 2 (digits21.foldr (divisionStep 549532559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=549532559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (142925789005182, 1), (69731985562100, 0), (77077679834138, 1),
      (159928853401653, 0), (154647456523794, 1), (98385961582466, 1), (159210776811021, 1),
      (2973194401592, 0), (38702147898791, 1), (100058675127912, 0), (192568305657744, 1),
      (122352447249476, 1), (17357560241358, 0), (19340157701768, 1), (99331220263097, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_171918 :
    (Nat.digits 2 (digits21.foldr (divisionStep 557016959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=557016959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (79816453465932, 1), (53026573213475, 0), (131318710052513, 0),
      (101563030010778, 0), (65758163656419, 0), (119216167103591, 1), (87026896292271, 0),
      (85675297510217, 0), (85106071089416, 0), (171417597012162, 0), (132965044315119, 1),
      (40269063116726, 0), (178636973286108, 0), (57288254888768, 1), (37665562334222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_172023 :
    (Nat.digits 2 (digits21.foldr (divisionStep 557357159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=557357159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (89286619990500, 1),
      (25329549216149, 0), (94665708886932, 1), (114279751825100, 1), (124925280635138, 0),
      (125486830411278, 0), (141448118371794, 0), (40432617508841, 0), (101463672396021, 0),
      (133729137969842, 1), (131509994280041, 0), (121507599624912, 1), (103679012790369, 0),
      (18820138619726, 1), (97378547787858, 0), (129884614724768, 1), (114592955001347, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_175698 :
    (Nat.digits 2 (digits21.foldr (divisionStep 569264159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=569264159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (89286619990500, 0),
      (25329549216149, 1), (29700216420057, 1), (114279751825100, 1), (96051728427638, 1),
      (183233934826278, 0), (62045849801169, 0), (11559065301341, 0), (22061403825396, 1),
      (61545257451092, 0), (1579009346291, 1), (128725987676787, 1), (53150296427244, 1),
      (47693690827226, 1), (176780816358483, 1), (137103002776643, 1), (78501014741972, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_179058 :
    (Nat.digits 2 (digits21.foldr (divisionStep 580150559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=580150559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (115083435090807, 0), (125416693390850, 1), (86358464472263, 0),
      (169209638039778, 1), (145366671885669, 0), (24139684477466, 1), (94245284344146, 1),
      (40096332954092, 1), (122229209641916, 0), (90777890489787, 1), (90479674638369, 0),
      (140914016525726, 1), (110165406622608, 0), (121428788721143, 0), (6523373881847, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_182838 :
    (Nat.digits 2 (digits21.foldr (divisionStep 592397759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=592397759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (64967198044932, 1), (186669872002475, 1), (51091482847388, 0),
      (55984065454653, 1), (141654358030419, 1), (111379060075841, 0), (29279791877271, 0),
      (15966292894967, 0), (38702147898791, 1), (48086281154412, 1), (10664926750494, 1),
      (148338644236226, 1), (108309249694983, 1), (6347059208393, 0), (47358826289597, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_185148 :
    (Nat.digits 2 (digits21.foldr (divisionStep 599882159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=599882159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (5759558247375, 0),
      (81014257044899, 0), (1857862505682, 1), (169964459653850, 1), (105332513065763, 0),
      (192514719464403, 1), (52765065163044, 1), (132209265596966, 0), (151992388759146, 1),
      (98668396003592, 0), (85106071089416, 0), (119445203038662, 1), (145958142808494, 0),
      (66255260103476, 1), (74692185339108, 0), (44295156395393, 0), (180589645761347, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_188508 :
    (Nat.digits 2 (digits21.foldr (divisionStep 610768559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=610768559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (144971327819250, 0),
      (53171903130524, 1), (87241081176432, 1), (181101401219600, 0), (95639249110388, 0),
      (178490422677903, 1), (136085887247544, 0), (144789884773091, 0), (29279791877271, 0),
      (77219471506592, 0), (10859793984416, 1), (81497105851662, 1), (183287521019619, 0),
      (159475585801976, 0), (8076775603233, 0), (28620942339893, 1), (108612004901222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_190818 :
    (Nat.digits 2 (digits21.foldr (divisionStep 618252959 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=618252959) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (24131745637182, 1), (164395988870975, 1), (149880279328763, 0),
      (120124599287028, 0), (47196594380169, 0), (165620090294216, 1), (151992388759146, 0),
      (159921574615217, 1), (57263717175041, 1), (152856027735912, 1), (123684259676994, 0),
      (77392201669226, 0), (169356188647983, 1), (66569039526893, 1), (46946346972347, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_192288 :
    (Nat.digits 2 (digits21.foldr (divisionStep 623015759 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=623015759) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (33601912161750, 0),
      (192383672702399, 1), (37124844130557, 1), (47458102430600, 1), (60372267485513, 0),
      (65264850092778, 0), (132373573392294, 1), (37132782970841, 0), (159210776811021, 0),
      (53089431447467, 1), (122229209641916, 0), (38805496516287, 1), (103472773131744, 0),
      (166900213512476, 0), (6220618675608, 1), (108435690227768, 0), (149447457308972, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_192708 :
    (Nat.digits 2 (digits21.foldr (divisionStep 624376559 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=624376559) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (172813681733625, 0),
      (164541318788024, 0), (96521865814557, 0), (97574339476475, 1), (34798549816013, 1),
      (160960051694778, 0), (45340437452544, 0), (111791539393091, 1), (22061403825396, 0),
      (50408315885342, 1), (112948425003791, 1), (34061984367912, 1), (181225124433369, 0),
      (81104515524476, 0), (70979871483858, 1), (9028174770518, 0), (67364073176222, 1),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_194598 :
    (Nat.digits 2 (digits21.foldr (divisionStep 630500159 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=630500159) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 0), (117128973904875, 1),
      (136698964873649, 0), (168911985991932, 0), (30752690081975, 0), (114613297703888, 1),
      (6899026701903, 0), (43484280524919, 0), (57962988491966, 0), (87026896292271, 0),
      (135791534556092, 0), (168633132832541, 0), (110164418400537, 0), (43869511789119, 0),
      (84816829379726, 0), (167500031720358, 1), (146383787414768, 1), (87781799380097, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

set_option maxRecDepth 20000 in
private theorem cert21_194703 :
    (Nat.digits 2 (digits21.foldr (divisionStep 630840359 66 194896477400625) (0,0)).2).count 1 % 2 = 0 := by
  refine (readTrace (w:=630840359) (t:=66) (d:=194896477400625) (ss:=digits21) (r:=0) (p:=0)
    (cs:=[
      (0, 0), (176334908124375, 0), (64209715841249, 1), (5759558247375, 1),
      (81014257044899, 1), (183761241412932, 1), (92005868693600, 1), (108219868286513, 1),
      (30822827102403, 1), (119174235240294, 1), (174075916297841, 0), (101463672396021, 1),
      (183845375015717, 1), (20140578622541, 0), (60254421013287, 1), (14583480264369, 1),
      (63367904882726, 0), (86241606222108, 0), (24083669850143, 1), (164709192047222, 0),
      (0, 0), (0, 0)]) (by decide) ?_).2
  repeat' apply And.intro
  all_goals decide +kernel

private def residues21 : List ℕ :=
  [1818, 3288, 3708, 5598, 5703, 11268, 12738, 13158, 15048, 15153, 16518, 18408, 20823, 22608,
   24498, 27858, 30273, 32058, 37308, 39723, 41088, 43398, 44868, 49068, 49173, 59988, 69438, 69858,
   71853, 73218, 75108, 77418, 78888, 79308, 81303, 96318, 97788, 98208, 100098, 100203, 103458, 105768,
   105873, 109548, 111018, 115323, 116688, 124773, 126138, 128448, 128553, 131808, 138003, 139368, 145038, 147453,
   153018, 153123, 154488, 160158, 162468, 163938, 167718, 169608, 171918, 172023, 175698, 179058, 182838, 185148,
   188508, 190818, 192288, 192708, 194598, 194703]

set_option maxRecDepth 20000 in
private theorem hit21 (q : ℕ) (hr : q % 198450 ∈ residues21) :
    OeisA249609.isEvil ((2^(3240*q+2705)).choose 21) = true := by
  refine certifyColumn (t:=66) (d:=194896477400625) (l:=321489000) (z:=18) (ds:=digits21)
    (by decide) (by decide) (by decide +kernel) (by decide) ?_ (by decide) (by decide)
    (by decide) hr ?_
  · intro w
    rw [pow_add]
    exact falling21 (2^w) (2^66) (by positivity) (by decide)
  · intro r hrs
    simp only [residues21, List.mem_cons, List.not_mem_nil, or_false] at hrs
    rcases hrs with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl
    · exact cert21_1818
    · exact cert21_3288
    · exact cert21_3708
    · exact cert21_5598
    · exact cert21_5703
    · exact cert21_11268
    · exact cert21_12738
    · exact cert21_13158
    · exact cert21_15048
    · exact cert21_15153
    · exact cert21_16518
    · exact cert21_18408
    · exact cert21_20823
    · exact cert21_22608
    · exact cert21_24498
    · exact cert21_27858
    · exact cert21_30273
    · exact cert21_32058
    · exact cert21_37308
    · exact cert21_39723
    · exact cert21_41088
    · exact cert21_43398
    · exact cert21_44868
    · exact cert21_49068
    · exact cert21_49173
    · exact cert21_59988
    · exact cert21_69438
    · exact cert21_69858
    · exact cert21_71853
    · exact cert21_73218
    · exact cert21_75108
    · exact cert21_77418
    · exact cert21_78888
    · exact cert21_79308
    · exact cert21_81303
    · exact cert21_96318
    · exact cert21_97788
    · exact cert21_98208
    · exact cert21_100098
    · exact cert21_100203
    · exact cert21_103458
    · exact cert21_105768
    · exact cert21_105873
    · exact cert21_109548
    · exact cert21_111018
    · exact cert21_115323
    · exact cert21_116688
    · exact cert21_124773
    · exact cert21_126138
    · exact cert21_128448
    · exact cert21_128553
    · exact cert21_131808
    · exact cert21_138003
    · exact cert21_139368
    · exact cert21_145038
    · exact cert21_147453
    · exact cert21_153018
    · exact cert21_153123
    · exact cert21_154488
    · exact cert21_160158
    · exact cert21_162468
    · exact cert21_163938
    · exact cert21_167718
    · exact cert21_169608
    · exact cert21_171918
    · exact cert21_172023
    · exact cert21_175698
    · exact cert21_179058
    · exact cert21_182838
    · exact cert21_185148
    · exact cert21_188508
    · exact cert21_190818
    · exact cert21_192288
    · exact cert21_192708
    · exact cert21_194598
    · exact cert21_194703

private def remaining1 : List ℕ :=
  [1923, 11373, 24603, 34053, 43503, 52953, 58623, 62403, 68073, 77523, 86973, 90753,
   96423, 109653, 119103, 134223, 143673, 156903, 162573, 166353, 175803, 181473, 185253, 190923]

def H1 : Prop :=
  ∀ q : ℕ, q % 198450 ∈ ([1923, 11373, 24603, 34053, 43503, 52953, 58623, 62403, 68073, 77523, 86973, 90753,
    96423, 109653, 119103, 134223, 143673, 156903, 162573, 166353, 175803, 181473, 185253, 190923] : List ℕ) →
    ∃ k ∈ List.range' 1 (2 ^ (3240*q+2705)),
      OeisA249609.isEvil ((2 ^ (3240*q+2705)).choose k) = true

private def remaining2 : List ℕ :=
  [7068, 8958, 22188, 25968, 31638, 35418, 46758, 50538, 54318, 56208, 63768, 65658,
   82668, 84558, 88338, 92118, 94008, 101568, 107238, 112908, 120468, 122358, 129918, 135588,
   141258, 148818, 150708, 158268, 173388, 177168, 186618, 196068, 197958]

def H2 : Prop :=
  ∀ q : ℕ, q % 198450 ∈ ([7068, 8958, 22188, 25968, 31638, 35418, 46758, 50538, 54318, 56208, 63768, 65658,
    82668, 84558, 88338, 92118, 94008, 101568, 107238, 112908, 120468, 122358, 129918, 135588,
    141258, 148818, 150708, 158268, 173388, 177168, 186618, 196068, 197958] : List ℕ) →
    ∃ k ∈ List.range' 1 (2 ^ (3240*q+2705)),
      OeisA249609.isEvil ((2 ^ (3240*q+2705)).choose k) = true

private def remaining3 : List ℕ :=
  [20718, 30168, 33948, 39618, 41508, 50958, 52848, 58518, 60408, 62298, 67968, 71748,
   81198, 86868, 88758, 90648, 107658, 115218, 117108, 118998, 124668, 126558, 134118, 136008,
   137898, 143568, 145458, 147348, 154908, 156798, 164358, 166248, 173808, 181368, 183258]

def H3 : Prop :=
  ∀ q : ℕ, q % 198450 ∈ ([20718, 30168, 33948, 39618, 41508, 50958, 52848, 58518, 60408, 62298, 67968, 71748,
    81198, 86868, 88758, 90648, 107658, 115218, 117108, 118998, 124668, 126558, 134118, 136008,
    137898, 143568, 145458, 147348, 154908, 156798, 164358, 166248, 173808, 181368, 183258] : List ℕ) →
    ∃ k ∈ List.range' 1 (2 ^ (3240*q+2705)),
      OeisA249609.isEvil ((2 ^ (3240*q+2705)).choose k) = true


private theorem coverage (q : ℕ) (hq : q%1890 ∈ ([33, 1398, 1818] : List ℕ)) :
    q%9450 ∈ residues20 ∨ q%198450 ∈ residues21 ∨
    q%198450 ∈ remaining1 ∨ q%198450 ∈ remaining2 ∨ q%198450 ∈ remaining3 := by
  have finite : ∀ (j : Fin 105), ∀ r ∈ ([33, 1398, 1818] : List ℕ),
      (r+1890*j.val)%9450 ∈ residues20 ∨ r+1890*j.val ∈ residues21 ∨
      r+1890*j.val ∈ remaining1 ∨ r+1890*j.val ∈ remaining2 ∨
      r+1890*j.val ∈ remaining3 := by decide +kernel
  have he : q%1890 + 1890*((q/1890)%105) = q%198450 := by omega
  have h := finite ⟨(q/1890)%105, Nat.mod_lt _ (by decide)⟩ _ hq
  dsimp only at h
  rwa [he, Nat.mod_mod_of_dvd q (by decide : 9450 ∣ 198450)] at h

theorem main : H1 → H2 → H3 → OMA.R_OeisA249609_conjecture_R1_H2_R1_H2_R1_H1_R1_H3_R1_H2_R1.H1 := by
  intro h1 h2 h3 q hq
  have hbig : 32 ≤ 2^(3240*q+2705) :=
    Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ 3240*q+2705 by omega)
  rcases coverage q hq with h | h | h | h | h
  · exact witness _ 20 (by decide) (by omega) (hit20 q h)
  · exact witness _ 21 (by decide) (by omega) (hit21 q h)
  · exact h1 q h
  · exact h2 q h
  · exact h3 q h

end OMA.R_OeisA249609_conjecture_R1_H2_R1_H2_R1_H1_R1_H3_R1_H2_R1_H1_R1
