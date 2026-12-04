import Mathlib.Data.Nat.Find
import Mathlib.Tactic

namespace CommutingInterpolation

def f : ℕ → ℕ
  | 0 => 2
  | n+1 => f n + (n+1)

@[simp] theorem f_succ (n : ℕ) : f (n+1) = f n + (n+1) := rfl

theorem f_formula (n : ℕ) : 2 * f n = n^2+n+4 := by
  induction n with
  | zero => decide
  | succ n ih => rw [f_succ]; nlinarith

theorem f_eq (n : ℕ) : f n = (n^2+n+4)/2 := by
  have := f_formula n
  omega

theorem f_strict : StrictMono f := strictMono_nat_of_lt_succ fun i => by rw [f_succ]; omega

theorem f_ge (n : ℕ) : n+2 ≤ f n := by
  induction n with
  | zero => decide
  | succ n ih => rw [f_succ]; omega

theorem f_advance {a b : ℕ} (h : a ≤ b) : f a + (b-a) ≤ f b := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  clear h
  simp only [Nat.add_sub_cancel_left]
  induction k with
  | zero => simp
  | succ k ih => rw [show a+(k+1)=(a+k)+1 by omega, f_succ]; omega

def index (n : ℕ) : ℕ := Nat.findGreatest (fun i => f i ≤ n) n

theorem block {n : ℕ} (hn : 2 ≤ n) :
    f (index n) ≤ n ∧ n < f (index n+1) := by
  have h₀ : f 0 ≤ n := hn
  have hi : f (index n) ≤ n :=
    Nat.findGreatest_spec (P := fun i => f i ≤ n) (Nat.zero_le n) h₀
  refine ⟨hi, ?_⟩
  by_contra! h
  have := f_ge (index n+1)
  have hh : index n+1 ≤ index n :=
    Nat.le_findGreatest (by omega : index n+1 ≤ n) h
  omega

theorem index_lt (n : ℕ) (hn : 2 ≤ n) : index n < n := by
  have := (block hn).1
  have := f_ge (index n)
  omega

theorem index_unique {n i : ℕ} (h₁ : f i ≤ n) (h₂ : n < f (i+1)) : index n = i := by
  have hi := block (show 2 ≤ n by have := f_ge i; omega)
  apply le_antisymm
  · by_contra! h; have := f_strict.monotone (show i+1 ≤ index n by omega); omega
  · by_contra! h; have := f_strict.monotone (show index n+1 ≤ i by omega); omega

def seed (high : Bool) (n : ℕ) : ℕ :=
  (if high then [0,5,9,17,29,47,73,109,155,400,410,420]
   else [0,5,9,17,29,47,73,109,155,156,157,158]).getD n 0

def bit (ε : ℕ → Bool) (i : ℕ) : ℕ := (ε (i-3)).toNat

theorem bit_le (ε : ℕ → Bool) (i : ℕ) : bit ε i ≤ 1 := by
  unfold bit
  cases ε (i-3) <;> decide

def g (ε : ℕ → Bool) (n : ℕ) : ℕ :=
  if _hn : n < 12 then seed (ε 0) n
  else
    let i := index n
    let A := f (g ε i)
    if n = f i then A
    else max (f n+2) (A + (n-f i)) + bit ε i
termination_by n
decreasing_by exact index_lt n (by omega)

theorem at_left (ε : ℕ → Bool) {i : ℕ} (hi : 4 ≤ i) :
    g ε (f i) = f (g ε i) := by
  have h3 := f_strict.monotone hi
  have h8 : 12 ≤ f i := h3
  have hidx := index_unique (n := f i) (i:=i) le_rfl (f_strict (Nat.lt_succ_self _))
  rw [g, dif_neg (by omega), hidx, if_pos rfl]

theorem inside (ε : ℕ → Bool) {n i : ℕ} (hn : 12 ≤ n)
    (h₁ : f i < n) (h₂ : n < f (i+1)) :
    g ε n = max (f n+2) (f (g ε i)+(n-f i)) + bit ε i := by
  rw [g, dif_neg (by omega), index_unique h₁.le h₂, if_neg (by omega)]

theorem f_expand {a b : ℕ} (ha : 1 ≤ a) (h : a ≤ b) : f a + 2*(b-a) ≤ f b := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  clear h
  simp only [Nat.add_sub_cancel_left]
  induction k with
  | zero => simp
  | succ k ih => rw [show a+(k+1)=(a+k)+1 by omega, f_succ]; omega

