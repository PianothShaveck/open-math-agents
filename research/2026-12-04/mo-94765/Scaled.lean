import Gap
namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_split)

private theorem shrink10 (z u : ℕ) : profile (10*z) u=profile z (u/10) := by
  unfold profile
  have x := ds_split (10*z+u)
  have y := ds_split u
  rw [show (10*z+u)/10=z+u/10 by omega, show (10*z+u)%10=u%10 by omega] at x
  omega

theorem scaled_ranks (a b k s A B D m T : ℕ) (D9 : D≤9) (scale : b≤D*(10*10^k))
    (za : s*a=10*A) (zb : s*b=10*B) (cv : covers (B%10) D m)
    (budget : (m-1)*s*10^k+T<b)
    (all : ∀ n : ℕ, 0<n → n<b → digitSum (n*a)=digitSum (n*b)) :
    ∀ t : ℕ, t≤T → t*b/(10*10^k)/10≤t*a/(10*10^k)/10 := by
  let p:=10^k
  have obs (n : ℕ) (hn : n<b) : digitSum (n*a)=digitSum (n*b) := by
    by_cases zero : n=0
    · simp [zero]
    · exact all _ (by omega) hn
  apply match_ranks a b A B (10*p) T D m (by dsimp [p];positivity) D9 scale cv
  intro j t js ht
  have get (x z : ℕ) (eq : s*x=10*z) :
      profile (j*z) (t*x/(10*p))=(digitSum ((j*s*p+t)*x):ℤ)-digitSum (t*x) := by
    have e := shiftProfile k x (j*s) t
    rw [show j*s*x=10*(j*z) by rw [Nat.mul_assoc,eq];ring,shrink10,Nat.div_div_eq_div_mul,
      Nat.mul_comm (10^k)] at e
    exact e
  have cut := Nat.mul_le_mul_right p (Nat.mul_le_mul_right s (show j ≤ m - 1 by omega))
  change (m-1)*s*p+T<b at budget
  rw [get a A za,get b B zb,obs t (by omega),obs (j*s*p+t) (by omega)]

private theorem final_rank (a b k s A B D m : ℕ) (D9 : D≤9) (scale : b≤D*(10*10^k))
    (za : s*a=10*A) (zb : s*b=10*B) (cv : covers (B%10) D m)
    (budget : (m-1)*s*10^k+10^k<b) (ab : a<b) (equal : a%10=b%10) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  by_contra! all
  have last := scaled_ranks a b k s A B D m _ D9 scale za zb cv budget all _ (le_refl _)
  have reduce (x : ℕ) : 10^k*x/(10*10^k)/10=x/100 := by
    rw [Nat.mul_comm (10^k) x,Nat.mul_div_mul_right _ _ (pow_pos (by decide : 0<10) k),Nat.div_div_eq_div_mul]
  rw [reduce,reduce] at last
  have bpos : 1<b := by have := pow_pos (by decide : 0<10) k;omega
  have ds := all 1 (by decide) bpos
  simp only [one_mul] at ds
  have xa:=ds_split a
  have xb:=ds_split b
  have ya:=ds_split (a/10)
  have yb:=ds_split (b/10)
  have cent : a/10/10=b/10/10 := by omega
  rw [cent] at ya
  omega

private theorem covers_small : ∀ r : Fin 10, 0<r.val → covers r.val 3 4 := by decide +kernel
private theorem covers_one : ∀ r : Fin 10, 0<r.val → covers r.val 1 2 := by decide +kernel

/-- All pairs whose units digits are 5, in every decimal length. -/
theorem ends_five (a b : ℕ) (ab : a<b) (ha : a%10=5) (hb : b%10=5) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let h:=Nat.log 10 b
  have low : 10^h≤b := Nat.pow_log_le_self _ (by omega)
  have high : b<10^(h+1) := Nat.lt_pow_succ_log_self (by decide) _
  have nz : h≠0 := by intro nil;rw [nil] at high;norm_num at high;omega
  obtain ⟨k,hk⟩:=Nat.exists_eq_succ_of_ne_zero nz
  rw [hk,pow_succ] at low
  rw [hk,pow_succ,pow_succ] at high
  let p:=10^k
  change p*10≤b at low
  change b<p*10*10 at high
  have pp : 0<p := pow_pos (by decide) _
  let r : Fin 10 := ⟨(b/5)%10,Nat.mod_lt _ (by decide)⟩
  have rp : 0<r.val := by dsimp [r];omega
  by_cases sm : b≤30*p
  · exact final_rank a b k 2 (a/5) (b/5) 3 4 (by decide) (by change b≤3*(10*p);omega)
      (by omega) (by omega) (covers_small r rp) (by change (4-1)*2*p+p<b;omega)
      ab (ha.trans hb.symm)
  · apply final_rank a b (k+1) 2 (a/5) (b/5) 1 2 (by decide)
    · rw [pow_succ]; change b≤1*(10*(p*10));omega
    · omega
    · omega
    · exact covers_one r rp
    · rw [pow_succ];change (2-1)*2*(p*10)+p*10<b;omega
    · exact ab
    · exact ha.trans hb.symm

#print axioms ends_five
end DecimalForward