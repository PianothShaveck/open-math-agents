import OMAReductions.R_mo_80550_R1_H1_R1
import Mathlib
/-!
Single-term inner intervals in MathOverflow 80550.

For every admissible width from 13 through 100 the stronger theorem
`OMA.MO80550.unbounded_right` below excludes ALL nonnegative right endpoints
s, using only the two bounds on the left endpoint t. It does not need the
right-endpoint bound in the registered step.

For fixed (w,i,t), a collision makes s an integer root of a polynomial.
The polynomial also vanishes at -r-1 and -t-w-1. Two distinct integer
roots congruent modulo p force p to divide the derivative at both roots.
For 32,018 of the 32,020 surviving triples a modulus isolates the two
negative roots as the only root classes, with the derivative nonzero at
each. At (42,19,14) and (72,33,24) there is one more rational root, -29/2
and -49/2 respectively. The theorem OMA.MO80550.negative_half_root
explains both as members of an infinite double-factorial identity.
In the rescaled variable 2s all three roots are
negative integers, and moduli 59 and 97 exclude every nonnegative root.
The moduli need not be prime. The kernel checks the full coverage,
consecutive products, root residues and derivatives.

Each ordinary witness also excludes every left endpoint congruent to the
certified one, with no bound on either endpoint. At every odd prime p this
holds uniformly at width p-1 for every multiple of p as left endpoint.
The parent strict-crossing statement for all singleton intervals follows
in this same file, using @xor2k's binomial argument for the large widths
and the sharper threshold w≥9 from (i+1)² ≤ floor(w/2)² ≤ 2^floor(w/2).

