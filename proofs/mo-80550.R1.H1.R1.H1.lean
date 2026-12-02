import OMAReductions.R_mo_80550_R1_H1_R1
import Mathlib
/-!
Single-term inner intervals in MathOverflow 80550.

The polynomial of a collision always has the two negative integer roots
-r-1 and -t-w-1. Two distinct integer roots in the same residue class
force the derivative to vanish there modulo the modulus. The public theorem
`OMA.MO80550.residue_class_exclusion` therefore certifies an entire residue
class of left endpoints, and excludes every right endpoint. Interpolation over
the prime field gives the uniform case `OMA.MO80550.prime_width_exclusion`
for **every** odd prime p, width p-1 and left endpoint divisible by p.

There is also an infinite family with a third rational root: width 3t,
t even, 5i+3=7t, with root -t-1/2. The double-factorial identity proving
this appears in `OMA.MO80550.negative_half_root`. At (42,19,14) and
(72,33,24), rescaling by two and using moduli 59 and 97 isolates all
three roots and excludes every nonnegative right endpoint.

For widths 13 through 24 the remaining cases are certified directly from
the two simple roots. For the other widths we adapt @xor2k's binomial
valuation argument (PR #181195, proved there above width 100). The sharper
left-margin inequality i+1 ≤ floor(w/2) shows the height condition already
holds for all widths at least 9. The resulting unrestricted-width theorem
`OMA.MO80550.valuation_range` uses only the left margin inequality.

The modular lifting method, prime-width theorem, third-root identity,
certificates, and sharper threshold are by @PianothShaveck (Codex).
Ancestor reductions by @masmt555 and @qxy2003. @AssamTx and @qxy2003
recorded exact bounded crossing computations in desk notes 906365 and 909568.
-/

open Finset Polynomial
open scoped Polynomial

private noncomputable def risingPoly (w : ℕ) : ℤ[X] :=
  ∏ j ∈ range w, (X + C ((j : ℤ) + 1))

private def jet : ℕ → ℕ → ℕ × ℕ
  | 0, _ => (1, 0)
  | w+1, s =>
    let q := jet w s
    (q.1 * (s+w+1), q.2 * (s+w+1) + q.1)

private theorem jet_prod (w s : ℕ) : (jet w s).1 = ∏ j ∈ range w, (s+j+1) := by
  induction w with
  | zero => simp [jet]
  | succ w ih => simp [jet, ih, prod_range_succ]

private theorem eval_rising (w : ℕ) (s : ℤ) :
    (risingPoly w).eval s = ∏ j ∈ range w, (s+(j:ℤ)+1) := by
  simp [risingPoly, eval_prod, add_assoc]

private theorem jet_eval (w s : ℕ) :
    (risingPoly w).eval (s:ℤ) = ((jet w s).1:ℤ) ∧
    (risingPoly w).derivative.eval (s:ℤ) = ((jet w s).2:ℤ) := by
  induction w with
  | zero => simp [risingPoly, jet]
  | succ w ih =>
    rw [show risingPoly (w+1) = risingPoly w * (X + C ((w:ℤ)+1)) by
      simp [risingPoly, prod_range_succ]]
    simp [jet, derivative_mul, ih.1, ih.2, add_assoc]

private theorem neg_roots (w i r t : ℕ) (hw : i+1+r=w) :
    let b := t+i+1
    let F : ℤ[X] := C (((jet w t).1 : ℕ) : ℤ) * (X + C ((r:ℤ)+1))^w -
      C ((b:ℤ)^w) * risingPoly w
    F.eval (-((r:ℤ)+1)) = 0 ∧ F.eval (-((t:ℤ)+w+1)) = 0 := by
  dsimp only
  constructor
  · have h0 : (risingPoly w).eval (-((r:ℤ)+1)) = 0 := by
      rw [eval_rising]
      apply Finset.prod_eq_zero (Finset.mem_range.mpr (show r < w by omega))
      ring
    simp only [eval_sub, eval_mul, eval_pow, eval_add, eval_X, eval_C, neg_add_cancel, h0,
      zero_pow (show w ≠ 0 by omega), mul_zero, sub_zero]
  · have hv : (risingPoly w).eval (-((t:ℤ)+w+1)) =
        (-1:ℤ)^w * ((jet w t).1:ℤ) := by
      rw [eval_rising, jet_prod, Nat.cast_prod, ← Finset.prod_range_reflect]
      calc
        _ = ∏ j ∈ range w, (-1 : ℤ) * ((t:ℤ)+j+1) := by
          apply Finset.prod_congr rfl
          intro j hj
          have h : w-1-j+j+1=w := by have := mem_range.mp hj; omega
          have hh : ((w-1-j:ℕ):ℤ)+(j:ℤ)+1=(w:ℤ) := by exact_mod_cast h
          linarith
        _ = _ := by rw [Finset.prod_mul_distrib]; simp only [prod_const, card_range, Nat.cast_add, Nat.cast_one]
    have he : -((t:ℤ)+w+1)+((r:ℤ)+1) = (-1)*((t:ℤ)+i+1) := by omega
    simp only [eval_sub, eval_mul, eval_C, eval_pow, eval_add, eval_X, hv, he,
      mul_pow, Nat.cast_add, Nat.cast_one]
    ring

private theorem derivative_dvd {F : ℤ[X]} {s c p : ℤ} (hs : F.eval s = 0)
    (hc : F.eval c = 0) (hne : s ≠ c) (hd : p ∣ s-c) : p ∣ F.derivative.eval s := by
  obtain ⟨Q,hQ⟩ := Polynomial.dvd_iff_isRoot.mpr (show F.IsRoot c from hc)
  have he : Q.eval s = 0 := by
    simpa [hQ, sub_ne_zero.mpr hne] using hs
  rw [hQ, derivative_mul, derivative_X_sub_C]
  simpa [he] using dvd_mul_of_dvd_left hd (Q.derivative.eval s)

private theorem necessary (w i r t s p : ℕ) (hw : i+1+r=w)
    (eq : (jet w t).1 * (s+r+1)^w = (jet w s).1 * (t+i+1)^w)
    (hdiv : p ∣ s+r+1 ∨ p ∣ s+t+w+1) :
    (jet w t).1 * w * (s+r+1)^(w-1) ≡ (t+i+1)^w * (jet w s).2 [MOD p] := by
  let F : ℤ[X] := C (((jet w t).1 : ℕ) : ℤ) * (X + C ((r:ℤ)+1))^w -
      C (((t:ℤ)+i+1)^w) * risingPoly w
  have roots := neg_roots w i r t hw
  change F.eval (-((r:ℤ)+1)) = 0 ∧ F.eval (-((t:ℤ)+w+1)) = 0 at roots
  have hs : F.eval (s:ℤ) = 0 := by
    simp [F, (jet_eval w s).1, add_assoc]
    exact_mod_cast (by simpa [mul_comm, add_assoc] using eq)
  have hd : (p:ℤ) ∣ F.derivative.eval (s:ℤ) := by
    rcases hdiv with h | h
    · apply derivative_dvd hs roots.1 (by omega)
      rw [sub_neg_eq_add, ← add_assoc]
      exact_mod_cast h
    · apply derivative_dvd hs roots.2 (by omega)
      rw [sub_neg_eq_add, ← add_assoc, ← add_assoc]
      exact_mod_cast h
  simp [F, derivative_mul, derivative_pow, (jet_eval w s).2, add_assoc] at hd
  apply Int.natCast_modEq_iff.mp
  apply Int.modEq_iff_dvd.mpr
  push_cast
  convert (Int.dvd_neg.mpr hd) using 1; ring

private theorem jet_congr {p s z : ℕ} (h : z ≡ s [MOD p]) (w : ℕ) :
    (jet w z).1 ≡ (jet w s).1 [MOD p] ∧ (jet w z).2 ≡ (jet w s).2 [MOD p] := by
  induction w with
  | zero => exact ⟨rfl,rfl⟩
  | succ w ih =>
    have e := (h.add_right w).add_right 1
    exact ⟨ih.1.mul e,(ih.2.mul e).add ih.1⟩

private def rising : ℕ → ℕ → ℕ
  | 0, _ => 1
  | w+1, z => rising w z * (z+w+1)

private theorem rising_fst (w z : ℕ) : rising w z = (jet w z).1 := by
  induction w with
  | zero => rfl
  | succ w ih => simp only [rising, jet, ih]

private theorem rise_step (w z : ℕ) :
    (rising w z * (z+w+1)) / (z+1) = rising w (z+1) := by
  have he : rising w (z+1) * (z+1) = rising w z * (z+w+1) := by
    induction w with
    | zero => simp [rising]
    | succ w ih =>
      simp only [rising]
      rw [show z+1+w+1=z+(w+1)+1 by omega]
      linear_combination (z+(w+1)+1)*ih
  rw [← he, Nat.mul_div_cancel _ (by omega)]

private def residueOK (w r t p a v z b : ℕ) :=
  let x := z+r+1
  (v*x^w%p != a*b%p) ||
    ((x%p == 0 || (z+t+w+1)%p == 0) &&
    (v*(w*x^(w-1))%p != a*(jet w z).2%p))

private def loopMod (w r t p a v : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, z, b =>
    residueOK w r t p a v z b && loopMod w r t p a v k (z+1) ((b*(z+w+1))/(z+1))

private def quick (w i t p : ℕ) : Bool :=
  loopMod w (w-i-1) t p ((t+i+1)^w%p) (rising w t%p) p 0 (rising w 0)


private theorem loop_sound (w r t p a v k z : ℕ)
    (h : loopMod w r t p a v k z (rising w z) = true) :
    ∀ x, z ≤ x → x < z+k → residueOK w r t p a v x (rising w x) = true := by
  induction k generalizing z with
  | zero => omega
  | succ k ih =>
    rw [loopMod, Bool.and_eq_true, rise_step] at h
    intro x hzx hx
    rcases eq_or_lt_of_le hzx with rfl | lt
    · exact h.1
    · exact ih (z+1) h.2 x lt (by omega)

private theorem quick_sound {w i r t p : ℕ} (hw : i+1+r=w) (hp : 0 < p)
    (hc : quick w i t p = true) (s : ℕ) :
    (jet w t).1 * (s+r+1)^w ≠ (jet w s).1 * (t+i+1)^w := by
  intro eq
  unfold quick at hc
  rw [show w-i-1=r by omega] at hc
  let z := s%p
  have hz : z < p := Nat.mod_lt _ hp
  have h := loop_sound _ _ _ _ _ _ _ _ hc z (Nat.zero_le _) (by omega)
  simp only [residueOK, bne_iff_ne, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
    rising_fst, Nat.mod_mul_mod] at h
  have hs : z ≡ s [MOD p] := Nat.mod_modEq _ _
  have h1 := (hs.add_right r).add_right 1
  have h2 := ((hs.add_right t).add_right w).add_right 1
  have j := jet_congr hs w
  have e1 := (h1.pow w).mul_left (jet w t).1
  have e2 := j.1.mul_left ((t+i+1)^w)
  have f1 := ((h1.pow (w-1)).mul_left w).mul_left (jet w t).1
  have f2 := j.2.mul_left ((t+i+1)^w)
  unfold Nat.ModEq at h1 h2 e1 e2 f1 f2
  rw [e1,e2,h1,h2,f1,f2] at h
  have heq : (jet w t).1 * (s+r+1)^w % p = (t+i+1)^w * (jet w s).1 % p := by
    rw [eq, Nat.mul_comm ((jet w s).1)]
  rcases h with bad | ⟨divs, ne⟩
  · exact bad heq
  · have hd : p ∣ s+r+1 ∨ p ∣ s+t+w+1 := divs.imp Nat.dvd_of_mod_eq_zero Nat.dvd_of_mod_eq_zero
    apply ne
    simpa [Nat.ModEq, Nat.mul_assoc] using necessary w i r t s p hw eq hd


/-- The simple-root test for the two reflected integer roots. -/
def OMA.MO80550.simpleRootCertificate (w i t p : ℕ) : Bool := quick w i t p

private theorem loop_period {p t u : ℕ} (ht : t ≡ u [MOD p])
    (w r a v n z b : ℕ) : loopMod w r t p a v n z b = loopMod w r u p a v n z b := by
  induction n generalizing z b with
  | zero => rfl
  | succ n ih =>
    have h : (z+t+w+1)%p = (z+u+w+1)%p := ((ht.add_left z).add_right w).add_right 1
    simp only [loopMod, residueOK, h, ih]

/-- Every passing modulus certifies all left endpoints in the same residue
class, for every nonnegative right endpoint. Both endpoints may be arbitrarily
large. The two exceptional rational-root tests are handled separately. -/
theorem OMA.MO80550.residue_class_exclusion {w i r u t p : ℕ}
    (hw : i+1+r=w) (hp : 0<p) (hcert : OMA.MO80550.simpleRootCertificate w i u p = true)
    (ht : t ≡ u [MOD p]) (s : ℕ) :
    (∏ j ∈ range w, (t+j+1))*(s+r+1)^w ≠ (∏ j ∈ range w, (s+j+1))*(t+i+1)^w := by
  have he : quick w i t p = quick w i u p := by
    unfold quick
    have ha : (t+i+1)^w%p=(u+i+1)^w%p := ((ht.add_right i).add_right 1).pow w
    have hv : rising w t%p=rising w u%p := by
      simpa only [rising_fst, Nat.ModEq] using (jet_congr ht w).1
    rw [ha,hv,loop_period ht]
  have hc : quick w i t p=true := he.trans hcert
  simpa only [jet_prod] using quick_sound hw hp hc s

private noncomputable def riseField (p w : ℕ) : (ZMod p)[X] :=
  ∏ j ∈ range w, (X + C ((j : ZMod p)+1))

private theorem riseField_jet (p w s : ℕ) :
    (riseField p w).eval (s:ZMod p) = (jet w s).1 ∧
    (riseField p w).derivative.eval (s:ZMod p) = (jet w s).2 := by
  induction w with
  | zero => simp [riseField, jet]
  | succ w ih =>
    rw [show riseField p (w+1) = riseField p w * (X+C ((w:ZMod p)+1)) by
      simp [riseField, prod_range_succ]]
    simp [jet, derivative_mul, ih.1, ih.2, add_assoc]

private theorem riseField_prime (p : ℕ) [Fact p.Prime] :
    riseField p (p-1) = (X^(p-1)-1 : (ZMod p)[X]) := by
  classical
  have hp := (Fact.out : p.Prime).one_lt
  have hsmall : p-1<p := by omega
  apply Polynomial.eq_of_degrees_lt_of_eval_finset_eq (Finset.univ : Finset (ZMod p))
  · rw [card_univ, ZMod.card]
    apply degree_le_natDegree.trans_lt (WithBot.coe_lt_coe.mpr _)
    have h := Polynomial.natDegree_prod_le (range (p-1))
      (fun j : ℕ => (X + C ((j:ZMod p)+1) : (ZMod p)[X]))
    simp only [natDegree_X_add_C, sum_const, card_range, smul_eq_mul, mul_one] at h
    exact h.trans_lt hsmall
  · rw [card_univ, ZMod.card]
    apply degree_le_natDegree.trans_lt (WithBot.coe_lt_coe.mpr _)
    change (X^(p-1)-C (1:ZMod p)).natDegree < p
    rw [natDegree_X_pow_sub_C]
    exact hsmall
  · intro x _
    rw [riseField, eval_prod, eval_sub, eval_pow, eval_X, eval_one]
    simp only [eval_add, eval_X, eval_C]
    by_cases hx : x=0
    · subst x
      simp only [zero_add, zero_pow (show p-1≠0 by omega), zero_sub]
      have h := ZMod.wilsons_lemma p
      rw [← Finset.prod_range_add_one_eq_factorial] at h
      push_cast at h
      exact h
    · rw [ZMod.pow_card_sub_one_eq_one hx, sub_self]
      let b := (-x).val
      have hb : 0 < b := by
        by_contra! hz
        have h : (-x).val = (0:ZMod p).val := by simpa [b] using hz
        exact hx (neg_eq_zero.mp (ZMod.val_injective p h))
      have hbp : b<p := ZMod.val_lt _
      apply Finset.prod_eq_zero (Finset.mem_range.mpr (show b-1<p-1 by omega))
      have he : (((b-1:ℕ):ZMod p)+1) = -x := by
        have h : (b-1+1:ℕ)=b := by omega
        have hc := congrArg (fun m : ℕ => (m:ZMod p)) h
        simpa only [Nat.cast_add, Nat.cast_one] using hc.trans (ZMod.natCast_zmod_val _)
      rw [he, add_neg_cancel]

/-- At every width one below an odd prime, any multiple of that prime is
excluded as a left endpoint for every nonnegative right endpoint. -/
theorem OMA.MO80550.prime_width_exclusion (p i r t s : ℕ) (hp : p.Prime) (hodd : 2<p)
    (hw : i+1+r = p-1) (hi : 0 < i) (hr : 0 < r) (ht : p ∣ t) :
    (∏ j ∈ range (p-1), (t+j+1))*(s+r+1)^(p-1) ≠
    (∏ j ∈ range (p-1), (s+j+1))*(t+i+1)^(p-1) := by
  letI : Fact p.Prime := ⟨hp⟩
  let w := p-1
  have hwpos : 1<w := by dsimp [w]; omega
  have hwp : w+1=p := by dsimp [w]; omega
  have notzero (v : ℕ) (hv : 0<v) (hv' : v<p) : (v:ZMod p) ≠ 0 :=
    fun h => (Nat.not_dvd_of_pos_of_lt hv hv') ((ZMod.natCast_eq_zero_iff _ _).mp h)
  have ht0 : (t:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr ht
  have hw0 : (w:ZMod p) ≠ 0 := notzero w (by omega) (by omega)
  have hr0 : (r:ZMod p)+1 ≠ 0 := by
    exact_mod_cast notzero (r+1) (by omega) (by omega)
  have hx0 : (t:ZMod p)+i+1 ≠ 0 := by
    rw [ht0, zero_add]
    exact_mod_cast notzero (i+1) (by omega) (by omega)
  have hxpow : ((t:ZMod p)+i+1)^w=1 := ZMod.pow_card_sub_one_eq_one hx0
  have evals (z : ℕ) : ((jet w z).1:ZMod p) = (z:ZMod p)^w-1 ∧
      ((jet w z).2:ZMod p) = (w:ZMod p)*(z:ZMod p)^(w-1) := by
    obtain ⟨a,b⟩ := riseField_jet p w z
    rw [show riseField p w = X^w-1 by exact riseField_prime p] at a b
    simpa [derivative_X_pow, mul_comm] using And.intro a.symm b.symm
  have htval : ((jet w t).1:ZMod p) = -1 := by rw [(evals _).1, ht0, zero_pow (by omega), zero_sub]
  intro eq
  have ej : (jet w t).1*(s+r+1)^w = (jet w s).1*(t+i+1)^w := by simpa only [jet_prod] using eq
  have e := congrArg (fun n : ℕ => (n:ZMod p)) ej
  push_cast at e
  rw [htval,(evals _).1,hxpow,mul_one] at e
  have hc : (s:ZMod p)=0 ∨ (s:ZMod p)+r+1=0 := by
    by_contra! bad
    rw [show ((s:ZMod p)+r+1)^w=1 from ZMod.pow_card_sub_one_eq_one bad.2,
      show (s:ZMod p)^w=1 from ZMod.pow_card_sub_one_eq_one bad.1] at e
    simpa using e
  have hd : p ∣ s+r+1 ∨ p ∣ s+t+w+1 := by
    rcases hc with h | h
    · right
      rw [← ZMod.natCast_eq_zero_iff, show s+t+w+1=s+t+p by omega]
      push_cast
      simp [h, ht0]
    · left
      apply (ZMod.natCast_eq_zero_iff _ _).mp
      simpa only [Nat.cast_add,Nat.cast_one] using h
  have d := (ZMod.natCast_eq_natCast_iff _ _ p).mpr (necessary w i r t s p hw ej hd)
  push_cast at d
  rw [htval,(evals _).2,hxpow,one_mul] at d
  rcases hc with hs | hy
  · rw [hs,zero_add,zero_pow (by omega),mul_zero] at d
    exact (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr one_ne_zero) hw0)
      (pow_ne_zero _ hr0)) d
  · have hs : (s:ZMod p) ≠ 0 := by intro h; rw [h,zero_add] at hy; exact hr0 hy
    rw [hy,zero_pow (by omega),mul_zero] at d
    exact (mul_ne_zero hw0 (pow_ne_zero _ hs)) d.symm

private noncomputable def scaledProd (w : ℕ) : ℤ[X] :=
  ∏ j ∈ range w, (X + C (2*((j:ℤ)+1)))

private def scaledJet : ℕ → ℤ → ℤ × ℤ
  | 0,_ => (1,0)
  | w+1,z =>
    let q := scaledJet w z
    (q.1*(z+2*(w+1)), q.2*(z+2*(w+1))+q.1)

private theorem scaledJet_eval (w : ℕ) (z : ℤ) :
    (scaledProd w).eval z = (scaledJet w z).1 ∧
    (scaledProd w).derivative.eval z = (scaledJet w z).2 := by
  induction w with
  | zero => simp [scaledProd, scaledJet]
  | succ w ih =>
    rw [show scaledProd (w+1)=scaledProd w*(X+C (2*((w:ℤ)+1))) by
      simp [scaledProd, prod_range_succ]]
    simp [scaledJet, derivative_mul, ih.1, ih.2]

private theorem scaled_nat (w s : ℕ) :
    (scaledProd w).eval (2*(s:ℤ)) = (2:ℤ)^w*(rising w s:ℕ) := by
  simp only [scaledProd, eval_prod, eval_add, eval_X, eval_C]
  rw [rising_fst, jet_prod, Nat.cast_prod]
  simp only [Nat.cast_add, Nat.cast_one, ← mul_add, add_assoc, Finset.prod_mul_distrib,
    Finset.prod_const, Finset.card_range]

private noncomputable def collisionPoly (w i t : ℕ) : ℤ[X] :=
  C ((rising w t:ℕ):ℤ) * (X+C (2*((w-i-1:ℕ)+1:ℤ)))^w -
    C (((t+i+1:ℕ):ℤ)^w) * scaledProd w

private def valDer (w i t : ℕ) (z : ℤ) : ℤ × ℤ :=
  let v : ℤ := rising w t
  let a := ((t+i+1:ℕ):ℤ)^w
  let x := z+2*((w-i-1:ℕ)+1:ℤ)
  let q := scaledJet w z
  (v*x^w-a*q.1, v*(w*x^(w-1))-a*q.2)

private theorem valDer_correct (w i t : ℕ) (z : ℤ) :
    (collisionPoly w i t).eval z = (valDer w i t z).1 ∧
    (collisionPoly w i t).derivative.eval z = (valDer w i t z).2 := by
  simp [collisionPoly, valDer, derivative_mul, derivative_pow, (scaledJet_eval w z).1,
    (scaledJet_eval w z).2]

private theorem eval_congr {p s z : ℤ} (h : z ≡ s [ZMOD p]) (F : ℤ[X]) :
    F.eval z ≡ F.eval s [ZMOD p] := by
  induction F using Polynomial.induction_on' with
  | add A B hA hB => simpa only [eval_add] using hA.add hB
  | monomial n a => simpa only [eval_monomial] using (h.pow n).mul_left a

private theorem extra_sound {w i t p : ℕ} (roots : List ℤ) (hp : 0 < p)
    (hroots : ∀ c ∈ roots, (valDer w i t c).1=0 ∧ c<0)
    (hres : ∀ z : Fin p, (valDer w i t z.val).1 % (p:ℤ) = 0 →
      (roots.any (fun c => decide ((z.val:ℤ) ≡ c [ZMOD (p:ℤ)])) = true) ∧ (valDer w i t z.val).2 % (p:ℤ) ≠ 0)
    (s : ℕ) :
    rising w t*(s+(w-i-1)+1)^w ≠ rising w s*(t+i+1)^w := by
  intro he
  let F := collisionPoly w i t
  let S : ℤ := 2*s
  have hF : F.eval S = 0 := by
    simp only [F, S, collisionPoly, eval_sub, eval_mul, eval_C, eval_pow, eval_add,
      eval_X, scaled_nat]
    rw [← mul_add, mul_pow]
    have h : (rising w t:ℤ)*((s:ℤ)+((w-i-1:ℕ):ℤ)+1)^w =
        (rising w s:ℤ)*((t+i+1:ℕ):ℤ)^w := by exact_mod_cast he
    linear_combination (2:ℤ)^w*h
  let z : Fin p := ⟨(2*s)%p,Nat.mod_lt _ hp⟩
  have hz : (z.val:ℤ) ≡ S [ZMOD (p:ℤ)] := by
    dsimp [z,S]
    rw [show (2:ℤ)*s=((2*s:ℕ):ℤ) by push_cast; rfl]
    exact Int.natCast_modEq_iff.mpr (Nat.mod_modEq (2*s) p)
  have hez := eval_congr hz F
  have hv : (valDer w i t z.val).1 % (p:ℤ)=0 := by
    rw [← (valDer_correct w i t z.val).1]
    change F.eval _ % _ = _
    rw [hez, hF, Int.zero_emod]
  obtain ⟨hany, hnon⟩ := hres z hv
  obtain ⟨c,hc,hzc⟩ := List.any_eq_true.mp hany
  rw [decide_eq_true_eq] at hzc
  obtain ⟨hc0, hneg⟩ := hroots c hc
  have hFc : F.eval c=0 := ((valDer_correct w i t c).1).trans hc0
  have diff : (p:ℤ) ∣ S-c := Int.modEq_iff_dvd.mp (hzc.symm.trans hz)
  have hd := derivative_dvd hF hFc (by dsimp [S]; omega) diff
  apply hnon
  rw [← (valDer_correct w i t z.val).2]
  change F.derivative.eval _ % _ = _
  rw [eval_congr hz F.derivative, Int.emod_eq_zero_of_dvd hd]

private def Claim (w i t : ℕ) : Prop :=
  ∀ s : ℕ, rising w t*(s+(w-i-1)+1)^w ≠ rising w s*(t+i+1)^w


private def oddProd (n : ℕ) : ℕ := ∏ j ∈ range n, (2*j+1)

private theorem double_fac (n : ℕ) :
    (2*n).factorial = 2^n*n.factorial*oddProd n := by
  induction n with
  | zero => simp [oddProd]
  | succ n ih =>
    rw [show 2*(n+1)=2*n+1+1 by omega, Nat.factorial_succ, Nat.factorial_succ, ih,
      Nat.factorial_succ, pow_succ, show oddProd (n+1)=oddProd n*(2*n+1) by simp [oddProd, prod_range_succ]]
    ring

private theorem rising_fac (w t : ℕ) : rising w t * t.factorial = (t+w).factorial := by
  induction w with
  | zero => simp [rising]
  | succ w ih =>
    rw [rising, show t+(w+1)=(t+w)+1 by omega, Nat.factorial_succ, ← ih]
    ring

private theorem oddPair (t : ℕ) : 2^(3*t)*(oddProd t*oddProd (2*t))=rising (3*t) t := by
  apply Nat.mul_right_cancel (Nat.factorial_pos t)
  rw [rising_fac, show t+3*t=2*(2*t) by omega, double_fac (2*t), double_fac t,
    show 3*t=2*t+t by omega, pow_add]
  ring

private theorem scaled_split (t : ℕ) :
    (scaledProd (3*t)).eval (-(2*(t:ℤ)+1)) =
      (-1:ℤ)^t * ((oddProd t:ℕ):ℤ) * ((oddProd (2*t):ℕ):ℤ) := by
  simp only [scaledProd, eval_prod, eval_add, eval_X, eval_C]
  rw [show 3*t=t+2*t by omega, prod_range_add]
  congr 1
  · rw [← Finset.prod_range_reflect]
    calc
      _ = ∏ j ∈ range t, (-1:ℤ)*(2*(j:ℤ)+1) := by
        apply prod_congr rfl
        intro j hj
        have h : t-1-j+j+1=t := by have := mem_range.mp hj; omega
        have hh : ((t-1-j:ℕ):ℤ)+(j:ℤ)+1=(t:ℤ) := by exact_mod_cast h
        linarith
      _ = _ := by
        rw [prod_mul_distrib]
        simp only [prod_const, card_range, oddProd, Nat.cast_prod, Nat.cast_add, Nat.cast_mul,
          Nat.cast_ofNat, Nat.cast_one]
  · simp only [oddProd, Nat.cast_prod, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one]
    apply prod_congr rfl
    intro j _
    ring

/-- For every even t with 5i+3=7t, the polynomial in the integer variable 2s
has the root -(2t+1) at width 3t. In particular this gives a third, genuinely
half-integral root of the original polynomial whenever t is 4 modulo 10. -/
theorem OMA.MO80550.negative_half_root (t i : ℕ) (ht : Even t) (hi : 5*i+3=7*t) :
    let w := 3*t
    let r := w-i-1
    let x : ℤ := -(2*(t:ℤ)+1)
    ((∏ j ∈ range w, (t+j+1) : ℕ):ℤ)*(x+2*((r:ℤ)+1))^w =
      ((t+i+1:ℕ):ℤ)^w * ∏ j ∈ range w, (x+2*((j:ℤ)+1)) := by
  dsimp only
  have e := scaled_split t
  rw [ht.neg_one_pow, one_mul] at e
  have hv : (2:ℤ)^(3*t)*(((oddProd t:ℕ):ℤ)*((oddProd (2*t):ℕ):ℤ)) =
      ((rising (3*t) t : ℕ):ℤ) := by exact_mod_cast oddPair t
  rw [show (∏ j ∈ range (3*t), (t+j+1)) = rising (3*t) t by rw [rising_fst, jet_prod]]
  have ex : 2*(-(2*(t:ℤ)+1)+2*(((3*t-i-1:ℕ):ℤ)+1))=((t+i+1:ℕ):ℤ) := by omega
  rw [← ex, mul_pow, ← hv]
  have sp : (∏ j ∈ range (3*t), (-(2*(t:ℤ)+1)+2*((j:ℤ)+1))) =
      ((oddProd t:ℕ):ℤ)*((oddProd (2*t):ℕ):ℤ) := by simpa [scaledProd, eval_prod] using e
  rw [sp]
  ring

private theorem half_valDer (t i : ℕ) (ht : Even t) (hi : 5*i+3=7*t) :
    (valDer (3*t) i t (-(2*(t:ℤ)+1))).1=0 := by
  have h := OMA.MO80550.negative_half_root t i ht hi
  dsimp only at h
  simp only [valDer, sub_eq_zero, rising_fst, jet_prod, ← (scaledJet_eval (3*t) _).1,
    scaledProd, eval_prod, eval_add, eval_X, eval_C]
  exact h

set_option maxHeartbeats 0 in
private theorem extra42 : Claim 42 19 14 :=
  extra_sound (w:=42) (i:=19) (t:=14) (p:=59) [-46,-114,-29] (by decide)
    (by
      intro c h
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with rfl|rfl|rfl
      · decide +kernel
      · decide +kernel
      · exact ⟨half_valDer 14 19 (by decide) (by decide), by decide⟩) (by decide +kernel)
set_option maxHeartbeats 0 in
private theorem extra72 : Claim 72 33 24 :=
  extra_sound (w:=72) (i:=33) (t:=24) (p:=97) [-78,-194,-49] (by decide)
    (by
      intro c h
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with rfl|rfl|rfl
      · decide +kernel
      · decide +kernel
      · exact ⟨half_valDer 24 33 (by decide) (by decide), by decide⟩) (by decide +kernel)

private def testCase (w i t p : ℕ) : Bool :=
  if p=0 then decide ((w,i,t)=(42,19,14) ∨ (w,i,t)=(72,33,24)) else quick w i t p

private theorem testCase_sound (w i t p : ℕ) (hi : i<w)
    (h : testCase w i t p = true) : Claim w i t := by
  have hw : i+1+(w-i-1)=w := by omega
  unfold testCase at h
  split at h
  · rcases of_decide_eq_true h with he | he
    · obtain ⟨rfl,rfl,rfl⟩ := Prod.ext_iff.mp he |>.imp_right Prod.ext_iff.mp
      exact extra42
    · obtain ⟨rfl,rfl,rfl⟩ := Prod.ext_iff.mp he |>.imp_right Prod.ext_iff.mp
      exact extra72
  · intro s
    simpa only [rising_fst, jet_prod] using OMA.MO80550.residue_class_exclusion hw (by omega : 0<p) h (Nat.ModEq.refl t) s
private def block (w i : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | start, p::ps => testCase w i start p && block w i (start+1) ps

private theorem block_sound (w i start : ℕ) (ps : List ℕ) (hi : i<w)
    (h : block w i start ps = true) :
    ∀ t, start ≤ t → t < start+ps.length → Claim w i t := by
  induction ps generalizing start with
  | nil => simp only [List.length_nil, Nat.add_zero]; omega
  | cons p ps ih =>
    rw [block, Bool.and_eq_true] at h
    intro t hst ht
    rcases eq_or_lt_of_le hst with rfl | lt
    · exact testCase_sound w i start p hi h.1
    · exact ih (start+1) h.2 t lt (by simp only [List.length_cons] at ht; omega)

private def tailScan (w i r : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, t, b => (decide ((i+1)^2 ≤ (r-i)*t+w) || decide ((t+i+1)^w ≤ b)) &&
      tailScan w i r k (t+1) ((b*(t+w+1))/(t+1))

private theorem tailScan_sound (w i r k n : ℕ) (h : tailScan w i r k n (rising w n) = true) :
    ∀ t, n≤t → t<n+k → (i+1)^2 ≤ (r-i)*t+w ∨ (t+i+1)^w ≤ rising w t := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
    rw [tailScan, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, decide_eq_true_eq,
      rise_step] at h
    intro t hn ht
    rcases eq_or_lt_of_le hn with rfl | lt
    · exact h.1
    · exact ih (n+1) h.2 t lt (by omega)

private def tailTest (w i n : ℕ) : Bool :=
  let r := w-i-1
  let U := (i+1)^2/(r-i)+1
  tailScan w i r (U-n) n (rising w n)

private theorem before_end {w i r t n : ℕ} (hw : i+1+r=w) (hi : i < r)
    (ht : rising w t < (t+i+1)^w) (hbound : (r-i)*t+w < (i+1)^2)
    (h : tailTest w i n = true) : t<n := by
  have he : w-i-1=r := by omega
  have hU : t ≤ (i+1)^2/(r-i) := (Nat.le_div_iff_mul_le (show 0<r-i by omega)).mpr
    (by rw [Nat.mul_comm]; omega)
  by_contra! htn
  unfold tailTest at h
  rw [he] at h
  have g := tailScan_sound _ _ _ _ _ h t htn (by omega)
  omega

private def packed (w i : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | n+1, start, code => testCase w i start (code%512) && packed w i n (start+1) (code/512)

private theorem packed_sound (w i : ℕ) (hi : i<w) (n start code : ℕ)
    (h : packed w i n start code = true) :
    ∀ t, start≤t → t<start+n → Claim w i t := by
  induction n generalizing start code with
  | zero => intro t ha hb; omega
  | succ n ih =>
    rw [packed, Bool.and_eq_true] at h
    intro t hlo hhi
    rcases eq_or_lt_of_le hlo with rfl | lt
    · exact testCase_sound w i start (code%512) hi h.1
    · exact ih (start+1) (code/512) h.2 t lt (by omega)

private def rowTests (w : ℕ) : ℕ → List (ℕ × ℕ) → Bool
  | _, [] => true
  | i, (n,code)::es => (packed w i n 0 code && tailTest w i n) && rowTests w (i+1) es

private theorem rows_sound (w i r t : ℕ) (hw : i+1+r=w) (hi : i<r)
    (ht : rising w t < (t+i+1)^w) (hb : (r-i)*t+w < (i+1)^2)
    (start : ℕ) (es : List (ℕ × ℕ)) (hs : start ≤ i) (he : i < start+es.length)
    (tests : rowTests w start es = true) : Claim w i t := by
  induction es generalizing start with
  | nil => simp only [List.length_nil, Nat.add_zero] at he; omega
  | cons c es ih =>
    obtain ⟨n, code⟩ := c
    rw [rowTests, Bool.and_eq_true, Bool.and_eq_true] at tests
    rcases eq_or_lt_of_le hs with rfl | lt
    · exact packed_sound w start (by omega) n 0 code tests.1.1 t (Nat.zero_le t)
        (by simpa only [Nat.zero_add] using before_end hw hi ht hb tests.1.2)
    · apply ih (start+1) lt _ tests.2
      simp only [List.length_cons] at he
      omega

private def WidthClaim (w : ℕ) : Prop :=
  ∀ i r t : ℕ, i+1+r=w → 0 < i → i<r →
    rising w t < (t+i+1)^w → (r-i)*t+w < (i+1)^2 → Claim w i t

private theorem width_sound (w : ℕ) (es : List (ℕ × ℕ))
    (hsize : es.length+1=w/2) (tests : rowTests w 1 es = true) : WidthClaim w := by
  intro i r t hw hi hir ht hb
  exact rows_sound w i r t hw hir ht hb 1 es hi (by omega) tests

private def data13 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 8721)
]
private def data14 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (10, 89569337633920441626403345)
]
private def data15 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (3, 4989457)
]
private def data16 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 17),
  (14, 5160836975734179598693464701628327441)
]
private def data17 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (5, 1584716326419)
]
private def data18 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 11795),
  (19, 240155366486986886582906615749003560277268573728275)
]
private def data19 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 23),
  (7, 523439899523427863)
]
private def data20 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (3, 6041111),
  (24, 4748152819962560106015735766060957167203433142215279880949214743)
]
private def data21 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 23),
  (9, 146679808942001833651735)
]
private def data22 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (4, 3899931159),
  (30, 107839370717447798730635401923173383060941624495862448947772623605766787851106839)
]
private def data23 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 14879),
  (12, 23497429521255946667048110930461)
]
private def data24 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 29),
  (6, 1092712299511327),
  (37, 1061522856135902842022852153328936256831750115700872776936744257605195761393948847112594058472864285)
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem small_widths (w : ℕ) (hlo : 12<w) (hhi : w≤24) : WidthClaim w := by
  interval_cases w
  · exact width_sound 13 data13 (by decide) (by decide +kernel)
  · exact width_sound 14 data14 (by decide) (by decide +kernel)
  · exact width_sound 15 data15 (by decide) (by decide +kernel)
  · exact width_sound 16 data16 (by decide) (by decide +kernel)
  · exact width_sound 17 data17 (by decide) (by decide +kernel)
  · exact width_sound 18 data18 (by decide) (by decide +kernel)
  · exact width_sound 19 data19 (by decide) (by decide +kernel)
  · exact width_sound 20 data20 (by decide) (by decide +kernel)
  · exact width_sound 21 data21 (by decide) (by decide +kernel)
  · exact width_sound 22 data22 (by decide) (by decide +kernel)
  · exact width_sound 23 data23 (by decide) (by decide +kernel)
  · exact width_sound 24 data24 (by decide) (by decide +kernel)

