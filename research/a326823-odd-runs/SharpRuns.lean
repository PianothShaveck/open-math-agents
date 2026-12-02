import OddRuns
open OMA.S_oeis_a326823
namespace SquareBands

theorem even_visit_by_gap (n K : ℕ)
    (large : 3*(ceilingRoot n ^ 2-n)+1 ≤ 4^K) :
    ∃ i ≤ 2*K+2, (f^[i] n)%2 = 0 := by
  by_contra! allOdd
  let a := fun i : ℕ => f^[i] n
  let r := fun i : ℕ => ceilingRoot (a i)
  have step (i : ℕ) (hi : i ≤ 2*K+2) :
      a (i+1) = a i + (r i)^2 := by
    change f^[(i+1)] n = _
    rw [Function.iterate_succ_apply']
    exact if_neg (allOdd i hi)
  have even (i : ℕ) (hi : i+1 ≤ 2*K+2) : r i % 2 = 0 := by
    have h := step i (by omega)
    have h1 := allOdd i (by omega)
    have h2 := allOdd (i+1) hi
    change a i % 2 ≠ 0 at h1
    change a (i+1) % 2 ≠ 0 at h2
    by_contra odd
    have ho : r i % 2=1 := by omega
    have he : (r i)^2 % 2=1 := by rw [pow_two, Nat.mul_mod, ho]
    omega
  have double (i : ℕ) (hi : i+3 ≤ 2*K+2) : r (i+2) = 2*r i := by
    have h0 := step i (by omega)
    have h1 := step (i+1) (by omega)
    have h2 := even (i+2) (by omega)
    change ceilingRoot (a (i+2)) = 2*ceilingRoot (a i)
    change ceilingRoot (a (i+2)) % 2=0 at h2
    change a (i+2) = a (i+1) + (ceilingRoot (a (i+1)))^2 at h1
    rw [h1,h0] at h2 ⊢
    exact double_band (a i) h2
  have scale (k : ℕ) (hk : k ≤ K) :
      r (2*k) = 2^k*r 0 ∧ r (2*k+1) = 2^k*r 1 := by
    induction k with
    | zero => simp
    | succ k ih =>
      obtain ⟨h0,h1⟩ := ih (by omega)
      rw [show 2*(k+1)=2*k+2 by omega, double (2*k) (by omega),
        show 2*k+2+1=2*k+1+2 by omega, double (2*k+1) (by omega), h0,h1,pow_succ]
      constructor <;> ring
  obtain ⟨s0,s1⟩ := scale K le_rfl
  have power (j : ℕ) : (2^j : ℕ)^2=4^j := by
    rw [←pow_mul,Nat.mul_comm,pow_mul]
    norm_num
  have mass (j : ℕ) (hj : j ≤ K) :
      3*a (2*j)+(r 0^2+r 1^2) = 3*n+4^j*(r 0^2+r 1^2) := by
    induction j with
    | zero => simp [a]
    | succ j ih =>
      have old := ih (by omega)
      obtain ⟨u,v⟩ := scale j (by omega)
      have p := step (2*j) (by omega)
      have q := step (2*j+1) (by omega)
      rw [u,mul_pow,power] at p
      rw [v,mul_pow,power] at q
      rw [show 2*(j+1)=2*j+1+1 by omega,pow_succ (4:ℕ) j]
      nlinarith
  have capped (i : ℕ) : a i < r i ^ 2 := Nat.lt_succ_sqrt' _
  have g0 := capped 0
  change n < r 0^2 at g0
  change 3*(r 0^2-n)+1 ≤ 4^K at large
  have ed := capped (2*K)
  have od := capped (2*K+1)
  have next := step (2*K) (by omega)
  rw [s0,mul_pow,power] at ed next
  rw [s1,mul_pow,power,next] at od
  have eq := mass K le_rfl
  have pos : 0 < (4:ℕ)^K := by positivity
  have g := Nat.sub_add_cancel g0.le
  have neq := sqrt_two_obstruction (r 1) (r 0) (by dsimp [r,ceilingRoot]; omega)
  rcases lt_or_gt_of_ne neq with h|h
  · have lower := Nat.mul_le_mul_left (4^K) (Nat.succ_le_of_lt h)
    have lower' := Nat.mul_le_mul_left (4^K-1) (Nat.succ_le_of_lt h)
    have hbase : 4^K-1+1=4^K := by omega
    nlinarith [congrArg (fun z : ℕ => z*(r 1)^2) hbase,
      congrArg (fun z : ℕ => z*(r 0)^2) hbase]
  · have lower := Nat.mul_le_mul_left (4^K-1) (Nat.succ_le_of_lt h)
    have hbase : 4^K-1+1=4^K := by omega
    nlinarith [congrArg (fun z : ℕ => z*(r 1)^2) hbase,
      congrArg (fun z : ℕ => z*(r 0)^2) hbase]
#print axioms even_visit_by_gap
end SquareBands
