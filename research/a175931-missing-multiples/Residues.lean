import SequenceBridge

/-! Conditional control of gaps and avoidance of an arbitrary finite prefix. -/
namespace SequenceBridge

/-- In both exceptional target classes mod 5 we can force a twin pair on a short interval. -/
theorem class_window (h : Complete) {X r : ℕ} (hX : 351 ≤ X) (hr : r = 2 ∨ r = 3) :
    ∃ v, Center v ∧ v % 5 = r ∧ X < v ∧ v ≤ 2*X+32 := by
  have work {m : ℕ} (lo : 2*X ≤ m) (hi : m ≤ 2*X+34)
      (five : m%5=(2*r)%5) (seven : m%7=2) : ∃ v, Center v ∧ v % 5 = r ∧ X < v ∧ v ≤ 2*X+32 := by
    obtain ⟨u,v,hu,hv,ru,rv,lt,eq⟩ := progression h (by omega) hr five (Or.inr seven)
    exact ⟨v,hv,rv,by omega,by rcases hr with rfl|rfl <;> omega⟩
  rcases hr with rfl|rfl
  · apply work (m := 35*((2*X+25)/35)+9) <;> omega
  · apply work (m := 35*((2*X+18)/35)+16) <;> omega

private theorem composite_partner {a m L u : ℕ} (ha : u+2 ≤ a) (hm : m = a+L)
    (pos : 0 < L) (multiple : (6*(a-u)-1) ∣ L) : ¬ Center (m-u) := by
  let d := 6*(a-u)-1
  have dsmall : 1 < d := by dsimp [d]; omega
  have grow : d < 6*(m-u)-1 := by dsimp [d]; omega
  have eq : 6*(m-u)-1 = d + 6*L := by dsimp [d]; omega
  have dvd : d ∣ 6*(m-u)-1 := eq ▸ dvd_add dvd_rfl (dvd_mul_of_dvd_right multiple 6)
  intro hc
  have hh := (Nat.dvd_prime hc.2.1).mp dvd
  omega

/-- Every residue has a full progression of sums whose summands must avoid [0,B].
The progression is constructed using a factorial, so it requires no distribution theorem. -/
theorem avoid_prefix_progression (h : Complete) (q r B : ℕ) (hq : 0 < q) :
    ∃ a step : ℕ, 0 < step ∧ a%q=r%q ∧ q ∣ step ∧
      ∀ k : ℕ, 0 < k →
        (∃ u v, Center u ∧ Center v ∧ u < v ∧ u+v=a+step*k) ∧
        (∀ u v, Center u → Center v → u+v=a+step*k → B < u ∧ B < v) := by
  let a := r+q*(B+705)
  let step := q*(6*a).factorial
  have wide : B+705 ≤ a := by
    have := Nat.le_mul_of_pos_left (B+705) hq
    dsimp [a]; omega
  have step_pos : 0 < step := Nat.mul_pos hq (Nat.factorial_pos _)
  refine ⟨a,step,step_pos,?_,dvd_mul_right q _,?_⟩
  · simp [a,Nat.add_mod]
  · intro k hk
    let m := a+step*k
    have pos := Nat.mul_pos step_pos hk
    have blocked (u : ℕ) (hu : u ≤ B) : ¬ Center (m-u) := by
      have dpos : 0 < 6*(a-u)-1 := by omega
      have dvd := Nat.dvd_factorial dpos (show 6*(a-u)-1 ≤ 6*a by omega)
      exact composite_partner (by omega) (by rfl : m=a+step*k) pos
        (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right dvd q) k)
    have nc : ¬ Center m := by simpa using blocked 0 (Nat.zero_le B)
    have big : 701 < m := by dsimp [m]; omega
    refine ⟨strict_exists ((sum_or_center h big).resolve_right nc),?_⟩
    intro u v hu hv eq
    change u+v=m at eq
    constructor
    · by_contra! small
      exact blocked u small (by rwa [show m-u=v by omega])
    · by_contra! small
      exact blocked v small (by rwa [show m-v=u by omega])

end SequenceBridge
#print axioms SequenceBridge.class_window
#print axioms SequenceBridge.avoid_prefix_progression
