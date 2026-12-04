import Forward
namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_block ds_split)

def trailing (x : ℕ) : ℕ :=
  if x=0 then 0 else if x%10=0 then trailing (x/10) + 1 else 0
termination_by x
decreasing_by omega

private theorem trailing_sum (x : ℕ) (pos : 0<x) :
    digitSum (x-1)+1=digitSum x + 9*trailing x := by
  rw [trailing,if_neg (by omega)]
  by_cases zero : x%10=0
  · rw [if_pos zero]
    have h := trailing_sum (x/10) (by omega)
    rw [ds_split (x-1),ds_split x,show (x-1)/10=x/10-1 by omega, zero]
    omega
  · rw [if_neg zero,ds_split (x-1),ds_split x, show (x-1)/10=x/10 by omega]
    omega
termination_by x
decreasing_by omega

theorem trailing_dvd (k x : ℕ) (pos : 0<x) : 10^k∣x ↔ k≤trailing x := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [trailing,if_neg (by omega)]
    by_cases zero : x%10=0
    · rw [if_pos zero,pow_succ,Nat.succ_le_succ_iff]
      have ex : x= x/10*10 := by omega
      conv_lhs => rhs; rw [ex]
      rw [Nat.mul_dvd_mul_iff_right (by decide : 0<10)]
      exact ih _ (by omega)
    · rw [if_neg zero]
      constructor
      · intro hd
        have h10 : 10 ∣ x := (dvd_pow_self 10 (Nat.succ_ne_zero _)).trans hd
        exact (zero (Nat.mod_eq_zero_of_dvd h10)).elim
      · omega

/-- Two distinct positive starting points have differing digit sums within a
    translation window shorter than the larger point, for normalized b. -/
theorem translated_window (a b : ℕ) (ap : 0<a) (ab : a<b) (bn : b%10≠0) :
    ∃ t : ℕ, t<b ∧ digitSum (a+t)≠digitSum (b+t) := by
  by_contra! same
  have ds := same 0 (by omega)
  simp only [Nat.add_zero] at ds
  have ca : a%9=digitSum a%9 := Nat.modEq_nine_digits_sum _
  have cb : b%9=digitSum b%9 := Nat.modEq_nine_digits_sum _
  let h:=b-a
  have hp : 0<h := by dsimp [h]; omega
  have h9 : 9∣h := Nat.dvd_of_mod_eq_zero (by dsimp [h];rw [ds] at ca;omega)
  let m:=trailing h
  let p:=10^m
  have pp : 0<p := pow_pos (by decide) _
  have div : p∣h := (trailing_dvd m h hp).mpr (le_refl _)
  have notdiv : ¬10*p∣h := by
    intro hd
    have := (trailing_dvd (m+1) h hp).mp (by simpa [p,pow_succ,Nat.mul_comm] using hd)
    change m+1 ≤ m at this
    omega
  have cop : Nat.Coprime 9 p := Nat.Coprime.pow_right _ (by decide)
  have lower := Nat.le_of_dvd hp (cop.mul_dvd_of_dvd_of_dvd h9 div)
  have bound : 10*p<2*b := by dsimp only [h] at lower; omega
  let L:=10*p
  let t:=L-b%L
  have lp : 0<L := by dsimp [L];omega
  have rem := Nat.mod_lt b lp
  have hit : L∣b+t := by
    refine ⟨b/L+1,?_⟩
    have e := Nat.div_add_mod b L
    rw [Nat.mul_add,Nat.mul_one]
    dsimp [t]
    omega
  have tp : 0<t := by dsimp [t];omega
  have tb : t<b := by
    by_cases sm : b<L
    · dsimp [t]; rw [Nat.mod_eq_of_lt sm]; dsimp [L] at *;omega
    · have diff : b≠L := by
        intro e
        apply bn
        rw [e]
        simp [L]
      dsimp [t];omega
  have now := same t tb
  have prev := same (t-1) (by omega)
  have aa := trailing_sum (a+t) (by omega)
  have bb := trailing_sum (b+t) (by omega)
  rw [show a+t-1=a+(t-1) by omega] at aa
  rw [show b+t-1=b+(t-1) by omega] at bb
  have eqv : trailing (b+t)=trailing (a+t) := by omega
  have high := (trailing_dvd (m+1) (b+t) (by omega)).mp
    (by simpa [L,p,pow_succ,Nat.mul_comm] using hit)
  rw [eqv] at high
  have other := (trailing_dvd (m+1) (a+t) (by omega)).mpr high
  have other' : L∣a+t := by simpa [L,p,pow_succ,Nat.mul_comm] using other
  have minus := Nat.dvd_sub hit other'
  exact notdiv (by simpa [h,Nat.add_sub_add_right] using minus)

