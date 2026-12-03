import MultiplicityResidues

namespace A271775.Multiplicity

def oddCut (j u : ℕ) : ℕ :=
  (if u%3 = 2 then 5 else 38) * (j*(oddGaps j u).2^2)^2

def evenOddCut (u : ℕ) : ℕ := (26*(gaps7Odd (u%7)).2^4+3)/4
def evenDoubleCut (u : ℕ) : ℕ := 26*(gaps7Double (u%56)).2^4

theorem odd_covered_iff {j u : ℕ} : oddCovered j u ↔ oddCut j u ≤ u := by
  by_cases h : u%3 = 2
  · simp only [oddCovered,oddCut,if_pos h]; omega
  · simp only [oddCovered,oddCut,if_neg h]; omega

theorem even_odd_covered_iff {u : ℕ} : evenOddCovered u ↔ evenOddCut u ≤ u := by
  unfold evenOddCovered evenOddCut
  omega

theorem even_double_covered_iff {u : ℕ} : evenDoubleCovered u ↔ evenDoubleCut u ≤ u := Iff.rfl

private theorem oddCut231_period (j u : ℕ) (h : u%3 ≠ 2) :
    oddCut j (u%462) = oddCut j u := by
  have h3 := Nat.mod_mod_of_dvd u (by decide : 3 ∣ 462)
  have h231 := Nat.mod_mod_of_dvd u (by decide : 231 ∣ 462)
  simp [oddCut,oddGaps,h,h3,h231]

private theorem oddCut81_period (j u : ℕ) (h : u%3 = 2) :
    oddCut j (u%162) = oddCut j u := by
  have h3 := Nat.mod_mod_of_dvd u (by decide : 3 ∣ 162)
  have h81 := Nat.mod_mod_of_dvd u (by decide : 81 ∣ 162)
  simp [oddCut,oddGaps,h,h3,h81]

private theorem evenOddCut_period (u : ℕ) : evenOddCut (u%56) = evenOddCut u := by
  simp only [evenOddCut, Nat.mod_mod_of_dvd u (by decide : 7 ∣ 56)]

private theorem evenDoubleCut_period (u : ℕ) : evenDoubleCut (u%56) = evenDoubleCut u := by
  simp only [evenDoubleCut, Nat.mod_mod]

structure Progression where
  first : ℕ
  step : ℕ
  stop : ℕ

def Progression.count (p : Progression) : ℕ :=
  if p.first < p.stop then (p.stop-p.first-1)/p.step+1 else 0

theorem Progression.count_spec (p : Progression) (hp : 0 < p.step) (k : ℕ) :
    k < p.count ↔ p.first+p.step*k < p.stop := by
  by_cases h : p.first < p.stop
  · rw [Progression.count,if_pos h, Nat.lt_succ_iff, Nat.le_div_iff_mul_le hp, Nat.mul_comm k]
    omega
  · rw [Progression.count,if_neg h]
    omega

def Progression.Contains (p : Progression) (u : ℕ) : Prop :=
  ∃ k < p.count, u = p.first+p.step*k

def dueProgressions (step : ℕ) (cut : ℕ → ℕ) (keep : ℕ → Bool) : List Progression :=
  ((List.range step).filter keep).map fun r => ⟨r,step,cut r⟩

private theorem mem_dueProgressions_iff {step u : ℕ} (hstep : 0 < step)
    {cut : ℕ → ℕ} {keep : ℕ → Bool} :
    (∃ p ∈ dueProgressions step cut keep, p.Contains u) ↔
      keep (u%step) = true ∧ u < cut (u%step) := by
  constructor
  · rintro ⟨p,hp,k,hk,hu⟩
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hp
    obtain ⟨hr, hkeep⟩ := List.mem_filter.mp hr
    have hlt : r < step := List.mem_range.mp hr
    change u = r+step*k at hu
    have hmod : u%step = r := by
      have hz : (step*k)%step = 0 := Nat.mod_eq_zero_of_dvd ⟨k,rfl⟩
      rw [hu,Nat.add_mod,hz,add_zero,Nat.mod_mod,Nat.mod_eq_of_lt hlt]
    rw [hmod]
    refine ⟨hkeep,?_⟩
    rw [hu]
    exact (Progression.count_spec ⟨r,step,cut r⟩ hstep k).mp hk
  · intro ⟨hkeep,hlt⟩
    let p : Progression := ⟨u%step,step,cut (u%step)⟩
    have hd := Nat.mod_add_div u step
    have hp : p ∈ dueProgressions step cut keep := List.mem_map.mpr
      ⟨u%step,List.mem_filter.mpr ⟨List.mem_range.mpr (Nat.mod_lt _ hstep),hkeep⟩,rfl⟩
    refine ⟨p,hp,u/step,(Progression.count_spec p hstep (u/step)).2 ?_,hd.symm⟩
    simpa [p,hd] using hlt

def oddProgressions (j : ℕ) : List Progression :=
  dueProgressions 462 (oddCut j) (fun u => u%2 == 1 && u%3 != 2) ++
  dueProgressions 162 (oddCut j) (fun u => u%2 == 1 && u%3 == 2)

def sevenProgressions (cut : ℕ → ℕ) : List Progression :=
  dueProgressions 56 cut fun u => u%2 == 1

