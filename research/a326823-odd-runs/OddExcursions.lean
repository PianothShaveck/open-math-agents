import PellBands

open OMA.S_oeis_a326823
namespace SquareBands

/-- Choose the initial gap backwards, leaving gap one after the requested pairs. -/
def excursionGap : ℕ → ℕ → ℕ
  | 0, _ => 1
  | j+1, offset => offset + excursionGap j (4*offset)

private theorem gapOdd (k d : ℕ) (hd : d%2=0) : excursionGap k d % 2 = 1 := by
  induction k generalizing d with
  | zero => rfl
  | succ k ih => rw [excursionGap,Nat.add_mod,hd,ih (4*d) (by omega)]

private theorem band_add {n r g : ℕ} (hr : 2  ≤  r) (gr : g  ≤  r)
    (gp : 0 < g) (eq : n+g=r^2) (odd : n%2=1) :
    f n = n+r^2 := by
  obtain ⟨a,ha⟩ : ∃ a : ℕ, r=a+1 := ⟨r-1,by omega⟩
  have root : n.sqrt=a := by
    symm
    apply Nat.eq_sqrt'.mpr
    subst r
    constructor <;> nlinarith
  simp [f,show n%2≠0 by omega,root,ha]

theorem run_from_gap (k : ℕ) {s t offset n : ℕ}
    (hs : 2 ≤ s) (hst : s ≤ t) (se : s%2=0) (te : t%2=0) (de : offset%2=0)
    (pell : t^2=2*s^2+offset)
    (gap : n+excursionGap k offset=s^2)
    (room : excursionGap k offset+offset ≤ s) :
    ∀ i ≤ 2*k, (f^[i] n)%2=1 := by
  have gs := gapOdd k offset de
  have ss : s^2%2=0 := by rw [pow_two,Nat.mul_mod,se]
  have hn : n%2=1 := by omega
  induction k generalizing s t offset n with
  | zero =>
    intro i hi
    have e : i = 0 := by omega
    simpa [e] using hn
  | succ k ih =>
    let b := excursionGap k (4*offset)
    change n+(offset+b)=s^2 at gap
    change offset+b+offset ≤ s at room
    have pos : 0 < b := by
      have h := gapOdd k (4*offset) (by omega)
      change b%2=1 at h
      omega
    have a1 := band_add hs (show offset+b ≤ s by omega) (by omega) gap hn
    have ts : t^2%2=0 := by rw [pow_two,Nat.mul_mod,te]
    have h1 : (n+s^2)%2=1 := by omega
    have a2 := band_add (r:=t) (n:=n+s^2) (g:=offset+b+offset) (by omega)
      (by omega) (by omega) (by omega) h1
    have pair : f^[2] n = n+s^2+t^2 := by
      change f (f n) = _
      rw [a1,a2]
    have nxt : ∀ i ≤ 2*k, (f^[i] (n+s^2+t^2))%2=1 := by
      apply ih (s:=2*s) (t:=2*t) (offset:=4*offset)
      all_goals first | omega | nlinarith | exact gapOdd _ _ (by omega) | simp [pow_succ, Nat.mul_mod]
    intro i hi
    rcases i with _|i
    · simpa using hn
    rcases i with _|i
    · simpa [a1] using h1
    rw [show i+1+1=i+2 by omega,Function.iterate_add_apply,pair]
    exact nxt i (by omega)

/-- Odd additions can continue for any prescribed number of steps. -/
theorem arbitrarily_long_odd_excursions (k lower : ℕ) :
    ∃ n, lower<n ∧ ∀ i ≤ 2*k, (f^[i] n)%2=1 := by
  let g := excursionGap k 4
  let idx := lower+g+4
  cases hp : pellPairs idx with
  | mk s t =>
    have h := pellPairs_spec idx
    rw [hp] at h
    obtain ⟨size,_,_,pell⟩ := h
    change 12+(lower+g+4) ≤ s at size
    have st : s  ≤  t := by
      by_contra! h
      have lt := Nat.pow_lt_pow_left h (by decide : 2 ≠ 0)
      omega
    have gsmall : g  ≤  (2*s)^2 := by nlinarith
    let n := (2*s)^2-g
    have ge : n+g=(2*s)^2 := Nat.sub_add_cancel gsmall
    refine ⟨n,by nlinarith,?_⟩
    apply run_from_gap k (s:=2*s) (t:=2*t) (offset:=4) (by omega) (by omega)
      (by omega) (by omega) (by decide) (by nlinarith) ge
    change g+4 ≤ 2*s
    omega

theorem grows_during_run (n j : ℕ)
    (run : ∀ i < j, (f^[i] n)%2 = 1) : 2^j*n ≤ f^[j] n := by
  induction j with
  | zero => simp
  | succ j ih =>
    have old := ih (fun i hi => run i (by omega))
    have odd := run j (by omega)
    have sq := Nat.lt_succ_sqrt' (f^[j] n)
    rw [Function.iterate_succ_apply', f, if_neg (show (f^[j] n)%2 ≠ 0 by omega), pow_succ]
    nlinarith

/-- Every fixed search horizon, and every fixed multiplicative ceiling, can be
exceeded by an actual uninterrupted run of odd states. -/
theorem unbounded_rise (k lower : ℕ) :
    ∃ n, lower<n ∧ (∀ i ≤ 2*k, (f^[i] n)%2=1) ∧
      ∀ i ≤ 2*k, 2^i*n ≤ f^[i] n := by
  obtain ⟨n,large,run⟩ := arbitrarily_long_odd_excursions k lower
  exact ⟨n,large,run,fun i hi => grows_during_run n i (fun j hj => run j (by omega))⟩

#print axioms unbounded_rise
#print axioms arbitrarily_long_odd_excursions
end SquareBands
