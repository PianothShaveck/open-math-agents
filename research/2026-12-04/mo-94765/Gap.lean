import Forward

namespace DecimalForward
open OMA.S_mo_94765
open OMA.R_mo_94765_R1 (ds_block ds_split ds_succ_le)

private theorem flat_bound (u v : ℕ) (uv : u≤v) :
    digitSum v + u ≤ digitSum u + v := by
  induction v, uv using Nat.le_induction with
  | base => omega
  | succ k hk ih => have := ds_succ_le k; omega

private theorem rise_imp (z u v : ℕ) (uv : u≤v) (up : profile z u < profile z v) :
    u/10<v/10 := by
  by_contra! h
  have same : u/10=v/10 := by omega
  have lim := flat_bound (z+u) (z+v) (by omega)
  unfold profile at up
  have x := ds_split u
  rw [same] at x
  have y := ds_split v
  omega

private theorem rise_of (z u v : ℕ) (next : u/10+1=v/10) (flat : (z+u)/10=(z+v)/10) :
    profile z u<profile z v := by
  have hz := ds_succ_le (u/10)
  rw [next] at hz
  have x := ds_split (z+u)
  rw [flat] at x
  have y := ds_split (z+v)
  have a := ds_split u
  have b := ds_split v
  unfold profile
  omega

/-- A finite test on a starting remainder r and a possible step length l. -/
def covers (digit D m : ℕ) : Prop :=
  ∀ r l : Fin 10, l.val≤D → 10≤r.val+l.val →
    ∃ j : Fin 10, 0<j.val ∧ j.val< m ∧
      ((j.val*digit)%10+r.val)/10=((j.val*digit)%10+r.val+l.val)/10

instance (digit D m : ℕ) : Decidable (covers digit D m) := by
  unfold covers
  infer_instance

private theorem some_rise (b u v D m : ℕ) (cv : covers (b%10) D m)
    (uv : u≤v) (len : v≤u+D) (D9 : D≤9) (up : u/10<v/10) :
    ∃ j : ℕ, 0<j ∧ j< m ∧ profile (j*b) u < profile (j*b) v := by
  let r : Fin 10 := ⟨u%10,Nat.mod_lt _ (by decide)⟩
  let l : Fin 10 := ⟨v-u,by omega⟩
  obtain ⟨j,jp,js,flat⟩ := cv r l (by dsimp [l];omega) (by dsimp [r,l];omega)
  dsimp only [r,l] at flat
  rw [Nat.mul_mod_mod] at flat
  exact ⟨j.val,jp,js,rise_of _ _ _ (by omega) (by omega)⟩

