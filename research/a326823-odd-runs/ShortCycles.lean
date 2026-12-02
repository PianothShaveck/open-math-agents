import CycleBound

open OMA.S_oeis_a326823
namespace SquareBands

private def progress (seed : ℕ) : ℕ → ℕ → Bool
  | 0, x => decide (x=1 ∨ x=11 ∨ (0<x ∧ x<seed))
  | fuel+1, x =>
    if x=1 ∨ x=11 ∨ (0<x ∧ x<seed) then true else progress seed fuel (f x)

private theorem progress_sound {seed fuel x : ℕ} (ok : progress seed fuel x = true) :
    ∃ j, (f^[j] x)=1 ∨ (f^[j] x)=11 ∨ (0<f^[j] x ∧ f^[j] x<seed) := by
  induction fuel generalizing x with
  | zero => exact ⟨0,of_decide_eq_true ok⟩
  | succ k ih =>
    simp only [progress] at ok
    split at ok
    · exact ⟨0,by assumption⟩
    · obtain ⟨j,h⟩ := ih ok
      exact ⟨j+1,by simpa only [Function.iterate_succ_apply] using h⟩

private def certify (start count : ℕ) :=
  (List.range count).all (fun i => progress (start+i) 170 (start+i))

private theorem cover_row {start count n : ℕ} (row : certify start count = true)
    (lo : start ≤ n) (hi : n < start+count) : progress n 170 n = true := by
  have h := List.all_eq_true.mp row (n-start) (List.mem_range.mpr (by omega))
  have eq : start+(n-start)=n := by omega
  simpa only [eq] using h

private theorem orbit_of_progress {B : ℕ}
    (p : ∀ n, 0<n → n<B → progress n 170 n = true) :
    ∀ n, 0<n → n<B → ∃ j, f^[j] n=1 ∨ f^[j] n=11 := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro pos small
    obtain ⟨j,hit | hit | ⟨lower,desc⟩⟩ := progress_sound (p n pos small)
    · exact ⟨j,Or.inl hit⟩
    · exact ⟨j,Or.inr hit⟩
    · obtain ⟨k,result⟩ := ih _ desc lower (by omega)
      exact ⟨k+j,by simpa only [Function.iterate_add_apply] using result⟩

private theorem computed_rows : ∀ i : Fin 102, certify (1+100*i.val) 100 = true := by
  intro i
  fin_cases i <;> decide +kernel

theorem small_cycle_seed_converges (n : ℕ) (pos : 0<n) (small : n<10201) :
    ∃ j, f^[j] n=1 ∨ f^[j] n=11 := by
  apply orbit_of_progress (B:=10201) _ n pos small
  intro v hv hmax
  let k : Fin 102 := ⟨(v-1)/100,by omega⟩
  apply cover_row (computed_rows k)
  all_goals dsimp [k]; omega

theorem cycles_with_at_most_ten_blocks {b : ℕ} (hb : 0<b) (limit : b≤10)
    (x L h : ℕ → ℕ) (closed : x b=x 0)
    (blocks : ∀ i<b, OrbitBlock (x i) (x (i+1)) (L i) (h i)) :
    ∃ i<b, ∃ j, f^[j] (x i)=1 ∨ f^[j] (x i)=11 := by
  obtain ⟨i,hi,small⟩ := cycle_has_small_entry hb x L h closed blocks
  have odd := (blocks i hi).oddSteps 0 (blocks i hi).positive
  change x i % 2 = 1 at odd
  have cap := Nat.pow_le_pow_left (show 10*b+1≤101 by omega) 2
  exact ⟨i,hi,small_cycle_seed_converges _ (by omega) (by omega)⟩

#print axioms cycles_with_at_most_ten_blocks
end SquareBands
