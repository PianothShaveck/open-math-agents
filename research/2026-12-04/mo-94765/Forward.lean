import OMAReductions.R_mo_94765_R1

namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_block ds_split ds_succ_le)

def profile (z u : ℕ) : ℤ := (digitSum (z+u) : ℤ) - digitSum u

private theorem lipschitz (u v : ℕ) (h : u ≤ v) :
    digitSum v + u ≤ digitSum u + v := by
  induction v, h using Nat.le_induction with
  | base => omega
  | succ k hk ih => have := ds_succ_le k; omega

theorem jump (z u v d : ℕ) (uv : u≤v) (len : v≤u+d)
    (lo : d≤z%10) (hi : d≤10-z%10) :
    v/10 = u/10 + if profile z u < profile z v then 1 else 0 := by
  by_cases same : u/10 = v/10
  · have h := lipschitz (z+u) (z+v) (by omega)
    have no : ¬profile z u < profile z v := by
      unfold profile
      have uu := ds_split u
      have vv := ds_split v
      rw [same] at uu
      omega
    simp [no,same]
  · have flat : (z+u)/10=(z+v)/10 := by omega
    have next : u/10+1=v/10 := by omega
    have h := ds_succ_le (u/10)
    rw [next] at h
    have yes : profile z u < profile z v := by
      have a := ds_split (z+u)
      rw [flat] at a
      have b := ds_split (z+v)
      have c := ds_split u
      have e := ds_split v
      unfold profile
      omega
    simp [yes,next]

theorem shiftProfile (k x j t : ℕ) :
    profile (j*x) (t*x/10^k) =
      (digitSum ((j*10^k+t)*x) : ℤ) - digitSum (t*x) := by
  let p := 10^k
  let u := t*x/p
  let r := t*x%p
  have hr : r<p := Nat.mod_lt _ (pow_pos (by decide) _)
  have e : p*u+r=t*x := Nat.div_add_mod _ _
  have f : (j*p+t)*x=p*(j*x+u)+r := by calc
    _ = p*(j*x)+t*x := by ring
    _ = _ := by rw [←e]; ring
  change profile (j*x) u = (digitSum ((j*p+t)*x) : ℤ) - digitSum (t*x)
  rw [f, ds_block k _ _ hr, ←e, ds_block k _ _ hr]
  unfold profile
  omega

