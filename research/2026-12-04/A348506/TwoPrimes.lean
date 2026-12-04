import Mathlib

namespace UnitarySigma
def S (p : ℕ) : ℕ → ℕ
  | 0 => 1
  | e+1 => p * S p e + 1

theorem S_eq_sum (p e : ℕ) : S p e = ∑ i ∈ Finset.range (e+1), p^i := by
  induction e with
  | zero => simp [S]
  | succ e ih =>
    rw [S, ih, Finset.mul_sum]
    conv_rhs => rw [Finset.sum_range_succ']
    simp only [pow_succ', pow_zero]

theorem identity (p e : ℕ) (hp : 0<p) : (p-1)*S p e + 1 = p*p^e := by
  induction e with
  | zero => simp [S]; omega
  | succ e ih =>
    rw [S,pow_succ]
    have eq := congrArg (fun x : ℕ => p*x) ih
    nlinarith only [eq,Nat.sub_add_cancel (show 1≤p by omega)]

def localRatio (p e : ℕ) : ℚ := (S p e : ℚ) / (p^e+1)

theorem local_bounds (p e : ℕ) (hp : 2≤p) (he : 2≤e) :
    1<localRatio p e ∧ localRatio p e<(p:ℚ)/(p-1) := by
  have id := identity p e (by omega)
  have ex : p<p^e := by
    calc p < p^2 := by nlinarith
         _ ≤ p^e := Nat.pow_le_pow_right (by omega) he
  have eq : ((p:ℚ)-1)*(S p e : ℚ)+1 = p*(p:ℚ)^e := by
    rw [←Nat.cast_one (R:=ℚ), ←Nat.cast_sub (show 1≤p by omega)]
    exact_mod_cast id
  have pl : (2:ℚ)≤p := by exact_mod_cast hp
  have xlt : (p:ℚ)<(p:ℚ)^e := by exact_mod_cast ex
  have ph : 0<(p:ℚ)-1 := by linarith
  have den : 0<(p:ℚ)^e+1 := by positivity
  unfold localRatio
  constructor
  · apply (lt_div_iff₀ den).mpr
    by_contra! h
    nlinarith only [eq,xlt,mul_le_mul_of_nonneg_left h ph.le]
  · apply (div_lt_div_iff₀ den ph).mpr
    nlinarith only [eq,pl]

/-- Classifies the integer ratios on cores with two repeated prime factors, with
    no bound on either prime or exponent. Squarefree coprime padding is neutral. -/
theorem two_prime_core (p q e f c : ℕ) (pp : p.Prime) (qp : q.Prime)
    (pq : p<q) (he : 2≤e) (hf : 2≤f)
    (equation : S p e * S q f = c*(p^e+1)*(q^f+1)) :
    p=2 ∧ q=3 ∧ e=2 ∧ f=3 ∧ c=2 := by
  have pl := pp.two_le
  have ql := qp.two_le
  obtain ⟨pa,pb⟩ := local_bounds p e pl he
  obtain ⟨qa,qb⟩ := local_bounds q f ql hf
  have eq : localRatio p e * localRatio q f = c := by
    unfold localRatio
    field_simp
    exact_mod_cast (equation.trans (by ring))
  have p2 : (p:ℚ)/(p-1)≤2 := by
    have z : (2:ℚ)≤p := by exact_mod_cast pl
    apply (div_le_iff₀ (by linarith)).mpr
    linarith
  have q3 : (q:ℚ)/(q-1)≤3/2 := by
    have z : (3:ℚ)≤q := by exact_mod_cast (show 3≤q by omega)
    apply (div_le_iff₀ (by linarith)).mpr
    linarith
  have big : (1:ℚ)<c := by
    rw [←eq]; exact one_lt_mul_of_lt_of_le pa qa.le
  have sml : (c:ℚ)<3 := by
    rw [←eq]
    calc _ < 2*(3/2:ℚ) := mul_lt_mul_of_pos_of_nonneg (le_of_lt (pb.trans_le p2))
                            (qb.trans_le q3) (by linarith only [pa]) (by linarith only [qa,qb,q3])
         _ = _ := by norm_num
  have c2 : c=2 := by
    have h : 1<c := by exact_mod_cast big
    have h' : c<3 := by exact_mod_cast sml
    omega
  subst c
  have pe : p=2 := by
    by_contra pn
    have z : (3:ℚ)≤p := by exact_mod_cast (show 3≤p by omega)
    have w : (4:ℚ)≤q := by exact_mod_cast (show 4≤q by omega)
    have h : (p:ℚ)/(p-1)≤3/2 := (div_le_iff₀ (by linarith)).mpr (by linarith)
    have h' : (q:ℚ)/(q-1)≤4/3 := (div_le_iff₀ (by linarith)).mpr (by linarith)
    have lt := mul_lt_mul_of_pos_of_nonneg (le_of_lt (pb.trans_le h)) (qb.trans_le h') (by linarith only [pa]) (by linarith only [qa,qb,h'])
    rw [eq] at lt
    norm_num at lt
  subst p
  have sm := identity 2 e (by decide)
  norm_num at sm
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show f≠0 by omega)
  have qe : q ∣ 3 := by
    have em := congrArg (fun n : ℕ => (n : ZMod q)) equation
    simp only [S, pow_succ q, Nat.cast_add, Nat.cast_mul, ZMod.natCast_self, mul_zero,
      zero_mul, Nat.cast_one, zero_add, Nat.cast_ofNat, mul_one] at em
    have es := congrArg (fun n : ℕ => (n : ZMod q)) sm
    push_cast at es
    apply (ZMod.natCast_eq_zero_iff 3 q).mp
    push_cast at em ⊢
    linear_combination es + em.symm
  have q3' : q=3 := (Nat.dvd_prime (by decide : Nat.Prime 3)).mp qe |>.resolve_left (by omega)
  subst q
  have ss := identity 3 (j+1) (by decide)
  norm_num at ss
  have xbig : 4≤2^e := Nat.pow_le_pow_right (by decide : 0<2) he
  have ybig : 9≤3^(j+1) := Nat.pow_le_pow_right (by decide : 0<3) hf
  have link : (2*2^e-7)*(3^(j+1)-3)=24 := by
    zify [show 7≤2*2^e by omega,show 3≤3^(j+1) by omega] at equation sm ss ⊢
    rw [show j.succ=j+1 by rfl] at equation
    linear_combination 2*equation - 2*(S 3 (j+1):ℤ)*sm - (2*(2:ℤ)^e-1)*ss
  have yl : 3^(j+1)-3≤24 := Nat.le_of_dvd (by decide) (Dvd.intro_left _ link)
  have fl : j+1<4 := by
    by_contra! l
    have hi := Nat.pow_le_pow_right (by decide : 0<3) l
    norm_num at hi
    omega
  rcases (show j=1 ∨ j=2 by omega) with rfl|rfl <;> norm_num at link
  · omega
  · have el : e<3 := by
      by_contra! l
      have hi := Nat.pow_le_pow_right (by decide : 0<2) l
      norm_num at hi
      omega
    exact ⟨rfl,rfl,by omega,rfl,rfl⟩

#print axioms two_prime_core
end UnitarySigma
