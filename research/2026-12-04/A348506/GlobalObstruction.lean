import SixMinusOne
namespace UnitarySigma
def blockNum (x : ℕ × ℕ) := S (x.1^2) (3*x.2+2)
def blockDen (x : ℕ × ℕ) := alt x.1 (3*x.2+2)

private theorem local_upper (x : ℕ × ℕ) (hp : 2≤x.1) :
    blockNum x < 2*blockDen x := by
  let p:=x.1
  let k:=3*x.2+2
  change S (p^2) k < 2*alt p k
  have a:=odd_sum p k
  have b:=alt_identity p k (by omega)
  have bound (e : ℕ) : S p e+1 ≤ 2*p^e := by
    induction e with
    | zero => simp [S]
    | succ e ih =>
      rw [S,pow_succ]
      nlinarith only [Nat.mul_le_mul_left p ih,show 2≤p by exact hp]
  have z:=bound (2*k+1)
  have lt : (p+1)*S (p^2) k < (p+1)*(2*alt p k) := by
    rw [←a,show (p+1)*(2*alt p k)=2*((p+1)*alt p k) by ring,b]
    omega
  exact Nat.lt_of_mul_lt_mul_left lt

private theorem local_pos (x : ℕ × ℕ) : 0<blockNum x := by
  unfold blockNum
  cases (3*x.2+2) <;> simp [S]

private theorem blocks (xs : List (ℕ × ℕ)) (good : ∀ x∈xs, 2≤x.1 ∧ ¬3∣x.1) :
    3^xs.length ∣ (xs.map blockNum).prod ∧ ¬3∣(xs.map blockDen).prod ∧
    0<(xs.map blockNum).prod ∧ (xs.map blockNum).prod ≤ 2^xs.length*(xs.map blockDen).prod := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have ⟨px,nx⟩:=good x (by simp)
    obtain ⟨a,b,c,d⟩:=ih (fun y hy => good y (by simp [hy]))
    obtain ⟨num,den⟩:=six_minus_one x.1 x.2 (by omega) nx
    change 3∣blockNum x at num
    change ¬3∣blockDen x at den
    simp only [List.length_cons,List.map_cons,List.prod_cons,pow_succ]
    refine ⟨?_,fun h => (Nat.Prime.dvd_mul Nat.prime_three).mp h |>.elim den b,
      Nat.mul_pos (local_pos x) c,?_⟩
    · rw [Nat.mul_comm (3^xs.length)];exact Nat.mul_dvd_mul num a
    · have h:=Nat.mul_le_mul (local_upper x px).le d
      nlinarith only [h]

private theorem powers (n : ℕ) (hp : 0<n) : 3*2^n≤2*3^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => decide
    | succ k =>
      have z:=ih (by omega)
      rw [pow_succ 2, pow_succ 3]
      omega

/-- Every repeated base except possibly 3 has exponent 6j+5. The extra
    rational factor may be any power of 3, or 1. -/
theorem obstruction (x : ℕ × ℕ) (xs : List (ℕ × ℕ)) (A B : ℕ)
    (good : ∀ y∈x::xs, 2≤y.1 ∧ ¬3∣y.1) (apos : 0<A) (den : ¬3∣B) (small : 2*A≤3*B) :
    ¬ B*((x::xs).map blockDen).prod ∣ A*((x::xs).map blockNum).prod := by
  obtain ⟨dv,nd,pos,_⟩:=blocks (x::xs) good
  obtain ⟨_,_,pn,ub⟩:=blocks xs (fun y hy => good y (by simp [hy]))
  obtain ⟨px,_⟩:=good x (by simp)
  have strict := Nat.mul_lt_mul_of_pos_right (local_upper x px) pn
  have size := Nat.mul_le_mul_left (2*blockDen x) ub
  have upper : ((x::xs).map blockNum).prod < 2^(x::xs).length*((x::xs).map blockDen).prod := by
    simp only [List.map_cons,List.prod_cons,List.length_cons,pow_succ]
    nlinarith only [strict,size]
  rintro ⟨c,eq⟩
  let r:=(x::xs).length
  have cp : Nat.Coprime (3^r) (B*((x::xs).map blockDen).prod) :=
    (Nat.prime_three.coprime_iff_not_dvd.mpr (fun h => (Nat.prime_three.dvd_mul.mp h).elim den nd)).pow_left _
  have full : 3^r∣(B*((x::xs).map blockDen).prod)*c := eq ▸ dvd_mul_of_dvd_right dv _
  have cpos : 0<c := by
    by_contra! h
    have zz:=Nat.mul_pos apos pos
    rw [show c=0 by omega,Nat.mul_zero] at eq
    exact (Nat.ne_of_gt zz) eq
  have low := Nat.le_of_dvd cpos (cp.dvd_of_dvd_mul_left full)
  have p := powers r (by simp [r])
  have z1 := Nat.mul_lt_mul_of_pos_left upper apos
  have z2 := Nat.mul_le_mul_right (2^r*((x::xs).map blockDen).prod) small
  have z3 := Nat.mul_le_mul_right (B*((x::xs).map blockDen).prod) p
  have z4 := Nat.mul_le_mul_left (B*((x::xs).map blockDen).prod) low
  change _ < 2^r*_ at upper
  change _ < A*(2^r*_) at z1
  nlinarith only [eq,z1,z2,z3,z4]

theorem three_factor (e : ℕ) : 0<S 3 e ∧ ¬3∣(3^e+1) ∧ 2*S 3 e≤3*(3^e+1) := by
  have h:=identity 3 e (by decide)
  norm_num at h
  refine ⟨?_,?_,by omega⟩
  · cases e <;> simp [S]
  · cases e with
    | zero => decide
    | succ e => rw [pow_succ];omega

#print axioms obstruction
#print axioms three_factor
end UnitarySigma