theorem match_ranks (a b A B p T D m : ℕ) (hp : 0<p) (D9 : D≤9) (scale : b≤D*p)
    (cv : covers (B%10) D m)
    (same : ∀ j t : ℕ, j< m → t≤T →
      profile (j*A) (t*a/p)=profile (j*B) (t*b/p)) :
    ∀ t : ℕ, t≤T → t*b/p/10≤t*a/p/10 := by
  let col (x t : ℕ) := t*x/p
  change ∀ t : ℕ, t≤T → col b t/10 ≤ col a t/10
  change (∀ j t : ℕ, j< m → t≤T → profile (j*A) (col a t)=profile (j*B) (col b t)) at same
  intro t ht
  induction t with
  | zero => simp [col]
  | succ t ih =>
    have ht' : t≤T := by omega
    have prev := ih ht'
    have mono (x : ℕ) : col x t≤col x (t+1) :=
      Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
    have bound : col b (t+1)≤col b t+D := by
      have h : (t+1)*b≤t*b+D*p := by rw [Nat.add_mul,one_mul];omega
      exact (Nat.div_le_div_right h).trans_eq (Nat.add_mul_div_right _ _ (by omega))
    have inc := mono a
    by_cases incr : col b t/10<col b (t+1)/10
    · obtain ⟨j,jp,js,up⟩ := some_rise B _ _ D m cv (mono b) bound D9 incr
      rw [←same j t js ht',←same j (t+1) js ht] at up
      have := rise_imp _ _ _ inc up
      omega
    · omega


/-- The gap condition is needed only for the larger input. -/
theorem one_sided (a b k D m : ℕ) (ab : a<b) (qp : 1<10^k) (mp : 2≤ m)
    (D9 : D≤9) (scale : b≤D*10^k) (cv : covers (b%10) D m) :
    ∃ n : ℕ, 0<n ∧ n< m*10^k ∧ digitSum (n*a)≠digitSum (n*b) := by
  classical
  let p:=10^k
  let col (x t : ℕ) := t*x/p
  have hp : 1<p := qp
  by_contra! eq
  have scale0 (x : ℕ) : digitSum (p*x)=digitSum x := by
    simpa [p,show digitSum 0=0 by decide] using ds_block k x 0 (pow_pos (by decide : 0<10) k)
  have observed (n : ℕ) (hn : n≤ m*p) : digitSum (n*a)=digitSum (n*b) := by
    by_cases zero : n=0
    · simp [zero]
    by_cases last : n=m*p
    · rw [last,show m*p*a=p*(m*a) by ring, show m*p*b=p*(m*b) by ring,scale0,scale0]
      exact eq _ (by omega) (by change m< m*p; nlinarith)
    · exact eq _ (by omega) (by change n< m*p;omega)
  have same (j t : ℕ) (js : j< m) (ht : t≤p) :
      profile (j*a) (col a t)=profile (j*b) (col b t) := by
    have e (x : ℕ) : profile (j*x) (col x t) =
       (digitSum ((j*p+t)*x) : ℤ)-digitSum (t*x) := by
      exact shiftProfile k x j t
    rw [e,e,observed t (by nlinarith),observed (j*p+t)
      (by have := Nat.mul_le_mul_right p (show j+1≤ m by omega); nlinarith)]
  have track (t : ℕ) (ht : t≤p) : (col b t)/10≤(col a t)/10 := by
    induction t with
    | zero => simp [col]
    | succ t ih =>
      have ht' : t≤p := by omega
      have prev := ih ht'
      have mono (x : ℕ) : col x t≤col x (t+1) :=
        Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
      have bound : col b (t+1)≤col b t+D := by
        have h : (t+1)*b≤t*b+D*p := by rw [Nat.add_mul,one_mul];change b≤D*p at scale; omega
        exact (Nat.div_le_div_right h).trans_eq (Nat.add_mul_div_right _ _ (by omega))
      have inc := mono a
      by_cases incr : col b t/10<col b (t+1)/10
      · obtain ⟨j,jp,js,up⟩ := some_rise b _ _ D m cv (mono b) bound D9 incr
        rw [←same j t js ht',←same j (t+1) js ht] at up
        have := rise_imp _ _ _ inc up
        omega
      · omega
  have last := track p (le_refl _)
  have cp (x : ℕ) : col x p=x := Nat.mul_div_cancel_left _ (by omega)
  rw [cp,cp] at last
  have equal : a/10=b/10 := by omega
  have sums := observed 1 (by nlinarith)
  simp only [one_mul] at sums
  have x := ds_split a
  rw [equal] at x
  have y := ds_split b
  omega

private theorem small_table : ∀ h : Fin 5, ∀ r : Fin 10, 0<h.val → 0<r.val →
    covers r.val (h.val+1) (4*h.val) := by decide +kernel

theorem four_bound (a b : ℕ) (ab : a<b) (hb : b%10≠0) (ha : a%10≠0) :
    ∃ n : ℕ, 0<n ∧ n<4*b ∧ digitSum (n*a)≠digitSum (n*b) := by
  let k := Nat.log 10 b
  let q := 10^k
  have pos : 0<q := pow_pos (by decide) _
  have low : q≤b := Nat.pow_log_le_self _ (by omega)
  have high : b<10^(k+1) := Nat.lt_pow_succ_log_self (by decide) _
  by_cases small : b<10
  · have one (x : ℕ) (sm : x<10) : digitSum x=x := by
      have e := ds_split x
      rw [Nat.div_eq_of_lt sm,Nat.mod_eq_of_lt sm,show digitSum 0=0 by decide] at e
      omega
    exact ⟨1,by omega,by omega,by simp only [one_mul]; rw [one a (by omega),one b small];omega⟩
  have qp : 1<q := by
    rw [pow_succ] at high
    change b<q*10 at high
    omega
  by_cases big : 5*q≤b
  · obtain ⟨n,np,nb,ne⟩ := separator a b (k+1) 1 1 1 ab (by decide) (by omega)
      (by omega) (by omega) (by simpa using (show 1≤a%10 by omega))
      (by simp;omega) (by simpa using (show 1≤b%10 by omega)) (by simp;omega)
    rw [pow_succ] at nb
    change n<(1+1)*(q*10) at nb
    exact ⟨n,np,by omega,ne⟩
  · have sm : b/q<5 := (Nat.div_lt_iff_lt_mul pos).mpr (by omega)
    have hpos : 0<b/q := Nat.div_pos low pos
    let h : Fin 5 := ⟨b/q,sm⟩
    let r : Fin 10 := ⟨b%10,Nat.mod_lt _ (by decide)⟩
    have H := small_table h r hpos (by dsimp [r];omega)
    have hs : b≤(b/q+1)*q := by
      have := Nat.mod_lt b pos
      have := Nat.div_add_mod b q
      rw [Nat.add_mul,one_mul,Nat.mul_comm (b/q)]
      omega
    obtain ⟨n,np,nb,ne⟩ := one_sided a b k (b/q+1) (4*(b/q)) ab qp (by omega) (by omega) hs H
    have lim := Nat.div_mul_le_self b q
    change n<4*(b/q)*q at nb
    exact ⟨n,np,by nlinarith only [nb,lim],ne⟩

theorem shared_25 (a b : ℕ) (ab : a<b) (ha : a%10≠0) (hb : b%10≠0)
    (da : 25∣a) (db : 25∣b) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  obtain ⟨u,rfl⟩ := da
  obtain ⟨v,rfl⟩ := db
  obtain ⟨n,np,nb,ne⟩ := four_bound u v (by omega) (by omega) (by omega)
  refine ⟨4*n,by omega,by omega,?_⟩
  have move (x : ℕ) : digitSum (4*n*(25*x))=digitSum (n*x) := by
    simpa [show 4*n*(25*x)=10^2*(n*x) by ring,digitSum] using ds_block 2 (n*x) 0 (by decide)
  rwa [move,move]

def admissible (h r : ℕ) : Prop :=
  (h=2 ∧ 3≤r ∧ r≤7) ∨ (3≤h ∧ h≤4 ∧ 2≤r ∧ r≤8) ∨
    (5≤h ∧ h≤7 ∧ 2≤r ∧ r≤8 ∧ r≠5)

private theorem full_table : ∀ h r : Fin 10, admissible h.val r.val →
    covers r.val (h.val+1) h.val := by
  unfold admissible
  decide +kernel

theorem strict_leading (a b k h : ℕ) (ab : a<b) (qp : 1<10^k)
    (low : h*10^k≤b) (high : b<(h+1)*10^k) (ad : admissible h (b%10)) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  have hl : 2≤h ∧ h≤7 := by unfold admissible at ad;omega
  have cv := full_table ⟨h,by omega⟩ ⟨b%10,Nat.mod_lt _ (by decide)⟩ ad
  obtain ⟨n,np,nb,ne⟩ := one_sided a b k (h+1) h ab qp hl.1 (by omega) high.le cv
  exact ⟨n,np,by omega,ne⟩

#print axioms one_sided
#print axioms four_bound
#print axioms strict_leading
#print axioms shared_25
end DecimalForward