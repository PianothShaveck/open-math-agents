import Gap
namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_split)
private theorem cover : ∀ h : Fin 5, ∀ r : Fin 10, 0<h.val → 0<r.val →
    covers r.val (h.val+1) (3*h.val) := by decide +kernel
private theorem one : ∀ r : Fin 10, 0<r.val → covers r.val 1 2 := by decide +kernel
private def fast (x : ℕ) := x%10+x/10%10+x/100%10+x/1000
private theorem fsum (x : ℕ) (h : x<10000) : fast x=digitSum x := by
  have a:=ds_split x
  have b:=ds_split (x/10)
  have c:=ds_split (x/100)
  have d:=ds_split (x/1000)
  simp only [Nat.div_div_eq_div_mul] at a b c d
  norm_num at a b c d
  rw [show x/10000=0 by omega,show digitSum 0=0 by decide] at d
  unfold fast;omega
private theorem small : ∀a b : Fin 100, a.val<b.val → a.val%10≠0 → b.val%10≠0 →
    ∃ n : Fin 100, 0<n.val ∧ n.val<b.val ∧ fast (n.val*a.val)≠fast (n.val*b.val) := by
  set_option maxRecDepth 20000 in
  decide +kernel

theorem three_bound (a b : ℕ) (ab : a<b) (an : a%10≠0) (bn : b%10≠0) :
    ∃ n : ℕ, 0<n ∧ n<3*b ∧ digitSum (n*a)≠digitSum (n*b) := by
  by_cases sm : b<100
  · obtain ⟨n,np,nb,ne⟩:=small ⟨a,by omega⟩ ⟨b,sm⟩ ab an bn
    change n.val<b at nb
    change fast (n.val*a)≠fast (n.val*b) at ne
    have ap:=Nat.mul_lt_mul_of_pos_left ab np
    have bp:=Nat.mul_le_mul (show n.val≤99 by omega) (show b≤99 by omega)
    rw [fsum _ (by omega),fsum _ (by omega)] at ne
    exact ⟨n.val,np,by omega,ne⟩
  let k:=Nat.log 10 b
  let q:=10^k
  have pos : 0<q := pow_pos (by decide) _
  have low : q≤b := Nat.pow_log_le_self _ (by omega)
  have hh : b<10^(k+1) := Nat.lt_pow_succ_log_self (by decide) _
  rw [pow_succ] at hh
  change b<q*10 at hh
  have qp : 1<q := by omega
  by_cases lower : b<5*q
  · let h : Fin 5 := ⟨b/q,(Nat.div_lt_iff_lt_mul pos).mpr lower⟩
    have cv:=cover h ⟨b%10,Nat.mod_lt _ (by decide)⟩ (Nat.div_pos low pos) (by dsimp;omega)
    have ub : b<(b/q+1)*q := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
    obtain ⟨n,np,nb,ne⟩:=one_sided a b k (h.val+1) (3*h.val) ab qp
      (by have := Nat.div_pos low pos;dsimp [h];omega) (by omega) ub.le cv
    have lim:=Nat.div_mul_le_self b q
    change n<3*(b/q)*q at nb
    exact ⟨n,np,by nlinarith only [nb,lim],ne⟩
  by_contra! same
  have obs (n : ℕ) (hn : n<3*b) : digitSum (n*a)=digitSum (n*b) := by
    by_cases zero : n=0
    · simp [zero]
    · exact same n (by omega) hn
  have ds:=obs 1 (by omega)
  simp only [one_mul] at ds
  have ca : a%9=digitSum a%9 := Nat.modEq_nine_digits_sum _
  have cb : b%9=digitSum b%9 := Nat.modEq_nine_digits_sum _
  rw [ds] at ca
  have delta : a+9≤b := by omega
  have cv:=one ⟨b%10,Nat.mod_lt _ (by decide)⟩ (by dsimp;omega)
  have rk:=match_ranks a b a b (10^(k+1)) (4*q) 1 2 (pow_pos (by decide) _) (by decide)
    (by rw [pow_succ];change b≤1*(q*10);omega) cv
  have prof (j t : ℕ) (js : j<2) (ht : t≤4*q) : profile (j*a) (t*a/10^(k+1))=profile (j*b) (t*b/10^(k+1)) := by
    rw [shiftProfile,shiftProfile,obs t (by omega),obs (j*10^(k+1)+t) (by interval_cases j <;> rw [pow_succ] <;> change _ < 3*b <;> dsimp only [q] at * <;> omega)]
  have ranks (t : ℕ) (ht : t≤4*q) : t*b/(100*q)≤t*a/(100*q) := by
    simpa only [Nat.div_div_eq_div_mul,show 10^(k+1)*10=100*q by rw [pow_succ];dsimp [q];ring] using rk prof t ht
  by_cases large : 50≤a
  · let col (x t : ℕ):=t*x/(100*q)
    have tail (t : ℕ) (st : 2*q≤t) (ht : t≤4*q) : col a t=col a (2*q) := by
      induction t, st using Nat.le_induction with
      | base => rfl
      | succ t st ih =>
        have prev:=ih (by omega)
        have apart:=Nat.mul_le_mul_left t delta
        have cross : (t+1)*a≤t*b := by nlinarith only [apart,st,hh,ab]
        have mono : col a t≤col a (t+1) := Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
        have near : col a (t+1)≤col b t := Nat.div_le_div_right cross
        have z : col b t≤col a t := ranks t (by omega)
        omega
    have h:=tail (4*q) (by omega) (le_refl _)
    have gap : (2*q)*a+100*q≤(4*q)*a := by nlinarith only [Nat.mul_le_mul_right q large]
    have gt : col a (2*q)+1≤col a (4*q) := by
      rw [show col a (2*q)+1=((2*q)*a+100*q)/(100*q) by simp [col,Nat.add_div_right,show 0<100*q by omega]]
      exact Nat.div_le_div_right gap
    omega
  · have z:=ranks (4*q) (le_refl _)
    have red (x : ℕ) : 4*q*x/(100*q)=x/25 := by
      rw [show 4*q*x=x*(4*q) by ring,show 100*q=25*(4*q) by ring,Nat.mul_div_mul_right _ _ (by positivity)]
    rw [red,red] at z
    have h : a/25<2 := (Nat.div_lt_iff_lt_mul (by decide)).mpr (by omega)
    have g : 2≤b/25 := (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)
    omega
#print axioms three_bound
end DecimalForward