theorem odd_progressions_iff {j u : ℕ} (hu : Odd u) :
    (∃ p ∈ oddProgressions j, p.Contains u) ↔ ¬oddCovered j u := by
  have hu2 : u%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  have h2_462 : (u%462)%2 = 1 := by omega
  have h2_162 : (u%162)%2 = 1 := by omega
  have h3_462 : (u%462)%3 = u%3 := by omega
  have h3_162 : (u%162)%3 = u%3 := by omega
  have he :
      (∃ p ∈ oddProgressions j, p.Contains u) ↔
      (∃ p ∈ dueProgressions 462 (oddCut j) (fun u => u%2 == 1 && u%3 != 2), p.Contains u) ∨
      (∃ p ∈ dueProgressions 162 (oddCut j) (fun u => u%2 == 1 && u%3 == 2), p.Contains u) := by
    simp only [oddProgressions, List.mem_append, or_and_right, exists_or]
  rw [he, mem_dueProgressions_iff (by decide : 0 < 462), mem_dueProgressions_iff (by decide : 0 < 162)]
  rw [odd_covered_iff,not_le]
  by_cases h : u%3 = 2
  · simp [h2_462,h2_162,h3_462,h3_162,h,oddCut81_period j u h]
  · simp [h2_462,h2_162,h3_462,h3_162,h,oddCut231_period j u h]

theorem even_odd_progressions_iff {u : ℕ} (hu : Odd u) :
    (∃ p ∈ sevenProgressions evenOddCut, p.Contains u) ↔ ¬evenOddCovered u := by
  have hb : (u%56)%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  rw [sevenProgressions,mem_dueProgressions_iff (by decide : 0 < 56),
    even_odd_covered_iff,not_le,evenOddCut_period]
  simp [hb]

theorem even_double_progressions_iff {u : ℕ} (hu : Odd u) :
    (∃ p ∈ sevenProgressions evenDoubleCut, p.Contains u) ↔ ¬evenDoubleCovered u := by
  have hb : (u%56)%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  rw [sevenProgressions,mem_dueProgressions_iff (by decide : 0 < 56),
    even_double_covered_iff,not_le,evenDoubleCut_period]
  simp [hb]

def OddCutSize (j : ℕ) : ℕ := 38*j^2*78^4

set_option maxHeartbeats 0 in
set_option maxRecDepth 32000 in
private theorem oddCut_max231 :
    ∀ j : Fin 2, ∀ r : Fin 462, r.val%2 = 1 → r.val%3 ≠ 2 →
      oddCut (j.val+1) r.val ≤ OddCutSize (j.val+1) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 32000 in
private theorem oddCut_max81 :
    ∀ j : Fin 2, ∀ r : Fin 162, r.val%2 = 1 → r.val%3 = 2 →
      oddCut (j.val+1) r.val ≤ OddCutSize (j.val+1) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 32000 in
private theorem evenOddCut_max :
    ∀ r : Fin 56, r.val%2 = 1 → evenOddCut r.val ≤ 15607 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 32000 in
private theorem evenDoubleCut_max :
    ∀ r : Fin 56, r.val%2 = 1 → evenDoubleCut r.val ≤ 62426 := by decide +kernel

theorem odd_small_range {j u : ℕ} (hj : j = 1 ∨ j = 2) (hu : Odd u)
    (ht : ¬oddCovered j u) : u < OddCutSize j := by
  have hu2 : u%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  have hsmall : u < oddCut j u := Nat.lt_of_not_ge (fun h => ht (odd_covered_iff.mpr h))
  let k : Fin 2 := ⟨j-1,by omega⟩
  have hk : k.val+1 = j := by dsimp [k]; omega
  by_cases h : u%3 = 2
  · have hb := oddCut_max81 k ⟨u%162,Nat.mod_lt _ (by decide)⟩
      (show (u%162)%2 = 1 by omega) (show (u%162)%3 = 2 by omega)
    rw [hk] at hb
    change oddCut j (u%162) ≤ OddCutSize j at hb
    exact hsmall.trans_le ((oddCut81_period j u h) ▸ hb)
  · have hb := oddCut_max231 k ⟨u%462,Nat.mod_lt _ (by decide)⟩
      (show (u%462)%2 = 1 by omega) (show (u%462)%3 ≠ 2 by omega)
    rw [hk] at hb
    change oddCut j (u%462) ≤ OddCutSize j at hb
    exact hsmall.trans_le ((oddCut231_period j u h) ▸ hb)

theorem even_odd_small_range {u : ℕ} (hu : Odd u) (ht : ¬evenOddCovered u) :
    u < 15607 := by
  have hsmall : u < evenOddCut u := Nat.lt_of_not_ge (fun h => ht (even_odd_covered_iff.mpr h))
  have hr : (u%56)%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  have hb := evenOddCut_max ⟨u%56,Nat.mod_lt _ (by decide)⟩ hr
  change evenOddCut (u%56) ≤ 15607 at hb
  exact hsmall.trans_le ((evenOddCut_period u) ▸ hb)

theorem even_double_small_range {u : ℕ} (hu : Odd u) (ht : ¬evenDoubleCovered u) :
    u < 62426 := by
  have hsmall : u < evenDoubleCut u := Nat.lt_of_not_ge ht
  have hr : (u%56)%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  have hb := evenDoubleCut_max ⟨u%56,Nat.mod_lt _ (by decide)⟩ hr
  change evenDoubleCut (u%56) ≤ 62426 at hb
  exact hsmall.trans_le ((evenDoubleCut_period u) ▸ hb)

set_option maxHeartbeats 0 in
set_option maxRecDepth 32000 in
theorem finite_complement_totals :
    ((oddProgressions 1).map Progression.count).sum = 33326466 ∧
    ((sevenProgressions evenOddCut).map Progression.count).sum = 4000 ∧
    ((oddProgressions 2).map Progression.count).sum = 133305882 ∧
    ((sevenProgressions evenDoubleCut).map Progression.count).sum = 8242 := by
  decide +kernel

#print axioms odd_small_range
#print axioms finite_complement_totals

end A271775.Multiplicity
