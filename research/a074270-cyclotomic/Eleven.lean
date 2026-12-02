import Smooth

namespace CyclotomicSmooth
open Polynomial Finset

-- Bounded integer factors suffice, including composite factors.
private def chunks : List ℕ := [683, 859, 2047, 3433, 25741, 599479, 838861, 958673, 1397419, 3426853, 9467173, 360960601, 17286204937, 1353244757701, 11517089006281, 12892407528001, 102968399238277, 11481343507470409, 4170165570896115649, 21770852037342601909, 1090446563403147928146313, 661521349351105339668937661297, 1065107717756542892882802586807, 8340357737139637289786276330761, 167833515549285827885461382441449, 491173083725172740713871230056877, 665019854161266611791013916004308991, 1992625672714809319380748222257399811, 185074846248319535013227469188526344689]

private theorem bounded_prime {p X : ℕ} (hp : p.Prime) (l : List ℕ)
    (bounds : ∀ a ∈ l, 0 < a ∧ a ≤ X) (divides : p ∣ l.prod) : p ≤ X := by
  induction l with
  | nil => simp_all [hp.not_dvd_one]
  | cons a l ih =>
    rw [List.prod_cons, hp.dvd_mul] at divides
    rcases divides with ha | hl
    · obtain ⟨hpos,hX⟩ := bounds a (by simp)
      exact (Nat.le_of_dvd hpos ha).trans hX
    · exact ih (fun c hc => bounds c (by simp [hc])) hl

theorem order_eleven_witness (p : ℕ) (hp : p.Prime)
    (h : (p:ℤ) ∣ (cyclotomic 11 ℤ).eval (2^156)) : p ≤ 2^156 := by
  let : Fact (Nat.Prime 11) := ⟨by decide⟩
  have he : (cyclotomic 11 ℤ).eval (2^156) = (chunks.prod:ℕ) := by
    rw [cyclotomic_prime]
    simp only [eval_finsetSum, eval_pow, eval_X]
    decide +kernel
  rw [he] at h
  apply bounded_prime hp chunks _ (by exact_mod_cast h)
  decide +kernel

#print axioms order_eleven_witness
end CyclotomicSmooth

