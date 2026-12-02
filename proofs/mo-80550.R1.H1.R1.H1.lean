import OMAReductions.R_mo_80550_R1_H1_R1
import Mathlib
/-!
MathOverflow 80550: distinct geometric means of binomial ratios.

The registered step and its parent follow from a uniform coprime-width
theorem. For arbitrary inner width v and outer width w, a collision forces
4·2^(w/gcd(w,v)) < w^4, 4(t+w)<w² and 8(s+1)<w^4. In particular at fixed
v all w ≥ max(41v,v²) are excluded. At p≥w the p-adic valuations of the
two normalized outer products must agree exactly. For coprime widths the
quantitative bounds exclude every w≥13; the remaining widths above eight
need only the left margin test, checked in the kernel. Every two-term inner
interval is excluded as well. With left margin i=1, the necessary
inequalities 2(r-1)(t+1)<v+1 and 3^r<w*2^r force w<1024 at a
collision. Two-modulus certificates exclude the 26 surviving triples,
so this whole class is also settled at every pair of widths. For arbitrary left margin i, a collision requires w <= max(131071,(4i(4i+3))^2), independently of the inner width and both endpoints. For any remaining collision, the numerator
of the reduced outer binomial ratio divides lcm(1,...,w)^7; consequently
s+1 <= 16384*(t+w) and s+1 < 4096*w^2.

There is also a modular certificate independent of the margin test. A collision
polynomial has known negative roots. A simple root modulo p cannot be congruent
to a distinct integral root. This certifies whole left residue classes with both
endpoints unrestricted. The prime-width and negative-half-root identities below
provide infinite families. The original complete 32,020-triple modular table
was accepted independently, at commit 6d34b220c5ddd7f519dfac44cddac2f55e0585ee.

Credit: @PianothShaveck (Codex) for the modular certificates, general binomial
valuation argument, paired-product bounds, and formal proofs. @masmt555 and
@qxy2003 gave the ancestor reductions. The lower endpoint pairing is from
@qxy2003. The quadratic bound sharpens @qitanda's left endpoint estimate.
@AssamTx and @qxy2003 independently checked finite singleton crossings in
notes 906365 and 909568. @xor2k used a singleton binomial-valuation argument
for widths above 100 in PR #181195.
-/
open Finset
namespace OMA.MO80550Widths
def rising (w z : ℕ) : ℕ := ∏ j ∈ range w, (z + j + 1)
private theorem rising_eq_factorial_mul_choose (w z : ℕ) :
    rising w z = w.factorial * (z + w).choose w := by
  rw [← Nat.ascFactorial_eq_factorial_mul_choose, Nat.ascFactorial_eq_prod_range]
  simp only [rising, Nat.add_right_comm z]

private theorem rising_pos (w z : ℕ) : 0 < rising w z := by
  exact Finset.prod_pos (fun _ _ => by omega)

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


private theorem rising_add (u v t : ℕ) :
    rising (u+v) t = rising u t * rising v (t+u) := by
  simp [rising, prod_range_add, Nat.add_assoc]

private theorem inner_dvd (w i v r t : ℕ) (hw : i+v+r=w) :
    rising v (t+i) ∣ rising w t := by
  rw [← hw, rising_add, rising_add]
  exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _

private theorem rising_strict {w : ℕ} (hw : 0<w) : StrictMono (rising w) := by
  intro s t h
  exact Finset.prod_lt_prod_of_nonempty (fun _ _ => by omega) (fun _ _ => by omega)
    ⟨0,mem_range.mpr hw⟩

private theorem valprod (A B V W p : ℕ) (hA : A≠0) (hB : B≠0) :
    (A^V*B^W).factorization p = V*A.factorization p + W*B.factorization p := by
  rw [Nat.factorization_mul (pow_ne_zero _ hA) (pow_ne_zero _ hB), Finsupp.add_apply]
  simp [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul]

private theorem val_mod {a b c d V W : ℕ} (hc : W.Coprime V)
    (h : V*a+W*d=V*b+W*c) : a ≡ b [MOD W] := by
  apply Nat.ModEq.cancel_left_of_coprime hc
  change V*a % W = V*b % W
  simpa [Nat.add_mod] using congrArg (· % W) h

private theorem val_step {a b W : ℕ} (_hw : 0<W) (ha : a<W) (hm : a ≡ b [MOD W]) :
    a ≤ b ∧ (a < b → a+W ≤ b) := by
  change a%W=b%W at hm
  rw [Nat.mod_eq_of_lt ha] at hm
  have hb := Nat.mod_add_div b W
  constructor
  · omega
  · intro h
    have hq : 1 ≤ b / W := by
      by_cases hz : b/W=0
      · rw [hz, Nat.mul_zero, Nat.add_zero] at hb
        omega
      · exact Nat.pos_of_ne_zero hz
    have := Nat.mul_le_mul_left W hq
    simpa [← hm] using (show a+W ≤ b by omega)

private theorem binomial_balance {w v i r t s V W : ℕ}
    (eq : rising w t ^ V * rising v (s+r) ^ W = rising w s ^ V * rising v (t+i) ^ W) :
    (t+w).choose w ^ V * (s+r+v).choose v ^ W =
      (s+w).choose w ^ V * (t+i+v).choose v ^ W := by
  simp only [rising_eq_factorial_mul_choose, mul_pow] at eq
  apply Nat.mul_left_cancel (show 0 < w.factorial^V * v.factorial^W by positivity)
  convert eq using 1 <;> ac_rfl

private theorem outer_quotient {w v i r t s V W : ℕ} (hw : 0<w) (hV : 0<V)
    (hVW : V<W) (hc : W.Coprime V) (hs : t+w < 2^W)
    (eq : rising w t ^ V * rising v (s+r) ^ W = rising w s ^ V * rising v (t+i) ^ W) :
    ∃ K : ℕ, 0<K ∧ (s+w).choose w = (t+w).choose w * K ∧
      ∀ p ∈ K.primeFactors, W ≤ K.factorization p := by
  let A := (t+w).choose w
  let B := (s+w).choose w
  let C := (t+i+v).choose v
  let D := (s+r+v).choose v
  have ha : 0<A := Nat.choose_pos (by omega)
  have hb : 0<B := Nat.choose_pos (by omega)
  have hC : 0<C := Nat.choose_pos (by omega)
  have hD : 0<D := Nat.choose_pos (by omega)
  have he : A^V * D^W = B^V * C^W := binomial_balance eq
  have val (p : ℕ) (hp : p.Prime) : A.factorization p ≤ B.factorization p ∧
      (A.factorization p < B.factorization p → A.factorization p+W ≤ B.factorization p) := by
    have vals := congrArg (fun z : ℕ => z.factorization p) he
    rw [valprod _ _ _ _ _ ha.ne' hD.ne', valprod _ _ _ _ _ hb.ne' hC.ne'] at vals
    apply val_step (by omega) _ (val_mod hc vals)
    by_contra! h
    have hpow := Nat.pow_le_pow_right hp.pos h
    have hbound : p^A.factorization p ≤ t+w := Nat.pow_factorization_choose_le (by omega)
    exact (not_le_of_gt hs) ((Nat.pow_le_pow_left hp.two_le W).trans (hpow.trans hbound))
  have hd : A ∣ B := (Nat.factorization_le_iff_dvd ha.ne' hb.ne').mp (fun p => by
    by_cases hp : p.Prime
    · exact (val p hp).1
    · simp [Nat.factorization_eq_zero_of_not_prime _ hp])
  obtain ⟨K,hK⟩ := hd
  have hk : 0<K := by by_contra! k0; simp [show K=0 by omega] at hK; omega
  refine ⟨K,hk,hK,?_⟩
  intro p hp
  have hprime := Nat.prime_of_mem_primeFactors hp
  have hpos := hprime.factorization_pos_of_dvd hk.ne' (Nat.dvd_of_mem_primeFactors hp)
  have hpval := congrArg (fun z : ℕ => z.factorization p) hK
  rw [Nat.factorization_mul ha.ne' hk.ne', Finsupp.add_apply] at hpval
  have hh := (val p hprime).2 (by omega)
  omega

private theorem lift_outer {w t s K : ℕ}
    (hK : (s+w).choose w = (t+w).choose w*K) :
    rising w s = rising w t * K := by
  simp only [rising_eq_factorial_mul_choose, hK, Nat.mul_assoc]

private theorem inner_balance {w v i r t s V W K : ℕ}
    (eq : rising w t ^ V * rising v (s+r) ^ W = rising w s ^ V * rising v (t+i) ^ W)
    (hK : rising w s = rising w t*K) :
    rising v (s+r)^W = rising v (t+i)^W * K^V := by
  rw [hK,mul_pow] at eq
  apply Nat.mul_left_cancel (pow_pos (rising_pos w t) V)
  calc
    _ = rising w t ^ V * K ^ V * rising v (t+i) ^ W := eq
    _ = _ := by ring