theorem f_room {x : ℕ} (hx : 3 ≤ x) : x+5 ≤ f x := by
  have ha := f_expand hx (a:=3) (ha:=by decide)
  have h3 : f 3 = 8 := rfl
  omega

theorem envelope (ε : ℕ → Bool) (n : ℕ) (hn : 1 ≤ n) :
    f n + 2 ≤ g ε n ∧ g ε n + 2 ≤ f (f n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases small : n < 12
    · rw [g, dif_pos small]
      cases hε : ε 0 <;> interval_cases n <;> decide
    let i := index n
    obtain ⟨hl,hr⟩ := block (n:=n) (by omega)
    change f i ≤ n at hl
    change n < f (i+1) at hr
    have h3 : 4 ≤ i := by
      by_contra! h
      have := f_strict.monotone (show i+1 ≤ 4 by omega)
      have : f 4 = 12 := rfl
      omega
    obtain ⟨lo,up⟩ := ih i (index_lt n (by omega)) (by omega)
    have al := f_advance (show f i ≤ g ε i by omega)
    have au := f_advance (show g ε i ≤ f (f i) by omega)
    by_cases he : n = f i
    · rw [he, at_left ε h3]
      omega
    · have hlt : f i < n := by omega
      rw [inside ε (by omega) hlt hr]
      have hfi := f_ge i
      have hfn := f_ge n
      have hb := bit_le ε i
      have hroom := f_room (show 3 ≤ f n by omega)
      have a1 := f_expand (show 1 ≤ f i by omega) hl
      have a2 := f_advance (f_strict.monotone hl)
      rcases le_total (f n+2) (f (g ε i)+(n-f i)) with h|h
      · rw [max_eq_right h]; omega
      · rw [max_eq_left h]; omega

theorem block_value (ε : ℕ → Bool) {n i : ℕ} (hi : 4 ≤ i)
    (hl : f i ≤ n) (hr : n < f (i+1)) :
    g ε n = max (f n+2) (f (g ε i)+(n-f i)) + (if n=f i then 0 else bit ε i) := by
  have h8 : 12 ≤ f i := f_strict.monotone hi
  by_cases h : n=f i
  · subst n
    have ⟨lo,_⟩ := envelope ε i (by omega)
    have al := f_advance (show f i ≤ g ε i by omega)
    rw [at_left ε hi, if_pos rfl]
    omega
  · rw [inside ε (by omega) (by omega : f i<n) hr, if_neg h]

theorem initial (ε : ℕ → Bool) {n : ℕ} (h : n < 12) : g ε n = seed (ε 0) n := by
  rw [g, dif_pos h]

theorem twelfth (ε : ℕ → Bool) : g ε 12 = 437 := by
  change g ε (f 4) = 437
  rw [at_left ε le_rfl, initial ε (by decide : 4 < 12)]
  cases hε : ε 0 <;> decide

theorem increasing (ε : ℕ → Bool) (n : ℕ) (hn : 1 ≤ n) : g ε n < g ε (n+1) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases small : n<12
    · by_cases s : n+1<12
      · rw [initial ε small, initial ε s]
        have : n ≤ 10 := by omega
        cases hε : ε 0 <;> interval_cases n <;> decide
      · have : n=11 := by omega
        subst n
        rw [initial ε (by decide : 11<12), twelfth ε]
        cases hε : ε 0 <;> decide
    let i := index n
    obtain ⟨hl,hr⟩ := block (n:=n) (by omega)
    change f i ≤ n at hl
    change n < f (i+1) at hr
    have h3 : 4 ≤ i := by
      by_contra! h
      have := f_strict.monotone (show i+1 ≤ 4 by omega)
      have : f 4 = 12 := rfl
      omega
    rw [block_value ε h3 hl hr]
    by_cases same : n+1 < f (i+1)
    · rw [inside ε (by omega) (by omega : f i < n+1) same]
      have hnext : f n < f (n+1) := f_strict (Nat.lt_succ_self n)
      have ha : max (f n+2) (f (g ε i)+(n-f i)) <
          max (f (n+1)+2) (f (g ε i)+(n+1-f i)) := by
        apply max_lt
        · exact lt_of_lt_of_le (by omega) (le_max_left _ _)
        · exact lt_of_lt_of_le (by omega) (le_max_right _ _)
      split <;> omega
    · have he : n+1 = f (i+1) := by omega
      rw [he, at_left ε (by omega : 4 ≤ i+1)]
      have hgap := ih i (index_lt n (by omega)) (by omega)
      have lo := (envelope ε i (by omega)).1
      have lo' := (envelope ε (i+1) (by omega)).1
      have hfi := f_ge i
      have hf1 := f_strict.monotone (show g ε i+1 ≤ g ε (i+1) by omega)
      rw [f_succ] at hf1
      have hf2 := f_advance (show f (i+1) ≤ g ε (i+1) by omega)
      have hfn := f_succ n
      have hstep := f_succ i
      have hright : f (f (i+1)) = f n + (n+1) := he ▸ hfn
      have hb := bit_le ε i
      have hlow : f n+2+bit ε i < f (g ε (i+1)) := by omega
      have hhigh : f (g ε i)+(n-f i)+bit ε i < f (g ε (i+1)) := by omega
      rcases le_total (f n+2) (f (g ε i)+(n-f i)) with h|h
      · rw [max_eq_right h]; split <;> omega
      · rw [max_eq_left h]; split <;> omega

theorem commutes (ε : ℕ → Bool) (n : ℕ) (hn : 1 ≤ n) : g ε (f n) = f (g ε n) := by
  by_cases h : 4 ≤ n
  · exact at_left ε h
  · interval_cases n <;> rw [initial ε (by decide), initial ε (by decide)] <;> cases hε : ε 0 <;> decide

theorem g_injective : Function.Injective g := by
  intro ε δ he
  funext k
  cases k with
  | zero =>
    have hv := congrFun he 9
    rw [initial ε (by decide),initial δ (by decide)] at hv
    cases ha : ε 0 <;> cases hb : δ 0 <;> simp_all [seed]
  | succ k =>
    let i := k+4
    have hi : 4 ≤ i := by dsimp [i]; omega
    have h8 : 12 ≤ f i := f_strict.monotone hi
    have hstep := f_succ i
    have hint : f i+1 < f (i+1) := by omega
    have hε := inside ε (by omega : 12 ≤ f i+1) (Nat.lt_succ_self _) hint
    have hδ := inside δ (by omega : 12 ≤ f i+1) (Nat.lt_succ_self _) hint
    have hval : bit ε i = bit δ i := by rw [he] at hε; omega
    change (ε (k+4-3)).toNat = (δ (k+4-3)).toNat at hval
    rw [show k+4-3=k+1 by omega] at hval
    cases h₁ : ε (k+1) <;> cases h₂ : δ (k+1) <;> simp_all

/-- An explicit cubic supersolution in the coordinate 2*n+1. -/
def BelowCubic (x y : ℕ) : Prop := 16*(2*y+1) ≤ (2*x+1)^3+27*(2*x+1)

theorem conjugate (x : ℕ) : 4*(2*f x+1) = (2*x+1)^2+19 := by
  have := f_formula x
  nlinarith

theorem cubic_composes {x y : ℕ} (h : BelowCubic x y) : BelowCubic (f x) (f y) := by
  unfold BelowCubic at *
  have hsq := Nat.pow_le_pow_left h 2
  have hx := conjugate x
  have hy := conjugate y
  have hh : (4*(2*f x+1))^3 = ((2*x+1)^2+19)^3 := congrArg (·^3) hx
  nlinarith only [hsq,hx,hy,hh, Nat.zero_le ((2*x+1)^4), Nat.zero_le ((2*x+1)^2)]

theorem cubic_margin {x y : ℕ} (hx : 4 ≤ x) (h : BelowCubic x y) (d : ℕ) :
    BelowCubic (x+d) (y+2*d) := by
  induction d with
  | zero => simpa using h
  | succ d ih =>
    unfold BelowCubic at *
    have hpos : 16 ≤ (x+d)^2 := by nlinarith [Nat.mul_self_le_mul_self (show 4 ≤ x+d by omega)]
    nlinarith only [ih,hpos, Nat.zero_le (x+d)]

theorem cubic_above_lower {n : ℕ} (hn : 8 ≤ n) : BelowCubic n (f n+3) := by
  unfold BelowCubic
  have h := f_formula n
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  nlinarith

theorem cubic_small (ε : ℕ → Bool) (hε : ε 0 = false) (n : ℕ) (hn : 4 ≤ n) :
    BelowCubic n (g ε n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases small : n<12
    · rw [initial ε small,hε]
      unfold BelowCubic
      interval_cases n <;> decide
    let i := index n
    obtain ⟨hl,hr⟩ := block (n:=n) (by omega)
    change f i ≤ n at hl
    change n < f (i+1) at hr
    have hi : 4 ≤ i := by
      by_contra! h
      have := f_strict.monotone (show i+1 ≤ 4 by omega)
      have : f 4 = 12 := rfl
      omega
    have H := cubic_composes (ih i (index_lt n (by omega)) hi)
    by_cases he : n=f i
    · rw [he,at_left ε hi]; exact H
    · have hlt : f i<n := by omega
      rw [inside ε (by omega) hlt hr]
      have hfi := f_ge i
      have hslack := cubic_margin (show 4 ≤ f i by omega) H (n-f i)
      rw [show f i+(n-f i)=n by omega] at hslack
      have hb := bit_le ε i
      have hrm := cubic_above_lower (n:=n) (by omega)
      unfold BelowCubic at *
      rcases le_total (f n+2) (f (g ε i)+(n-f i)) with h|h
      · rw [max_eq_right h]; omega
      · rw [max_eq_left h]; omega

def orbit : ℕ → ℕ
  | 0 => 9
  | k+1 => f (orbit k)

theorem orbit_lb (k : ℕ) : k+9 ≤ orbit k := by
  induction k with
  | zero => decide
  | succ k ih => change k+1+9 ≤ f (orbit k); have := f_ge (orbit k); omega

theorem growth_step {n y k : ℕ} (hn : 2 ≤ n) (h : (k+6)*(n+2)^3 ≤ 20*y) :
    (k+7)*(f n+2)^3 ≤ 20*f y := by
  have hn' : 2*(f n+2) ≤ (n+2)^2 := by nlinarith only [f_formula n,hn]
  have hk : 5*(k+7) ≤ (k+6)^2 := by nlinarith
  have h' : 40*((k+7)*(f n+2)^3) ≤ 40*(20*f y) := by
    calc 40*((k+7)*(f n+2)^3) = (5*(k+7))*(2*(f n+2))^3 := by ring
         _ ≤ (k+6)^2*((n+2)^2)^3 := Nat.mul_le_mul hk (Nat.pow_le_pow_left hn' 3)
         _ = ((k+6)*(n+2)^3)^2 := by ring
         _ ≤ (20*y)^2 := Nat.pow_le_pow_left h 2
         _ ≤ 40*(20*f y) := by nlinarith only [f_formula y, Nat.zero_le y]
  omega

theorem cubic_large (ε : ℕ → Bool) (hε : ε 0 = true) (k : ℕ) :
    (k+6)*(orbit k+2)^3 ≤ 20*g ε (orbit k) := by
  induction k with
  | zero =>
    change 6*(9+2)^3 ≤ 20*g ε 9
    rw [initial ε (by decide),hε]
    decide
  | succ k ih =>
    have hn := orbit_lb k
    change (k+7)*(f (orbit k)+2)^3 ≤ 20*g ε (f (orbit k))
    rw [commutes ε (orbit k) (by omega)]
    exact growth_step (by omega) ih

theorem exceeds_every_cubic_bound (ε : ℕ → Bool) (hε : ε 0 = true) (C N : ℕ) :
    ∃ n ≥ N, C*n^3 < g ε n := by
  let k := 20*C+N
  let n := orbit k
  have hn : k+9 ≤ n := orbit_lb k
  have hk : 20*C < k+6 := by dsimp [k]; omega
  have hn' : 0 < n := by omega
  have hp : 0 < n^3 := by positivity
  have h₁ := Nat.mul_lt_mul_of_pos_right hk hp
  have h₂ := Nat.mul_le_mul_left (k+6) (Nat.pow_le_pow_left (show n ≤ n+2 by omega) 3)
  have h₃ : (k+6)*(n+2)^3 ≤ 20*g ε n := cubic_large ε hε k
  refine ⟨n,by dsimp [k] at hn; omega,?_⟩
  rw [Nat.mul_assoc] at h₁
  omega

#print axioms exceeds_every_cubic_bound
#print axioms cubic_small
#print axioms envelope
#print axioms increasing
#print axioms commutes
#print axioms g_injective

end CommutingInterpolation