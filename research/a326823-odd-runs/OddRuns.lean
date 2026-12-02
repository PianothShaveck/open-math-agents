import Bands

open OMA.S_oeis_a326823

namespace SquareBands

def ceilingRoot (n : ℕ) := n.sqrt + 1

private theorem bounds (n : ℕ) :
    n < (ceilingRoot n)^2 ∧ (ceilingRoot n)^2 ≤ n + 2 * ceilingRoot n := by
  have hl := Nat.sqrt_le' n
  exact ⟨Nat.lt_succ_sqrt' n, by unfold ceilingRoot; nlinarith⟩

private theorem near_double (n : ℕ) :
    let r := ceilingRoot n
    let m := n + r^2
    let t := ceilingRoot m
    t ≤ 2*r ∧ 2*r^2 ≤ t^2 + 2*r ∧ t^2 ≤ 2*r^2 + 4*r := by
  dsimp only
  let r := ceilingRoot n
  let m := n+r^2
  let t := ceilingRoot m
  have hr : 1 ≤ r := by dsimp [r, ceilingRoot]; omega
  obtain ⟨ha,hb⟩ := bounds n
  obtain ⟨hc,hd⟩ := bounds m
  change n < r^2 at ha
  change r^2 ≤ n + 2*r at hb
  change n+r^2 < t^2 at hc
  change t^2 ≤ n+r^2 + 2*t at hd
  have ht : t ≤ 2*r := by
    have hs : m.sqrt < 2*r := Nat.sqrt_lt'.mpr (by dsimp [m]; nlinarith [sq_nonneg (r:ℤ)])
    dsimp [t, ceilingRoot]; omega
  change t ≤ 2*r ∧ 2*r^2 ≤ t^2+2*r ∧ t^2 ≤ 2*r^2+4*r
  exact ⟨ht, by omega, by omega⟩

private theorem double_band (n : ℕ) :
    let r := ceilingRoot n
    let m := n + r^2
    let u := m + (ceilingRoot m)^2
    (ceilingRoot u)%2 = 0 → ceilingRoot u = 2*r := by
  let r := ceilingRoot n
  let m := n+r^2
  let t := ceilingRoot m
  let u := m+t^2
  change ceilingRoot u % 2 = 0 → ceilingRoot u = 2*r
  intro parity
  have hr := Nat.sqrt_le' n
  have hn := (bounds n).1
  have hm := (bounds m).1
  have ht := (near_double n).1
  have hu := (bounds m).2
  have lower : (2*n.sqrt+1)^2 ≤ u := by
    dsimp [u,m,t,r,ceilingRoot] at *
    nlinarith
  have upper : u < (2*r+1)^2 := by
    change ceilingRoot m ≤ 2*r at ht
    dsimp [u,t,m] at *
    change n < r^2 at hn
    nlinarith
  have lo := Nat.le_sqrt'.mpr lower
  have hi := Nat.sqrt_lt'.mpr upper
  dsimp [r,ceilingRoot] at *
  omega

private theorem sqrt_two_obstruction (t r : ℕ) (hr : 0 < r) : t^2 ≠ 2*r^2 := by
  intro heq
  have ht : t % 2 = 0 := by
    have e := congrArg (· % 2) heq
    by_contra odd
    have : t%2=1 := by omega
    rw [pow_two, Nat.mul_mod t t 2, this] at e
    omega
  obtain ⟨j,hj⟩ : ∃ j, t=2*j := ⟨t/2, by omega⟩
  have pos : 0<j := by
    by_contra! h
    have jz : j=0 := by omega
    rw [hj,jz] at heq
    simp at heq
    omega
  have eq : r^2 = 2*j^2 := by subst t; nlinarith
  exact sqrt_two_obstruction r j pos eq
termination_by t
decreasing_by
  by_contra! h
  have hh : t^2 ≤ r^2 := Nat.pow_le_pow_left h 2
  nlinarith

theorem even_visit (n K : ℕ) (large : 4*ceilingRoot n < 2^K) :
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
  obtain ⟨_,lb,ub⟩ := near_double (a (2*K))
  rw [← step (2*K) (by omega)] at lb ub
  change 2*(r (2*K))^2 ≤ (r (2*K+1))^2 + 2*r (2*K) at lb
  change (r (2*K+1))^2 ≤ 2*(r (2*K))^2 + 4*r (2*K) at ub
  rw [s0,s1] at lb ub
  change 4*r 0 < 2^K at large
  have pos : 0 < 2^K := pow_pos (by decide) _
  have eq : (r 1)^2 = 2*(r 0)^2 := by
    rcases lt_trichotomy ((r 1)^2) (2*(r 0)^2) with h|h|h
    · have h' := Nat.mul_le_mul_left ((2^K)^2) (Nat.succ_le_of_lt h)
      have h'' := Nat.mul_lt_mul_of_pos_left large pos
      nlinarith
    · exact h
    · have h' := Nat.mul_le_mul_left ((2^K)^2) (Nat.succ_le_of_lt h)
      have h'' := Nat.mul_lt_mul_of_pos_left large pos
      nlinarith
  exact sqrt_two_obstruction _ _ (Nat.zero_lt_succ _) eq

#print axioms even_visit

end SquareBands