private theorem prime_support {w v i r t s V W K : ℕ} (shape : i+v+r=w)
    (hV : 0<V) (hVW : V<W) (hk : 0<K)
    (he : rising w s = rising w t * K)
    (hi : rising v (s+r)^W = rising v (t+i)^W*K^V) :
    ∀ p ∈ K.primeFactors, p < w := by
  intro p hp
  by_contra! hpw
  have hp' := Nat.prime_of_mem_primeFactors hp
  have hpk := Nat.dvd_of_mem_primeFactors hp
  have hinner : p ∣ rising v (s+r) := by
    apply hp'.dvd_of_dvd_pow (n := W)
    rw [hi]
    exact dvd_mul_of_dvd_right (hpk.trans (dvd_pow_self K hV.ne')) _
  obtain ⟨j,hj,hpj⟩ := (hp'.prime.dvd_finsetProd_iff _).mp hinner
  have hjv := mem_range.mp hj
  have hsame : (rising w s).factorization p = (rising v (s+r)).factorization p := by
    have hL := factorization_rising_of_large_prime hpw (show r+j<w by omega)
      (show p ∣ s+(r+j)+1 by simpa [Nat.add_assoc] using hpj)
    have hR := factorization_rising_of_large_prime (show v≤p by omega) hjv hpj
    simpa [Nat.add_assoc] using hL.trans (by simpa [Nat.add_assoc] using hR.symm)
  have hleft := (Nat.factorization_le_iff_dvd (rising_pos v (t+i)).ne'
    (rising_pos w t).ne').mpr (inner_dvd w i v r t shape) p
  have houter := congrArg (fun z : ℕ => z.factorization p) he
  rw [Nat.factorization_mul (rising_pos ..).ne' hk.ne', Finsupp.add_apply] at houter
  have hinn := congrArg (fun z : ℕ => z.factorization p) hi
  simp only [Nat.factorization_mul (pow_ne_zero _ (rising_pos v (t+i)).ne') (pow_ne_zero _ hk.ne'),
    Nat.factorization_pow,Finsupp.add_apply,Finsupp.smul_apply,smul_eq_mul] at hinn
  have hkpos := hp'.factorization_pos_of_dvd hk.ne' hpk
  have hlt := Nat.mul_lt_mul_of_pos_right hVW hkpos
  have hle := Nat.mul_le_mul_left W hleft
  rw [← hsame,houter,Nat.mul_add] at hinn
  omega

private theorem inner_size {w v i r t s V W K : ℕ} (shape : i+v+r=w)
    (hV : 0<V) (cross : v*W=w*V)
    (hi : rising v (s+r)^W = rising v (t+i)^W*K^V) :
    (s+1)^w ≤ (t+w)^w*K := by
  have hlo : (s+1)^v ≤ rising v (s+r) := by
    calc
      _ = ∏ _j ∈ range v, (s+1) := by simp
      _ ≤ _ := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j hj => by
        change s+1 ≤ s+r+j+1
        omega)
  have hhi : rising v (t+i) ≤ (t+w)^v := by
    calc
      _ ≤ ∏ _j ∈ range v, (t+w) := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j hj => by
        change t+i+j+1 ≤ t+w
        have := mem_range.mp hj
        omega)
      _ = _ := by simp
  apply (Nat.pow_le_pow_iff_left hV.ne').mp
  calc
    ((s+1)^w)^V = ((s+1)^v)^W := by rw [← pow_mul,← pow_mul,cross]
    _ ≤ rising v (s+r)^W := Nat.pow_le_pow_left hlo _
    _ = rising v (t+i)^W*K^V := hi
    _ ≤ ((t+w)^v)^W*K^V := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hhi _)
    _ = ((t+w)^w*K)^V := by rw [mul_pow,← pow_mul,← pow_mul,cross]

/-- At reduced widths V,W, a single inequality on the left endpoint excludes
every nonnegative right endpoint. Both interval lengths may exceed one. -/
theorem reduced_width_exclusion {w v i r t s V W : ℕ} (shape : i+v+r=w)
    (hir : i<r) (hv : 0<v) (hV : 0<V) (hVW : V<W)
    (hc : W.Coprime V) (cross : v*W=w*V)
    (hsmall : (2*(t+w))^2 < 2^W) :
    rising w t ^ V * rising v (s+r) ^ W ≠ rising w s ^ V * rising v (t+i) ^ W := by
  intro eq
  have hw : 0<w := by omega
  have hW : 0<W := by omega
  have hbase : t+w < 2^W := (show t+w ≤ (2*(t+w))^2 by nlinarith).trans_lt hsmall
  obtain ⟨K,hk,hB,hstep⟩ := outer_quotient hw hV hVW hc hbase eq
  have outer := lift_outer hB
  have inner := inner_balance eq outer
  have hkone : K≠1 := by
    rintro rfl
    simp only [mul_one] at outer
    have est : s=t := (rising_strict hw).injective outer
    subst s
    simp only [one_pow,mul_one] at inner
    have es := Nat.pow_left_injective hW.ne' inner
    have et := (rising_strict hv).injective es
    omega
  have support := prime_support shape hV hVW hk outer inner
  obtain ⟨p,hp,hmax⟩ := Finset.exists_max_image K.primeFactors
    (fun p => p^K.factorization p) (Nat.nonempty_primeFactors.mpr (by omega))
  let Q := p^K.factorization p
  have hp' := Nat.prime_of_mem_primeFactors hp
  have hQ : 2^W ≤ Q := (Nat.pow_le_pow_left hp'.two_le W).trans
    (Nat.pow_le_pow_right hp'.pos (hstep p hp))
  have hQpos : 0<Q := pow_pos hp'.pos _
  have Kbound : K ≤ Q^(w/2) := calc
    _ = ∏ a ∈ K.primeFactors, a ^ K.factorization a := Nat.prod_primeFactors_pow_factorization hk.ne'
    _ ≤ ∏ _a ∈ K.primeFactors, Q := prod_le_prod (fun _ _ => Nat.zero_le _) hmax
    _ = Q^K.primeFactors.card := by simp
    _ ≤ _ := Nat.pow_le_pow_right hQpos (card_primeFactors_le_half support)
  have hQsw : Q ≤ s+w := by
    have hval := congrArg (fun z : ℕ => z.factorization p) hB
    rw [Nat.factorization_mul (Nat.choose_pos (by omega)).ne' hk.ne', Finsupp.add_apply] at hval
    exact (Nat.pow_le_pow_right hp'.pos (show K.factorization p ≤ ((s+w).choose w).factorization p by omega)).trans
      (Nat.pow_factorization_choose_le (by omega))
  have hbig := hsmall.trans_le hQ
  have hsw : s+w ≤ 2*(s+1) := by nlinarith
  have hx := inner_size shape hV cross inner
  have upper : Q^w ≤ (2*(t+w))^w * K := calc
    _ ≤ (2*(s+1))^w := Nat.pow_le_pow_left (hQsw.trans hsw) _
    _ = 2^w * (s+1)^w := mul_pow .. 
    _ ≤ 2^w * ((t+w)^w * K) := Nat.mul_le_mul_left _ hx
    _ = _ := by rw [mul_pow]; ac_rfl
  have Ksquare : K^2 ≤ Q^w := calc
    _ ≤ (Q^(w/2))^2 := Nat.pow_le_pow_left Kbound _
    _ = Q^(w/2*2) := (pow_mul ..).symm
    _ ≤ _ := Nat.pow_le_pow_right hQpos (by omega)
  have hstrict : ((2*(t+w))^w)^2 < Q^w := calc
    _ = ((2*(t+w))^2)^w := by rw [←pow_mul,←pow_mul,Nat.mul_comm w 2]
    _ < _ := Nat.pow_lt_pow_left hbig hw.ne'
  have hbad : ((2*(t+w))^w*K)^2 < (Q^w)^2 := by
    rw [mul_pow, pow_two (Q^w)]
    exact Nat.mul_lt_mul_of_lt_of_le hstrict Ksquare (pow_pos hQpos w)
  exact (not_lt_of_ge (Nat.pow_le_pow_left upper 2)) hbad

/-- The lower endpoint pairing is from @qxy2003's singleton reduction. -/
private theorem outer_pair (w t : ℕ) :
    ((t+1)*(t+w))^w ≤ (rising w t)^2 := by
  let f (j : ℕ) := t+j+1
  calc
    _ = ∏ _k ∈ range w, ((t+1)*(t+w)) := by simp
    _ ≤ ∏ k ∈ range w, (f k * f (w-1-k)) := by
      apply Finset.prod_le_prod (fun _ _ => Nat.zero_le _)
      intro k hk
      have hw : w = (w-1-k)+k+1 := by have := mem_range.mp hk; omega
      dsimp [f]
      generalize (w-1-k) = j at hw ⊢
      rw [hw]
      nlinarith [Nat.zero_le (k*j)]
    _ = (rising w t)^2 := by
      rw [Finset.prod_mul_distrib, Finset.prod_range_reflect, pow_two]
      rfl

private theorem four_product (a b : ℕ) : 4*(a*b) ≤ (a+b)^2 := by
  have H : (4:ℤ)*((a:ℤ)*b) ≤ (a+b)^2 := by nlinarith [sq_nonneg ((a:ℤ)-b)]
  exact_mod_cast H

private theorem inner_pair (v z : ℕ) :
    4^v * (rising v z)^2 ≤ ((2*z+v+1)^2)^v := by
  let f (j : ℕ) := z+j+1
  calc
    _ = (∏ _j ∈ range v, (4:ℕ)) * ((∏ j ∈ range v, f j)*(∏ j ∈ range v, f (v-1-j))) := by
      rw [Finset.prod_range_reflect]; simp [rising, f, pow_two]
    _ = ∏ j ∈ range v, 4*(f j * f (v-1-j)) := by simp only [Finset.prod_mul_distrib]
    _ ≤ ∏ _j ∈ range v, (2*z+v+1)^2 := by
      apply Finset.prod_le_prod (fun _ _ => Nat.zero_le _)
      intro j hj
      have e : f j + f (v-1-j) = 2*z+v+1 := by dsimp [f]; have := mem_range.mp hj; omega
      simpa only [e] using four_product (f j) (f (v-1-j))
    _ = _ := by simp

/-- An elementary necessary condition for the left-endpoint margin test. -/
theorem quadratic_margin {w v i r t : ℕ} (shape : i+v+r=w) (hir : i<r)
    (margin : rising w t ^ v < rising v (t+i)^w) :
    4*(r-i)*t+4*w < (2*i+v+1)^2 := by
  let a := (t+1)*(t+w)
  let c := 2*(t+i)+v+1
  have h1 : (a^w)^v ≤ (rising w t ^ 2)^v := Nat.pow_le_pow_left (outer_pair w t) v
  have h2 : (rising w t ^ 2)^v < (rising v (t+i)^2)^w := by
    simpa only [←pow_mul, Nat.mul_comm 2 v, Nat.mul_comm 2 w] using Nat.pow_lt_pow_left margin (by decide : 2≠0)
  have h3 := Nat.pow_le_pow_left (inner_pair v (t+i)) w
  have hp : (4*a)^(w*v) < (c^2)^(w*v) := calc
    _ = (4^v)^w * (a^w)^v := by rw [mul_pow,←pow_mul,←pow_mul,Nat.mul_comm v w]
    _ < (4^v)^w * (rising v (t+i)^2)^w :=
      Nat.mul_lt_mul_of_pos_left (h1.trans_lt h2) (by positivity)
    _ = (4^v * rising v (t+i)^2)^w := (mul_pow ..).symm
    _ ≤ ((c^2)^v)^w := h3
    _ = _ := by rw [←pow_mul, Nat.mul_comm v w]
  have hlt : 4*a < c^2 := by
    by_contra! h
    exact (not_lt_of_ge (Nat.pow_le_pow_left h (w*v))) hp
  dsimp [a,c] at hlt
  have he : r = i+(r-i) := by omega
  generalize (r-i) = d at he ⊢
  rw [←shape,he] at hlt ⊢
  nlinarith

theorem short_left_endpoint {w v i r t : ℕ} (shape : i+v+r=w) (hir : i<r)
    (margin : rising w t ^ v < rising v (t+i)^w) : 4*(t+w)<w^2 := by
  have h := quadratic_margin shape hir margin
  have h1 : 1≤r-i := by omega
  have h2 : 2*i+v+1≤w := by omega
  have h3 := Nat.pow_le_pow_left h2 2
  have h4 := Nat.mul_le_mul_right t h1
  nlinarith

private theorem quartic_bound {w : ℕ} (hw : 13 ≤ w) : w^4 ≤ 4*2^w := by
  induction w, hw using Nat.le_induction with
  | base => decide
  | succ w hw ih =>
    rw [pow_succ 2, ←Nat.mul_assoc]
    have h : (w+1)^4 ≤ w^4*2 := by
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hw
      nlinarith [Nat.zero_le (k^4), Nat.zero_le (k^3), Nat.zero_le (k^2)]
    exact h.trans (Nat.mul_le_mul_right 2 ih)

private def prodRec : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k+1,t => prodRec k t * (t+k+1)

private theorem prodRec_eq (k t : ℕ) : prodRec k t = rising k t := by
  induction k with
  | zero => simp [prodRec,rising]
  | succ k ih => simp [prodRec, ih,rising,Finset.prod_range_succ]

private def smallCheck (w : ℕ) : Bool :=
  (List.range ((w+1)/2)).all (fun i => (List.range (w-2*i)).all (fun v =>
    !decide (1≤v ∧ w.Coprime v) || (List.range (w^2/4+1-w)).all (fun t =>
      decide ((2*(t+w))^2<2^w) || !decide (4*(t+w)<w^2 ∧
        prodRec w t ^ v < prodRec v (t+i)^w))))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem small_test : smallCheck 9 && smallCheck 10 && smallCheck 11 && smallCheck 12 := by
  decide +kernel

/-- Every coprime pair of interval widths in the pre-existing nonsingleton
obligation strictly avoids equality, for all nonnegative right endpoints. -/
theorem coprime_widths {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r)
    (hv : 1≤v) (hw : 8<w) (cop : w.Coprime v)
    (margin : rising w t ^ v < rising v (t+i)^w) :
    rising w t ^ v * rising v (s+r)^w ≠ rising w s ^ v * rising v (t+i)^w := by
  apply reduced_width_exclusion shape hir (by omega) (by omega) (by omega) cop (Nat.mul_comm ..)
  have hs := short_left_endpoint shape hir margin
  by_cases hh : 13≤w
  · have hb := quartic_bound hh
    have hc := Nat.pow_lt_pow_left hs (by decide : 2≠0)
    nlinarith
  · have hh9 := small_test
    simp only [Bool.and_eq_true] at hh9
    have H : smallCheck w = true := by
      obtain h|h|h|h : w=9 ∨ w=10 ∨ w=11 ∨ w=12 := by omega
      · exact h ▸ hh9.1.1.1
      · exact h ▸ hh9.1.1.2
      · exact h ▸ hh9.1.2
      · exact h ▸ hh9.2
    unfold smallCheck at H
    have hi := List.all_eq_true.mp H i (List.mem_range.mpr (by omega))
    have hj := List.all_eq_true.mp hi v (List.mem_range.mpr (by omega))
    have hvc : decide (1≤v ∧ w.Coprime v) = true := decide_eq_true ⟨hv,cop⟩
    rw [hvc] at hj
    simp only [Bool.not_true, Bool.false_or] at hj
    have hh' := List.all_eq_true.mp hj t (List.mem_range.mpr (by omega))
    have hdata : 4*(t+w)<w^2 ∧ prodRec w t ^ v < prodRec v (t+i)^w :=
      ⟨hs,by simpa only [prodRec_eq]⟩
    simpa [hdata] using hh'

/-- The reduced-width test expressed in the original exponents. -/
theorem divisor_width_exclusion {w v i r t s : ℕ} (shape : i+v+r=w)
    (hir : i<r) (hv : 0<v) (hsmall : (2*(t+w))^2 < 2^(w/w.gcd v)) :
    rising w t ^ v * rising v (s+r)^w ≠ rising w s ^ v * rising v (t+i)^w := by
  let g := w.gcd v
  let W := w/g
  let V := v/g
  have hw : 0<w := by omega
  have hg : 0<g := Nat.gcd_pos_of_pos_left v hw
  have hv' : V*g=v := Nat.div_mul_cancel (Nat.gcd_dvd_right ..)
  have hw' : W*g=w := Nat.div_mul_cancel (Nat.gcd_dvd_left ..)
  have hvg : 0<V := Nat.div_pos (Nat.gcd_le_right _ hv) hg
  have hVW : V<W := (Nat.mul_lt_mul_right hg).mp (by rw [hv',hw']; omega)
  have cross : v*W=w*V := by nth_rw 1 [←hv']; nth_rw 1 [←hw']; ring
  have ne := reduced_width_exclusion (s:=s) shape hir hv hvg hVW
    (Nat.coprime_div_gcd_div_gcd hg) cross hsmall
  intro eq
  apply ne
  apply Nat.pow_left_injective hg.ne'
  simpa only [mul_pow,←pow_mul,hv',hw'] using eq

private theorem octic_bound {n : ℕ} (h : 41≤n) : n^8≤4*2^n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [pow_succ 2, ←Nat.mul_assoc]
    have h : (n+1)^8 ≤ n^8*2 := by
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
      nlinarith [Nat.zero_le (k^8),Nat.zero_le (k^7),Nat.zero_le (k^6),
        Nat.zero_le (k^5),Nat.zero_le (k^4),Nat.zero_le (k^3),Nat.zero_le (k^2)]
    exact h.trans (Nat.mul_le_mul_right 2 ih)

/-- Any fixed inner width v admits only outer widths below max(41v,v²)
for a potential collision. The right endpoint is unrestricted. -/
theorem fixed_inner_width {w v i r t s : ℕ} (shape : i+v+r=w)
    (hir : i<r) (hv : 0<v) (hw : max (41*v) (v^2) ≤ w)
    (margin : rising w t ^ v < rising v (t+i)^w) :
    rising w t ^ v * rising v (s+r)^w ≠ rising w s ^ v * rising v (t+i)^w := by
  apply divisor_width_exclusion shape hir hv
  let g := w.gcd v
  let W := w/g
  have hg : 0<g := Nat.gcd_pos_of_pos_left v (by omega)
  have wd : W*g=w := Nat.div_mul_cancel (Nat.gcd_dvd_left ..)
  have gd : g≤v := Nat.gcd_le_right _ hv
  have h1 := (le_max_left (41*v) (v^2)).trans hw
  have h2 := (le_max_right (41*v) (v^2)).trans hw
  have h3 : 41≤W := (mul_le_mul_iff_left₀ hg).mp (by rw [wd]; exact (Nat.mul_le_mul_left 41 gd).trans h1)
  have h4 : g≤W := (mul_le_mul_iff_left₀ hg).mp (by rw [wd]; exact (Nat.mul_le_mul gd gd).trans (by simpa only [pow_two] using h2))
  have h5 : w≤W^2 := by rw [←wd,pow_two]; exact Nat.mul_le_mul_left W h4
  have h6 : w^4≤4*2^W := (Nat.pow_le_pow_left h5 4).trans (by simpa only [←pow_mul] using octic_bound h3)
  have h7 := Nat.pow_lt_pow_left (short_left_endpoint shape hir margin) (by decide : 2≠0)
  change (2*(t+w))^2 < 2^W
  nlinarith

/-- At the least crossing used by the registered parent reduction, a coprime
pair crosses strictly, at every outer width above eight. -/
theorem coprime_strict_crossing (i v r t : ℕ) (hir : i<r) (hv : 0<v)
    (hw : 8 < i + v + r) (hcop : (i+v+r).Coprime v)
    (margin : rising (i+v+r) t ^ v < rising v (t+i)^(i+v+r)) :
    let w := i+v+r
    let k := sInf {s : ℕ | rising w t^v * rising v (s+r)^w ≤ rising w s^v * rising v (t+i)^w}
    rising w t^v * rising v (k+r)^w < rising w k^v * rising v (t+i)^w := by
  let w := i+v+r
  let S := {s : ℕ | rising w t^v * rising v (s+r)^w ≤ rising w s^v * rising v (t+i)^w}
  have existsS : S.Nonempty := (OMA.R_mo_80550_R1.reduction_and_fixed_width.2.2 i v r hv hir).2 t margin
  exact lt_of_le_of_ne (Nat.sInf_mem existsS) (coprime_widths rfl hir hv hw hcop margin)

/-- The factorization at primes at least the outer width cannot increase.
This also holds for overlapping intervals and imposes no endpoint bound. -/
private theorem large_prime_le {w v i r t s p : ℕ} (shape : i+v+r=w)
    (hv : 0<v) (hvw : v<w) (hp : p.Prime) (hpw : w≤p)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    (rising w s).factorization p ≤ (rising w t).factorization p := by
  by_contra! h
  have bal := congrArg (fun z : ℕ => z.factorization p) eq
  rw [valprod _ _ _ _ p (rising_pos ..).ne' (rising_pos ..).ne',
      valprod _ _ _ _ p (rising_pos ..).ne' (rising_pos ..).ne'] at bal
  have hlt := Nat.mul_lt_mul_of_pos_left h hv
  have hd : 0 < (rising v (s+r)).factorization p := by
    by_contra! h0
    rw [show (rising v (s+r)).factorization p=0 by omega, Nat.mul_zero] at bal
    omega
  have hpd : p ∣ rising v (s+r) := by
    by_contra hn
    rw [Nat.factorization_eq_zero_of_not_dvd hn] at hd
    omega
  obtain ⟨j,hj,hpj⟩ := (hp.prime.dvd_finsetProd_iff _).mp hpd
  have hjv := mem_range.mp hj
  have hL := factorization_rising_of_large_prime hpw (show r+j<w by omega)
    (show p ∣ s+(r+j)+1 by simpa [Nat.add_assoc] using hpj)
  have hR := factorization_rising_of_large_prime (show v≤p by omega) hjv hpj
  have hsame : (rising w s).factorization p = (rising v (s+r)).factorization p := by
    simpa [Nat.add_assoc] using hL.trans (by simpa [Nat.add_assoc] using hR.symm)
  have hin := (Nat.factorization_le_iff_dvd (rising_pos v (t+i)).ne'
    (rising_pos w t).ne').mpr (inner_dvd w i v r t shape) p
  have D : ∃ d, (rising w s).factorization p = (rising w t).factorization p + d :=
    Nat.exists_eq_add_of_le h.le
  obtain ⟨d,hd'⟩ := D
  have hdpos : 0<d := by omega
  have hstrict := Nat.mul_lt_mul_of_pos_right hvw hdpos
  have hweak := Nat.mul_le_mul_left w hin
  rw [←hsame,hd',Nat.mul_add,Nat.mul_add] at bal
  omega

/-- At every prime p≥w an equality forces identical p-parts of both outer
intervals. Consequently the two normalized binomial coefficients have equal
p-parts as well. -/
theorem large_prime_balance {w v i r t s p : ℕ} (shape : i+v+r=w)
    (hv : 0<v) (hvw : v<w) (hp : p.Prime) (hpw : w≤p)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    ((s+w).choose w).factorization p = ((t+w).choose w).factorization p := by
  have h1 := large_prime_le shape hv hvw hp hpw eq
  have h2 := large_prime_le (show r+v+i=w by omega) hv hvw hp hpw eq.symm
  have h := le_antisymm h1 h2
  simp only [rising_eq_factorial_mul_choose,
    Nat.factorization_mul (Nat.factorial_pos w).ne' (Nat.choose_pos (show w ≤ s + w by omega)).ne',
    Nat.factorization_mul (Nat.factorial_pos w).ne' (Nat.choose_pos (show w ≤ t + w by omega)).ne',
    Finsupp.add_apply] at h
  omega

/-- The numerator of the reduced binomial ratio is bounded by the largest
right endpoint to the power floor(w/2). -/
private theorem binomial_bound {w v i r t s : ℕ} (shape : i+v+r=w)
    (hv : 0<v) (hvw : v<w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    (s+w).choose w ≤ (t+w).choose w * (s+w)^(w/2) := by
  let A := (t+w).choose w
  let B := (s+w).choose w
  let g := B.gcd A
  let K := B/g
  let L := A/g
  have ha : 0<A := Nat.choose_pos (by omega)
  have hb : 0<B := Nat.choose_pos (by omega)
  have hg : 0<g := Nat.gcd_pos_of_pos_left A hb
  have hk : 0<K := Nat.div_pos (Nat.gcd_le_left A hb) hg
  have hl : 0<L := Nat.div_pos (Nat.gcd_le_right B ha) hg
  have hb' : K*g=B := Nat.div_mul_cancel (Nat.gcd_dvd_left B A)
  have ha' : L*g=A := Nat.div_mul_cancel (Nat.gcd_dvd_right B A)
  have cop : K.Coprime L := Nat.coprime_div_gcd_div_gcd hg
  have support : ∀ p∈K.primeFactors, p<w := by
    intro p hp
    by_contra! hpw
    have pr := Nat.prime_of_mem_primeFactors hp
    have hpk := Nat.dvd_of_mem_primeFactors hp
    have hn : ¬p∣L := fun hpl => pr.not_dvd_one (cop.gcd_eq_one ▸ Nat.dvd_gcd hpk hpl)
    have h := large_prime_balance shape hv hvw pr hpw eq
    change B.factorization p = A.factorization p at h
    rw [←hb',←ha',Nat.factorization_mul hk.ne' hg.ne',Nat.factorization_mul hl.ne' hg.ne',
      Finsupp.add_apply,Finsupp.add_apply,Nat.factorization_eq_zero_of_not_dvd hn] at h
    have := pr.factorization_pos_of_dvd hk.ne' hpk
    omega
  have bound : K≤(s+w)^(w/2) := calc
    _ = ∏ p ∈ K.primeFactors, p ^ K.factorization p := Nat.prod_primeFactors_pow_factorization hk.ne'
    _ ≤ ∏ _p ∈ K.primeFactors, (s+w) := by
      apply Finset.prod_le_prod (fun _ _ => Nat.zero_le _)
      intro p hp
      have pr := Nat.prime_of_mem_primeFactors hp
      have hh := congrArg (fun z : ℕ => z.factorization p) hb'
      rw [Nat.factorization_mul hk.ne' hg.ne', Finsupp.add_apply] at hh
      exact (Nat.pow_le_pow_right pr.pos (show K.factorization p ≤ B.factorization p by omega)).trans
        (Nat.pow_factorization_choose_le (by omega))
    _ = (s+w)^K.primeFactors.card := by simp
    _ ≤ _ := Nat.pow_le_pow_right (by omega) (card_primeFactors_le_half support)
  change B ≤ A * (s+w)^(w/2)
  rw [←hb',Nat.mul_comm K]
  exact Nat.mul_le_mul (Nat.le_of_dvd ha (Nat.gcd_dvd_right B A)) bound

/-- Every collision obeys a uniform polynomial bound for the right endpoint,
even for noncoprime widths. -/
theorem polynomial_endpoint {w v i r t s : ℕ} (shape : i+v+r=w)
    (hv : 0<v) (hvw : v<w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    s+1 ≤ 2*(t+w)^2 := by
  have bound := binomial_bound shape hv hvw eq
  have h1 : (s+1)^w ≤ rising w s := by
    calc
      _ = ∏ _j ∈ range w, (s+1) := by simp
      _ ≤ _ := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j _ => by change s + 1 ≤ s + j + 1; omega)
  have h2 : rising w t ≤ (t+w)^w := by
    calc
      _ ≤ ∏ _j ∈ range w, (t+w) := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j hj => by
        change t + j + 1 ≤ t + w; have := mem_range.mp hj; omega)
      _ = _ := by simp
  have h3 : rising w s ≤ rising w t*(s+w)^(w/2) := by
    simpa only [rising_eq_factorial_mul_choose,Nat.mul_assoc] using Nat.mul_le_mul_left (w.factorial) bound
  have h4 := Nat.pow_le_pow_left (h1.trans (h3.trans (Nat.mul_le_mul_right _ h2))) 2
  have h5 : ((s+w)^(w/2))^2 ≤ (s+w)^w := by
    rw [←pow_mul]; exact Nat.pow_le_pow_right (by omega) (by omega)
  have h6 : ((s+1)^2)^w ≤ ((t+w)^2*(s+w))^w := calc
    _ = ((s+1)^w)^2 := by rw [←pow_mul,←pow_mul,Nat.mul_comm 2 w]
    _ ≤ _ := h4
    _ = ((t+w)^w)^2 * ((s+w)^(w/2))^2 := mul_pow .. 
    _ ≤ ((t+w)^w)^2*(s+w)^w := Nat.mul_le_mul_left _ h5
    _ = _ := by rw [mul_pow,←pow_mul,←pow_mul,Nat.mul_comm w 2]
  have h7 := (Nat.pow_le_pow_iff_left (by omega : w≠0)).mp h6
  by_cases hs : s+w≤2*(s+1)
  · apply (mul_le_mul_iff_left₀ (by omega : 0<s+1)).mp
    calc
      (s+1)*(s+1) = (s+1)^2 := (pow_two _).symm
      _ ≤ (t+w)^2*(s+w) := h7
      _ ≤ (t+w)^2*(2*(s+1)) := Nat.mul_le_mul_left _ hs
      _ = _ := by ring
  · have hh : s+1≤t+w := by omega
    exact hh.trans (by nlinarith [Nat.le_self_pow (by decide : 2≠0) (t+w)])

theorem quartic_search_region {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r)
    (hv : 0<v) (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    4*(t+w)<w^2 ∧ 8*(s+1)<w^4 := by
  have lt := short_left_endpoint shape hir margin
  have le := polynomial_endpoint shape hv (by omega) eq
  have sq := Nat.pow_lt_pow_left lt (by decide : 2≠0)
  exact ⟨lt,by nlinarith⟩
/-- The reduced outer width of any collision grows at most logarithmically
with the actual width. -/
theorem reduced_width_necessary {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r)
    (hv : 0<v) (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    4*2^(w/w.gcd v)<w^4 := by
  have hh : 2^(w/w.gcd v) ≤ (2*(t+w))^2 := by
    by_contra! h
    exact divisor_width_exclusion shape hir hv h eq
  have h := Nat.pow_lt_pow_left (short_left_endpoint shape hir margin) (by decide : 2≠0)
  nlinarith

private theorem prodRec_mod {p x y : ℕ} (h : x ≡ y [MOD p]) (w : ℕ) :
    prodRec w x ≡ prodRec w y [MOD p] := by
  induction w with
  | zero => rfl
  | succ w ih => exact ih.mul ((h.add_right w).add_right 1)

private def pairL (w r t s : ℕ) := prodRec w t * prodRec 2 (s+r)^(w/2-1)
private def pairR (w i r t s : ℕ) :=
  prodRec r s * prodRec i (s+r+2) * prodRec 2 (t+i)^(w/2)

private theorem pair_balance {w i r t s : ℕ} (shape : i+2+r=w) (ev : w%2=0)
    (eq : rising w t ^ 2 * rising 2 (s+r)^w = rising w s ^ 2 * rising 2 (t+i)^w) :
    pairL w r t s = pairR w i r t s := by
  have we : w/2*2=w := by omega
  have red : rising w t * rising 2 (s+r)^(w/2) = rising w s * rising 2 (t+i)^(w/2) := by
    apply Nat.pow_left_injective (by decide : 2≠0)
    simpa only [mul_pow,←pow_mul,we] using eq
  have outer : rising w s = (rising r s * rising 2 (s+r)) * rising i (s+r+2) := by
    rw [show w=r+2+i by omega, rising_add, rising_add]; simp [Nat.add_assoc]
  have step : rising 2 (s+r)^(w/2-1) * rising 2 (s+r) = rising 2 (s+r)^(w/2) := by
    rw [←pow_succ, show w/2-1+1=w/2 by omega]
  simp only [pairL,pairR,prodRec_eq]
  apply Nat.mul_right_cancel (rising_pos 2 (s+r))
  calc
    _ = rising w t * rising 2 (s+r)^(w/2) := by rw [Nat.mul_assoc,step]
    _ = rising w s * rising 2 (t+i)^(w/2) := red
    _ = _ := by rw [outer]; ring

private def twoMod (w i r t p : ℕ) : Bool :=
  (List.range p).all (fun z => decide (pairL w r t z % p ≠ pairR w i r t z % p) ||
    ((z+t+w+1)%p==0))

private theorem twoMod_sound {w i r t s p : ℕ} (hp : 0<p) (h : twoMod w i r t p)
    (eq : pairL w r t s = pairR w i r t s) : p ∣ s+t+w+1 := by
  have hc := List.all_eq_true.mp h (s%p) (List.mem_range.mpr (Nat.mod_lt _ hp))
  have hz : s%p ≡ s [MOD p] := Nat.mod_modEq _ _
  have hL : pairL w r t (s%p) ≡ pairL w r t s [MOD p] :=
    ((prodRec_mod (hz.add_right r) 2).pow _).mul_left _
  have hR : pairR w i r t (s%p) ≡ pairR w i r t s [MOD p] :=
    ((prodRec_mod hz r).mul (prodRec_mod ((hz.add_right r).add_right 2) i)).mul_right _
  have same : pairL w r t (s%p)%p = pairR w i r t (s%p)%p := by
    rw [show pairL w r t (s%p)%p = pairL w r t s%p from hL,eq]
    exact hR.symm
  have ht := ((hz.add_right t).add_right w).add_right 1
  apply Nat.dvd_of_mod_eq_zero
  rw [←show (s%p+t+w+1)%p=(s+t+w+1)%p from ht]
  simpa [same] using hc

private def twoPrimes : ℕ → ℕ → ℕ → ℕ × ℕ
  | 12, 4, 0 => (13, 47)
  | 14, 5, 0 => (19, 37)
  | 14, 5, 1 => (23, 29)
  | 16, 6, 0 => (23, 31)
  | 16, 6, 1 => (23, 31)
  | 16, 6, 2 => (29, 31)
  | 16, 6, 3 => (29, 31)
  | 18, 7, 0 => (29, 31)
  | 18, 7, 1 => (31, 37)
  | 18, 7, 2 => (23, 37)
  | 18, 7, 3 => (31, 37)
  | 18, 7, 4 => (37, 43)
  | 18, 7, 5 => (31, 37)
  | 20, 7, 0 => (31, 41)
  | 20, 8, 0 => (29, 31)
  | 20, 8, 1 => (31, 37)
  | 20, 8, 2 => (29, 41)
  | 20, 8, 3 => (31, 37)
  | 20, 8, 4 => (37, 41)
  | 20, 8, 5 => (37, 41)
  | 20, 8, 6 => (37, 53)
  | 20, 8, 7 => (47, 53)
  | 22, 8, 1 => (31, 37)
  | 22, 9, 1 => (31, 37)
  | 22, 9, 2 => (37, 47)
  | 22, 9, 3 => (37, 41)
  | 22, 9, 4 => (43, 47)
  | 22, 9, 5 => (37, 41)
  | 22, 9, 6 => (41, 43)
  | 22, 9, 7 => (43, 53)
  | 22, 9, 8 => (43, 53)
  | 22, 9, 9 => (43, 53)
  | 24, 10, 8 => (53, 59)
  | 24, 10, 9 => (47, 59)
  | 24, 10, 10 => (53, 59)
  | 24, 10, 11 => (43, 59)
  | 24, 10, 12 => (53, 59)
  | _, _, _ => (0,0)

private def twoCert (w i r t : ℕ) :=
  let pq := twoPrimes w i t
  decide (0<pq.1 ∧ 0<pq.2 ∧ pq.1.Coprime pq.2 ∧ 2*(t+w)^2+t+w+1<pq.1*pq.2) &&
    twoMod w i r t pq.1 && twoMod w i r t pq.2

private def twoScan (w : ℕ) : Bool :=
  if 8<w ∧ w%2=0 then
    (List.range w).all fun i =>
      let r := w-i-2
      if i<r then
        (List.range ((2*i+3)^2/(4*(r-i))+1)).all fun t =>
          if (2*(t+w))^2<2^(w/2) then true
          else if prodRec w t ^ 2 < prodRec 2 (t+i)^w then twoCert w i r t else true
      else true
  else true

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem two_scan : (List.range 38).all twoScan := by decide +kernel

private theorem finite_two {w i r t s : ℕ} (shape : i+2+r=w) (hir : i<r)
    (hw : 8<w) (h38 : w<38) (ev : w%2=0)
    (margin : rising w t ^ 2 < rising 2 (t+i)^w)
    (small : ¬(2*(t+w))^2<2^(w/2))
    (eq : rising w t ^ 2 * rising 2 (s+r)^w = rising w s ^ 2 * rising 2 (t+i)^w) : False := by
  have H := List.all_eq_true.mp two_scan w (List.mem_range.mpr h38)
  unfold twoScan at H
  rw [if_pos ⟨hw,ev⟩] at H
  have I := List.all_eq_true.mp H i (List.mem_range.mpr (by omega))
  dsimp only at I
  rw [show w-i-2=r by omega, if_pos hir] at I
  have bound := quadratic_margin shape hir margin
  have hr : 0<4*(r-i) := by omega
  have tbound : t≤(2*i+3)^2/(4*(r-i)) := by
    apply (Nat.le_div_iff_mul_le hr).mpr
    nlinarith
  have T := List.all_eq_true.mp I t (List.mem_range.mpr (by omega))
  have margin' : prodRec w t ^ 2 < prodRec 2 (t+i)^w := by simpa only [prodRec_eq]
  rw [if_neg small, if_pos margin'] at T
  simp only [twoCert, Bool.and_eq_true, decide_eq_true_eq] at T
  obtain ⟨⟨⟨hp,hq,cop,large⟩,hp'⟩,hq'⟩ := T
  have bal := pair_balance shape ev eq
  have pd := twoMod_sound hp hp' bal
  have qd := twoMod_sound hq hq' bal
  have hd := cop.mul_dvd_of_dvd_of_dvd pd qd
  have num := Nat.le_of_dvd (by omega : 0<s+t+w+1) hd
  have hb := polynomial_endpoint shape (by omega) (by omega) eq
  omega

private theorem two_medium :
    (List.range 82).all (fun w => decide (w<38 ∨ w%2=1 ∨ w^4≤4*2^(w/2))) := by decide +kernel

/-- All two-term inner intervals in the registered problem cross strictly,
including every even outer width and unrestricted integer endpoints. -/
theorem two_inner_width {w i r t s : ℕ} (shape : i+2+r=w) (hir : i<r)
    (hw : 8<w) (margin : rising w t ^ 2 < rising 2 (t+i)^w) :
    rising w t ^ 2 * rising 2 (s+r)^w ≠ rising w s ^ 2 * rising 2 (t+i)^w := by
  by_cases cop : w.Coprime 2
  · exact coprime_widths shape hir (by decide) hw cop margin
  have ev : w%2=0 := by
    by_contra! h
    exact cop (Nat.coprime_two_right.mpr (Nat.odd_iff.mpr (by omega)))
  have gcd : w.gcd 2=2 := Nat.gcd_eq_right (Nat.dvd_of_mod_eq_zero ev)
  by_cases hi : 82≤w
  · exact fixed_inner_width shape hir (by decide) (by simpa using hi) margin
  intro eq
  have ne := reduced_width_necessary shape hir (by decide) margin eq
  rw [gcd] at ne
  have med := List.all_eq_true.mp two_medium w (List.mem_range.mpr (by omega))
  have hm : w<38 ∨ w%2=1 ∨ w^4≤4*2^(w/2) := of_decide_eq_true med
  have sm : ¬(2*(t+w))^2<2^(w/2) := by
    intro hs; exact divisor_width_exclusion shape hir (by decide) (by simpa only [gcd] using hs) eq
  exact finite_two shape hir hw (by omega) ev margin sm eq


/-- The extra contribution to the right binomial is supported below w and
divides the seventh power of lcm(1,...,w). This uses the quartic endpoint
bound and Kummer's bound on the prime powers in a binomial coefficient. -/
theorem lcm_ratio {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    (s+w).choose w ∣ (t+w).choose w * (Nat.lcmUpto w)^7 := by
  have hh := quartic_search_region shape hir hv margin eq
  have hw : 1≤w := by omega
  have hw' : w≤w^4 := Nat.le_self_pow (by decide : 4≠0) w
  have hsw : s+w≤w^4 := by
    have H := Nat.pow_le_pow_left (show 2≤w by omega) 3
    have H2 : 8*w≤w^4 := by
      calc
        _ ≤ w^3*w := Nat.mul_le_mul_right w H
        _ = _ := (pow_succ w 3).symm
    omega
  apply (Nat.factorization_prime_le_iff_dvd (Nat.choose_pos (by omega)).ne'
    (Nat.mul_pos (Nat.choose_pos (by omega)) (pow_pos (Nat.lcmUpto_pos w) 7)).ne').mp
  intro p hp
  rw [Nat.factorization_mul (Nat.choose_pos (by omega)).ne'
    (pow_ne_zero _ (Nat.lcmUpto_ne_zero w)), Finsupp.add_apply,
    Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,Nat.factorization_lcmUpto w hp]
  by_cases pw : w≤p
  · rw [large_prime_balance shape hv (by omega) hp pw eq]; omega
  · have hl := Nat.log_pos hp.one_lt (show p≤w by omega)
    have hpow : w < p^(p.log w + 1) := Nat.lt_pow_succ_log_self hp.one_lt w
    have hb : p^((s+w).choose w).factorization p < p^(7*p.log w+1) := calc
      _ ≤ s+w := Nat.pow_factorization_choose_le (by omega)
      _ ≤ w^4 := hsw
      _ < (p^(p.log w+1))^4 := Nat.pow_lt_pow_left hpow (by decide)
      _ = p^((p.log w+1)*4) := (pow_mul ..).symm
      _ ≤ _ := Nat.pow_le_pow_right hp.pos (by omega)
    have he : ((s+w).choose w).factorization p ≤ 7*p.log w := by
      by_contra! h
      exact (not_lt_of_ge (Nat.pow_le_pow_right hp.pos (by omega))) hb
    omega

private theorem lcm_split {m n : ℕ} (hm : 0 < m) (hn : n ≤ m) :
    Nat.lcmUpto (m+n) ∣ Nat.lcmUpto m * (m+n).choose n := by
  apply (Nat.factorization_prime_le_iff_dvd (Nat.lcmUpto_ne_zero _) (Nat.mul_ne_zero
    (Nat.lcmUpto_ne_zero _) (Nat.choose_pos (by omega)).ne')).mp
  intro p hp
  rw [Nat.factorization_mul (Nat.lcmUpto_ne_zero _) (Nat.choose_pos (by omega)).ne',
    Finsupp.add_apply,Nat.factorization_lcmUpto _ hp,Nat.factorization_lcmUpto _ hp]
  let a := p.log m
  let e := p.log (m+n)
  have he : e ≤ a+1 := by
    have H := Nat.lt_pow_succ_log_self hp.one_lt m
    have H' : m + n < p^(a+1+1) := by
      rw [pow_succ]
      change m < p^(a+1) at H
      calc
        m+n ≤ m*2 := by omega
        _ < p^(a+1)*2 := Nat.mul_lt_mul_of_pos_right H (by decide)
        _ ≤ _ := Nat.mul_le_mul_left _ hp.two_le
    have := Nat.log_lt_of_lt_pow (by omega : m+n≠0) H'
    exact Nat.le_of_lt_succ this
  by_cases he' : e ≤ a
  · exact he'.trans (Nat.le_add_right ..)
  have heq : e=a+1 := by omega
  have Hbig : m < p^e := by rw [heq]; exact Nat.lt_pow_succ_log_self hp.one_lt m
  have Hlow : p^e ≤ m+n := Nat.pow_log_le_self p (by omega)
  have hdiv : 0 < ((m+n).choose n).factorization p := by
    rw [Nat.factorization_choose' hp (show p.log (m+n) < e+1 by exact Nat.lt_succ_self _)]
    apply Finset.card_pos.mpr
    refine ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨by omega,by omega⟩,?_⟩⟩
    rw [Nat.mod_eq_of_lt (hn.trans_lt Hbig),Nat.mod_eq_of_lt Hbig]
    omega
  change e ≤ a+_
  omega

private theorem lcm_four_pow (w : ℕ) : Nat.lcmUpto w  ≤  4^w := by
  induction w using Nat.strong_induction_on with
  | h w ih =>
    by_cases hw : w < 2
    · interval_cases w <;> decide +kernel
    let m := w/2
    let M := w-m
    have ht : M+m=w := by dsimp [m,M]; omega
    have hs : m ≤ M := by dsimp [m,M]; omega
    have hm : 0 < M := by dsimp [m,M]; omega
    have hlt : M < w := by dsimp [m,M]; omega
    have split := lcm_split hm hs
    rw [ht] at split
    have size : w.choose m  ≤  4^m := by
      have disj : w=2*m ∨ w=2*m+1 := by dsimp [m]; omega
      rcases disj with h|h
      · calc
          _  ≤  2^w := Nat.choose_le_two_pow .. 
          _ = _ := by rw [h,pow_mul]; norm_num
      · rw [h]; exact Nat.choose_middle_le_pow m
    calc
      _  ≤  Nat.lcmUpto M*w.choose m := Nat.le_of_dvd
        (Nat.mul_pos (Nat.lcmUpto_pos M) (Nat.choose_pos (by omega))) split
      _  ≤  4^M*4^m := Nat.mul_le_mul (ih M hlt) size
      _ = _ := by rw [←pow_add,ht]

/-- Uniformly over all interval widths, a collision forces the right endpoint
to be at most a constant times the left upper endpoint. Thus both endpoints
are O(w²). The constant here is explicit and deliberately coarse. -/
theorem linear_endpoint {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    s+1 ≤ 4^7*(t+w) := by
  have div := lcm_ratio shape hir hv margin eq
  have le := Nat.le_of_dvd
    (Nat.mul_pos (Nat.choose_pos (by omega)) (pow_pos (Nat.lcmUpto_pos w) 7)) div
  have h1 : (s+1)^w ≤ rising w s := by
    calc
      _ = ∏ _j ∈ range w, (s+1) := by simp
      _ ≤ _ := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j _ => by change s + 1 ≤ s + j + 1; omega)
  have h2 : rising w t ≤ (t+w)^w := by
    calc
      _ ≤ ∏ _j ∈ range w, (t+w) := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j hj => by
        change t + j + 1 ≤ t + w; have := mem_range.mp hj; omega)
      _ = _ := by simp
  have h3 : rising w s ≤ rising w t * (Nat.lcmUpto w)^7 := by
    simpa only [rising_eq_factorial_mul_choose,Nat.mul_assoc] using Nat.mul_le_mul_left (w.factorial) le
  apply (Nat.pow_le_pow_iff_left (by omega : w≠0)).mp
  calc
    _ ≤ _ := h1
    _ ≤ _ := h3
    _ ≤ (t+w)^w * (4^w)^7 := Nat.mul_le_mul h2 (Nat.pow_le_pow_left (lcm_four_pow w) 7)
    _ = _ := by rw [mul_pow,←pow_mul,←pow_mul,Nat.mul_comm w 7,Nat.mul_comm]


/-- Both endpoints of any collision satisfy quadratic bounds in the outer width. -/
theorem quadratic_region {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    4*(t+w)<w^2 ∧ s+1<4096*w^2 := by
  have hh := short_left_endpoint shape hir margin
  have h := linear_endpoint shape hir hv margin eq
  norm_num at h
  exact ⟨hh,by omega⟩

private theorem first_binomial (M B n : ℕ) :
    M^(n+1)+(n+1)*B*M^n ≤ (M+B)^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      _ ≤ (M^(n+1)+(n+1)*B*M^n)*(M+B) := by
        simp only [pow_succ]; nlinarith [Nat.zero_le ((n+1)*B^2*M^n)]
      _ ≤ (M+B)^(n+1)*(M+B) := Nat.mul_le_mul_right _ ih
      _ = _ := (pow_succ ..).symm


private theorem scaled_margins {w v i r t : ℕ} (shape : i+v+r=w) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+i)^w) :
    (2*(t+1))^i * (2*(t+i+v+1))^r < (2*(t+i)+v+1)^(i+r) := by
  let L := rising i t
  let U := rising v (t+i)
  let R := rising r (t+i+v)
  let M := 2*(t+i)+v+1
  have ho : rising w t=L*U*R := by
    rw [←shape,rising_add,rising_add]; simp [L,U,R,Nat.add_assoc]
  have low (z h : ℕ) : (z+1)^h ≤ rising h z := by
    calc
      _ = ∏ _j ∈ range h, (z+1) := by simp
      _ ≤ _ := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j _ => by change z+1≤z+j+1; omega)
  have hi : (L*R)^v < U^(i+r) := by
    apply (Nat.mul_lt_mul_right (pow_pos (rising_pos v (t+i)) v)).mp
    calc
      (L*R)^v * U^v = (rising w t)^v := by rw [ho,←mul_pow]; ring
      _ < U^w := margin
      _ = U^(i+r)*U^v := by rw [←pow_add]; congr 1; omega
  have hU : 2^v*U ≤ M^v := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
    calc
      _ = 4^v * U^2 := by rw [mul_pow,←pow_mul,Nat.mul_comm v 2,pow_mul]; norm_num
      _ ≤ (M^2)^v := inner_pair v (t+i)
      _ = _ := by rw [←pow_mul,←pow_mul,Nat.mul_comm 2 v]
  have hl := (Nat.pow_le_pow_left (Nat.mul_le_mul (low t i) (low (t+i+v) r)) v).trans_lt hi
  apply (Nat.pow_lt_pow_iff_left hv.ne').mp
  calc
    _ = (2^v)^(i+r) * ((t+1)^i*(t+i+v+1)^r)^v := by
      simp only [mul_pow,pow_add,←pow_mul]; ring
    _ < (2^v)^(i+r)*U^(i+r) := Nat.mul_lt_mul_of_pos_left hl (by positivity)
    _ = (2^v*U)^(i+r) := (mul_pow ..).symm
    _ ≤ (M^v)^(i+r) := Nat.pow_le_pow_left hU _
    _ = _ := by dsimp [M]; rw [←pow_mul,←pow_mul,Nat.mul_comm v (i+r)]

private theorem margin_block {A B M n k : ℕ} (hn : 0<n)
    (hk : 0<k) (size : M≤A*2^k)
    (hfar : n*B<M → A*M+n*A*B ≥ M^2) :
    M^(n*k+1) ≤ A*(M+B)^(n*k) := by
  by_cases big : M≤n*B
  · obtain ⟨j,hj⟩ : ∃ j,n=j+1 := ⟨n-1,by omega⟩
    have low : 2*M^n ≤ (M+B)^n := calc
      _ ≤ M^n+n*B*M^j := by
        have e := Nat.mul_le_mul_right (M^j) big
        rw [hj] at e ⊢
        rw [pow_succ]
        nlinarith
      _ ≤ _ := by simpa [hj] using first_binomial M B j
    calc
      _ = M*(M^n)^k := by rw [pow_succ,pow_mul]; ring
      _ ≤ (A*2^k)*(M^n)^k := Nat.mul_le_mul_right _ size
      _ = A*(2*M^n)^k := by rw [mul_pow]; ring
      _ ≤ A*((M+B)^n)^k := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left low _)
      _ = _ := by rw [pow_mul]
  · have small := hfar (by omega)
    have nn : n≤n*k := by simpa using Nat.mul_le_mul_left n (show 1≤k by omega)
    obtain ⟨j,hj⟩ : ∃ j,n*k=j+1 := ⟨n*k-1,by omega⟩
    have hmul := Nat.mul_le_mul_right (A*B) nn
    have small' : M^2 ≤ A*M+(n*k)*A*B := by nlinarith
    have h := Nat.mul_le_mul_right (M^j) small'
    calc
      _ = M^2*M^j := by rw [hj,pow_succ,pow_succ]; ring
      _ ≤ _ := h
      _ = A*(M^(n*k)+(n*k)*B*M^j) := by rw [hj,pow_succ]; ring
      _ ≤ _ := Nat.mul_le_mul_left _ (by simpa [hj] using first_binomial M B j)

/-- Every collision has bounded outer width at each fixed left margin.
The bound couples the left gap to the binary logarithm, independently
of both endpoints and the inner width. -/
theorem fixed_margin_width {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    let k := Nat.log 2 w + 1
    r < 2*(2*i+1)*i*k ∧ w ≤ 4*i*(4*i+3)*k^2 := by
  let A := 2*(t+1)
  let B := v+1
  let M := 2*(t+i)+v+1
  let C := 2*i+1
  let n := 2*C
  let k := Nat.log 2 w+1
  have hw : 0<w := by omega
  have hn : 0<n := by dsimp [n,C]; omega
  have hk : 0<k := Nat.zero_lt_succ _
  have gap : M≤A+C*B := by dsimp [M,A,C,B]; nlinarith
  have wh : w<2^k := Nat.lt_pow_succ_log_self (by decide) w
  have ma : M≤A*w := by dsimp [M,A]; rw [←shape]; nlinarith
  have size : M≤A*2^k := ma.trans (Nat.mul_le_mul_left _ wh.le)
  have near (small : n*B<M) : M^2≤A*M+n*A*B := by
    have half : M ≤ 2*A := by dsimp [n] at small; nlinarith
    have e1 := Nat.mul_le_mul_right M gap
    have e2 := Nat.mul_le_mul_right (C*B) half
    dsimp [n]; nlinarith
  have block := margin_block hn hk size near
  have strict := scaled_margins shape hv margin
  change A^i*(2*(t+i+v+1))^r < M^(i+r) at strict
  have eb : 2*(t+i+v+1)=M+B := by dsimp [M,B]; omega
  rw [eb] at strict
  have hr : r<n*k*i := by
    by_contra! h
    obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le h
    have b := Nat.pow_le_pow_left block i
    have bb := Nat.mul_le_mul b (Nat.pow_le_pow_left (Nat.le_add_right M B) z)
    apply (not_lt_of_ge (show M^(i+r) ≤ A^i*(M+B)^r from ?_)) strict
    calc
      _ = (M^(n*k+1))^i * M^z := by rw [←pow_mul,←pow_add,hz]; congr 1; ring
      _ ≤ _ := bb
      _ = _ := by rw [mul_pow,←pow_mul,hz,pow_add]; ring
  have div : w.gcd v ∣ i+r := by
    simpa only [show w-v=i+r by omega] using Nat.dvd_sub (Nat.gcd_dvd_left w v) (Nat.gcd_dvd_right w v)
  have g : w.gcd v ≤ i+r := Nat.le_of_dvd (by omega) div
  have ne := reduced_width_necessary shape hir hv margin eq
  have hi : 2^(w/w.gcd v)<2^(k*4) := calc
    _ ≤ 4*2^(w/w.gcd v) := by omega
    _ < w^4 := ne
    _ < (2^k)^4 := Nat.pow_lt_pow_left wh (by decide)
    _ = _ := (pow_mul ..).symm
  have W := (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp hi
  have ik : i ≤ i*k := by simpa using Nat.mul_le_mul_left i (show 1≤k by omega)
  refine ⟨by dsimp [n,C] at hr; change r<2*(2*i+1)*i*k; nlinarith,?_⟩
  change w≤4*i*(4*i+3)*k^2
  calc
    _ = (w/w.gcd v)*(w.gcd v) := (Nat.div_mul_cancel (Nat.gcd_dvd_left ..)).symm
    _ ≤ (k*4)*(i*k+n*k*i) := Nat.mul_le_mul W.le (by omega)
    _ = _ := by dsimp [n,C]; ring

private theorem fourth_log_cut {j : ℕ} (hj : 17≤j) : (j+1)^4≤2^j := by
  induction j,hj using Nat.le_induction with
  | base => decide
  | succ j hj ih =>
    have step : (j+1+1)^4 ≤ 2*(j+1)^4 := by
      obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hj
      nlinarith [Nat.zero_le (d^4),Nat.zero_le (d^3),Nat.zero_le (d^2)]
    simpa [pow_succ 2 j, Nat.mul_comm] using step.trans (Nat.mul_le_mul_left 2 ih)

/-- A polynomial cutoff for the entire left-margin family. The constant
131071 handles the small binary-logarithm range. -/
theorem polynomial_margin_cutoff {w v i r t s : ℕ} (shape : i+v+r=w) (hir : i<r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+i)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+i)^w) :
    w ≤ max 131071 ((4*i*(4*i+3))^2) := by
  let j := Nat.log 2 w
  let C := 4*i*(4*i+3)
  have bound : w≤C*(j+1)^2 := (fixed_margin_width shape hir hv margin eq).2
  by_cases hj : 17≤j
  · have cut := fourth_log_cut hj
    have low : 2^j≤w := Nat.pow_log_le_self 2 (by omega)
    have h := Nat.pow_le_pow_left bound 2
    have h' : w^2≤C^2*w := calc
      _ ≤ (C*(j+1)^2)^2 := h
      _ = C^2*(j+1)^4 := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ (cut.trans low)
    rw [pow_two] at h'
    exact (Nat.le_of_mul_le_mul_right h' (by omega)).trans (le_max_right ..)
  · have wh : w<2^(j+1) := Nat.lt_pow_succ_log_self (by decide) w
    have hi := Nat.pow_le_pow_right (by decide : 0<2) (show j+1≤17 by omega)
    exact (show w≤131071 by norm_num at hi; omega).trans (le_max_left ..)

private theorem left_scaled_margin {w v r t : ℕ} (shape : 1+v+r=w) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+1)^w) :
    let A := 2*(t+1)
    let B := v+1
    A*(A+2*B)^r < (A+B)^(r+1) := by
  let L := t+1
  let U := rising v (t+1)
  let R := rising r (t+1+v)
  let M := 2*L+(v+1)
  have ho : rising w t = L*U*R := by
    rw [←shape,rising_add,rising_add]
    simp [L,U,R,rising,Nat.add_assoc]
  have hr : (L+(v+1))^r ≤ R := by
    calc
      _ = ∏ _j ∈ range r, (L+(v+1)) := by simp
      _ ≤ _ := prod_le_prod (fun _ _ => Nat.zero_le _) (fun j _ => by
        change L+(v+1) ≤ t+1+v+j+1; dsimp [L]; omega)
  have hi : (L*R)^v < U^(r+1) := by
    apply (Nat.mul_lt_mul_right (pow_pos (rising_pos v (t+1)) v)).mp
    calc
      (L*R)^v * U^v = (rising w t)^v := by rw [ho,←mul_pow]; ring
      _ < U^w := margin
      _ = U^(r+1)*U^v := by rw [←pow_add]; congr 1; omega
  have hp := inner_pair v (t+1)
  have hU : 2^v*U ≤ M^v := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
    calc
      _ = 4^v * U^2 := by rw [mul_pow,←pow_mul,Nat.mul_comm v 2,pow_mul]; norm_num
      _ ≤ (M^2)^v := hp
      _ = _ := by rw [←pow_mul,←pow_mul,Nat.mul_comm 2 v]
  have hl := (Nat.pow_le_pow_left (Nat.mul_le_mul_left L hr) v).trans_lt hi
  apply (Nat.pow_lt_pow_iff_left hv.ne').mp
  calc
    _ = (2^v)^(r+1) * (L*(L+(v+1))^r)^v := by
      dsimp [L]; rw [show 2*(t+1)+2*(v+1)=2*((t+1)+(v+1)) by ring,mul_pow]
      simp only [mul_pow, pow_succ,←pow_mul]; ring
    _ < (2^v)^(r+1)*U^(r+1) := Nat.mul_lt_mul_of_pos_left hl (by positivity)
    _ = (2^v*U)^(r+1) := (mul_pow ..).symm
    _ ≤ (M^v)^(r+1) := Nat.pow_le_pow_left hU _
    _ = _ := by dsimp [M,L]; rw [←pow_mul,←pow_mul,Nat.mul_comm v (r+1)]

/-- With one term in the left margin, a surviving right margin has
logarithmic length at most twice the binary logarithm of the outer width. -/
theorem first_margin_geometry {w v r t : ℕ} (shape : 1+v+r=w) (hir : 1 < r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+1)^w) :
    2*(r-1)*(t+1)<v+1 ∧ 3^r < w*2^r := by
  let A := 2*(t+1)
  let B := v+1
  let M := A+B
  have h := left_scaled_margin shape hv margin
  change A*(A+2*B)^r < M^(r+1) at h
  have he : A+2*B=M+B := by dsimp [M]; omega
  rw [he] at h
  obtain ⟨n,hn⟩ : ∃ n, r=n+1 := ⟨r-1,by omega⟩
  have hbin := first_binomial M B n
  rw [←hn] at hbin
  have hh := (Nat.mul_le_mul_left A hbin).trans_lt h
  have hM : 0<M := by dsimp [M,A,B]; omega
  have hB : 0<B := by dsimp [B]; omega
  have hA : 0<A := by dsimp [A]; omega
  have hlin : A*r < M := by
    apply (Nat.mul_lt_mul_right (Nat.mul_pos hB (pow_pos hM n))).mp
    have H : A*M^r+(A*r)*(B*M^n) < A*M^r+M*(B*M^n) := calc
      _ = A*(M^r+r*B*M^n) := by ring
      _ < M^(r+1) := hh
      _ = _ := by rw [pow_succ M r,hn,pow_succ M n]; dsimp [M]; ring
    omega
  have hAB : A ≤ B := by
    have := Nat.mul_le_mul_left A (show 2≤r by omega)
    dsimp [M] at hlin
    omega
  have triple : 3*M≤2*(M+B) := by dsimp [M]; omega
  have fac : A*3^r < 2^r*M := by
    apply (Nat.mul_lt_mul_right (pow_pos hM r)).mp
    calc
      _ = A*(3*M)^r := by rw [mul_pow]; ring
      _ ≤ A*(2*(M+B))^r := Nat.mul_le_mul_left A (Nat.pow_le_pow_left triple _)
      _ = 2^r*(A*(M+B)^r) := by rw [mul_pow]; ring
      _ < 2^r*M^(r+1) := Nat.mul_lt_mul_of_pos_left h (by positivity)
      _ = _ := by rw [pow_succ]; ring
  have hMA : M ≤ A*w := by
    have aa := Nat.mul_le_mul_right (w-1) (show 1≤A by omega)
    have ww : w=(w-1)+1 := by omega
    calc
      _ ≤ A+A*(w-1) := by dsimp [M,B]; omega
      _ = _ := by nth_rw 2 [ww]; ring
  refine ⟨?_,?_⟩
  · have H := hlin
    change 2*(t+1)*r < 2*(t+1)+(v+1) at H
    rw [show r=(r-1)+1 by omega] at H
    nlinarith
  · apply (Nat.mul_lt_mul_left hA).mp
    exact fac.trans_le (by calc
      2^r*M ≤ 2^r*(A*w) := Nat.mul_le_mul_left _ hMA
      _ = _ := by ring)

private theorem log_cut {k : ℕ} (hk : 10≤k) : 8*(k+1)^2 < 2^k := by
  induction k, hk using Nat.le_induction with
  | base => decide
  | succ k hk ih =>
    rw [pow_succ 2 k]; nlinarith

theorem first_margin_width {w v r t s : ℕ} (shape : 1+v+r=w) (hir : 1 < r) (hv : 0<v)
    (margin : rising w t ^ v < rising v (t+1)^w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+1)^w) :
    w<1024 := by
  let k := Nat.log 2 w
  have hw : 0<w := by omega
  have rsmall := (first_margin_geometry shape hir hv margin).2
  have hr : r/2 ≤ k := by
    apply Nat.le_log_of_pow_le (by decide : 1<2)
    apply le_of_lt
    apply (Nat.mul_lt_mul_right (by positivity : 0<2^r)).mp
    apply lt_of_le_of_lt _ rsmall
    apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
    calc
      _ = 2^(r/2*2)*(4:ℕ)^r := by rw [mul_pow,←pow_mul,←pow_mul,Nat.mul_comm r 2]; congr 1; exact (pow_mul 2 2 r)
      _ ≤ 2^r*4^r := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) (by omega))
      _ = 8^r := (mul_pow ..).symm
      _ ≤ 9^r := Nat.pow_le_pow_left (by decide) _
      _ = _ := by rw [←pow_mul,Nat.mul_comm r 2,pow_mul]; norm_num
  have g : w.gcd v ≤ r+1 := by
    have d : w.gcd v ∣ w-v := Nat.dvd_sub (Nat.gcd_dvd_left ..) (Nat.gcd_dvd_right ..)
    rw [show w-v=r+1 by omega] at d
    exact Nat.le_of_dvd (by omega) d
  have bound := reduced_width_necessary shape hir hv margin eq
  have wh : w<2^(k+1) := Nat.lt_pow_succ_log_self (by decide) w
  have hi : 2^(w/w.gcd v) < 2^((k+1)*4) := calc
    _ ≤ 4*2^(w/w.gcd v) := by omega
    _ < w^4 := bound
    _ < (2^(k+1))^4 := Nat.pow_lt_pow_left wh (by decide)
    _ = _ := (pow_mul ..).symm
  have W := (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp hi
  have wbound : w ≤ 8*(k+1)^2 := calc
    _ = (w/w.gcd v)*(w.gcd v) := (Nat.div_mul_cancel (Nat.gcd_dvd_left ..)).symm
    _ ≤ ((k+1)*4)*(2*(k+1)) := Nat.mul_le_mul W.le (by omega)
    _ = _ := by ring
  by_contra! h
  have k10 : 10≤k := Nat.le_log_of_pow_le (by decide : 1<2) (by norm_num; omega)
  have := Nat.pow_log_le_self 2 hw.ne'
  change 2^k≤w at this
  exact (not_lt_of_ge this) (wbound.trans_lt (log_cut k10))

private theorem left_rec_mod {p x y : ℕ} (h : x ≡ y [MOD p]) (w : ℕ) :
    prodRec w x ≡ prodRec w y [MOD p] := by
  induction w with
  | zero => rfl
  | succ w ih => exact ih.mul ((h.add_right w).add_right 1)

private def gapL (w v r t s V : ℕ) := prodRec w t ^ V * prodRec v (s+r)
private def gapR (v r t s V : ℕ) :=
  (prodRec r s * (s+r+v+1))^V * prodRec v (t+1)^(V+1)

private theorem gap_balance {w v r t s V : ℕ} (shape : 1+v+r=w)
    (ve : V*(r+1)=v) (we : (V+1)*(r+1)=w)
    (eq : rising w t ^ v * rising v (s+r)^w = rising w s ^ v * rising v (t+1)^w) :
    gapL w v r t s V = gapR v r t s V := by
  let U := rising v (s+r)
  let A := rising w t
  let B := rising v (t+1)
  let D := rising r s*(s+r+v+1)
  have ho : rising w s = D*U := by
    rw [show w=r+v+1 by omega,rising_add,rising_add]
    have one : rising 1 (s+(r+v)) = s+r+v+1 := by simp [rising,Nat.add_assoc]
    rw [one]; dsimp [D,U]; ring
  have bal : A^V * U^(V+1) = (D*U)^V*B^(V+1) := by
    apply Nat.pow_left_injective (by omega : r+1≠0)
    change (A^V * U^(V+1))^(r+1) = ((D*U)^V * B^(V+1))^(r+1)
    rw [mul_pow (A^V) (U^(V+1)),mul_pow ((D*U)^V) (B^(V+1)),←pow_mul,←pow_mul,←pow_mul,←pow_mul,ve,we,←ho]
    exact eq
  have up : 0<U := rising_pos .. 
  simp only [gapL,gapR,prodRec_eq]
  change A^V * U = D^V*B^(V+1)
  apply Nat.mul_right_cancel (pow_pos up V)
  calc
    _ = A^V * U^(V+1) := by rw [pow_succ]; ring
    _ = _ := bal
    _ = _ := by rw [mul_pow]; ring

private def gapMod (w v r t V p : ℕ) : Bool :=
  (List.range p).all fun z => decide (gapL w v r t z V % p ≠ gapR v r t z V % p) ||
    ((z+t+w+1)%p==0)

private theorem gapMod_sound {w v r t V s p : ℕ} (hp : 0<p) (h : gapMod w v r t V p)
    (eq : gapL w v r t s V = gapR v r t s V) : p ∣ s+t+w+1 := by
  have hc := List.all_eq_true.mp h (s%p) (List.mem_range.mpr (Nat.mod_lt _ hp))
  have hz : s%p ≡ s [MOD p] := Nat.mod_modEq _ _
  have hL : gapL w v r t (s%p) V ≡ gapL w v r t s V [MOD p] :=
    (left_rec_mod (hz.add_right r) v).mul_left _
  have hR : gapR v r t (s%p) V ≡ gapR v r t s V [MOD p] :=
    (((left_rec_mod hz r).mul (((hz.add_right r).add_right v).add_right 1)).pow V).mul_right _
  have same : gapL w v r t (s%p) V%p = gapR v r t (s%p) V%p := by
    rw [show gapL w v r t (s%p) V%p = gapL w v r t s V%p from hL,eq]
    exact hR.symm
  have ht := ((hz.add_right t).add_right w).add_right 1
  apply Nat.dvd_of_mod_eq_zero
  rw [←show (s%p+t+w+1)%p=(s+t+w+1)%p from ht]
  simpa [same] using hc

private def gapPrimes : ℕ → ℕ → ℕ → ℕ × ℕ
  | 12, 2, 0 => (17, 19)
  | 15, 2, 0 => (23, 41)
  | 18, 2, 0 => (29, 31)
  | 18, 2, 1 => (29, 41)
  | 21, 2, 0 => (31, 37)
  | 21, 2, 1 => (31, 41)
  | 24, 2, 0 => (37, 67)
  | 24, 2, 1 => (37, 41)
  | 27, 2, 0 => (37, 41)
  | 27, 2, 1 => (41, 47)
  | 27, 2, 2 => (41, 43)
  | 30, 2, 0 => (43, 59)
  | 30, 2, 1 => (43, 47)
  | 30, 2, 2 => (47, 53)
  | 33, 2, 0 => (47, 59)
  | 33, 2, 1 => (47, 59)
  | 33, 2, 2 => (53, 59)
  | 33, 2, 3 => (53, 59)
  | 36, 2, 0 => (53, 59)
  | 36, 2, 1 => (53, 59)
  | 36, 2, 2 => (53, 59)
  | 36, 2, 3 => (53, 59)
  | 40, 3, 0 => (59, 67)
  | 44, 3, 0 => (61, 71)
  | 48, 3, 0 => (67, 73)
  | 52, 3, 0 => (73, 79)
  | _, _, _ => (0,0)

private def gapCert (w v r t : ℕ) :=
  let pq := gapPrimes w r t
  let V := v/(r+1)
  decide (V*(r+1)=v ∧ (V+1)*(r+1)=w ∧ 0<pq.1 ∧ 0<pq.2 ∧ pq.1.Coprime pq.2 ∧
    2*(t+w)^2+t+w+1<pq.1*pq.2) && gapMod w v r t V pq.1 && gapMod w v r t V pq.2

private def scanGap (w : ℕ) : Bool :=
  if 8<w then (List.range 18).all fun r =>
    let v := w-r-1
    if 1<r ∧ 0<v ∧ ¬w.Coprime v ∧ 3^r < w*2^r ∧ 2^(w/w.gcd v)≤(3*w)^2 then
      (List.range ((v+1)/(2*(r-1))+1)).all fun t =>
        if 2*(r-1)*(t+1)<v+1 ∧ 2^(w/w.gcd v)≤(2*(t+w))^2 ∧ prodRec w t^v<prodRec v (t+1)^w
          then gapCert w v r t else true
    else true
  else true

private def scanBlock (b : ℕ) := (List.range 32).all fun k => scanGap (32*b+k)
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_0 : scanBlock 0 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_1 : scanBlock 1 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_2 : scanBlock 2 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_3 : scanBlock 3 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_4 : scanBlock 4 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_5 : scanBlock 5 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_6 : scanBlock 6 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_7 : scanBlock 7 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_8 : scanBlock 8 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_9 : scanBlock 9 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_10 : scanBlock 10 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_11 : scanBlock 11 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_12 : scanBlock 12 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_13 : scanBlock 13 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_14 : scanBlock 14 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_15 : scanBlock 15 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_16 : scanBlock 16 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_17 : scanBlock 17 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_18 : scanBlock 18 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_19 : scanBlock 19 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_20 : scanBlock 20 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_21 : scanBlock 21 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_22 : scanBlock 22 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_23 : scanBlock 23 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_24 : scanBlock 24 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_25 : scanBlock 25 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_26 : scanBlock 26 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_27 : scanBlock 27 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_28 : scanBlock 28 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_29 : scanBlock 29 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_30 : scanBlock 30 := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem block_31 : scanBlock 31 := by decide +kernel
private theorem block_all (b : ℕ) (hb : b<32) : scanBlock b := by
  interval_cases b
  · exact block_0
  · exact block_1
  · exact block_2
  · exact block_3
  · exact block_4
  · exact block_5
  · exact block_6
  · exact block_7
  · exact block_8
  · exact block_9
  · exact block_10
  · exact block_11
  · exact block_12
  · exact block_13
  · exact block_14
  · exact block_15
  · exact block_16
  · exact block_17
  · exact block_18
  · exact block_19
  · exact block_20
  · exact block_21
  · exact block_22
  · exact block_23
  · exact block_24
  · exact block_25
  · exact block_26
  · exact block_27
  · exact block_28
  · exact block_29
  · exact block_30
  · exact block_31

private theorem high_r {r : ℕ} (h : 18≤r) : 1024*2^r ≤ 3^r := by
  induction r,h using Nat.le_induction with
  | base => decide
  | succ r hr ih =>
    rw [pow_succ 2, pow_succ 3, ←Nat.mul_assoc]
    exact (Nat.mul_le_mul_right 2 ih).trans (Nat.mul_le_mul_left _ (by decide))

/-- No positive collision at any nonnegative right endpoint when the
left margin has length one, independently of both interval widths. -/
theorem one_left_margin {w v r t s : ℕ} (shape : 1+v+r=w) (hir : 1 < r) (hv : 0<v)
    (hw : 8<w) (margin : rising w t ^ v < rising v (t+1)^w) :
    rising w t ^ v * rising v (s+r)^w ≠ rising w s ^ v * rising v (t+1)^w := by
  by_cases cop : w.Coprime v
  · exact coprime_widths shape hir hv hw cop margin
  intro eq
  have size := first_margin_width shape hir hv margin eq
  obtain ⟨ta,ra⟩ := first_margin_geometry shape hir hv margin
  have small : 2^(w/w.gcd v) ≤ (2*(t+w))^2 := by
    by_contra! h; exact divisor_width_exclusion shape hir hv h eq
  have rb : r<18 := by
    by_contra! h; have H := high_r h
    exact (not_lt_of_ge ((Nat.mul_le_mul_right _ size.le).trans H)) ra
  have tsmall : 2*t≤w := by
    have := Nat.mul_le_mul_right (t+1) (show 2≤2*(r-1) by omega)
    omega
  have wsmall := small.trans (Nat.pow_le_pow_left (show 2*(t+w) ≤ 3*w by omega) 2)
  have T0 := List.all_eq_true.mp (block_all (w/32) (by omega)) (w%32)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  rw [show 32*(w/32)+w%32=w by omega,scanGap,if_pos hw] at T0
  have R := List.all_eq_true.mp T0 r (List.mem_range.mpr rb)
  dsimp only at R
  rw [show w-r-1=v by omega,if_pos ⟨hir,hv,cop,ra,wsmall⟩] at R
  have hrt : t≤(v+1)/(2*(r-1)) := by
    apply (Nat.le_div_iff_mul_le (by omega)).mpr
    nlinarith
  have T := List.all_eq_true.mp R t (List.mem_range.mpr (by omega))
  have m : prodRec w t^v<prodRec v (t+1)^w := by simpa only [prodRec_eq] using margin
  rw [if_pos ⟨ta,small,m⟩] at T
  simp only [gapCert,Bool.and_eq_true,decide_eq_true_eq] at T
  obtain ⟨⟨⟨ve,we,hp,hq,pq,large⟩,hp'⟩,hq'⟩ := T
  have bal := gap_balance shape ve we eq
  have hd := pq.mul_dvd_of_dvd_of_dvd (gapMod_sound hp hp' bal) (gapMod_sound hq hq' bal)
  have low := Nat.le_of_dvd (by omega : 0<s+t+w+1) hd
  have hb := polynomial_endpoint shape hv (by omega) eq
  omega

/-- The precise least-crossing assertion of the registered reduction for
the union of the proved shape families. -/
theorem strict_crossing_solved_classes (i v r t : ℕ) (hir : i < r) (hv : 0 < v)
    (hw : 8 < i + v + r) (margin : rising (i+v+r) t ^ v < rising v (t+i)^(i+v+r))
    (scope : (i+v+r).Coprime v ∨ v=2 ∨ i=1 ∨ max (41*v) (v^2) ≤ i+v+r) :
    let w := i+v+r
    let k := sInf {s : ℕ | rising w t^v * rising v (s+r)^w ≤ rising w s^v * rising v (t+i)^w}
    rising w t^v * rising v (k+r)^w < rising w k^v * rising v (t+i)^w := by
  let w := i+v+r
  let S := {s : ℕ | rising w t^v * rising v (s+r)^w ≤ rising w s^v * rising v (t+i)^w}
  have existsS : S.Nonempty := (OMA.R_mo_80550_R1.reduction_and_fixed_width.2.2 i v r hv hir).2 t margin
  refine lt_of_le_of_ne (show sInf S ∈ S from Nat.sInf_mem existsS) ?_
  rcases scope with hp|rfl|rfl|large
  · exact coprime_widths rfl hir hv hw hp margin
  · exact two_inner_width rfl hir hw margin
  · exact one_left_margin rfl hir hv hw margin
  · exact fixed_inner_width rfl hir hv large margin
end OMA.MO80550Widths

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


/-- All singleton collisions are excluded under the left-margin test;
the geometric condition is independent of the size of the right endpoint. -/
theorem OMA.MO80550.unbounded_singleton {w i r t s : ℕ} (shape : i+1+r=w)
    (hir : i<r) (hw : 8<w)
    (margin : (∏ j ∈ range w, (t+j+1)) < (t+i+1)^w) :
    (∏ j ∈ range w, (t+j+1))*(s+r+1)^w ≠ (∏ j ∈ range w, (s+j+1))*(t+i+1)^w := by
  have one (z : ℕ) : OMA.MO80550Widths.rising 1 z = z+1 := by
    simp [OMA.MO80550Widths.rising]
  have atw (z : ℕ) : OMA.MO80550Widths.rising w z = ∏ j ∈ range w, (z+j+1) := rfl
  have margin' : OMA.MO80550Widths.rising w t ^ 1 < OMA.MO80550Widths.rising 1 (t+i)^w := by
    rw [atw,one,pow_one]; exact margin
  have ne := OMA.MO80550Widths.coprime_widths (s:=s) shape hir (by decide) hw
    (Nat.coprime_one_right w) margin'
  rw [atw, atw, one, one, pow_one, pow_one] at ne
  exact ne

private theorem finite_singletons : OMA.R_mo_80550_R1_H1_R1.H1 := by
  intro w hlo _ i r t s hw _ hr
  dsimp only
  intro ht _ _
  exact OMA.MO80550.unbounded_singleton hw hr (by omega) ht

/-- The parent strict-crossing statement for every singleton inner interval. -/
theorem OMA.MO80550.all_singletons : OMA.R_mo_80550_R1.H1 := by
  apply OMA.R_mo_80550_R1_H1_R1.main finite_singletons
  intro w hw i r t s hwidth _ hir
  dsimp only
  intro ht _ _
  exact OMA.MO80550.unbounded_singleton hwidth hir (by omega) ht

theorem OMA.solution : OMA.R_mo_80550_R1_H1_R1.H1 := finite_singletons