theorem near_power (a b k : ℕ) (ab : a<b) (qa : 10^k<a)
    (bn : b%10≠0) (qp : 1<10^k) (size : (b-10^k)*(b-10^k-1)<10^k) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let q:=10^k
  let u:=a-q
  let v:=b-q
  have qa' : q<a := qa
  have up : 0<u := by dsimp [u];omega
  have uv : u<v := by dsimp [u,v];omega
  have small : v*(v-1)<q := size
  have qp' : 1<q := qp
  have high : v+v-1<q ∨ v=2 := by
    by_cases h : 3≤v
    · left
      have e := Nat.mul_le_mul_left v (show 2≤v-1 by omega)
      omega
    · right;omega
  have q10 : 10∣q := dvd_pow_self 10 (by intro h;subst k;simp [q] at qp')
  have sq : v+v-1<q := by rcases high with h|h;exact h;have := Nat.le_of_dvd (by omega : 0<q) q10;omega
  have vn : v%10≠0 := by
    have := Nat.mod_eq_zero_of_dvd q10
    dsimp [v];omega
  obtain ⟨t,tv,ne⟩ := translated_window u v up uv vn
  by_contra! same
  have eqn (n : ℕ) (hn : n<b) : digitSum (n*a)=digitSum (n*b) := by
    by_cases z : n=0
    · simp [z]
    · exact same n (by omega) hn
  have col (x s : ℕ) (xs : x=q+s) (vs : s≤v) : t*x/q=t := by
    have e : t*s<q := lt_of_le_of_lt (Nat.mul_le_mul (show t≤v-1 by omega) vs) (by simpa [Nat.mul_comm] using small)
    rw [xs,Nat.mul_add,Nat.mul_comm t q,Nat.mul_add_div (by omega),Nat.div_eq_of_lt e,Nat.add_zero]
  have aval : a=q+u := by dsimp [u];omega
  have bval : b=q+v := by dsimp [v];omega
  have obs (x s : ℕ) (xs : x=q+s) (vs : s≤v) :
      profile x t=(digitSum ((q+t)*x):ℤ)-digitSum (t*x) := by
    have e := shiftProfile k x 1 t
    simp only [one_mul] at e
    change profile x (t*x/q)=(digitSum ((q+t)*x):ℤ)-digitSum (t*x) at e
    rwa [col x s xs vs] at e
  have ea := obs a u aval uv.le
  have eb := obs b v bval (le_refl _)
  rw [eqn _ (by omega),eqn _ (by omega)] at ea
  have es : digitSum (a+t)=digitSum (b+t) := by unfold profile at ea eb;omega
  have read (x s : ℕ) (xs : x=q+s) (sv : s≤v) :
      digitSum (x+t)=digitSum 1+digitSum (s+t) := by
    rw [xs,show q+s+t=q*1+(s+t) by ring]
    exact ds_block k 1 _ (by omega)
  rw [read a u aval uv.le, read b v bval (le_refl _)] at es
  omega

#print axioms translated_window
#print axioms near_power
end DecimalForward