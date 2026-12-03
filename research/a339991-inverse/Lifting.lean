import OMAStatements.S_oeis_a339991
import Mathlib.FieldTheory.Finite.Basic

namespace A339991Lifting
open OMA.S_oeis_a339991 (f)
open Function

def Reaches (u n : ℕ) := ∃ j : ℕ, f^[j] u = n

theorem Reaches.trans {a b c} (ab : Reaches a b) (bc : Reaches b c) : Reaches a c := by
  obtain ⟨i,hi⟩ := ab
  obtain ⟨j,hj⟩ := bc
  exact ⟨j+i, by rw [iterate_add_apply,hi,hj]⟩

theorem zeros (n k : ℕ) : Reaches (2^k*n) n := by
  refine ⟨k,?_⟩
  induction k with
  | zero => simp
  | succ k ih =>
    rw [iterate_succ_apply, pow_succ', mul_assoc]
    have he : Even (2*(2^k*n)) := ⟨2^k*n,by omega⟩
    rw [f,if_pos he,Nat.mul_div_cancel_left _ (by decide : 0 < 2),ih]

theorem lift_one (M b : ℕ) (hM : Odd M) (hb : 0 < b) :
    ∃ c > b, c ≡ 2*b+1 [MOD M] ∧ Reaches c b := by
  let d := M*(2*b+1)
  let k := Nat.totient d
  have ho : Odd (2*b+1) := ⟨b,by omega⟩
  have hdpos : 0 < d := Nat.mul_pos hM.pos (by omega)
  have hk : 0 < k := Nat.totient_pos.mpr hdpos
  have hpow : 2^k ≡ 1 [MOD d] := Nat.ModEq.pow_totient (Nat.coprime_two_left.mpr (hM.mul ho))
  let c := 2^k*(2*b)+1
  have congr : c ≡ 2*b+1 [MOD d] := by
    simpa only [one_mul] using (hpow.mul_right (2*b)).add_right 1
  have hd : 2*b+1 ∣ c := Nat.modEq_zero_iff_dvd.mp
    ((congr.of_dvd (dvd_mul_left _ _)).trans (Nat.modEq_zero_iff_dvd.mpr (dvd_refl _)))
  have hg : 1 < 2^k := one_lt_pow₀ (by decide) hk.ne'
  have hu : 2*b+1 < c := by
    dsimp [c]; have hh := Nat.mul_lt_mul_of_pos_right hg (show 0 < 2*b by omega); omega
  have hp : ¬c.Prime := by
    intro hp
    rcases (Nat.dvd_prime hp).mp hd with hh | hh <;> omega
  have he : ¬Even c := by
    have hc : c = 2*(2^k*b)+1 := by dsimp [c]; ring
    rw [hc]; rintro ⟨x,hx⟩; omega
  have step : f c = 2^(k+1)*b := by
    rw [f,if_neg he,if_neg hp]
    dsimp [c]; rw [pow_succ,mul_assoc]
  refine ⟨c,by omega,congr.of_dvd (dvd_mul_right _ _),?_⟩
  exact (show Reaches c (2^(k+1)*b) from ⟨1,step⟩).trans (zeros _ _)

theorem lift_word (M n : ℕ) (hM : Odd M) (hn : 0 < n) (L v : ℕ) (hv : v < 2^L) :
    ∃ c, n ≤ c ∧ c ≡ 2^L*n+v [MOD M] ∧ Reaches c n := by
  induction L generalizing v with
  | zero =>
    have h : v=0 := by simpa using hv
    subst v
    exact ⟨n,le_rfl,by simp [Nat.ModEq],0,rfl⟩
  | succ L ih =>
    have hm : v/2 < 2^L := by rw [pow_succ] at hv; omega
    obtain ⟨b,hb,hx,hr⟩ := ih (v/2) hm
    have hh := hx.mul_left 2
    by_cases hz : v%2 = 0
    · have he : 2*(2^L*n+v/2) = 2^(L+1)*n+v := by
        rw [pow_succ',mul_assoc,Nat.mul_add]; omega
      refine ⟨2*b,by omega,he ▸ hh,?_⟩
      exact (show Reaches (2*b) b from by simpa using zeros b 1).trans hr
    · obtain ⟨c,hc,hy,hs⟩ := lift_one M b hM (by omega)
      have he : 2*(2^L*n+v/2)+1 = 2^(L+1)*n+v := by
        rw [pow_succ',mul_assoc,Nat.mul_add]; omega
      exact ⟨c,by omega,he ▸ (hy.trans (hh.add_right 1)),hs.trans hr⟩

end A339991Lifting
#print axioms A339991Lifting.lift_one
#print axioms A339991Lifting.lift_word