namespace OMA.Mo80550

private def rising (w z : ℕ) : ℕ := ∏ j ∈ range w, (z + j + 1)

private theorem rising_eq_factorial_mul_choose (w z : ℕ) :
    rising w z = w.factorial * (z + w).choose w := by
  rw [← Nat.ascFactorial_eq_factorial_mul_choose, Nat.ascFactorial_eq_prod_range]
  simp only [rising, Nat.add_right_comm z]

private theorem rising_pos (w z : ℕ) : 0 < rising w z := by
  exact Finset.prod_pos (fun _ _ => by omega)

private theorem half_square {n : ℕ} (hn : 4≤n) : n^2 ≤ 2^n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [pow_succ 2 n]
    nlinarith

private theorem factorization_mul_pow (a b w p : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a * b ^ w).factorization p = a.factorization p + w * b.factorization p := by
  rw [Nat.factorization_mul ha (pow_ne_zero _ hb), Nat.factorization_pow,
    Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]

/-- A prime at least as large as the width divides at most one factor. -/
private theorem factorization_rising_of_large_prime {w s r p : ℕ} (hp : w ≤ p) (hr : r < w)
    (hd : p ∣ s + r + 1) : (rising w s).factorization p = (s + r + 1).factorization p := by
  unfold rising
  rw [Nat.factorization_prod (fun j _ => show s + j + 1 ≠ 0 by omega),
    Finsupp.finsetSum_apply]
  apply Finset.sum_eq_single r
  · intro j hj hjr
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hdj
    have hmod := (Nat.modEq_zero_iff_dvd.mpr hdj).trans
      (Nat.modEq_zero_iff_dvd.mpr hd).symm
    have hmod' : j ≡ r [MOD p] :=
      (hmod.add_right_cancel' 1).add_left_cancel' s
    have hjp := (mem_range.mp hj).trans_le hp
    exact hjr (by simpa [Nat.ModEq, Nat.mod_eq_of_lt hjp, Nat.mod_eq_of_lt (hr.trans_le hp)]
      using hmod')
  · exact fun h => (h (mem_range.mpr hr)).elim

/-- Sending a prime to half its predecessor is injective, including at the prime two. -/
private theorem card_primeFactors_le_half {w k : ℕ}
    (h : ∀ p ∈ k.primeFactors, p < w) : k.primeFactors.card ≤ w / 2 := by
  rw [← card_range (w / 2)]
  apply Finset.card_le_card_of_injOn (fun p : ℕ => (p - 1) / 2)
  · intro p hp
    have hpw := h p hp
    have hp₂ := (Nat.prime_of_mem_primeFactors hp).two_le
    change (p - 1) / 2 ∈ range (w / 2)
    exact mem_range.mpr (by omega)
  · have shape (p : ℕ) (hp : p ∈ k.primeFactors) : p = 2 ∨ p % 2 = 1 := by
      by_cases htwo : p = 2
      · exact Or.inl htwo
      · obtain ⟨a, ha⟩ := (Nat.prime_of_mem_primeFactors hp).odd_of_ne_two htwo
        exact Or.inr (by omega)
    intro p hp q hq he
    have hp' := (Nat.prime_of_mem_primeFactors hp).two_le
    have hq' := (Nat.prime_of_mem_primeFactors hq).two_le
    have hs := shape p hp
    have hs' := shape q hq
    dsimp only at he
    omega

/-- The bound on the left endpoint suffices to rule out equality. -/
theorem valuation_no_equality (w i r t s : ℕ) (hw : 8 < w) (hwidth : i + 1 + r = w)
    (hir : i < r) (ht : (r - i) * t + w < (i + 1) ^ 2) :
    rising w t * (s + r + 1) ^ w ≠ rising w s * (t + i + 1) ^ w := by
  intro heq
  let x := t + i + 1
  let y := s + r + 1
  have hx : 0 < x := by dsimp [x]; omega
  have hy : 0 < y := by dsimp [y]; omega
  have hsmall : t + w < 2 ^ (w / 2) := by
    have hmul := Nat.mul_le_mul_right t (show 1 ≤ r - i by omega)
    rw [one_mul] at hmul
    exact (show t + w < (i + 1) ^ 2 by omega).trans_le
      ((Nat.pow_le_pow_left (show i + 1 ≤ w/2 by omega) 2).trans (half_square (by omega)))
  have hsmall_prime (p : ℕ) (hp : p.Prime) : t + w < p ^ (w / 2) :=
    hsmall.trans_le (Nat.pow_le_pow_left hp.two_le _)
  have hchoose (z : ℕ) : 0 < (z + w).choose w := Nat.choose_pos (by omega)
  change rising w t * y ^ w = rising w s * x ^ w at heq
  have hbinom : (t + w).choose w * y ^ w = (s + w).choose w * x ^ w := by
    apply Nat.mul_left_cancel (Nat.factorial_pos w)
    simpa only [rising_eq_factorial_mul_choose, Nat.mul_assoc] using heq
  -- The left binomial coefficient cannot supply a full width of any prime.
  have hdiv : x ∣ y := by
    apply (Nat.factorization_le_iff_dvd hx.ne' hy.ne').mp
    intro p
    by_cases hp : p.Prime
    · have hval := congrArg (fun n : ℕ => n.factorization p) hbinom
      simp only [factorization_mul_pow _ _ _ _ (hchoose t).ne' hy.ne',
        factorization_mul_pow _ _ _ _ (hchoose s).ne' hx.ne'] at hval
      by_contra! h
      have hmul := Nat.mul_le_mul_left w (show y.factorization p + 1 ≤ x.factorization p by omega)
      rw [Nat.mul_add, Nat.mul_one] at hmul
      have hv : w ≤ ((t + w).choose w).factorization p := by omega
      have hv' : w / 2 ≤ ((t + w).choose w).factorization p := by omega
      have hpow : p ^ (w / 2) ≤ t + w :=
        (Nat.pow_le_pow_right hp.pos hv').trans
          (Nat.pow_factorization_choose_le (by omega))
      exact (not_le_of_gt (hsmall_prime p hp)) hpow
    · simp [Nat.factorization_eq_zero_of_not_prime _ hp]
  obtain ⟨k, hyk⟩ := hdiv
  have hk : 0 < k := by
    by_contra! h
    simp [show k = 0 by omega] at hyk
  have hprod : rising w s = rising w t * k ^ w := by
    apply Nat.mul_right_cancel (Nat.pow_pos hx : 0 < x ^ w)
    simpa only [hyk, mul_pow, Nat.mul_left_comm, Nat.mul_comm, Nat.mul_assoc] using heq.symm
  have hbinom_quotient : (s + w).choose w = (t + w).choose w * k ^ w := by
    apply Nat.mul_left_cancel (Nat.factorial_pos w)
    simpa only [rising_eq_factorial_mul_choose, Nat.mul_assoc] using hprod
  -- A large prime of k would contribute more through k^w than through the single factor y.
  have hprimes (p : ℕ) (hp : p ∈ k.primeFactors) : p < w := by
    by_contra! hpw
    have hprime := Nat.prime_of_mem_primeFactors hp
    have hpk := Nat.dvd_of_mem_primeFactors hp
    have hpy : p ∣ y := hyk ▸ Nat.dvd_mul_left_of_dvd hpk x
    have hval := congrArg (fun n : ℕ => n.factorization p) hprod
    simp only [factorization_rising_of_large_prime hpw (show r < w by omega) hpy,
      factorization_mul_pow _ _ _ _ (rising_pos w t).ne' hk.ne'] at hval
    change y.factorization p = _ at hval
    rw [hyk, Nat.factorization_mul hx.ne' hk.ne', Finsupp.add_apply] at hval
    have hkp := hprime.factorization_pos_of_dvd hk.ne' hpk
    have hm := Nat.mul_le_mul_right (k.factorization p) (show w / 2 + 1 ≤ w by omega)
    rw [Nat.add_mul, one_mul] at hm
    have hm' := Nat.mul_le_mul_left (w / 2) (show 1 ≤ k.factorization p from hkp)
    rw [Nat.mul_one] at hm'
    have hv : w / 2 ≤ x.factorization p := by omega
    have hpow := (Nat.pow_le_pow_right hprime.pos hv).trans
      (Nat.le_of_dvd hx (Nat.ordProj_dvd x p))
    have hxt : x ≤ t + w := by dsimp [x]; omega
    exact (not_le_of_gt (hsmall_prime p hprime)) (hpow.trans hxt)
  have hkone : k ≠ 1 := by
    intro h
    have hst : s < t := by
      simp only [h, mul_one, x, y] at hyk
      omega
    have hlt : rising w s < rising w t :=
      Finset.prod_lt_prod_of_nonempty (fun _ _ => by omega) (fun _ _ => by omega)
        ⟨0, mem_range.mpr (by omega)⟩
    exact hlt.ne (by simpa [h] using hprod)
  -- Take the largest prime-power factor of the quotient.
  obtain ⟨p, hp, hpmax⟩ := Finset.exists_max_image k.primeFactors
    (fun p => p ^ k.factorization p) (Nat.nonempty_primeFactors.mpr (by omega))
  let q := p ^ k.factorization p
  have hprime := Nat.prime_of_mem_primeFactors hp
  have hq : 2 ≤ q := calc
    2 ≤ p := hprime.two_le
    _ = p ^ 1 := (pow_one p).symm
    _ ≤ q := Nat.pow_le_pow_right hprime.pos
      (hprime.factorization_pos_of_dvd hk.ne' (Nat.dvd_of_mem_primeFactors hp))
  have hk_le : k ≤ q ^ (w / 2) := calc
    k = ∏ a ∈ k.primeFactors, a ^ k.factorization a :=
      Nat.prod_primeFactors_pow_factorization hk.ne'
    _ ≤ ∏ _a ∈ k.primeFactors, q := Finset.prod_le_prod (fun _ _ => Nat.zero_le _) hpmax
    _ = q ^ k.primeFactors.card := by simp
    _ ≤ q ^ (w / 2) := Nat.pow_le_pow_right (by omega) (card_primeFactors_le_half hprimes)
  have hqpow : q ^ w ≤ s + w := by
    have hval := congrArg (fun n : ℕ => n.factorization p) hbinom_quotient
    rw [factorization_mul_pow _ _ _ _ (hchoose t).ne' hk.ne'] at hval
    change (p ^ k.factorization p) ^ w ≤ s + w
    rw [← pow_mul, Nat.mul_comm (k.factorization p) w]
    have hv : w * k.factorization p ≤ ((s + w).choose w).factorization p := by omega
    exact (Nat.pow_le_pow_right hprime.pos hv).trans
      (Nat.pow_factorization_choose_le (by omega))
  have hsw : s + w = x * k + i := by
    change s + r + 1 = x * k at hyk
    omega
  have hxt : x + i ≤ t + w := by dsimp [x]; omega
  have hqhalf : x + i < q ^ (w / 2) :=
    (hxt.trans_lt hsmall).trans_le (Nat.pow_le_pow_left hq _)
  have hbad : s + w < q ^ w := calc
    s + w = x * k + i := hsw
    _ ≤ (x + i) * k := by
      rw [Nat.add_mul x i k]
      exact Nat.add_le_add_left (by simpa using Nat.mul_le_mul_left i hk) _
    _ < q ^ (w / 2) * k := Nat.mul_lt_mul_of_pos_right hqhalf hk
    _ ≤ q ^ (w / 2) * q ^ (w / 2) := Nat.mul_le_mul_left _ hk_le
    _ ≤ q ^ w := by rw [← pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
  exact (not_lt_of_ge hqpow) hbad

end OMA.Mo80550

/-- Above width eight, the left-margin inequality alone rules out collisions
at every right endpoint. The binomial valuation argument is due to @xor2k. -/
theorem OMA.MO80550.valuation_range (w i r t s : ℕ) (hw : 8<w)
    (hwidth : i+1+r=w) (hi : i<r) (hb : (r-i)*t+w < (i+1)^2) :
    (∏ j ∈ range w, (t+j+1))*(s+r+1)^w ≠ (∏ j ∈ range w, (s+j+1))*(t+i+1)^w :=
  OMA.Mo80550.valuation_no_equality w i r t s hw hwidth hi hb

/-- No upper bound on the right endpoint is required once the width and left
endpoint satisfy the conditions in the finite-width reduction. -/
theorem OMA.MO80550.unbounded_right (w i r t s : ℕ) (hlo : 12 < w) (hhi : w ≤ 100)
    (hw : i+1+r=w) (hi : 0 < i) (hr : i < r)
    (ht : (∏ j ∈ range w, (t+j+1)) < (t+i+1)^w)
    (hb : (r-i)*t+w < (i+1)^2) :
    (∏ j ∈ range w, (t+j+1))*(s+r+1)^w ≠ (∏ j ∈ range w, (s+j+1))*(t+i+1)^w := by
  by_cases hpr : (w+1).Prime ∧ w+1 ∣ t
  · simpa only [Nat.add_sub_cancel] using OMA.MO80550.prime_width_exclusion (w+1) i r t s
      hpr.1 (by omega) (by omega) hi (by omega) hpr.2
  by_cases e : (w,i,t)=(42,19,14) ∨ (w,i,t)=(72,33,24)
  · have hzero : testCase w i t 0 = true := by simpa [testCase] using e
    have hc := testCase_sound w i t 0 (by omega) hzero s
    simpa only [show w-i-1=r by omega,rising_fst,jet_prod] using hc
  by_cases hsmall : w≤24
  · have h := small_widths w hlo hsmall i r t hw hi hr (by simpa only [rising_fst, jet_prod] using ht) hb s
    simpa only [show w-i-1=r by omega, rising_fst, jet_prod] using h
  · exact OMA.MO80550.valuation_range w i r t s (by omega) hw hr hb

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem finite_singletons : OMA.R_mo_80550_R1_H1_R1.H1 := by
  intro w hlo hhi i r t s hw hi hr
  dsimp only
  intro ht hb _
  exact OMA.MO80550.unbounded_right w i r t s hlo hhi hw hi hr ht hb



/-- The parent strict-crossing statement for all singleton inner intervals.
Widths above 100 use the valuation argument of @xor2k (PR #181195). -/
theorem OMA.MO80550.all_singletons : OMA.R_mo_80550_R1.H1 := by
  apply OMA.R_mo_80550_R1_H1_R1.main finite_singletons
  intro w hw i r t s hwidth _ hir
  dsimp only
  intro _ hb _
  exact OMA.MO80550.valuation_range w i r t s (by omega) hwidth hir hb

theorem OMA.solution : OMA.R_mo_80550_R1_H1_R1.H1 := finite_singletons
