import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Tactic

namespace DivisorFibres

abbrev tau (n : ℕ) := n.divisors.card

theorem tau_prime_pow {p a : ℕ} (hp : p.Prime) : tau (p^a) = a+1 := by
  unfold tau
  rw [← ArithmeticFunction.sigma_zero_apply, ArithmeticFunction.sigma_zero_apply_prime_pow hp]

theorem tau_mul {p q : ℕ} (h : p.Coprime q) : tau (p*q) = tau p * tau q := h.card_divisors_mul

theorem tau_two {p q : ℕ} (h : p.Coprime q) (hp : p.Prime) (hq : q.Prime) (a b : ℕ) :
    tau (p^a * q^b) = (a+1)*(b+1) := by
  rw [tau_mul (h.pow_left a |>.pow_right b), tau_prime_pow hp, tau_prime_pow hq]

/-- The two choices multiply the reference integer by p and q respectively. -/
theorem symmetric_switch {p q b a : ℕ} (hp : p.Prime) (hq : q.Prime) (h : p.Coprime q)
    (ha : a+1=q*(b+1)) (hb : a+2=p*(b+2)) :
    let D := (b+1)*(b+2)
    let T := p^a*q^b
    let x := p^(a+1)*q^b
    let y := p^a*q^(b+1)
    D*x=T*tau x ∧ D*y=T*tau y ∧ x≠y := by
  dsimp only
  constructor
  · rw [tau_two h hp hq, show a+1+1=p*(b+2) by omega, pow_succ]
    ring
  constructor
  · rw [tau_two h hp hq, ha, pow_succ]
    ring
  · intro he
    have hh : p*(p^a*q^b)=q*(p^a*q^b) := by
      convert he using 1 <;> simp only [pow_succ] <;> ring
    have := hp.pos
    have := hq.pos
    have heq : p=q := Nat.eq_of_mul_eq_mul_right (by positivity) hh
    subst q
    exact hp.ne_one (by simpa [Nat.Coprime] using h)

/-- Introducing a switch doubles the number of certified witnesses. -/
theorem double_family {ι : Type*} (f : ι → ℕ) (hinj : Function.Injective f)
    {D T E R x y : ℕ} (hD : ∀ i, D*f i=T*tau (f i))
    (hx : E*x=R*tau x) (hy : E*y=R*tau y)
    (hxc : ∀ i, (f i).Coprime x) (hyc : ∀ i, (f i).Coprime y)
    (hxpos : 0 < x) (hypos : 0 < y)
    (hsep : ∀ i j, f i*x ≠ f j*y) :
    ∃ F : (Bool × ι) → ℕ, Function.Injective F ∧
      ∀ i, (D*E)*F i=(T*R)*tau (F i) := by
  let F : (Bool × ι) → ℕ := fun ij => if ij.1 then f ij.2*x else f ij.2*y
  refine ⟨F, ?_, ?_⟩
  · rintro ⟨b,i⟩ ⟨c,j⟩ he
    cases b <;> cases c <;> simp [F] at he ⊢
    · exact hinj (by omega)
    · exact (hsep j i he.symm).elim
    · exact (hsep i j he).elim
    · exact hinj (by omega)
  · rintro ⟨b,i⟩
    cases b <;> simp only [F, Bool.false_eq_true, if_false, if_true]
    · rw [tau_mul (hyc i)]
      calc _ = (D*f i)*(E*y) := by ring
           _ = _ := by rw [hD,hy]; ring
    · rw [tau_mul (hxc i)]
      calc _ = (D*f i)*(E*x) := by ring
           _ = _ := by rw [hD,hx]; ring

/-- A common coprime multiplier clears a rational denominator. -/
theorem pad {D T U k m : ℕ} (h : D*m=T*tau m) (hc : U.Coprime m)
    (hU : U=(D*k)*tau U) : U*m=(k*T)*tau (U*m) := by
  rw [tau_mul hc]
  calc _ = (k*tau U)*(D*m) := by
          calc U*m = ((D*k)*tau U)*m := congrArg (·*m) hU
               _ = _ := by ring
       _ = _ := by rw [h]; ring

end DivisorFibres