theorem separator (a b k j da db : ℕ) (ab : a<b) (jk : 0<j) (pk : 1<10^k)
    (asize : a≤da*10^k) (bsize : b≤db*10^k)
    (al : da≤(j*a)%10) (ar : da≤10-(j*a)%10)
    (bl : db≤(j*b)%10) (br : db≤10-(j*b)%10) :
    ∃ n : ℕ, 0<n ∧ n<(j+1)*10^k ∧ digitSum (n*a)≠digitSum (n*b) := by
  let p := 10^k
  have hp : 1<p := pk
  let col (x t : ℕ) := t*x/p
  by_contra! same
  have shift0 (x : ℕ) : digitSum (p*x)=digitSum x := by
    simpa [p, show digitSum 0 = 0 by decide] using ds_block k x 0 (pow_pos (by decide : 0<10) k)
  have eq (n : ℕ) (hn : n≤(j+1)*p) : digitSum (n*a)=digitSum (n*b) := by
    by_cases zero : n=0
    · simp [zero]
    by_cases last : n=(j+1)*p
    · rw [last,show (j+1)*p*a=p*((j+1)*a) by ring,show (j+1)*p*b=p*((j+1)*b) by ring,
        shift0,shift0]
      exact same _ (by omega) (by change j+1<(j+1)*p; nlinarith)
    · exact same _ (by omega) (by change n<(j+1)*p; omega)
  have matchprof (t : ℕ) (ht : t≤p) : profile (j*a) (col a t)=profile (j*b) (col b t) := by
    have hn : j*p+t≤(j+1)*p := by nlinarith
    have hm : t≤(j+1)*p := by nlinarith
    change profile (j*a) (t*a/10^k)=profile (j*b) (t*b/10^k)
    rw [shiftProfile,shiftProfile]
    change (digitSum ((j*p+t)*a):ℤ)-digitSum (t*a)=(digitSum ((j*p+t)*b):ℤ)-digitSum (t*b)
    rw [eq _ hn,eq _ hm]
  have track (t : ℕ) (ht : t≤p) : (col a t)/10=(col b t)/10 := by
    induction t with
    | zero => simp [col]
    | succ t ih =>
      have ht' : t≤p := by omega
      have step (x d : ℕ) (hx : x≤d*p) : col x t≤col x (t+1) ∧ col x (t+1)≤col x t+d := by
        refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t)),?_⟩
        have h : (t+1)*x≤t*x+d*p := by rw [Nat.add_mul,one_mul]; omega
        exact (Nat.div_le_div_right h).trans_eq (Nat.add_mul_div_right _ _ (by omega))
      obtain ⟨au,av⟩ := step a da asize
      obtain ⟨bu,bv⟩ := step b db bsize
      rw [jump (j*a) _ _ _ au av al ar,jump (j*b) _ _ _ bu bv bl br,ih ht',
        matchprof t ht',matchprof (t+1) ht]
  have rank := track p (le_refl _)
  have colp (x : ℕ) : col x p=x := Nat.mul_div_cancel_left _ (by omega)
  rw [colp,colp] at rank
  have sig := eq 1 (by nlinarith)
  simp only [one_mul] at sig
  have e := ds_split a
  rw [rank] at e
  have f := ds_split b
  omega

private theorem small_units : ∀ a b : Fin 10, a ≠ 0 → b ≠ 0 →
    ∃ j : Fin 4, 0<j.val ∧ 2≤(j.val*a.val)%10 ∧ (j.val*a.val)%10≤8 ∧
      2≤(j.val*b.val)%10 ∧ (j.val*b.val)%10≤8 := by decide +kernel

theorem ten_bound (a b : ℕ) (ab : a<b) (ha : a%10≠0) (hb : b%10≠0) :
    ∃ n : ℕ, 0<n ∧ n<10*b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let k := Nat.log 10 b
  let q := 10^k
  have bpos : 0<b := by omega
  have low : q≤b := Nat.pow_log_le_self _ (by omega)
  have high : b<10^(k+1) := Nat.lt_pow_succ_log_self (by decide) _
  have small (x : ℕ) (h : x<10) : digitSum x=x := by
    have e := ds_split x
    rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h,show digitSum 0=0 by decide] at e
    omega
  by_cases sm : b<10
  · exact ⟨1,by omega,by omega,by simp only [one_mul]; rw [small a (by omega),small b sm]; omega⟩
  have qp : 1<q := by
    by_contra! h
    rw [pow_succ] at high
    change b<q*10 at high
    omega
  by_cases mid : 2*q≤b
  · obtain ⟨n,np,nb,ne⟩ := separator a b (k+1) 1 1 1 ab (by decide) (by omega)
      (by omega) (by omega) (by simpa using (show 1≤a%10 by omega))
      (by simp; omega) (by simpa using (show 1≤b%10 by omega)) (by simp; omega)
    rw [pow_succ] at nb
    change n<(1+1)*(q*10) at nb
    exact ⟨n,np,by omega,ne⟩
  · let aa : Fin 10 := ⟨a%10,Nat.mod_lt _ (by decide)⟩
    let bb : Fin 10 := ⟨b%10,Nat.mod_lt _ (by decide)⟩
    have a0 : aa≠0 := fun e => ha (congrArg Fin.val e)
    have b0 : bb≠0 := fun e => hb (congrArg Fin.val e)
    obtain ⟨j,jp,al,ar,bl,br⟩ := small_units aa bb a0 b0
    have rep (x : ℕ) : (j.val*(x%10))%10=(j.val*x)%10 := by simp
    dsimp [aa,bb] at al ar bl br
    rw [rep] at al ar bl br
    obtain ⟨n,np,nb,ne⟩ := separator a b k j.val 2 2 ab jp qp
      (by change a≤2*q;omega) (by change b≤2*q;omega) al (by omega) bl (by omega)
    have bound := Nat.mul_le_mul_right q (show j.val+1≤4 by omega)
    change n<(j.val+1)*q at nb
    exact ⟨n,np,by omega,ne⟩

theorem shared_125 (a b : ℕ) (ab : a<b) (ha : a%10≠0) (hb : b%10≠0)
    (da : 125∣a) (db : 125∣b) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  obtain ⟨u,rfl⟩ := da
  obtain ⟨v,rfl⟩ := db
  obtain ⟨n,np,nb,ne⟩ := ten_bound u v (by omega) (by omega) (by omega)
  refine ⟨8*n,by omega,by omega,?_⟩
  have move (x : ℕ) : digitSum (8*n*(125*x))=digitSum (n*x) := by
    simpa [show 8*n*(125*x)=10^3*(n*x) by ring,digitSum] using ds_block 3 (n*x) 0 (by decide)
  rwa [move,move]

#print axioms shared_125
#print axioms separator
#print axioms ten_bound
end DecimalForward