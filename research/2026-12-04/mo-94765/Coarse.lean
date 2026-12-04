import Forward
namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_block ds_split)

private theorem shrink (z u : ℕ) : profile (10*z) u=profile z (u/10) := by
  unfold profile
  have x := ds_split (10*z+u)
  have y := ds_split u
  rw [show (10*z+u)/10=z+u/10 by omega, show (10*z+u)%10=u%10 by omega] at x
  omega

theorem coarse_bound (a b k j A B : ℕ) (ab : a+18≤b) (low : 400≤a) (qp : 1<10^k)
    (bl : (j+1)*10^k≤b) (bh : b≤10*10^k) (jp : 0<j)
    (za : j*a=10*A) (zb : j*b=10*B) (an : A%10≠0) (bn : B%10≠0) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let p:=10^k
  let col (x t : ℕ) := t*x/(10*p)
  have hp : 1<p := qp
  have d10 : 10∣p := dvd_pow_self 10 (by intro h;subst k;simp [p] at hp)
  by_contra! same
  have shift0 (x : ℕ) : digitSum (p*x)=digitSum x := by
    simpa [p, show digitSum 0=0 by decide] using ds_block k x 0 (pow_pos (by decide : 0<10) k)
  have observed (n : ℕ) (hn : n≤(j+1)*p) : digitSum (n*a)=digitSum (n*b) := by
    by_cases zero : n=0
    · simp [zero]
    by_cases last : n=(j+1)*p
    · rw [last,show (j+1)*p*a=p*((j+1)*a) by ring, show (j+1)*p*b=p*((j+1)*b) by ring,
        shift0,shift0]
      exact same _ (by omega) (by change (j+1)*p≤b at bl; nlinarith)
    · exact same _ (by omega) (by change (j+1)*p≤b at bl; omega)
  have prof (t : ℕ) (ht : t≤p) : profile A (col a t)=profile B (col b t) := by
    have rew (x z : ℕ) (h : j*x=10*z) : profile z (col x t) =
       (digitSum ((j*p+t)*x):ℤ)-digitSum (t*x) := by
      have hh := shiftProfile k x j t
      rw [h,shrink,Nat.div_div_eq_div_mul, Nat.mul_comm (10^k)] at hh
      exact hh
    rw [rew a A za,rew b B zb,observed t (by nlinarith),observed (j*p+t) (by nlinarith)]
  have track (t : ℕ) (ht : t≤p) : col a t/10=col b t/10 := by
    induction t with
    | zero => simp [col]
    | succ t ih =>
      have ht' : t≤p := by omega
      have step (x : ℕ) (hx : x≤10*p) : col x t ≤ col x (t+1) ∧ col x (t+1) ≤ col x t + 1 := by
        refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t)),?_⟩
        have h : (t+1)*x≤t*x+(10*p) := by rw [Nat.add_mul,one_mul];omega
        exact (Nat.div_le_div_right h).trans_eq (Nat.add_div_right _ (by omega))
      change b≤10*p at bh
      obtain ⟨au,av⟩ := step a (by omega)
      obtain ⟨bu,bv⟩ := step b bh
      rw [jump A _ _ 1 au av (by omega) (by omega), jump B _ _ 1 bu bv (by omega) (by omega),
        prof t ht',prof (t+1) ht,ih ht']
  let c:=p/10
  have pc : p=10*c := by dsimp [c]; have := Nat.mod_eq_zero_of_dvd d10;omega
  let mid:=6*c
  have hmid : mid≤p := by dsimp [mid];omega
  have bound : a≤18*mid := by change b≤10*p at bh;dsimp [mid]; omega
  have tail (t : ℕ) (st : mid≤t) (ht : t≤p) : col a t/10=col a mid/10 := by
    induction t, st using Nat.le_induction with
    | base => rfl
    | succ t st ih =>
      have prev := ih (by omega)
      have apart := Nat.mul_le_mul_left t ab
      have cross : (t+1)*a≤t*b := by nlinarith only [apart,st,bound]
      have mono : col a t≤col a (t+1) :=
        Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
      have near : col a (t+1)≤col b t := Nat.div_le_div_right cross
      have matcht := track t (by omega)
      omega
  have const := tail p hmid (le_refl _)
  have gap : mid*a + (10*p)*10 ≤ p*a := by
    dsimp [mid]
    rw [pc]
    nlinarith only [Nat.mul_le_mul_right c low]
  have z : col a mid+10≤col a p := by
    rw [show col a mid+10=(mid*a+10*(10*p))/(10*p) by simp [col,Nat.add_mul_div_right,show 0<10*p by omega]]
    apply Nat.div_le_div_right
    nlinarith only [gap]
  omega

theorem same_type (a b k : ℕ) (ab : a<b) (low : 400≤a) (qp : 1<10^k)
    (an : a%10≠0) (bn : b%10≠0) (bh : b≤10*10^k)
    (types : (a%10=5 ∧ b%10=5 ∧ 3*10^k≤b) ∨ (a%2=0 ∧ b%2=0 ∧ 6*10^k≤b)) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  by_cases ne : digitSum a≠digitSum b
  · exact ⟨1,by omega,by omega,by simpa using ne⟩
  have ca := Nat.modEq_nine_digits_sum a
  have cb := Nat.modEq_nine_digits_sum b
  change a%9=digitSum a%9 at ca
  change b%9=digitSum b%9 at cb
  rw [not_not.mp ne] at ca
  rcases types with ⟨u,v,big⟩|⟨u,v,big⟩
  · exact coarse_bound a b k 2 (a/5) (b/5) (by omega) low qp big bh (by decide)
      (by omega) (by omega) (by omega) (by omega)
  · exact coarse_bound a b k 5 (a/2) (b/2) (by omega) low qp big bh (by decide)
      (by omega) (by omega) (by omega) (by omega)

#print axioms same_type
end DecimalForward