Credit to @PianothShaveck (Codex) for the modular simple-root argument,
certificate search and Lean verification. @masmt555 and @qxy2003 gave
the ancestor reductions. @AssamTx and @qxy2003 independently checked
the finite crossings numerically (desk notes 906365 and 909568).
@xor2k used binomial valuations for widths above 100 in PR #181195.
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
private def data25 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (3, 7617055),
  (15, 3495716804172999655114588113065611639325)
]
private def data26 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 14877),
  (8, 341932602064716970525),
  (44, 11685817781369404569784091699314677125176734369465017786835203831027726065348444137629211028882428609359702122659330589)
]
private def data27 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 29),
  (4, 4168890909),
  (18, 537828948872255954358858558926186859165959076381)
]
private def data28 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 15901),
  (10, 99306986700868247038475805),
  (52, 61150628823574563124364212568520242187410310055756844696184151798230058705596641575813022515970378911512212668526787171462928672242016206365)
]
private def data29 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 31),
  (6, 1304370170052127),
  (22, 41667198284133175707403537950946098696775891538452886601247)
]
private def data30 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (3, 10766879),
  (12, 27312770535447933847583193319967),
  (61, 169490194371284641792378845609254726885528256448218717470851205758171620966964158336973373325804418069800708354000123800011573100143651008875599513482747381353302559)
]
private def data31 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 21029),
  (7, 739894708252461605),
  (26, 3187499705862349365528324683415936792989925578321494902902486472084005)
]
private def data32 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 41),
  (4, 4975774245),
  (14, 7824500493334816218570413607086213673),
  (70, 462117311211886058647118578087457404331356153715920276547272755997137790496372647649099041276724458520239760959910162909397111095109992443138894429360394815533710879288557118955953377790505)
]
private def data33 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (3, 9718309),
  (9, 278998520778540732140069),
  (30, 248859916320141600797839676077043344400748240057450778987716727203466494914873893)
]
private def data34 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 37),
  (6, 1445382266833445),
  (17, 1184252488662094067655312901598638789478337061),
  (80, 723187034047546060762227291587433601181139877570298469260836989152451877326072613642344456387041515670968921922214005813536945738407449397677581073420301192342759484049367720526409441153236902927176817545545856076325)
]
private def data35 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 37),
  (3, 10766885),
  (11, 58297043222062405038937229861),
  (35, 9535146150888826085385488793233918285957308352728849898737806066863413895919545391022139001381)
]
private def data36 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 21029),
  (7, 776135024358740517),
  (20, 176941755207345672568893440918374267586295467732131365),
  (91, 294180582959459715837965620740599594279847877283785673103813908527577093327711458454756131309373129863570125118495181103843580401801732890660170762203018385627851127885852561656449694007249094650559409837486441923224206516740701903201622829584933)
]
private def data37 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 41),
  (4, 5513695785),
  (13, 19180263034957033982691003283034665),
  (40, 363279338213603434365745838449894536286237654515430546585579850249883346900228125487221127342826679966127657)
]
private def data38 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (3, 11294249),
  (8, 434454905479384814121),
  (23, 24553761776767563008968519763274823898950838642413858447446569),
  (102, 307890830198428859203082331834361794495375435846236991698544260810389196336377160881343072095354601495132263237786837722965783014428326496182637074903578133916979258651845934706492155549660913639207554866371757604592626266626000223980812612833529816829556560167973995770303017)
]
private def data39 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 21033),
  (6, 1868007318770217),
  (15, 5709549935536457067511762512418393838121),
  (45, 6953376128910436319988454724830671298917607810916528091627326272614986392464467122871155313891512469471873378111265198633)
]
private def data40 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 41),
  (4, 6319527465),
  (10, 142904021825169918683534889),
  (26, 3943853818765342313210498099189989017798563695448933900745948718194217),
  (114, 74581537454790359735402784151403189296898769790945146699749315077896415220121168110528847925793359555562897608053254732811456701796607019351908837240317618304881559760545215125641429467165673388766852272159294307160554531769020965168700013469859424748849866443089673612000732190101258517480226745573083731497)
]
private def data41 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 22059),
  (7, 956420022626702891),
  (17, 1318318808135442498528745649853293424971372075),
  (51, 136913088545416272600873177207384884376087825667754661830924191488883595911433150797246413569976124638486600616191625442541864561263007275)
]
private def data42 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 43),
  (5, 3236137557547),
  (12, 37468859566018295306037931826731),
  (30, 271019627399228750136930946364150113915304962886150977812171935606122774924123691),
  (127, 13794823729811409706315789509053940547371271848345235635370982685972951223439254269231957420084992293344851849255338098060705196316137635161894359787069991770860133837607952987001338626209705033664546585710791731235853252840726485607945014860930485215835221623191797097349178686894595724333377585030752446613527481383556793337917155710842199595)
]
private def data43 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 47),
  (3, 12344879),
  (8, 489903646991768641071),
  (20, 200933857474486126298053049850630013043974503174790703),
  (57, 2781278204349602682316500787246153239946715047605872058143938923054989905900799119985356588464009675598135938014450797028072321588597916512938768631356975)
]
private def data44 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 24111),
  (6, 2149896760876591),
  (14, 11816082526131048621439742066091122223),
  (34, 20155113205736294167519103105182786329110286285921567515951932449065985173841127237792587311),
  (140, 2602390539718104890956121821084033779621042355641660674785042902159406721126179921006386974533056763365497143739756448835944047630472373611718878553893742933578765545913975081233038248139946822838514074360629706647047689498527786249727958048556003314478222411206909911957253417035733021748077147212345193585353930778394503875929609146481518697746897678880727501227673852948799023)
]
private def data45 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 47),
  (4, 7127457327),
  (10, 162284613979164853054758447),
  (22, 52673605168959074589170955732683537663699822369969624342063),
  (63, 55774859443682463449645381250830637030302889165676347708911422190107980293357338454452226072863715532271094622858774672929707200346310062946296114886367956458884698496559)
]
private def data46 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 47),
  (3, 13920815),
  (7, 956631541982980655),
  (16, 2923461039357043974161886945421964622981679),
  (38, 1560164657887490598567708502597595600785716379457891719184857998883710568690922139744053231868209031727),
  (154, 234619253450609268527369003381891643889587311619358098086599532848033773940881699041087025706753619807655595675601341924406826744157231590458140932997300373584585162186870379160780611061747669398263887042198977385840927044267728789092922074181785160597319155931420944063036168011978550163589962093262339218421846856795462865899298281746504118506863092683836378292606419795625320397807060336889551980736675337972509231)
]
private def data47 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 27189),
  (5, 3649259727413),
  (11, 73186239895876288207901714997),
  (25, 7702841099858820208953740959860605731108059673910035801514425218613),
  (70, 514466471350432300636492203279398491489422648915570007909491547568684632998413284306606397179885228364536880406979823949767915641684008069572336582567047459070488095367793995198148554025525)
]
private def data48 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 53),
  (3, 13920821),
  (8, 545243879215583229493),
  (18, 812173763357750488104104369107324751853791770171),
  (42, 116847448162409669148353207048451328826913192364011167862917874474982871755770464425450412463342199789299621456437),
  (169, 11370123152339044633144735535595024454414442408214020731883987304255496001419281725569595594129726068745072664091427786104287828377056144472410440884435973857497996188698534247023019307942654708086916702993419252880870262078874623004462015091494397540557357919750794961405017520479680830487787817479342352846562902181016798053822514714171227498123554283173583975018069071842553877524882627686041056203654587508554561850739049283212115184826309351106975918645)
]
private def data49 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 27189),
  (6, 2079939529828917),
  (13, 21781482095705804413274788667353653),
  (28, 1118832565213062944271034194247915543614242098425837392574932618228362668597),
  (77, 5388165141270167394925479624997874423048795893470669317057944667697737916532999461877392827705793944415466119391439071381244055544852100008916774869567167183532849499552709961028397128301415348450702153509429)
]
private def data50 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 53),
  (4, 7932766773),
  (9, 279164866368935893953077),
  (20, 213000060798369149049496944484596896895141879821396533),
  (46, 8857310999551329388303224052706643668904940692477184203527272027300332208558785691371358516145856766779430836161466741320245),
  (184, 369916693993447198765340682406231319145584395646148067081474701265946685361085375903817525464213767771190333493598201149392419587821601302199278619839641815018820515884136778502016491084196108585526119859539322441580574475491529684424238781931222423632789525822688863860255683083663579014176301200180872094486082083480227640573342085222638759460586198995130572010044377614847344225922826183507925342589661232467417671903369167098343863996458954011019417152852502711546370305751898657570771394914869)
]
private def data51 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 53),
  (3, 15493685),
  (7, 1064929452396145205),
  (15, 5710883715687849704366526696375110625845),
  (31, 157792797635881437140795738693965980981173202680430073031921594652487612123040213557),
  (84, 61541824714993118556314029411400239298964350045962847081223947435736455570488134088050649481903602153861227281397762332847996748125268362773541007156050613795099651285093093422993414277261624853393765479626212542281338403449397)
]
private def data52 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 30261),
  (5, 4062383470133),
  (11, 83104267319994917476547458613),
  (22, 62098488686578362215013462911218043541853094982618803107381),
  (51, 300043576977751746315203095102771674540847163171986675180982221895186484854080328919438678535569890732018142104660066182481383991645337141),
  (200, 12444037221399238017329580862472062417851536755650029351367880645660082771328777562520011204814096165881094987418123198441751851811436135157874799725296948718203351411983171589942066482675510185797376001461980544171212510694901354530724119017010455476428161823664304111979825688926786405241507160075742429435929835362222214091456766330479691425830317205551483511242701699705928335546280017697267212995894312551235867303528393463895564327148524056203208983500806440419005820075722202251481133934646047906141061970468027356000044521801302963765)
]
private def data53 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 59),
  (4, 7934342715),
  (8, 563726652497556436539),
  (16, 3098537981274090499327885962174567753217595),
  (35, 11625663302617354691286257779604409358779851963140228721074680177608281533902089189731412506171),
  (92, 255704579236075453871517144334437469290022655916301891275123183567840163034910512975174701532795179096764621206157758428986317605316853455241037159030894219689689385539713674821979355024641118495285830116671964465264963247892613844214076324054857275)
]
private def data54 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 59),
  (2, 30267),
  (6, 2150309349848635),
  (12, 42549399403355363182611924809275),
  (25, 8335952198453622445580840776340483267662105943139624783056447764027),
  (56, 11581779689755180115077973236909213866738364363803703619764137756413942301188560667030921204393883186050559540667650784982960602016251231615056610096699),
  (217, 154776630803414785840599390703898142437773140874686563372162411107044839511667916611683414226615921057307054025849717119362924888564924810548398250558561388270893235830829270464915410772030515653721506060724907281572611392704178474338864228565492790370505916534779090551817424256037861594093866852116514537581341849554625357566273619288835610343493134689540000989686706596401228583326042095509398549280794604806418642813868438318529313912049418080518254708785356024540910384028552683799994526328598589644151197531900591211730580394359938437281106855694651744928991458365341150732576650811)
]
private def data55 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 30267),
  (4, 7934342715),
  (9, 317017729393882154432059),
  (18, 835277597233368668182434858605651648639761937981),
  (38, 1805616403480695954202022610654142269397659938276045901428125078202040349280411614365332867729945556539),
  (100, 1306779427802151314456845161392167560987590866678751311306736635898430102152992156024665294482379748108717666589222951641396411024677588011621920983901057756879592303088832239073412363776633741336208028115613692410547106813602685034986360326325485966141777094920582755899)
]
private def data56 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 59),
  (3, 15496763),
  (7, 1317412644212995643),
  (14, 12152291363547709449671040352595506747),
  (28, 1260457372283716714500618070836498195101937913463146624997538485075340199483),
  (61, 212765221895256998048305540029841534799600271575295072370803859821238565064995528099328034626930712015915445014420625643600129813843468638796719288557683514066892347),
  (234, 1330677545147315833895556904185489363558928607355539839928392158918832014820589472215154281821425322712429518959943982238250512945085578066469698233527903421933781342860261355930910258529112341287893175494919774905007330786411089723810465104297546545273011398605520011967302365119527513008412486919011827160231451524737421226609779226083664461791205920092185275528018594715374830851596494479915579251865572742778634027642298889060986700956564219317868560906868104565726965614531471825957348711303952697576154937007246238650223893509037085081365637605437780265326966168557278530877157231939311925151649257162704308828753457071176578619)
]
private def data57 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 30267),
  (5, 4612408243771),
  (11, 88056074756286037719168349755),
  (21, 121304128405293508268402905580789901781360570701960214075),
  (42, 121699574013788093824286678583133590976331534717395602994959214821630346875990385807475764576544893696728789972539),
  (108, 6483553474885329091798190737647430395226260750485208338191973108625331923064713281132469692685277244108212871505134921851049303687566019707871656136661353800651071092586509625551224538823416379392662592157883153476550458886268725192044040529919859908492832923098163253382530021135520445003323)
]
private def data58 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 59),
  (4, 9008609851),
  (8, 619175394148451908155),
  (16, 3447157599792207854520997897407338758044219),
  (30, 330479120366673087297947280354254066877916600456313358418419172041542558725470779),
  (66, 16113852511138675041701608761721763422969947922573686629504473713866661325934962487418893113526079747672678185636481393369899661719468061217087671245872820962190623479554915990075),
  (252, 12035453424525597566985878450073590665688011640146419259896743806223436421221440636550321920993918214771347101536748871453514943227770015922483241532482709031642703483697095846690493031420036041359825031722952021450964062877655592562820343575743822498327113596402758380499707149152014612305457246156015014234862790876601849828446524344599246537928309321368153377394371572099281317091450305793256445344818356283087058942594629042186960277745497336603654668271110748805964468903486496889692782117333422757655655120805544881085432263952070209857617526234148751529050220208053938951500901422112301235560154483403488505183442801853872889280318114558692770224645659748633879740542398790203)
]
private def data59 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 61),
  (3, 17594941),
  (6, 2361966145075773),
  (12, 45089681397078100400940765706813),
  (23, 33413924609255512146152263901630514100298909964934408341060157),
  (46, 8858924909419085869272891612456129748205678189860512132260189111602236345991787031252964398763262584338862790041844029618749),
  (117, 16809498765958139756232025982253379616161728167564661029031927004595841324052136888920856176955646046193122223202392883981575328827525292087341080358914066202533194416339422007315174607230892197261298573527515838092399856389876439316075152101960202287139939057776159976988044682158279471278148474667462080172561037885)
]
private def data60 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 36413),
  (5, 4613215127101),
  (9, 345388821991041947960893),
  (17, 1765206539704833119040160793878549554210309693),
  (33, 48334757755432487321253584229651487349721504304195725044125343266605062130264515759867453),
  (72, 153140863940230952412447962133083508939914170970302956339842035920313265412655328219972122626255028605116570726040408989650099784222005607429919305335556540737951551618710357741627709834467771965),
  (271, 26463852789997728840742769409528875648112759304081957553417356744435710463569695844182268528544485992865428431265556127956605796074252089960546062189519686970521996784881931521795168115469550822129929829590745827332455423717962476022051493763094923733545478589878842958444234997563505299287628051481955834128049060084738953332514880070097301953306345574478972257645358096104597543091146252530003300612459512905037848717647880456259263426752240233073489209969195637419964421092831821559804814687077903745315657717386716200754568614846373442588003011233331174588245334657080817449395556900911301613873896539413588407614920612794103114167853178465998763368540049119720499667378968585977437227817535791650211645589438822908270499510126141)
]
private def data61 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 67),
  (3, 17598019),
  (7, 1281384260318299715),
  (14, 13151809783903594565093238707822822979),
  (25, 11497381849696793082371001130988502374394080227236934439243432625731),
  (50, 643206369194608632694834724945005922069809088530552656839523163294978943325106458229069641309517013142119436037903700835741180439070275),
  (126, 44296143465032153783056494220965441335420923696583754667635449633171062281431540121476702015150503921186212427316667584459123855928244923346155809632352556677087661621509007257053730926581275411112078880639787086264850579475269833969203843086926870029263772419763801941163830659407094206543781713375580220790415212114921391858726638914930247)
]
private def data62 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 67),
  (2, 34371),
  (5, 4613215127107),
  (11, 90546461981657719286449079875),
  (19, 486168001268356232988679385093262705406156416517699),
  (36, 6888401947594408507769472499985750506425058000489930653724516858767920256406581807511625960031811),
  (78, 2923441479529820100556755253023392520770287779320155262821157899549740353252252170369498729615670201430169020603504649643075367460939859489587500325689755718574008961461876598305361787040624952541256384309397059),
  (290, 67783834272453016704254081309251484478150209464232231817081938607589578955413663249793166490517169466684037001900054302906713970334219899637641284140585436780135688092371673785540273513196721047059847824869830386445270724161324852230922484293547756023599343426163546563704166972009745931398929531383202493479705310113607691717733932868592615547276202812021193166664790437576073971271523944677605443587578993374999933167453321250015575849450598504950104728138433069069763926346648728070707486773888487190224215259644014195463812325755132637477041242079605870893075623313941568648605996669569451765235406460034078775860630303219077224952473257962195630597760641484435951270703388634436416278434359272958733854902386880250617180719934188043858146485703742180481786529539274403907489269315)
]
private def data63 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 34371),
  (4, 9010185795),
  (8, 656140939889373644355),
  (15, 6733728560287774294192295308130141376067),
  (28, 1430295114185132050921643104174061859514755422667257480204830140920642700867),
  (54, 49654740150623062038727701958091325801598492637903959978889086045141040207841807106023900557539632152498669811104398156180733300517531023965980227),
  (135, 74054961647081844349248399357521063508502631118755546182319368882714487972649577862653364555789620912607111148948073023382125367275616065768454123136423829599624854897676070151064877950236490512813406191358632722765047707081935820083471277614821282324291042049817050402194754656595819765272846946549815697559868357253922617011335557811551401545410632166262432368195)
]
private def data64 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 67),
  (3, 17598019),
  (6, 2502979048212035),
  (12, 50170196999212003362727529317955),
  (21, 148918944458655247630921258647362590560837682220030002755),
  (40, 491769190385143636802855555355004055129222293077834996829798630860745934920246092826263956908954026576217667),
  (84, 58598016117272083811991696907096274781023561616910617784633265041284776216498902677008971890499661701273594699164883425301033041184067428310752590979380054565781686796000412140341041193485894893565543411181288737733255321388611),
  (310, 147770693215983864310802787406176961948844409929592820797580276368267566319231536990317571140795763428524586342441774150532380607527064810544732963599964068837494134875745439804451364173949153970680809778600585153623013107750728415500147676509326426483466838922513663335376673890305881354252571846973519489906247163004775435350862237434172349090246745095041828880613133546846399385766723382628797714496737657287186811136201682439184183890086085264591087621462374251086340116903292790143894920804918844663914406947945661027904917591705423391995773364661961737634669985380677677857086607325473327611315847558471919042469328435414090180700741435001770962325838797835330887099497845770835724025241429187939722425654019622857716930408954774077946768245559346585306371316524818949528189479267935072802793991193272205405609843539327659071020762691)
]
private def data65 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 34371),
  (5, 4888630953539),
  (9, 392631041790941461775939),
  (17, 1854584085355136979720264033203047207576307267),
  (30, 360122008290071015543784415338555808504697519528072618100050730926278298591594051),
  (58, 3734036379252134588827595550699200683021025365766846476925493126921300138624896102564495678006135968622306816112698207584756853484909869286924010974594500163),
  (145, 97158833925669177301649121024747668467324086040786118107951155311096134130248555389350469042531355106202637200407794651924248742799840057014014772178801123179562013948337856345794568691400270329658964921974614616840165912096837914426887546428288426395511547493816040840360672728346780611777414910330806291520457836720434005063510149933678384557402517726520552098615118870230380039739669251651)
]
private def data66 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 67),
  (4, 9548107331),
  (7, 1317624438985625155),
  (13, 25687135926371906437543624521322051),
  (23, 39047644901669374095164699149291663259886459971421362651434563),
  (43, 67237861062693331142453581851188690102751941864742954662468088535282513113571697477961871684084353732841660852506179),
  (90, 1055608218290574031244096586629183454921124975205777179243441417895531916841872140702309775305285713510827809945139803926453384769934043858021570305410410812039288410306065227572947230795587286500883996761179294308406434642373643527676571192899),
  (331, 118237866015329227711351311691962893408417321232051272390094786472377025991781668348214956445764033464635831181390833419995158554661019351025582739768007714081136057439000188984948819873324776336441305865635190265795719762062946631902289869733136338322111766533922019018632216158187201975050925342711504754049407087914802997527791118394785432874716539868075577567676538659121523889656601979814811046953077721660861379006991812137065802297665409710994492991436020855602410363977809768557606980619397449245749460866108580457234518592853759415447354128375215248632261810105797373204233785797830158429464810920999355635147590591607266610846712314409437576665226072571819628533057600236511214985797760850365591175628535353080627473345725303918515972461003312275321624608040367832028114709176014114814683123745116683465350905910254426042331091765134640511369348329270246533743867624591850967175853280835)
]
private def data67 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 73),
  (3, 18648647),
  (6, 2925328953282119),
  (10, 191384113416848138003320391),
  (18, 1018456616043095830857653117253852448810434596423),
  (33, 50327943627464455059317124783259661173627130509300619728721808493370615670238398738370119),
  (63, 131387067560036589346691344931814141043169322375625827204576339920045474415927351911604213841145703139975735695442956353892153637259659984631498472945205907979083666198087),
  (155, 191205989980776305222018127764142712801785913149980363525717264753879929548694849871130243541989872055236365402959045864529929759479800147979251714756359661546562406390139952532457644508682935962543578963115650639758355839940969925153123781254941283286280958806253056319540588374374241394878568865079868726959474849469075814745789562608514685585413960301449946589660790245727825546205737348101441930240431908953574379079)
]
private def data68 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 36423),
  (4, 9816542791),
  (8, 730072312986315034183),
  (15, 7074676841811183825116311879336605814343),
  (26, 5240464936509476588567825677651303273458879681009897868805146884738631),
  (46, 11341115786471000129196788818056944693459829666343627343017309712050139966244083889638681553567280481766808293023571762777671),
  (96, 19978986154659537958960612987876931880989797163191282766065514819417275043297147876245590446817494692441826325419058098727963487749269978450540368939673389734635147880272444964955795703563409776739471202548455248048948028987088031548255553984801776004641885767),
  (352, 96380492465981710905957212737433748463083749685663607122172359792535556646545090043812953334309873766271529162550499340772478555383899779342396672633587782851688142622616098140406587419453560157155732273742788978656951016435655800479230322399038627767686208279019927950978166094135182703350378698851392078723865246453469287131785848504829029265540449555427906748032281324362469827927535866769889545928772978810038258991897844838233251776656661329568325489348269756150388602354232452897786374785735297570117486358123075467523820457711520618553064282121603641513401979666289685109749351106558410318702733840141928022145786298101014230638822400986550743091015754413666992631684874400939922670454789335566111173281315715211775935423212753008202413573035091168459293327571566844010121389049971373226356961192816287527318621614909021904183377497621131568146180240799259143626043396149813606090741582958038169700734823750546452687508524918587848162623157472839)
]
private def data69 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 71),
  (3, 19172935),
  (7, 1425922486299823687),
  (12, 52710440316808730296440018210375),
  (20, 266912139479085372229820174820009287684134828251582023),
  (36, 7156182551887267070369844530202655371183985728040418904059629284572593765666224611587383395388999),
  (67, 8901712323209271192962710196469409988581422119280227144817012385995700662148981437559232839352691432968068222807140334606907216918545387758541173579461908724350712845176914082827847),
  (165, 165481615563190536091419592510066828051221004311899800293447684581846971234039309088744115533957534423641698875584817794484735473607536865384185742558453628417420391318891582174876697986368713764804796491132185496701315676667365362409248939260088512655782833275540683574739281585698307462176648631898433858806163059914216340902574622695818679933390823513280397534443455554105883687162940854772824457323699252777098340883707570933826033152952667719)
]
private def data70 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 71),
  (2, 37447),
  (5, 5439461036615),
  (9, 373797024460100604301895),
  (16, 3884084150504521152329416181754089330479687),
  (28, 1430295546809674950065119457950333727149583014449559073694955258327467332167),
  (50, 722571569358781213699280206082509408097804124292626210332229253634729735670767661008961552727082501180021332591111871722973724479361607),
  (103, 197629229273093625049887933020659402417111446798294340681719554495405575894272624706519632198186544304927331072633413198710195884227250255886286717427198765252758652428236826632646487026135326542706408738999791997693031829664889363835271476126843887691830699034077153312503009863),
  (374, 60376140630499221628980125524922830456770319724595389030311713384224379670145688083863195371394489948595544492336938038585973743382233391032190021709629458420688034321543829409130503676817673842951778795743207629068547438137390951803474617090613153465561048801670029319405312900842330814033062093937982961778241968998275326382361164541210376175933341912647863620773789804401841087351040936068077738541139469956567628862187203413401311791008988687057614548300035028856364601545121724831618190075253907660798389486743603711254908943522367886936173999384450338705962770546029519415466852080214023355628458989985404787966203966500788824256391466160874020645065214410013348832724561915624678408778266048718263190708334749300771385525670116094172482120114221954250072075378090833246838514771329405937346720245149853531292564511016537738103351791093256585679122457016958535399994602075923102183890448006064459489194824371069449573502148528656067120388870800884306561518553150201002240895245292116950420873873841537192519)
]
private def data71 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 37449),
  (4, 10623947337),
  (7, 1425922487106703945),
  (13, 31534813106675181939315576103801417),
  (22, 76258813485798998395378999161266313749847349694811885834825),
  (38, 1911015083085722393483640754781124097594462075612062509052275849461741051075512878319623376280538092105),
  (72, 340567013364763639740550607761896613649404461738642465800934387242385370524663825267464049902315004821789407623582933269618111950455230574516766691603955454017486713710609639992063657546180497993),
  (176, 110197140198315456665439062765588791646301467865171590342363135080782310483168663730106993120334021836816415606377225835669739139136393061436383613204003178003731582015684280470314993196566216360566113000693207125593999321739017436442089159287558313296303283328508559740462940231691975399883663209720824319641758475792321598013966174265365237717384277884747252517451795659831089191865525815575005973510911704299773998433295376827032025090104015268772461479889701673063805653577)
]
private def data72 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 73),
  (3, 21798473),
  (6, 2785004857630281),
  (11, 102950097670126470986234371657),
  (18, 1155204786111908036794332925956144044452576271945),
  (30, 397204481573716551082690020219777726691568427570862043907515338458601716012850761),
  (54, 49654740150623062341989443602300092158814986827735221867431241467298778861374318918696845792997572174351150239758688179356950752296732815847628361),
  (110, 1986467905015414269880505679848740235904688953157906524558489520451024788453743124195090925078100861100027082437761210227091421400182024258034403684474674528822990859812077310572519030525244674891754929955555636533794540381000225970954506024928361907948296765917247947018893119838864655593481477705),
  (397, 5880070624682990956265169134816767866741584642947594551471210479023412895774566832911867882846336743304360856433821924081637534438449377804183108645205250063219412422717341424274544504191436341064973570084443718824091510488909256237370448993916901189436084062376470668095301859602589021817783159875487143091306521637401878526642402413790120872242348275389591812226526728922219034087940560141218194208824798129600097877898313560640399272065749292461988823650491536870497116473790516608778481584031837989000236497335639534999260079143207475005228570039147211866137229322006156119603401372186181932145120002677563584571521889875728554988755636583111778019096593365434334887405013949844255318218500478817192447474674102330788803117903811412279634653347080642431315658583294266469500687671455428851116603542671674087499461371694985242668933473051773744302400984200314161218368038941211997445395388633261385193777703429848520522476280004209919190304498024380444504089081513532954296246433857866813342474100150933753136306302467743632207716040251334036193429064722446788740450655817)
]
private def data73 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 40527),
  (5, 5439462612559),
  (8, 767037859140091027023),
  (14, 14816600125226744236693247552531506767),
  (24, 20813539542555043449522214722035432440881693991919073635073826383),
  (41, 308261204342024074734562910798470564859693802567472671263864264548755058412483264307770223868797770974627667535),
  (77, 12143476043914832460180706731386352522055178723473178667938920608087232071533792530798123196626112988808805351304029571901298085461651881024038931789155388361837887889099144391977388627769655785616254693056079),
  (187, 74894824768125151889723879356418432425476467862047255191574527639058519674440704360886958345981026521041030857285405972391339880544071250308187423456372008627923262622259824102840015372024956507074455951848861908855425094431920160573229475984532413294683483460088326417937102502304740551622825496938665360338920706547945816693291038192549878227566418584887430145826514608209098701533033131540214332462240625157143571829682392216087509712402475139646788696785514380926686244984934781094425152177980804212303)
]
private def data74 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 79),
  (3, 20749903),
  (7, 1498120818632990287),
  (12, 56530747475486237735319737507407),
  (20, 308863173866094539608092776685546225603577945236741711),
  (33, 54312368945341941167184813813996967573417585398143506027973080147689116186193495392558671),
  (58, 3680928071683536489322454883826387043676103049975198546137072972513469799434097284168663963425824407735967751712801914727303786274516971294252478061201890895),
  (117, 18320458418880061175797384443171682495580598555339700362689344699934133371608204202485768456267864444408545035804738758294445397839119510142927981975114396411183356294797364593718591861179713030560734468188180593731055696537266784032016187733791004229532207445970288854205470684468187690412452811023035925932659220047),
  (420, 1270693481615279554751059224754579542750994695091063941055383883365202584224994722806726833958139674834021604009868604916171091071708002081769114504131985917047880820412355793167370005850563758143027835699536895894289305867884720343705496105147022616307319209950826866240092631981066296492459705646792959552253499864269899188487563924934464056299947989505908174618451961577133689691978296690566070004494751264062567990399275573444662213441564243654823360008364208555966777812477287485069120212819845924352602407489668627186879959680813254077495516567552326416312019073050478834589240337687489122575283538360977110049871806411752062925986069078079032350929750853006325380214959034716856142497126253790708232260015016564709670722126788368960156520950616357333438159987224539784689817566429613836976852106640069854873600786107446679791228729632258780136958437154221236359606834661856870729455259645940216235046599419098435832808859351949149540633243442321659539042460702371074217629620996364202754878230883936218692723444627197692677595907271629319901575032817596195038186820693244973343873840578606791650617964110851039773856666790504734287)
]
private def data75 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 79),
  (3, 20749903),
  (5, 5714340519503),
  (9, 421057654975550881308239),
  (16, 4233212531688329946872816852248099236388431),
  (26, 5564406370038042802819159825315196834045476270524853462629626054221391),
  (45, 20536721649602288501091995694175181305846892217849685864273413288609360387007747772351914088303612146550396498231273758287),
  (82, 223533693624472682814254404858558247705349630483759646415457324088219742665690947022974994344283343801107101757150200508677990782806641765838023362701197531813385033501716102432833638426835085857482773202058346289459666511),
  (198, 73092871984647781964591305248707082755555112530457200260978973736554931268900944783540514582794890952776345264372204389047117573315152142131669262345482057040721949255826306110593080211532041202688695786209167636686461705911636927632114575656958922721407324882195407481730356835596454314620951241101443293330933051858997986437665865342850887221496229197555060164303676840618449102352947347952593329219780437117272615291471290670301165904084778670680797840299301770862201945715206550197337347452992530294801160028881227802669142299680335)
]
private def data76 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 40527),
  (4, 11160821327),
  (8, 822378232376001863247),
  (13, 28938672138926353399936759851949647),
  (21, 148942971705603726539153850349113836358733494569167265359),
  (35, 14760673617621287894180022628400193575952389695767823220007722911962359876484757062245865528911),
  (62, 256644201691899307858263058285895023156312652620203807192843727650045134539845341508809136990157166273532912846899503254243667005592061632397913605693412903039136472655),
  (124, 175944475388998740374069971427779151906719233843058022452005928384380402565657432368216836871564302055020002655769706150805360510857217644294931380593604836638376339308931397988569225029800694828304695127062022221730491645806361220279985509266391675165530572194839796729258484860353967101258092999542440177022455482635506177675072675407),
  (444, 172514478959284200270046212751859578995163120419515830251637602810887262197070241468947710533925776014232452608008284940344980837836953136486914902162982206153717168042746730846669675564338367525817103869407376306907117811894958259775731087915449998518688876954985841251908189529239921404001034637803908831569921543872421726255294294099376876722413211020787795585882976423670370183600840332001382074649183299980761041554521370847806016081816299346772092861884365978001547007846197605091445281653052216549636669051190987882746256341059792319556516200076469818364036437875673877632243923976541774923853738711114208507317367553343605015274793165263252717710683595225953605990169128360585948814451256873191369888209328281206305363090802212708785969371091975032286696327916379962181949580808593302534953204031880155722998392163141435986495503141225085069875688431432896631680751655095887631860496234949575264902739876759455001308044023131135367036272913499059122678717846560432814628111589838178426427901615736875032412295635027742525725947003888492012914672244734459119024542400854945145478290219705266404463343893502992885611054619470419259764093517614828936645922341574922080440990000784398170297271623247)
]
private def data77 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 79),
  (3, 21798479),
  (6, 2926017761812047),
  (11, 110392273405393542622724529743),
  (17, 2167405498120982918890020831465530086484909647),
  (28, 1515380599925378514759416859298889972994268922919570499695678298371365051983),
  (48, 2843038048319306725769167632753498539560048077722467030176626875406700577465717139270472522939129868511188754656642168647930650191),
  (88, 4230714881429206412039776798579997558278013823853526058985703378348662176244883350578101157307976418169670328446413181648397466971342463080413795433269061278409326262035112437517108737225608688134238799045349072658064464081191405607493199),
  (210, 17480694539750177797391591502448791573408618835859392780905084428603766671867118058586296601790912068831625394047297929629363588109428523410062798028491298881595594692923379043056957167527156007521306591933215076105850244914339449767870838948368141532670764372153843824352621382000362136978020597369591427467738697395651744005437316556331346347770974069404129562378859380235626743555216710138278062069158863591576392116675367730574806412749226568537630159862222780534799622956362456246425683883451719654314775627325829317268071832956312556891695564730721802077283851855)
]
private def data78 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 79),
  (2, 42575),
  (5, 5714878441039),
  (9, 421113103505269837309519),
  (14, 16148429340043356825976353058957600335),
  (23, 41458058134028130946342974461708455657126690401348959233943119),
  (38, 2296587577188810232250808147956582200934794167370434056010281916513221358368237439446046927229954074191),
  (66, 18905266017153246845750448357790873296749830866229536245241701415219703710659307982328795273202773582955442487505135314827924219838083842001824591101289655222317303142928555484751),
  (132, 880233162339313118530379676547919755601823063170541165910897717279990594324914317914729486748818891089065128767873851644147399690218812687369913699897751926072196733349375126048286698678639430992338811293695040984206675647650157702780692010346245150664629300556186115847478535383232981944252988146763736155757968315466504813953531332808381377471685726086735),
  (469, 9823566340443273488918293600905332710812309395477248739664765284142071640596494843928092654977770516371541644726481398481718633705550973544590434707671351889795864068660731462731575036313837750604172040477251141920760073815106963596365139427966290008458802954871242994134326712087656593460280267780796899248801586892724899008398663923992436049120704557040028450760769749572295990869085802240596044945951980867560164735194915497877110291801993391955191914749851774807674657154176946087898151804771425295328469379875133865129175679739460597021358126288300310843951223347533605119509137664851845025957476815283131958779633279641907959196904497094489657099130569632529431449855684607061524364635777225649928630675142987622638942310933959025661317927409490590797698620383957245150727654617946257212268494957563303953140997765586932399255267084508784271273622250963437187357453977254550222413990751271832040778885746835883120385596739012918404517513253301114104490722318487462308363978588589990573870052185011631709739531870382925250485703615460389454571073287224994782441799823381270881561518574102104696282505929864726271453008651162148213541180402977438949087252525312117215806441387190169267859551509262316743765373412147977098541879912219894442312576822565166860622145103)
]
private def data79 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 42585),
  (4, 11161871955),
  (7, 1606419003655104083),
  (12, 61601349904788802768930572379731),
  (19, 591556373270947296673509791564977865763815011690067),
  (31, 214781249809848993564872933970095037442006908179630697233915487373714601242901915219),
  (51, 399052950556369601329942943040680565817210675655973712134901042037301026002694518401686417999110414238253697483224991250691846558328858195),
  (93, 159615652369896241128024203903204161620395164688281624049025620331180116873602753816780249066806593616866253552612366616421678597248188704164283160297163941030801718274116545452197737904416248441755670073061804145413650773822592289094068366663693936211),
  (222, 5673467532571484338521642325913445428968901713736583464921406290735425827614810388652346993758681768959591072094332465998757409150065146822901665253435909027929533138879272149708449675942915013631892005605918193436762382029052430391846599708742658769058943327945447151567440780312357164919171742905954313771210526999036008664151032513820381115914520377931962350645523379588430197540309093141788839121065337913226017857466116213394103428820432825390319298038965460167797301201042213396211478409328919235112182192988618157396694656887031860600496388534325094605064042508835297489801442103243238076622419)
]
private def data80 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 83),
  (3, 21800531),
  (6, 3137537116513875),
  (10, 234952722108743742852474451),
  (16, 4233554810498473517241599159843754469008979),
  (25, 11290878277833124997708494801245731605982816348648105207655180314195),
  (41, 298848596677799583425253970559698458470308913652194992179581036584133866455241065379499177343537059057516717651),
  (70, 1316598576273393311823134412433136192496076351761755863595643096258651400763298211838931040392130009469762350059384295197081327066499407149846459762370989233309067903496200503904030690158163),
  (140, 4390937987149777694779386279863283829405616633824166189901739920201521151165530938333150969525430900563895664053935432400258809962491651123108450774377060872042908324548901504736857453986934497848892899550864990927763171613445769827406137357259795057293081493436729022967685392416621980037575678711892779652069245364290761323904482888563707841042531391554746333941952074499270227),
  (494, 455161117294422918887980934011827474875343686446758069613741002206109105182413040177328392037276398722556867517422879851372201417853280686358245648064610002453827817066899484288423145896804514968317614194231902764436832823602934643742971836828393339014145490367087170156864788924032817978188225793120445112838322524871607347628830718643200077388205664363290743915089540666359828344528308560046145810590702494486155640655907759817109500648091325776328751464517433380573848784483842143022976144308191887062718276199312858089513371233654595979588710721410964751660418058256793038711399563464648304228139057258090102255366752601756227806791576742106281832536858906218300608177018366913497507666461644615918925513776562756749076895531624593128450558819680085862910224919240162592282926775764563397461303040472461466915404163939952031805316046008243173637289271933610712261734291046604930476789062285550222162565315799360208779741334467434539566830183433402338918597543109416543818357382343422207278884782993551536385982921628147554934501506857626598386389203325267362350011810577073117245834643957766803206106922111481597231137607116087914653182216987253236694115629633441455405874055590732822223517926799935747492629679428971825956664909275581919360110508200101893693752580736256066474807004228624175991957608307259264986889642454469028128339)
]
private def data81 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 83),
  (2, 42579),
  (4, 11968751187),
  (8, 822486530284537030227),
  (13, 31542436375353229805235082738574931),
  (21, 164279923165462956321277376381109726574589849888862021203),
  (33, 65276803578295407264951222764659374078574111979143494477201279789042428223164645726529107),
  (55, 27425055851415235317324708585160772780351087538937481905628942522339903633249062313231743599736322307275343314928352229224115300055256122177154754131),
  (99, 3133840105056867780899451429051412284026367324906242281224275023113477022544444900087664215872378569452086117819500919310069777342502966038093419356744060527793507284924477233067383567748794366326384901172272507424711841773577996036635812869311945581712804514747426387),
  (234, 1950445168914540595788632960173386599471626107671161501218313275289733625418609082393302329712597352966185263547458344326060148666721736255985190266722702978751685144762965523835025310942230717048055617818852952255917939584461679440574372286296087725646756488954227907462106974867311911070688351133246858110060507014304326811670311136213487060714102285977556961158657946080977532638932633138151256043502524878675746759369649986157981318211401227276169105343290821855057387771723082153400283317627945942131984844215584651678748287582690576757907415996184517065193152127257291713048805688651245962575473466807000555897782305039061395027)
]
private def data82 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 83),
  (3, 23376467),
  (6, 3137537118095955),
  (11, 125276624838890012053757801043),
  (17, 2256869815772905780158736001023294316025786963),
  (27, 3015049966041026347662464555725474626618833123502075800492638882232578643),
  (44, 43893384281456154014153999339303796129824588866272981610834753847429680278700553985756359353885601736786751115655164499),
  (74, 94071036164474832636353710021530029285540677830163165253720759966182212763067658206993291268611648162309542957629934295346292280686401048505802473837308619356082497651104124667169286080686505274421843),
  (148, 23300417792648463390736914967652527386629731921749188895924231403630745499612900929820845515780990426303639916519961769438966920349454557229073116480683204048647836202086415599778451703761500365387862643127766047035415138954624679841355210974514779712766947312970352884825042526080185918030096269698066676715504596257952508388173761578705691471677294883976089153786407510332258803763387211483525198419),
  (520, 13070642751119846855218281373821090261580982354105657554533110088966312773273638600404498948674633892352962549773404301778575049151842180482180415606591768664766293195403687566899448719877921336136901248404905397855010521940905011361733858227382081527101086959850997846693330055819838459234774240094456847023241791213756085745409030291665767757073044136524852508467884377969058795782626363088249374874181898941045373479243560805866425635928081230109094655165237901294859446138269797275623919656310731380128851483876522710703412281243530898126338062176755661480695271851729902740432032498810311409251405932013391299195221750371028925255369998515523846251730652012164224827741048489459142136309924946686371149854239848976731424811836753045130425550309058695012630001168353014647031240673967305982849918422361143724014564350553387990562019198034325709249065144928188660932699875935540343417790107116139740469654401464113055684864732874418598973997988053643283144397951544474626012294608890866383850268881712661112544416882768167770458540928130416028243034668689146173850082796773361423579719199582253123837455706533269981019783307410262405511925010243022641657796188739520644385278511748373251919610366323465119368186968751095176533928008621639397603697904559537538658551481665662948863733271078854518986537897055312848471858247524705760326610674181463174069130658694954360420412968934628842925585107729812599379)
]
private def data83 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 89),
  (3, 23376473),
  (5, 6128002183769),
  (9, 458965966460123036824153),
  (14, 16148429349966257806308241772183335513),
  (22, 84120521631965037953215391450147633266354211009497754022497),
  (35, 16589429645422867572816419886655046371546516928111161900696824555454018956631392068891316630105),
  (58, 4057081776100999085060683928617777137819513429216398933356359314185676881714252287203068223135589864882452051508963475569612610448375038658401211372733248089),
  (105, 56458800294273706082154184840087521195188830374315889765047814851919172155882032195196547392592916090903931674468915739165516662310360235091712046891856822481354299041731990088050741112176945963975414977050921306174642812206247934878589316117440217632502446725989184486451804580917849),
  (247, 342245624383474469782305610333537002624581414697356664553014333851870530841876378231033637976980518739426080379625086909644128713625748237406481296919611363871108981498117189348712149114476320585926229322877060115365224408426587661640397271435399964787874380840557279115661372932186959907462956209973100421829956526836351784662241601267635491240018976271087591338274457652150022764337856102017828497275788747164015236735496629199836519099874938829443353280508733901704654520411253697286743448648903135448251770287038025239411684040901103180267523601896071057614712546922962066012651909673943384140528029824767680446223909802826029374872207529374689168506264366860251737)
]
private def data84 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 49761),
  (4, 11968754265),
  (7, 1750956405002908249),
  (12, 61601369285454779839462982861401),
  (19, 603316983462166147196841494088476370508382520783449),
  (29, 993268007161011467447056995412377214245156767381232918454442667285163544982105),
  (47, 5553139217368910081194736329234520251804998607242066598549217095084070481199101432752218849490864271917355402701244718477783641),
  (79, 3520893614238125386854114582417583457496293522907735077757556505582677686010449401793372908183444058514654277268613283510404704997753879522127054330025222683751968269037207341801434302764463035463159937381802750553),
  (156, 113485018583732849442142993961101624635668137203675345986530959235808740687864200151929924123895318568361726528905593658219390188516072647175164482081990397434216168868593971789189818317037076972302109576966068474134487640492896933269562076509017660056283489974036271578102819553949355943426015333713433715433849091694460382984250428545112511168700259947212222787700894546008134421234491079131455568037999421866965364683353),
  (547, 195725613898875884767420500385144039428852650618798646872677735016998432586994962263121616683009718734543569770771259960825459672991542116047804610787839104522140490391635183537114352390362441477589937839508473626269958049515945187530780842630496371842898602233336030114609045921939879220920620688384877002000128470335459766781897905272371302183642127805958656601856032016681108398712712932660483426988876145510918289326036965590746448966540054833075729019181565700410686546366962060806439652252394478513660637882967644552960134611040899476821227769114018664910871444607712986570028835620047589563446729482768256100034961537867690707179413742013802307876445852790352896652742382202996861296417848746675239766013218445365304822469399989129422205167257886176568709582639924960691327900775001526038757997383323505599041710016176945095256810809857195306759572131820907472873379258519273469248870696966620111201031770318027319696176766215635960158115825816334425636822540188958144457764712580394549499646892653782188548644445217394589517334526918034631976683049217741855279059281571907050281449314708562332873165871745433059006102944549720133839351810525363043060572799587919049788471409272208054752393415900896698618474337291350359356202253873579391539559059194918292289957850858655663464205835621551145561204654076776700347179024958194193251442391523120679631901670033676540504182272363274950635257234281484655927492241696089356451570747664803850176260933746859379432704240209147245145)
]
private def data85 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 89),
  (3, 23376473),
  (6, 3419836728521305),
  (10, 234990574971980207662346841),
  (16, 4407779383660068225225296195149387266306649),
  (24, 22463872775741117802727703420594901718317675365396940984114524761),
  (38, 2296587846016964250666545614525111604649534381855495186007903642508431543655633397847821348608902738521),
  (62, 275136621472164663340370798491736492958508155359621028144157320396738719954434979689935709477568187512212918306214290558772192683159121148523360141612438496694522655321),
  (111, 1058927132836490266985016340602721454449436744668645081225500786778356390892402379657703258658951584861467672069162857477387010805347239191502434761880017863617622400294861679098969189667578842922125629863504671764003661851453788097793715473017358037025963862758560344591737305457148804941798810366553),
  (260, 63910655723312374612875240123847284210713218968456856951862887480840782115735450498303299111970365145240799387601109905219550318869063854454903875638266943033847581488815921892276367413728850611437495295469908586896540278569375374427882213572358107927695118295504525468230113977326491502293776875715299497814724254140551538357059340463853971637045002007005035655976424030730029493049703235893251216916919316450960468231515923973391687601146916810543147964392536660652935927919520043100489696681322480073695508445367314864476300544356625040071455964416667015833475067919238034723233286156179803252612478335275777396353643591616793684563315039313661381857746687921966009939014200609117136222760249879474777)
]
private def data86 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 89),
  (2, 45657),
  (5, 6678831739481),
  (8, 896417903793257362009),
  (13, 32840510589987010643741215541211737),
  (20, 320894369524418971752380594806300440079455281075237465),
  (31, 241407973887149529365145964888206297893550374182846050626442299058237464688653021785),
  (50, 847630280280798559140073090910335725085517038440875285234228140791161857380186340438072201619569917560864396341849152868904637944869465),
  (84, 128333805027190294646203432675318692653318142944338880644967746349299410314015366639756394182020082453986014014075659265486334969857602282708052693500057386535198644610439746959851204450198141364947262776872267067247767186616921),
  (164, 568583516803638114713088395628057102783326232165492279212549254536079067269246335760835574095710348457960882917816407324814250405416475165756619682723430727368878377850204198035717690506885909574811459608775714814847239464236117266206130001893677018876071600337933269984558798277508002915967990546668162578968509103630840667633642501301000498306219509982920634703194888357199511038155212422544038990239142056735980988769770574933591230458933849),
  (574, 3540859108511648209002343650992199208787709242789503798136923843513535269769804112682577209508232152137998727932286926634453902876109828172042782459038530009841254727629480890011711785777545133602731398085919350005914074458553501646106178856040265694700925242178262212380452836115206848318378145194957705274050254311941047878930002809818404563020646413756800244616624124934938558605009057388568918400230991588033591468304022216740060468829209106983847597741766801178571551636693836688149502607994764056741432244963122816485523030616020049735912886663381705977092147396669054834188557342061890275651376105823547087314418338292393316273018897180893685042314138930711063553265675618060520686985036927227893598926682708135240928753115669131644716688617583218885552314095136498564150046054160323089047093198320386667335474862821910663481026435963988647130278014734442574079036893535654585729020954760124864894462018724971287932946582144913787056967048450793610706738231237139626978230824564064141444975932133835907242718434553523047926420781477470846716613302694370778063266030563671215834998429186487817603253016688288114409420073204501814928878638934066273907307359850005016305606817747208869950066525881224218908840097021068208029301985960706179677450280301359336223739899395623386241008109755234826345105393819294742553464489159025421870551529077176804243228438777995361282425368643976920848213151807700290342223339001459858221031134871604126460004155116262506912246759728299098365172853365298181736940541029466186661549270611577845925762024137884992582233)
]
private def data87 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 45657),
  (4, 13581464153),
  (7, 1750816218346205785),
  (11, 125266934579688876395846742617),
  (17, 2390674798053554505338386120555654411031196249),
  (26, 6106345901675805427633874710345584213382998545351502226625061183599193),
  (41, 322334058341317087378724187237373759653020249968454012573916790564785128751207868783964274457513772311942312537),
  (66, 19920316747739540318105218930228143654300698195076627295168982796427120902628044830363602005344617757373051508079420033661337592087024794492639104764899725944521540541750821827161),
  (117, 19453679593936305305287689463022665893827415825949668690455063079502551411620039453505827923225426184890550461290815791853125467830440391826414617783024192863886568363240242173269450728729992034796037126179594448060762258532333627769177716153012933428332193119070690650004936853073521944573847997557868776720269881945),
  (273, 10952768074152233922848722071777674871436731582825788763097706910857180178444290709252397713598765649015531256320439093432581443203680066434398391938354433085616470014477417055556917082668944077141440865160911121385397540592039217205456564218714318975625930313411828200915168540999654247207263258690990106953493909312878007704363254644910743909161628392639265047399484724308541325843615695048594982228025370722644878775124948520805449496332316893095188273508788362155937050566290603893507019085879210238052990646675355526613932348976982346164034744433585221922768043205827924899668202749292745633110020050819462388872501814198259477919728082981739609776559984470709676074090687119183075407517767928035588247469910203520455095236517693796953)
]
private def data88 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 89),
  (3, 25477721),
  (5, 6678833840729),
  (9, 458965966742148845191769),
  (14, 17146650961282210437978695249646895705),
  (22, 88831430906971568065579816179888284149646728399317597733465),
  (34, 33419747764383911735168130551076043300026085740598338757898897165891129316039836526456390233),
  (53, 113781901886432598340179835244646321771565952236206680850864788871164581811636328832994867477473091902635806132024169030043165103218851926295129),
  (88, 9124071850446372258762564573967336204488424742177981840952327202042015143668620727210942906724097857861768248792386629276374678214924526634388423889215611077699818946997568275094262690037882199168596554033340811566881214934142424824726105),
  (173, 1355198285263873429601786225648945027325283492601555844896156267748098712166230500283180496166958082305733364519098690447079970347785555519624909503238483459098453215963818573726386143959309382361264768602006481069445536228183630468248571760392411669232186638200816513448147849011693420425346516803973656989024059327566363670485295564585227304550385764670170153974061203027117128590429721143382703991190469989960088058292611995391146680745356878378280180563810328035929),
  (602, 26008213794733758823396971984575256987866280915870721082749473146855463392278928799475177421408028447397267957016781657062449612165969652865887437171668073228574723296447188872819176145818360645393386444151171632386758656067454864897732380091920270813156717675009975468439143965494644848165751915830766989915214972308382723623319041136347091432553535363261882268293287703310291912802028723057320889378941142793783057252610031376533924683890334030524851293220824822758038910493810540073378820209705446047162596057565740052908414843086795611554360139841333092230035756523834875916180134681375706359210458976312945008362184329118101286767745615989838054612469848630788052724928341479680009241447950434421588953353337749864898611591035515662813474456649441106174044291540731167440534302994756666618414445884662021038373634689989592243593770943733223827458726297789231401552546669818740007471384373997059719627029668784749053155093560929465166287601760234823412799945942049869046885052836058625358528351541569616319266058565786034137145843156016468701488539396998479958637773933521442479680708044312217129057791496034401892669881302088033852155680837925079352176019140830659908303675030707118632341003931604771837844969163138487942042493851436373794639868640189016102337103302012182752385903589615781010222954839280265119072301128434994159082584426580080333080859352115042540367295902775906517139296598822576729008530839955780193519949144866366382845235499044613218818247761861617781927053871505134639924688497425451302030168195590982299388236988573356279676484645075332050770754476310255433627229654213073700416111183798029579287052889)
]
private def data89 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 97),
  (2, 49761),
  (4, 13044597349),
  (7, 1750816218346209889),
  (12, 65409282536592632413565743317601),
  (18, 1224114874490348196627087839576872746008287953505),
  (28, 1798905636037282442690888315672522274372627617208711966684500999761010410081),
  (43, 85734061917057074663496109581227553871531138758288098609043850663886760145192172797369594321698219233424189979673185),
  (69, 2775637761288952360941756174210174661295551542164696580321127941073638655814476490407091117400160570684284520735703324462679061640737912679094382237216026295523930854859523061351857834593),
  (123, 364055903206661224131065343446982520838387823999555485171759245953986207921872607072687526423337063171622723259517471505343996274217523651641089405404332106805247613974555059272720651305435551823023367408972683170099555346574648452211233715466937890305113946946637985930653590042478018016698603995291775617963809715791899182831551073),
  (287, 903361590250455907423732107636603640572435577376314708852921619496042132508571193187722285976089656387832234843314254263628890760867185781668061110690020512199709396263384104225464836928047571687154039034049412138177368636491274644766888508851091483894117812957646451657334656298138228131270712349155905370331208674101604906000006316660236274902566384583744394420417658497419374089569445577769737185857978740300996572740682913737500171976363883426519110293497655589766442536764611366490566374014627531729149150764333373797533759870743363079957706711382573277164991159596826099796698619845486711557070744862413964692617513945762087993671092807680180786956615189311929313851677808039785820150376827680435264717239065116914739137977237677296442298030556549391283919351872947012193)
]
private def data90 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 97),
  (3, 25477729),
  (6, 3419562926457441),
  (10, 244690352621282882305704545),
  (15, 9120365234201988302712431939504440656481),
  (24, 26167869684839263424759555874261198267606228732808318744430690913),
  (36, 8493788998967701274542204917876864338327933679351748916023701405681670335354050906017077750186593),
  (56, 15271555390310294772205984037599796634295126880144724250073816701410053727868801285965265757645718285113646817538136618899588424620977942836167569623649),
  (93, 342552956162217241277570164715352512136885571011577165237912386989043492236078927718657246092476633367684727582596032348810084530854971732529992526024829634632603430673983291518887196318649570633314832087272077319584915369341089211338894269809231708769),
  (182, 3276668941508583202198546758240294261372179068097257328916228769246431241169061528012083890952347292258950721820169278033460924809670659476717351842412200384288743187821953242365503215467848265193506719741406568140722854651623296994262843409205207356521470690141642882607248396195561958724325639749791816884166581723444058773250280656156659250998830042284542008089727023887281797893735597077079849510310896882011701216352325740173823544489530921804867083285450294695349231248241160580411736673),
  (631, 71475430408117936059520635187771889602332479032926053341267809263259317711282661262310649499176223257053614079408796992921082756928422461317648479601552728952299238751384067345840247433235131618015316357249634475414681530240603600466293327308563640784083554296465877135431459152652174219891776540894014277521874914745690526832529617169385864645949047499966928134139252105763827082767693179040544832656163459822036640780116211775483532059417360291589203932810268398596059416161817494529219876505641875767663958616582187292642972608463089749215306117549150800303438132118927794521142650515672887695807736514543481733948641568069916930152830907855100424577243008162207668703814713496999713776587804611867202806834666147529574743034079445561049771394829915398954438544682314162048003716444342939109715042021490178020734124505861210071122410121232996381081927117756329773193620407169850197710503079566274058913236171714658612271142964020008077162472020499902163994966983983660533290413380130548342914776260798314992076085754053548051912769744460327552331214869132466941784968957213418078508334152949862192116843850013734093512958528397376562418663546393993698772824156430872711320773477855962947256266320595726501695158121379966974456062373289778972814434658936837463297311159971049555247702388051296298427413183424990675814712299701960613868726616787187636266459803677870919467345916262185533251265062522609198156788844497859760290103351752538212928005975242872265616146191200596456502728795816971001560108955983005209224829591262815447737547212730171720152397916943818067237070741752965030883031401225863007541173262538062591592952187875643080947811640560741181045281627292108327158743117678425679710722887828065)
]
private def data91 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 97),
  (2, 49761),
  (5, 6678833840737),
  (8, 933383449534716494433),
  (13, 36738548574779541895540580326621793),
  (20, 380897803716705925061214954475597838028887637071544929),
  (30, 471499948998340401798644475692629420229403530250126323124358261587964469361033825),
  (46, 11342737249225305302432795137959725627511945001809675462880973370718273481899323502502968780735413787786043816710719121179233),
  (73, 195426072419172903275092860310307906037695139394270817107357210280318305283413566857242475901068454741632934528379580652923760790380065283308106117121278854692846177829722267177724484051430954812001),
  (130, 3546112178842045279377876683124822230513633907292274378892555478388728502633307027631382509824706651658075818181275804271017182733796998842901083496409636140934388883648260049303416851103406677843328832269240998312741066872979971002311590136197043627830261163058971545398645146744850471834041655883912936484680567415778443557323820114613235833100354145),
  (301, 79269961861413370863080715113813862793847525809539367733823197920116290500078492215294504692616612047186811643521729332170940759110947502089766740160536506201329027325468241318367711619899886425246068885541081748274473738147365457364668980560719237245024404156813668025455092424413575190468000716757533165095214644453106290297874612060591716442322645212591618092819122940756060570924330829061602806844857817651982828765995024100588861948694019584855688081214305797273390599047811460581900891195202833485369367548824604976653492771233132708508046149878958773742178750192751839293969458700565907029862328029355737281534736567291668002361657038578829555549198150057829794410800378553970828495164155576787242528977517260747373348056278587713610907960258921182725520674285637114105272210508052319267200283398380431131233)
]
private def data92 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 49761),
  (4, 13044597345),
  (7, 1823014549872493153),
  (11, 127757340657633142030970700385),
  (17, 2435537966589649866902686267272647464081212001),
  (25, 13822083713533871760115448153360417355932535219396610454824956510817),
  (38, 2296724549710272175835698198818653544432072126521294702970932167929589188095864008113852365211080901221),
  (59, 2077225870389048291191728056094743786079134514706087557522114853391030514926005618936136190025000202254418586271666587215738966271994981732490569205073152623201),
  (98, 6133106323250517820285661664983894620865111192274413466659329843485631042491521171299080561008615376939628692583288131023088438514743227704457993366616494192881521980185132782793140979756005206235324057545579105678901740587275350268162043055335813249925852838543969),
  (191, 8616440923070095318964800093412450984448668104898796319295782947877051264745887227014936281999928465456471900866685361344771271994815272160671805762832816100587417828158434328635739124342483863785577024173520751741689804795450060247028556508017702783059600832634555848444933742665408056662555207079255104698871054656246143787572006499861860654641879287982700028167048845745315222994640568957670388528364326466625179607452681640795266634968526069527314995712211277006376005231256179714194848647018903476390673052385889),
  (660, 280014062071559278621570821008976702146383935021356925175539466086390699226376673624968123242983916923876553275669523197674266894061650697431513727809270060209728781664598192642893030543595217649778124833224008182130453445040514088352758270958939271405890833703442531375124234992062761449408488224659887647867858266101513318135167491979873060058287766343836245466625751059644155377598311137004435737649154267169071383244636269774219707558868004827493551507520408234293680117590045942062035846592349559225870383200886215433342981494684374671666273624956385380528570932609291564858360693495050976549650023030894244702899976128220402997344929000934263119082948286262118383229154761162800623680626644743576037973609089444933810467022975482745376426342729879527182197722274786230683590921530670203308289566379704007700911116706726339338484122157297943312527364677085946291427086125789386344332561068828533837077026843385708495620876484151984631890186082220964825590148392094459710484386089329340719185906871623934684739033092918836918788298587293693653611953134925752014074948554695175462069336322739558067565841460049939400742346593248329839970571458656021722326062779631107037894599844709413041098032731948538619283050673712434693811091798188673181273921686919824907259470456470224348846786045635002423796874521417380172350264999027891676585777016091097996626245873149958537236305721698207957762429907720874265168318793401084899543813819509717858643528111334876306406859972509486932034738709800223694038825448987207518328231056706911944539684670692014491190032701576775835576346506864687087584316093893558815481234562694269899659352423071251186465379697311977682705202201273196808603317427996925265427463957661442249526185833012669601301859493041904621439813001129644647393572083713528087137)
]
private def data93 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 97),
  (3, 25477729),
  (6, 3560575292719713),
  (9, 487337131326120539767393),
  (14, 17813864917988259672554324134430294625),
  (21, 194965822136382280780284158373940534017350271358428562017),
  (32, 127493823815368106087663704978733829494221583198757808013308066386261191742182717178465),
  (49, 1677926710689803074310626274435930046952077690804276451337309747733638262062898152896343536154334016003165293573830058998271282823777),
  (78, 7123958203203272499944609618961613981446252785553061072497195409133374382510030705895785128929510981859825279671826702642589267010334469954374285883781377991570879761422312138258773400181481939959256138603872865),
  (136, 71795547743343725030242709375834750801979700795492850962909803004169705955865656956643741496547452736384328538067132435254540859335050644827440670825819870227455244305484389111121972848295730039007692629356069498000057403792212102219515023992199687481911789242939277141376217754357284877073902179356066106096364373546774494669450647721173336548125282453664315375665761),
  (315, 5302174686158277371722200428602526577066965818535368926977223614784021581789365543689682020080558380032382810151169851322811389829390638634727026792100216229343849912346412541287521024032068979073549282125893797886233049987734790773542181668121047035100457195682651405770100662109334172030070239464218315666229898222937035377204440158710271698697852182696501709937610034704088541980789489754337038019039882638541797621668482928364967173580181725253049641282495045525026376912707004579215500967622137553205929638893395282543910960962477391424344573480007742765660955694579651712848374151008954173625959329250526427001841917751381512474771391109708849612873915875512799780159853568714369978979866989194798492343654690647949972730063583877887550343495595441275257539625168999166248891837724428496272861490521763427823589109188264258356054490323223098737249)
]
private def data94 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 97),
  (2, 49761),
  (4, 13581468257),
  (8, 951830545727561712225),
  (12, 67952025893894784270326001091169),
  (18, 1292756829889564488779443658829148090791543226977),
  (27, 3512948371457609547664556470802073358527101238071733907130692187235598945),
  (41, 322389156237297145293723980156033310370889053209544670227849342638252477134495588163406020955858144388272407137),
  (63, 148428960423327564963642491293125345770420021168880582978584654053758669580739884954607972284123514714830171036719933225009424664392559466768514098802526574014512186573409),
  (104, 114809127965848650763265405794544690362689386633152645553299718397392206620606341819877715323915051180908204859535074216154603226040589836093302979655871494530028269190487111799619018976428486946462139017485746418003185521761910801016809684472719446335718625627605464590125143212641),
  (200, 20833275753916935251200577256554953921248495064338891037747042734556018498253638997770421273544006069709577872644123786432208161423499397235632191761767333486601221488382723572243915575818174991362190285474326907226590546702879700640393383968250085667371631121725346784625599148395718938673683792312125376713173344448459059398260792370406368039431333218157819754391180953957210124724995919928902288489747069964662254438657095696072021787366577149691061440875858784576854063668528065838547584321220181507984028235513700340150239454191434383969),
  (690, 550719705836617957258919576456753327009218503620870615203946347690018784921439066587765025256604412617048487763906889379319449056450637271366078866410643164523929265685532940076268414782435943192735315518612132876953810412718618084051157548356271861650572373573351719687925416608452842481757608857581932460808543627154581177160337055633168307806033417949433976393107522886696314003507173227196786710717034407745261150488687275924832240701734466607263348070835293481686337194018777355091966387112276780286446405267477562950636778582462210271014233990924245840914610278475895867713551462003909483577908350686207287414093729976208119170637784437532878498040738749074596949926827565809290165033488665753673108477257334556025899063965533607933829189260261998781293382455839688386201014170011716908176889150632388287673411305382384169372321089253125294058959523750214370081009771172036997638838638288086735319931148001511707413181491093537568336967519167831469731494085933494069909379234561451413176849332705273949166111732301042745626881660887409316911045988755448165196829312783664684131931811721751160881367498787491497827138283368918507437537050385782888050956302339383345173983738857042288228976828448020536835888192759791593628431787650371874701788497483181302110437838313297124370609303873021139515084888549141989701291931546513883044292075582148421815505614976434109960380766247113635478501673978896587507122288811357864190349812297474557584609394506533976822650650322274887322986127680005660009470367203096971527198080526150740923889983461286091728050985748735633769242590168001852753351540820431324327806278715065258420391875916996959784069193027458595623416759709648702820138683038171402679609076425448125610057495863980138829157641122279036132104007838823856114679544876250860342790807600260776554979472782671891980094250162158685228341851775127953099404981092961)
]
private def data95 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (2, 49761),
  (4, 13583041121),
  (6, 3560575830639201),
  (10, 259216370477561251213132385),
  (15, 9631123037433455752906152625751616438881),
  (23, 51123265453948053565662631989137247477443864384676920038834785),
  (34, 33421737057329550881847395279125940083862557543967217377627346886426790119325082510052082273),
  (52, 225207465454320217111551220713071801689218481669487988695390951391082031337103357942375664429138885972276541376105569582224613176411520549473),
  (82, 506487732460987228764686440262054713911366558305700267695385263512115816858176178542146562600847931629848401410869432516157420780176583905854660052890993741678795227512753344286986532550241235545178170719432097777220633185),
  (143, 662237703955642145483186595368778343427130657632612892765640567773535880187778318801674671984860655009365614766368172742813363419704920902886592780519681746998747304711770464674382078679581393539263742714899136271990513110959925623512511187322599227365592064727462348197116943407635256663346241909555181063251066262170284477731684147943923574620481734284520943591314335045926930439520865),
  (330, 239910910841433943622318758738212091275294116457467978934670532840748374809749456377131987778588469097536473512987512665349365974203109714717003399819193254208575109524873737120688200772096839865620434591870185661437642770973326756138193292667563507075687621461303547981672686129518822430991355664334603195770584014448364013003117710562372217379637182126348011237586555438750161418552634621095401828996522664013358512324560810333692039407087979645020553126629696779154772569195888210555478546607378157003979689750880933799008328103346727296316870210607424036905133733710550727866842195924558289468529620869893144940995665091910587428012134673242617501076440139010343425436976141125481437317941463698400354950071104089251236212978261083385741449407929868075104712699261036589075142087994618158207988922051654916042216660003263790342148788160213183421582172567853693121308687143325967159750083169)
]
private def data96 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 97),
  (3, 26528353),
  (5, 7091957058145),
  (8, 988759921934512474721),
  (13, 35441742025281562700612214749186657),
  (20, 380874625303554096728847879506254410507253073591978593),
  (29, 920898337887385654146834190780935854007597413787574217953023680549881537415777),
  (43, 85743695666307350535649482589322644280958257614835750703815320023867781701036095721088232360076272293005239736650337),
  (66, 20682596785502423618242955987932835441897957698456012776788376015449764272151429369718448018175940767108718111222289527649019299549903081339449089666419878185322176947955346754145),
  (109, 4119476890348177332474568732963027501098175053775764760727368975419860069510680817546817136251742144378116682517088646075777306515688442416163297491435063541297844255425004206985341196232194101898477783572151367788805693670522267183559005590310982973260430001686323161050879917073570810052266593),
  (210, 17828225944049243076493235085785839702558106762587105297000559713255125935463241149652281056757544771872029591427174797331141332107530789897514524767946714989327779649325177350837368293588489783819918873596269812646862254371096070116204770857138902036465296334056131382128528762959318628716996930734044209105370119875606780532401824851021132757493614609158607520979087614910269358827563303418906178597322472204596715149792355120936724631229743694113401170276539084353511231695434577234086118719002951913206206614840986143835973677777784911166665839971530997437820095073),
  (721, 648547113267419346448890351101673906526892987411232977526064130450965374419560039459534263548864496208282456536738015763780389999907518722280196644935352222401560699599562201385731316942373794229923570705311504795567495785496798662930295038393794293924619188969577981269696748159633608855623900383295955692830384637962711643344638744816552607726314083187211028018254181315760411889504916206904382036777135426388555540906675194019648719875071494242451654564227453529788155600586987834750001655156462324337092294311382049687529188614568357909891066032126859957179500388599256445105250736415688992257167445953323870663203546784056395667355198491153153891194237286372064393569805690532723112202759245155625659928423203576439347855608662839746845333808158531404430395772536607715266162917133214390616466125750149804385447082118634436556220453961311478832982795543137783912760573488062821200857861846870065317740530014896260695553914352416105894382187953152454913996579203348581237453102856976847492448691780624281462558922753981501552031028944308693225547122149209564763017438937450921986318749796345994484665642657289134183896627353806548067729258520227729713772037635068944956304806168294201736746465034546016674317523991028341849633560368109232044599817407402317900644108073555431561275848819238746974161710145005053723842123350422976726278876114440628273451417980335248952996485982248407012156841825673010321473405266824351168608801527589925232982449418162558317844085295298260043992142108186074984586759331610261038840861921863828333005492470960607488377954555863292510289255749383043681178405497721888531905116261890878828548569998047458238185906062793115298077438082076897149168144509545879001391371532428857806194004490443725296972985726538861189148822625705204020812560492393575584221484374828585157125366737092820232631396270063185451637916935563123384752966965657642687474995261251773668478937503294901400800073178809405471713024535275296980781665)
]
private def data97 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 101),
  (2, 51813),
  (4, 13582518885),
  (7, 1931171722528344677),
  (11, 135194690134282593064978270821),
  (17, 2837735902159006690326421731522192935285475941),
  (25, 13400834546881139937075188884329850118154670219874440969617189161573),
  (36, 9296087840462904200336892753297740849370234827144456645303429297266496810102579520829962725935717),
  (55, 31426367743684605615973021616070399146644859571815886649711377420500846402021549394707404897111362655468026149036459260163657587517896964765685959269),
  (86, 37527037383841113451889901211707178566332924889116113822869604726059535113598110489773352509198959737970923719848342189531387754927154992746659167451037317420934156175530952350108948206382400026193212399526995885018604445073738615397),
  (150, 6587670890398148600132275547672342900054243465873578498045720160560462672540032976989769028224637068651964870687797842390454444248364247929220774926033731758580149688108999239487179718004434890551496427653581533243751964889128912917119991419122139468469952349986914297162105807157364570722475204816495151580799130762217686815188916889945221093262644710647611186558071405310999086763552171732899308676368997),
  (345, 11035552469909388141248665846716729891608330102504672373108316431039732308054631275650411145532062880428464295704279911106750187286020487869172109484346122265345976464594535172076067492022825892504548425888047399199502406020658079316575909214190404534690325480608859067164750977782859987031318439541599899945958089034126274291475998067557495508591776416890992028380123603395851456645606506857277808705771908014801066311758419855070326169294537866444534641912546761995010638512571192116198790936153167049911642581478726139447960350482924322512215711311604220916375140777660041031984413629652401416997489685999044173731712879440338439111526913642506930345576508972367276665321169640624095199813041229960289868402159242884261655925104362430357917819901139631530726088344010214357107897579120673717979104341007501190518571915881402430061224336794001445149241701788348567682023930234086746177014731784867185149347263027878932650827468556901)
]
private def data98 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 101),
  (3, 26528357),
  (6, 3771819770563173),
  (9, 506282045787455784012389),
  (14, 18812087794483768212682182500390586981),
  (21, 201137790479137191965825089366721659334584505751615883877),
  (31, 249011345691478950812911086217724939686288951015830757568168186918496347953825106533),
  (46, 12336261679811767237901215965579954967464765099708096981903822629143099016182869468864031300237014001598337888355875414133349),
  (70, 1508420656963745672958064550648350798144510983049101599264651134100746198800157780842516470151974757511289749951642236962733699333004322634736914387469780545010710866320137317045834838493797),
  (114, 150569992509015891763497137772663291840928829514324374573827096889318597388670351801824432783050768943385231497536289257027050587313299063513846598382783469941268068587713326428006560226282461836490157332957428114185553209232990003778527407483955277789292540941119021723155269419513024221518287320738939849317),
  (220, 22927372776476648647886145570221194568915862318653219649073769382753275723582523409839931863705384573009815176788907629748797958358152437295911541842609744992923918360970066274190211046662707151878663385421607227280930005949779555511816122010325922036949703602030557828876530788788939722143352355671853197741772933678548790814614190600999344570843091761927257207879344610283924517809152275064490347650550536511298692494963981176933030261554155732730048904263175957110890833094728626488149182143824607005208708491909941408673862213466229288014250547385294410652811664371068704497061060416384584293),
  (752, 492009550065874175121904738996064085743444236620748952137831268239587883012795950232642533140466338337741320549662205736176130095574051489965609664239750866770819699601608137072623714211276063936389291644377495450647860625473870380021567160391756988856391894020873952027948038046463037285433540283461619777370210795337297301133324704139092612941528406057830891481588099002156070248747965900638462997853478702677641290067967143484833645542564327254990821215385656520757898761302993457928911845052002418199015458928608289897630103027318889604032993302950747587285762423480703267632894664615806581760392497214531282227840568258252589603662419541606522852106238681454320969564939198514920515452244780555475840044176214670971107667808332659454295489835412135024701712091171958451078045413103490446122312022272787944455660871677381149528601427422458970467360600952116864616070122451875086174181887641762378302445876073200555610769859792117207853429213408639825756728555249823150988261766205449279348502036120390290360771175649903379405998354054027841669357323232849705784363270115519640829789009370080983886540002856469250289098085103493063764243359371857810271713509981455444145913869631545989748581743262449380499308988101505062395417175887875428977810633371950170013120903812150871554551515363702372735762823563871234664498176540275707080835385035877896656633387582984648014407165814422980188045247009760179568786720053169551730218697445974779596811628358112071937716199511143396423934218704988237766745609464336403980237529641843012727851939814213215814803934961720812090559301824858284760985690191612762884464759541485716307408151340461603355988658450183461231292584844656765927097429340284916482750199135592768987755049945438770525620338700657055494347559693080956828012771374622292430483264674470899264943890712553226959313928135290360985288049848639235644690901626939421722944609772113024942445309744192815744047697958235669848170377053337066346744600247818890035723647044788086855332755071801554556860504081095849499521488548806314597)
]
private def data99 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 101),
  (2, 51813),
  (5, 7366835489381),
  (8, 988832120678624578149),
  (12, 71762410198889663898257370958437),
  (18, 1567101208298879323093750272131591877783591897701),
  (26, 6861227288003149777764660574356707258541675785043334857794453704067685),
  (39, 1247699994691394248226426628207126588013145227342170596676614658059037564454652284899874355573788154579557),
  (58, 4218290538712740103330498378111017902794415578389562585725102251012065564328704063722364840260408641336935139442807661318314941854243420472498218845454781029),
  (91, 1306975874029982428711807466123852225064052637423119577767305903343355986838120639400588711377818534618767033295192145822628133338496638358809200584360729078676687105098260158248599130096418736523551400223825347745130916349465289280574857934588517),
  (157, 58107777997689134924996456096554836263659842193183310010752617351954152293828137190288095162151388167340871909639886837619008728925692354303262875484427713073497863496639086094816762630845454152362599519146743027407331629666986713186815749709470227822845293886930504970534933507030169632917022087061881379059929123605623485859154456479208617624349827557801533264401452948058349053100195187616135377981575783409080670613195365),
  (360, 667828122748973047549316496238398803443846290685541928271007085046995079017734392813650042128481864821725163967951216319779570320856290907992240225889544178025300758126375002549786859704086047221865449440159595300305386258654930185141095214993876551404389533040654749501085529104142829103764642604990259654848993602609490197482877732108458795202484826151056989694693652591775458598567283303040568721340841764701416913877289488602475203451743787173922224202188624321602937117339810908037711017192145874512911628278053821457609138078618571557261616031999144935478893041359279324136909771257827245691339665716194843512912480086042629631695720989813897368713653104797541382476484491883383856348106564470352040052523643405862567361031700859326143334384754082989730782852533491387559987714248251853555712142411730706113182440641779260668266436974827652433205371175528456181577118822708038971054477572057295016195257897043069239785885323003417310933822201037433605225915336286325349)
]
private def data100 : List (ℕ × ℕ) := [
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (0, 0),
  (1, 101),
  (2, 52837),
  (4, 14388350565),
  (7, 1967552638951935589),
  (10, 307582903407613354574663269),
  (15, 11166050367450695948379112289998108151397),
  (23, 51120126903080520389843709923232466289564887797158036922748517),
  (33, 68266616623690493436601477536721716025783527620104664320717033558724546545682169005395557),
  (48, 3233876981792579595130881805433718700115021787064773442988223305120640665302834306907488044152214088526992949508203052697883823717),
  (74, 107252949166911479729228928145087662911156141885351651971951950307844543128808701943239203048310060183244660395729847479103249799902705377928360499445760967631911099274273310930322171209752297554628197),
  (120, 2864526219686927387605804510220391816066043497863436800886575145274395694586975144779306943209521150614405250600348905946699153713391117846965167651603019301898029699286243946302664556206767758931329647115981534968413661438567965766837254694874083784537369525000693065082231351833978741531669833703562487874029275556098133605),
  (230, 29974266734013290714545128138172743125260776450485176377293967290259214752976492618719567255482770710076515540350895427464282455293159965823056574856510421842973393244165386110070069744365111667555929914534833620834570011439196933642077362958209385542780141106893712352529688281588396354499743686455692650665716769913027532399351487501885337429623166415586554433459257391792768010367581443356131902252542725718178844254304206598343250242708788819466392787938426233874557086832865056957470249535271828887874048976964178104882962245297088246633205924798202972789936812579363364218399107095112475196198842691802472065233899109),
  (784, 290423814913294557538274949003120864019191815692698946636179899586644525226064431348941343687786821686419360755714709550635511706614754983570021746708904553057783495565675231600770923145158006722512053228503600573966597346885362045648260103874206555606796713306115018622114030110703397509854474383089455098270784418515743016223187384286810371168400862566990503402395551871939945886003559097403259603036205303793667184834567468678775424669210752598028640928872739440292725850425197911783553637303721633959807732323460707945101595854818265713775479467843624842675995331327192783865234136537933891256428573759075172549474889675135546948975673804338894438827278026688218842540964584047891081887074713574003774657599553697461049893125412026732054375542003716051431687239948052217981806843442320033110081758921604261751786503540023571064777990624795396090430094387557018044353712479026592443899701293825015781311154657851153721937148500269193853301803519363200827706931042053806169663099172232873120973624070533756624904188169263781543934496947766069952912671920254265542602958117436100223053252573685251271551361338070639463062405255326698259851909897082836555189817335971349256836109410764469664923178451335364747590462421542757295597360082360389859166608560661288467861223253016108058102174774573390555789302449333686444776123308711225741149440393340601649459366436660288580937622581463950502136031210967679888268538570143893590779294771276196837701817976793759054925125037861230801872737192816738430997674787691557643544354505791068921700426557777186273878069510752960903386350774873938491357476043026578832285140518273336810156423162331975443271666689562280203874178979034722142481557781338261806639680837060795150490647944040465255903157497589584832312928308152563680392562525781168878932373033374982877912861579392749393687784992820187733653058230014465079789511945042096570386612498631486132336044303089767283082733552653279727441805371243882170463383533301778061268557494815810112897048737755301074860131937498721891751727397972899876413461674334605289268317177143026896318535458093535542604246823883155893446843276512869)
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem all_widths (w : ℕ) (hlo : 12<w) (hhi : w≤100) : WidthClaim w := by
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
  · exact width_sound 25 data25 (by decide) (by decide +kernel)
  · exact width_sound 26 data26 (by decide) (by decide +kernel)
  · exact width_sound 27 data27 (by decide) (by decide +kernel)
  · exact width_sound 28 data28 (by decide) (by decide +kernel)
  · exact width_sound 29 data29 (by decide) (by decide +kernel)
  · exact width_sound 30 data30 (by decide) (by decide +kernel)
  · exact width_sound 31 data31 (by decide) (by decide +kernel)
  · exact width_sound 32 data32 (by decide) (by decide +kernel)
  · exact width_sound 33 data33 (by decide) (by decide +kernel)
  · exact width_sound 34 data34 (by decide) (by decide +kernel)
  · exact width_sound 35 data35 (by decide) (by decide +kernel)
  · exact width_sound 36 data36 (by decide) (by decide +kernel)
  · exact width_sound 37 data37 (by decide) (by decide +kernel)
  · exact width_sound 38 data38 (by decide) (by decide +kernel)
  · exact width_sound 39 data39 (by decide) (by decide +kernel)
  · exact width_sound 40 data40 (by decide) (by decide +kernel)
  · exact width_sound 41 data41 (by decide) (by decide +kernel)
  · exact width_sound 42 data42 (by decide) (by decide +kernel)
  · exact width_sound 43 data43 (by decide) (by decide +kernel)
  · exact width_sound 44 data44 (by decide) (by decide +kernel)
  · exact width_sound 45 data45 (by decide) (by decide +kernel)
  · exact width_sound 46 data46 (by decide) (by decide +kernel)
  · exact width_sound 47 data47 (by decide) (by decide +kernel)
  · exact width_sound 48 data48 (by decide) (by decide +kernel)
  · exact width_sound 49 data49 (by decide) (by decide +kernel)
  · exact width_sound 50 data50 (by decide) (by decide +kernel)
  · exact width_sound 51 data51 (by decide) (by decide +kernel)
  · exact width_sound 52 data52 (by decide) (by decide +kernel)
  · exact width_sound 53 data53 (by decide) (by decide +kernel)
  · exact width_sound 54 data54 (by decide) (by decide +kernel)
  · exact width_sound 55 data55 (by decide) (by decide +kernel)
  · exact width_sound 56 data56 (by decide) (by decide +kernel)
  · exact width_sound 57 data57 (by decide) (by decide +kernel)
  · exact width_sound 58 data58 (by decide) (by decide +kernel)
  · exact width_sound 59 data59 (by decide) (by decide +kernel)
  · exact width_sound 60 data60 (by decide) (by decide +kernel)
  · exact width_sound 61 data61 (by decide) (by decide +kernel)
  · exact width_sound 62 data62 (by decide) (by decide +kernel)
  · exact width_sound 63 data63 (by decide) (by decide +kernel)
  · exact width_sound 64 data64 (by decide) (by decide +kernel)
  · exact width_sound 65 data65 (by decide) (by decide +kernel)
  · exact width_sound 66 data66 (by decide) (by decide +kernel)
  · exact width_sound 67 data67 (by decide) (by decide +kernel)
  · exact width_sound 68 data68 (by decide) (by decide +kernel)
  · exact width_sound 69 data69 (by decide) (by decide +kernel)
  · exact width_sound 70 data70 (by decide) (by decide +kernel)
  · exact width_sound 71 data71 (by decide) (by decide +kernel)
  · exact width_sound 72 data72 (by decide) (by decide +kernel)
  · exact width_sound 73 data73 (by decide) (by decide +kernel)
  · exact width_sound 74 data74 (by decide) (by decide +kernel)
  · exact width_sound 75 data75 (by decide) (by decide +kernel)
  · exact width_sound 76 data76 (by decide) (by decide +kernel)
  · exact width_sound 77 data77 (by decide) (by decide +kernel)
  · exact width_sound 78 data78 (by decide) (by decide +kernel)
  · exact width_sound 79 data79 (by decide) (by decide +kernel)
  · exact width_sound 80 data80 (by decide) (by decide +kernel)
  · exact width_sound 81 data81 (by decide) (by decide +kernel)
  · exact width_sound 82 data82 (by decide) (by decide +kernel)
  · exact width_sound 83 data83 (by decide) (by decide +kernel)
  · exact width_sound 84 data84 (by decide) (by decide +kernel)
  · exact width_sound 85 data85 (by decide) (by decide +kernel)
  · exact width_sound 86 data86 (by decide) (by decide +kernel)
  · exact width_sound 87 data87 (by decide) (by decide +kernel)
  · exact width_sound 88 data88 (by decide) (by decide +kernel)
  · exact width_sound 89 data89 (by decide) (by decide +kernel)
  · exact width_sound 90 data90 (by decide) (by decide +kernel)
  · exact width_sound 91 data91 (by decide) (by decide +kernel)
  · exact width_sound 92 data92 (by decide) (by decide +kernel)
  · exact width_sound 93 data93 (by decide) (by decide +kernel)
  · exact width_sound 94 data94 (by decide) (by decide +kernel)
  · exact width_sound 95 data95 (by decide) (by decide +kernel)
  · exact width_sound 96 data96 (by decide) (by decide +kernel)
  · exact width_sound 97 data97 (by decide) (by decide +kernel)
  · exact width_sound 98 data98 (by decide) (by decide +kernel)
  · exact width_sound 99 data99 (by decide) (by decide +kernel)
  · exact width_sound 100 data100 (by decide) (by decide +kernel)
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
  have hc := all_widths w hlo hhi
  have h := hc i r t hw hi hr (by simpa only [rising_fst, jet_prod] using ht) hb s
  simpa only [show w-i-1=r by omega, rising_fst, jet_prod] using h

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

