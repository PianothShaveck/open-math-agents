import Interpolation
namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_block ds_split)

theorem narrow_same (a b k : ℕ) (ab : a<b) (qa : 10^k<a) (size : 2*(b-10^k)≤10^k)
    (lo : 2≤a%10) (hi : a%10≤8) (eq : a%10=b%10) (qp : 1<10^k) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let q:=10^k
  let α:=a-q
  let β:=b-q
  let U (x t : ℕ):=t*x/q
  have ap : 0<α := by dsimp [α,q];omega
  have uv : α<β := by dsimp [α,β,q];omega
  have aval : a=q+α := by dsimp [α,q];omega
  have bval : b=q+β := by dsimp [β,q];omega
  have sm : 2*β≤q := size
  have qp' : 1<q := qp
  have q10 : 10∣q := dvd_pow_self 10 (by intro h;subst k;simp [q] at qp')
  have bn : β%10≠0 := by have := Nat.mod_eq_zero_of_dvd q10;omega
  obtain ⟨u,ub,ne⟩:=translated_window α β ap uv bn
  by_contra! same
  have observe (n : ℕ) (hn : n<b) : digitSum (n*a)=digitSum (n*b) := by
    by_cases zero : n=0
    · simp [zero]
    · exact same _ (by omega) hn
  have prof (t : ℕ) (ht : t≤β-1) : profile a (U a t)=profile b (U b t) := by
    have e (x : ℕ) : profile x (U x t)=(digitSum ((q+t)*x):ℤ)-digitSum (t*x) := by
      simpa only [one_mul] using shiftProfile k x 1 t
    rw [e,e,observe _ (by omega),observe _ (by omega)]
  have step (x t : ℕ) (hx : x≤2*q) : U x t≤U x (t+1) ∧ U x (t+1)≤U x t+2 := by
    refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t)),?_⟩
    have h : (t+1)*x≤t*x+2*q := by rw [Nat.add_mul,one_mul];omega
    exact (Nat.div_le_div_right h).trans_eq (Nat.add_mul_div_right _ _ (by omega))
  have bt : u≤U b (β-1) := by
    have h : (β-1)*q ≤ (β-1)*b := Nat.mul_le_mul_left _ (by omega)
    have h' : (β-1)*q/q≤(β-1)*b/q := Nat.div_le_div_right h
    rw [Nat.mul_div_cancel _ (by omega)] at h'
    change u≤(β-1)*b/q
    omega
  have equal := interpolate a b (β-1) (U a) (U b) (by simp [U]) lo hi eq
    (fun t _ => step a t (by omega)) (fun t _ => step b t (by omega)) prof u bt
  unfold profile at equal
  have sp (x : ℕ) (w : ℕ) (xw : x=q+w) (hw : w≤β) : digitSum (x+u)=digitSum 1+digitSum (w+u) := by
    rw [xw,show q+w+u=q*1+(w+u) by ring]
    exact ds_block k 1 _ (by omega)
  rw [sp a α aval uv.le,sp b β bval (le_refl _)] at equal
  omega

/-- Under 9Q/8, agreeing profiles determine the last digit even for mixed inputs. -/
theorem first_digit (a b k : ℕ) (ab : a<b) (qa : 10^k<a) (size : 8*(b-10^k)<10^k)
    (an : a%10≠0) (bn : b%10≠0)
    (same : ∀ n : ℕ, 0<n → n<b → digitSum (n*a)=digitSum (n*b)) : a%10=b%10 := by
  let q:=10^k
  have qpos : 0<q := pow_pos (by decide) _
  have qa' : q<a := qa
  have bbig : 1<b := by omega
  have ds := same 1 (by decide) bbig
  simp only [one_mul] at ds
  have ca : a%9=digitSum a%9 := Nat.modEq_nine_digits_sum _
  have cb : b%9=digitSum b%9 := Nat.modEq_nine_digits_sum _
  have delta : a+9≤b := by rw [ds] at ca;omega
  have obs (n : ℕ) (hn : n<b) : digitSum (n*a)=digitSum (n*b) := by
    by_cases h : n=0
    · simp [h]
    · exact same n (by omega) hn
  have all (t : ℕ) (ht : t≤8) : digitSum (a+t)=digitSum (b+t) := by
    have prof (x : ℕ) (lx : q≤x) (hx : x≤b) : profile x t=(digitSum ((q+t)*x):ℤ)-digitSum (t*x) := by
      have e:=shiftProfile k x 1 t
      simp only [one_mul] at e
      have prod : t*(x-q)<q := lt_of_le_of_lt (Nat.mul_le_mul ht (Nat.sub_le_sub_right hx q)) size
      have U : t*x/q=t := by
        conv_lhs => rw [show x=q+(x-q) by omega,Nat.mul_add,Nat.mul_comm t q,Nat.mul_add_div (by omega),Nat.div_eq_of_lt prod,Nat.add_zero]
      change profile x (t*x/q)=(digitSum ((q+t)*x):ℤ)-digitSum (t*x) at e
      rwa [U] at e
    have f:=prof a (by omega) (by omega)
    have g:=prof b (by omega) (le_refl _)
    rw [obs _ (by omega),obs _ (by omega)] at f
    unfold profile at f g
    omega
  have unit (x : ℕ) (t : ℕ) (hp : 0<t) :
      10∣x+t ↔ digitSum (x+t)≤digitSum (x+(t-1)) := by
    have f:=ds_split (x+t)
    have g:=ds_split (x+(t-1))
    by_cases cross : 10∣x+t
    · have h:=(OMA.R_mo_94765_R1.ds_succ_le ((x+(t-1))/10))
      rw [show (x+(t-1))/10+1=(x+t)/10 by omega] at h
      constructor <;> omega
    · rw [show (x+(t-1))/10=(x+t)/10 by omega] at g
      constructor <;> omega
  have mark (t : ℕ) (ht : 0<t) (ht' : t≤8) : 10∣a+t ↔ 10∣b+t := by
    rw [unit a t ht,unit b t ht,all t ht',all (t-1) (by omega)]
  by_cases ha : 2≤a%10
  · have h:=mark (10-a%10) (by omega) (by omega)
    omega
  · by_contra h
    have h':=mark (10-b%10) (by omega) (by omega)
    omega
#print axioms narrow_same
#print axioms first_digit
end DecimalForward
