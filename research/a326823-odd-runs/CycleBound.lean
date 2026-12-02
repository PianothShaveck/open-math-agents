import FirstPeak

open OMA.S_oeis_a326823
namespace SquareBands

/-- A nonempty run of odd additions followed by exact halving steps. -/
structure OrbitBlock (n m L h : ℕ) : Prop where
  positive : 0 < L
  oddSteps : ∀ i < L, (f^[i] n)%2 = 1
  endpoint : 2^h*m = f^[L] n

private theorem all_halves (n h : ℕ)
    (evenSteps : ∀ i < h, (f^[i] n)%2 = 0) : 2^h*(f^[h] n) = n := by
  induction h with
  | zero => simp
  | succ k ih =>
    have last := evenSteps k (by omega)
    have prev := ih (fun i hi => evenSteps i (by omega))
    have div : 2*((f^[k] n)/2) = f^[k] n := by omega
    rw [Function.iterate_succ_apply',f,if_pos last,pow_succ,Nat.mul_assoc,div]
    exact prev

theorem block_of_parity_trace {n L h : ℕ} (hl : 0 < L)
    (odds : ∀ i < L, (f^[i] n)%2 = 1)
    (evens : ∀ i < h, (f^[i] (f^[L] n))%2 = 0) :
    OrbitBlock n (f^[h] (f^[L] n)) L h :=
  ⟨hl,odds,all_halves (f^[L] n) h evens⟩

private theorem block_grows {n m L h : ℕ} (a : OrbitBlock n m L h) :
    2^L*n < 2^h*m := by
  obtain ⟨hl,odd,ep⟩ := a
  cases L with
  | zero => omega
  | succ k =>
    have start := grows_during_run n k (fun i hi => odd i (by omega))
    have last := odd k (by omega)
    have sq := Nat.lt_succ_sqrt' (f^[k] n)
    rw [ep,Function.iterate_succ_apply',f,if_neg (by omega),pow_succ]
    nlinarith

private theorem block_upper {n m L h s : ℕ} (a : OrbitBlock n m L h)
    (hs : 7 ≤ s) (hn : s^2 ≤ n) :
    s*(2^h*m) ≤ (s+5)*(2^L*n) := by
  have hr : s ≤ n.sqrt := Nat.le_sqrt'.mpr hn
  have sq := Nat.sqrt_le' n
  have h1 := Nat.mul_le_mul_right n.sqrt hr
  have h2 := Nat.mul_le_mul hs hr
  have charge : s*(n+4*n.sqrt+7) ≤ (s+5)*n := by nlinarith
  calc
    s*(2^h*m) ≤ s*(2^L*(n+4*n.sqrt+7)) := by
      rw [a.endpoint]; exact Nat.mul_le_mul_left _ (iterate_height_bound n L)
    _ = 2^L*(s*(n+4*n.sqrt+7)) := by ring
    _ ≤ 2^L*((s+5)*n) := Nat.mul_le_mul_left _ charge
    _ = _ := by ring

/-- For every sufficiently large block, the two run lengths determine
    the direction of the next return exactly. -/
theorem block_descends_iff {n m L h : ℕ} (a : OrbitBlock n m L h) (hn : 28 ≤ n) :
    m < n ↔ L < h := by
  have error_lt : 4*n.sqrt+7 < n := by
    by_cases small : n.sqrt ≤ 5
    · omega
    · have h1 := Nat.mul_le_mul_right n.sqrt (show 6 ≤ n.sqrt by omega)
      have h2 := Nat.sqrt_le' n
      nlinarith
  constructor
  · intro hm
    by_contra! hle
    have powle := Nat.pow_le_pow_right (by decide : 0<2) hle
    have lhs := Nat.mul_le_mul powle hm.le
    exact (not_lt_of_ge lhs) (block_grows a)
  · intro hlt
    have powle := Nat.pow_le_pow_right (n:=2) (by decide : 0<2)
      (show L+1 ≤ h by omega)
    rw [pow_succ] at powle
    have lower := Nat.mul_le_mul_right m powle
    have upper := iterate_height_bound n L
    rw [← a.endpoint] at upper
    have strict := Nat.mul_lt_mul_of_pos_left
      (show n+4*n.sqrt+7 < 2*n by omega) (show 0<2^L by positivity)
    by_contra! hnle
    have rev := Nat.mul_le_mul_left (2^L*2) hnle
    nlinarith only [lower,upper,strict,rev]

private def total (F : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => total F i + F i

private theorem telescope {b s : ℕ} {x L h : ℕ → ℕ}
    (blocks : ∀ i < b, OrbitBlock (x i) (x (i+1)) (L i) (h i))
    (hs : 7 ≤ s) (big : ∀ i < b, s^2 ≤ x i) :
    ∀ j ≤ b, (s^j * 2^(total h j)) * x j ≤
      ((s+5)^j * 2^(total L j)) * x 0 := by
  intro j
  induction j with
  | zero => simp [total]
  | succ j ih =>
    intro hj
    have prev := ih (by omega)
    have cur := block_upper (blocks j (by omega)) hs (big j (by omega))
    calc
      _ = (s^j*2^(total h j))*(s*(2^(h j)*x (j+1))) := by
        simp only [total,pow_add,pow_succ]; ring
      _ ≤ (s^j*2^(total h j))*((s+5)*(2^(L j)*x j)) := Nat.mul_le_mul_left _ cur
      _ = ((s+5)*2^(L j))*((s^j*2^(total h j))*x j) := by ring
      _ ≤ ((s+5)*2^(L j))*(((s+5)^j*2^(total L j))*x 0) := Nat.mul_le_mul_left _ prev
      _ = _ := by simp only [total,pow_add,pow_succ]; ring

private theorem strict_telescope {b : ℕ} {x L h : ℕ → ℕ}
    (blocks : ∀ i < b, OrbitBlock (x i) (x (i+1)) (L i) (h i)) :
    ∀ j ≤ b, 0 < j → 2^(total L j)*x 0 < 2^(total h j)*x j := by
  intro j
  induction j with
  | zero => omega
  | succ j ih =>
    intro hj _
    have prev : 2^(total L j)*x 0 ≤ 2^(total h j)*x j := by
      by_cases zero : j=0
      · simp [zero,total]
      · exact (ih (by omega) (by omega)).le
    have cur := block_grows (blocks j (by omega))
    calc
      _ = 2^(L j)*(2^(total L j)*x 0) := by simp only [total,pow_add]; ring
      _ ≤ 2^(L j)*(2^(total h j)*x j) := Nat.mul_le_mul_left _ prev
      _ = 2^(total h j)*(2^(L j)*x j) := by ring
      _ < 2^(total h j)*(2^(h j)*x (j+1)) := Nat.mul_lt_mul_of_pos_left cur (by positivity)
      _ = _ := by simp only [total,pow_add]; ring

private theorem scale_gap {b s : ℕ} (large : 10*b < s) :
    (s+5)^b < 2*s^b := by
  have aux : ∀ j ≤ b, (s-5*j)*(s+5)^j ≤ s^(j+1) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro hj
      have prev := ih (by omega)
      have d1 := Nat.sub_add_cancel (show 5*j ≤ s by omega)
      have d2 := Nat.sub_add_cancel (show 5*(j+1) ≤ s by omega)
      have step : (s-5*(j+1))*(s+5) ≤ (s-5*j)*s := by nlinarith
      calc
        _ = ((s-5*(j+1))*(s+5))*(s+5)^j := by rw [pow_succ (s+5) j]; ring
        _ ≤ ((s-5*j)*s)*(s+5)^j := Nat.mul_le_mul_right _ step
        _ = s*((s-5*j)*(s+5)^j) := by ring
        _ ≤ s*s^(j+1) := Nat.mul_le_mul_left _ prev
        _ = _ := by ring
  have endp := aux b (by omega)
  have dg : s < 2*(s-5*b) := by omega
  by_contra! contra
  have le := Nat.mul_le_mul_left (s-5*b) contra
  have lt := Nat.mul_lt_mul_of_pos_right dg (show 0<s^b from pow_pos (by omega) _)
  rw [pow_succ] at endp
  nlinarith only [le,lt,endp]

/-- A cycle consisting of b odd runs has a block entry below (10b+1)^2. -/
theorem cycle_has_small_entry {b : ℕ} (hb : 0 < b) (x L h : ℕ → ℕ)
    (closed : x b = x 0)
    (blocks : ∀ i < b, OrbitBlock (x i) (x (i+1)) (L i) (h i)) :
    ∃ i < b, x i < (10*b+1)^2 := by
  by_contra! big
  let s := 10*b+1
  have upper := telescope blocks (s:=s) (by dsimp [s]; omega) big b le_rfl
  have lower := strict_telescope blocks b le_rfl hb
  rw [closed] at upper lower
  have expo : total L b < total h b := by
    by_contra! rev
    have hp := Nat.pow_le_pow_right (by decide : 0 < 2) rev
    exact (not_lt_of_ge (Nat.mul_le_mul_right (x 0) hp)) lower
  have jump := Nat.pow_le_pow_right (n:=2) (by decide : 0<2)
    (show total L b + 1 ≤ total h b by omega)
  rw [pow_succ] at jump
  have small := scale_gap (b:=b) (s:=s) (by dsimp [s]; omega)
  have xpos : 0 < x 0 := lt_of_lt_of_le (by positivity) (big 0 hb)
  have up := Nat.le_of_mul_le_mul_right upper xpos
  have chain := Nat.mul_le_mul_left (s^b) jump
  have lower2 := Nat.mul_lt_mul_of_pos_right small (show 0<2^(total L b) by positivity)
  nlinarith only [up,chain,lower2]

#print axioms cycle_has_small_entry
end SquareBands
