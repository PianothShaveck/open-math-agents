import EvenSmall
namespace DecimalForward
open OMA.S_mo_94765
/-- The equal-length step of MO94765 for every pair of even normalized inputs. -/
theorem equal_length_even (k a b : ℕ) (qa : 10^k≤a) (ab : a<b) (high : b<10^k*10)
    (an : a%10≠0) (bn : b%10≠0) (ea : a%2=0) (eb : b%2=0) :
    ∃ n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  by_cases sm : k<3
  · apply small_even a b ab ea eb an bn
    interval_cases k <;> norm_num at qa high ⊢ <;> omega
  · let h:=k-2
    have eq : k=h+2 := by dsimp [h];omega
    have q1000 : 1000≤10^k := by
      exact Nat.pow_le_pow_right (by decide : 0<10) (show 3≤k by omega)
    have nd : 10∣10^k := dvd_pow_self 10 (by omega)
    have qlt : 10^k<a := by have := Nat.mod_eq_zero_of_dvd nd;omega
    apply even_all_large a b h (by rwa [←eq]) ab ?_ (by omega) ea eb an bn
    rw [show h+3=k+1 by omega,pow_succ]
    exact high
#print axioms equal_length_even
end DecimalForward
