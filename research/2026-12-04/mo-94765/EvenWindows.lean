import Scaled
import Coarse
namespace DecimalForward
open OMA.S_mo_94765

private theorem fixed_tail (a b p : ℕ) (ab : a+18≤b) (bound : b≤72*p)
    (pp : 0<p) (large : 100≤a)
    (ranks : ∀ t : ℕ, t≤5*p → t*b/(100*p)≤t*a/(100*p)) : False := by
  let col (x t : ℕ) := t*x/(100*p)
  change ∀ t : ℕ, t≤5*p → col b t≤col a t at ranks
  have tail (t : ℕ) (st : 4*p≤t) (ht : t≤5*p) : col a t=col a (4*p) := by
    induction t, st using Nat.le_induction with
    | base => rfl
    | succ t st ih =>
      have prev := ih (by omega)
      have apart := Nat.mul_le_mul_left t ab
      have cross : (t+1)*a≤t*b := by nlinarith only [apart,st,bound,ab]
      have mono : col a t≤col a (t+1) :=
        Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
      have near : col a (t+1)≤col b t := Nat.div_le_div_right cross
      have rt := ranks t (by omega)
      omega
  have h := tail (5*p) (by omega) (le_refl _)
  have gr : (4*p)*a+100*p≤(5*p)*a := by nlinarith only [Nat.mul_le_mul_right p large]
  have z : col a (4*p)+1≤col a (5*p) := by
    rw [show col a (4*p)+1=((4*p)*a+100*p)/(100*p) by simp [col,Nat.add_div_right,show 0<100*p by omega]]
    exact Nat.div_le_div_right gr
  omega

private theorem mask : ∀ h : Fin 6, 2≤h.val → ∀ r : Fin 10, r.val≠0 → r.val≠5 →
    covers r.val (h.val+1) (2*h.val) := by decide +kernel

theorem even_middle (a b k h : ℕ) (ab : a<b) (ha : a%2=0) (hb : b%2=0)
    (bn : b%10≠0) (hl : 2≤h) (hh : h≤5)
    (low : h*(10*10^k)<b) (high : b≤(h+1)*(10*10^k)) (big : 100≤b) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  by_contra! same
  let p:=10^k
  have pp : 0<p := pow_pos (by decide) _
  change h*(10*p)<b at low
  change b≤(h+1)*(10*p) at high
  have bv : b≤60*p := by have H:=Nat.mul_le_mul_right (10*p) (show h+1≤6 by omega);omega
  have ds := same 1 (by decide) (by omega)
  simp only [one_mul] at ds
  have ca := Nat.modEq_nine_digits_sum a
  have cb := Nat.modEq_nine_digits_sum b
  change a%9=digitSum a%9 at ca
  change b%9=digitSum b%9 at cb
  rw [ds] at ca
  have delta : a+18≤b := by omega
  have cv := mask ⟨h,by omega⟩ hl ⟨(b/2)%10,Nat.mod_lt _ (by decide)⟩ (by dsimp;omega) (by dsimp;omega)
  have budget : (2*h-1)*5*p+5*p<b := by
    have e : (2*h-1)*5+5=10*h := by omega
    rw [←Nat.add_mul, e]
    nlinarith only [low]
  have ranks := scaled_ranks a b k 5 (a/2) (b/2) (h+1) (2*h) (5*p) (by omega) high
    (by omega) (by omega) cv budget same
  have simple (t : ℕ) (ht : t≤5*p) : t*b/(100*p)≤t*a/(100*p) := by
    have x := ranks t ht
    simpa only [Nat.div_div_eq_div_mul,show (10*10^k)*10=100*p by dsimp [p];ring] using x
  by_cases large : 100≤a
  · exact fixed_tail a b p delta (by omega) pp large simple
  · have last := simple (5*p) (by omega)
    have red (x : ℕ) : 5*p*x/(100*p)=x/20 := by
      rw [show 5*p*x=x*(5*p) by ring,show 100*p=20*(5*p) by ring,
        Nat.mul_div_mul_right _ _ (by positivity)]
    rw [red,red] at last
    have upper : a/20<5 := (Nat.div_lt_iff_lt_mul (by decide)).mpr (by omega)
    have lower : 5≤b/20 := (Nat.le_div_iff_mul_le (by decide)).mpr big
    exact (Nat.not_lt_of_ge (lower.trans last)) upper

#print axioms even_middle
end DecimalForward
