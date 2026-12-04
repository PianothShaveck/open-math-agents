import TwoPrimes
namespace UnitarySigma
def alt (p : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => p^(2*k+1)*(p-1)+alt p k

theorem alt_identity (p k : ℕ) (pp : 1≤p) :
    (p+1)*alt p k=p^(2*k+1)+1 := by
  induction k with
  | zero => simp [alt]
  | succ k ih =>
    rw [alt, Nat.mul_add,ih,show 2*(k+1)+1=(2*k+1)+2 by omega,pow_add]
    have h := Nat.sub_add_cancel pp
    zify [pp] at *
    ring

theorem odd_sum (p k : ℕ) : S p (2*k+1)=(p+1)*S (p^2) k := by
  induction k with
  | zero => simp [S]
  | succ k ih =>
    rw [show 2*(k+1)+1=((2*k+1)+1)+1 by omega]
    change p*(p*S p (2*k+1)+1)+1=(p+1)*(p^2*S (p^2) k+1)
    rw [ih]; ring

private theorem residue_square (p : ℕ) (h : ¬3∣p) : (p:ZMod 3)^2=1 := by
  have ne : (p:ZMod 3)≠0 := by intro hz;apply h;rwa [←ZMod.natCast_eq_zero_iff]
  have table : ∀ x : ZMod 3, x≠0 → x^2=1 := by decide +kernel
  exact table _ ne

private theorem sum_mod (p k : ℕ) (h : ¬3∣p) :
    (S (p^2) k : ZMod 3)=k+1 := by
  induction k with
  | zero => simp [S]
  | succ k ih => simp only [S, Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_one,
      residue_square p h,one_mul,ih,Nat.cast_succ]

private theorem alt_mod (p k : ℕ) (pp : 1≤p) (h : ¬3∣p) :
    (alt p k : ZMod 3)=1+k*(p:ZMod 3)*(p-1) := by
  induction k with
  | zero => simp [alt]
  | succ k ih =>
    simp only [alt,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_sub pp,Nat.cast_one,
      pow_add,pow_one,pow_mul,residue_square p h,one_pow,one_mul,ih,Nat.cast_succ]
    ring

/-- After cancelling p+1, the numerator carries a factor of three and the
    denominator is prime to three, for every prime p other than three. -/
theorem six_minus_one (p j : ℕ) (pp : 1≤p) (h : ¬3∣p) :
    3∣S (p^2) (3*j+2) ∧ ¬3∣alt p (3*j+2) := by
  have z : (3:ZMod 3)=0 := by decide
  constructor
  · rw [←ZMod.natCast_eq_zero_iff]
    rw [sum_mod p _ h]
    push_cast
    ring_nf
    rw [z];ring
  · rw [←ZMod.natCast_eq_zero_iff]
    rw [alt_mod p _ pp h]
    have ne : (p:ZMod 3)≠0 := by intro hz;apply h;rwa [←ZMod.natCast_eq_zero_iff]
    push_cast
    rw [z,zero_mul,zero_add]
    have table : ∀ x : ZMod 3, x≠0 → 1+2*x*(x-1)≠0 := by decide +kernel
    exact table _ ne

#print axioms six_minus_one
end UnitarySigma