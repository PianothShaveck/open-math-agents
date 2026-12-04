import EvenWindows
import Narrow
namespace DecimalForward
open OMA.S_mo_94765
private theorem clock_gap (a b p M T : ℕ) (ab : a+18≤b) (bound : a≤18*M) (pp : 0<p)
    (time : M≤T) (large : M*a+100*p≤T*a)
    (ranks : ∀ t : ℕ, t≤T → t*b/(100*p)≤t*a/(100*p)) : False := by
  let col (x t : ℕ):=t*x/(100*p)
  change ∀ t : ℕ, t≤T → col b t≤col a t at ranks
  have tail (t : ℕ) (st : M≤t) (ht : t≤T) : col a t=col a M := by
    induction t, st using Nat.le_induction with
    | base => rfl
    | succ t st ih =>
      have prev := ih (by omega)
      have apart := Nat.mul_le_mul_left t ab
      have cross : (t+1)*a≤t*b := by nlinarith only [apart,st,bound]
      have mono : col a t≤col a (t+1) :=
        Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
      have near : col a (t+1)≤col b t := Nat.div_le_div_right cross
      have rt:=ranks t (by omega)
      omega
  have h:=tail T time (le_refl _)
  have inc : col a M+1≤col a T := by
    rw [show col a M+1=(M*a+100*p)/(100*p) by simp [col,Nat.add_div_right,show 0<100*p by omega]]
    exact Nat.div_le_div_right large
  omega

private theorem cover2 : ∀ r : Fin 10, r.val≠0 → r.val≠5 → covers r.val 2 3 := by decide +kernel

/-- All pairs of even numbers in a common decimal length of at least four. -/
theorem even_all_large (a b k : ℕ) (qa : 10^(k+2)<a) (ab : a<b)
    (bb : b<10^(k+3)) (big : 1000≤a) (ea : a%2=0) (eb : b%2=0)
    (an : a%10≠0) (bn : b%10≠0) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let c:=10^k
  let p:=10^(k+1)
  let q:=10^(k+2)
  have pp : 0<p := pow_pos (by decide) _
  have pc : p=10*c := by dsimp [p,c];rw [pow_succ,Nat.mul_comm]
  have qp : q=10*p := by dsimp [q,p];rw [pow_succ,Nat.mul_comm]
  have pos : 1<q := by omega
  have bh : b<10*q := by change b<10^((k+2)+1) at bb; rwa [pow_succ,Nat.mul_comm] at bb
  change q<a at qa
  by_cases high : 6*q≤b
  · exact same_type a b (k+2) ab (by omega) pos an bn bh.le (Or.inr ⟨ea,eb,high⟩)
  by_cases mid : 2*q≤b
  · let h:=b/q
    have low : h*q≤b := Nat.div_mul_le_self _ _
    have hi : b<(h+1)*q := (Nat.div_lt_iff_lt_mul (by omega : 0<q)).mp (Nat.lt_succ_self h)
    have h2 : 2≤h := (Nat.le_div_iff_mul_le (by omega : 0<q)).mpr mid
    have h5 : h≤5 := by
      have lb:= (Nat.div_lt_iff_lt_mul (show 0<q by omega)).mpr (show b<6*q by omega)
      dsimp [h];omega
    have n : h*q%10=0 := by rw [qp];simp [Nat.mul_mod]
    exact even_middle a b (k+1) h ab ea eb bn h2 h5
      (by change h*(10*p)<b;rw [←qp];omega) (by change b≤(h+1)*(10*p);rw [←qp];omega) (by omega)
  by_contra! same
  have ds := same 1 (by decide) (by omega)
  simp only [one_mul] at ds
  have ca : a%9=digitSum a%9 := Nat.modEq_nine_digits_sum _
  have cb : b%9=digitSum b%9 := Nat.modEq_nine_digits_sum _
  rw [ds] at ca
  have delta : a+18≤b := by omega
  by_cases tiny : 8*(b-q)<q
  · have eq:=first_digit a b (k+2) ab qa tiny an bn same
    have res:=narrow_same a b (k+2) ab qa (by change 2*(b-q)≤q;omega) (by omega) (by omega) eq pos
    obtain ⟨n,np,nb,ne⟩:=res
    exact ne (same n np nb)
  have cv:=cover2 ⟨(b/2)%10,Nat.mod_lt _ (by decide)⟩ (by dsimp;omega) (by dsimp;omega)
  have impossible (M T : ℕ) (cost : 10*p+T<b) (bnd : a≤18*M) (time : M≤T)
      (length : M*a+100*p≤T*a) : False := by
    have rk:= scaled_ranks a b (k+1) 5 (a/2) (b/2) 2 3 T (by decide)
      (by change b≤2*(10*p);omega) (by omega) (by omega) cv (by change (3-1)*5*p+T<b;omega) same
    apply clock_gap a b p M T delta bnd pp time length
    intro t ht
    simpa only [Nat.div_div_eq_div_mul,show (10*10^(k+1))*10=100*p by dsimp [p];ring] using rk t ht
  by_cases med : b≤16*p
  · apply impossible (9*c) (10*c) (by omega) (by omega) (by omega)
    rw [pc];nlinarith only [Nat.mul_le_mul_right c big]
  · apply impossible (12*c) (20*c) (by omega) (by omega) (by omega)
    rw [pc];nlinarith only [Nat.mul_le_mul_right c big]
#print axioms even_all_large
end DecimalForward
