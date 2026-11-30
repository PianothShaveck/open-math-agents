import Residues

/-! Which residue classes must carry infinitely many twin-prime centers? -/
namespace SequenceBridge

def Recurrent (q r : ℕ) := ∀ B : ℕ, ∃ u, B < u ∧ Center u ∧ u%q=r

private theorem cutoff (q : ℕ) : ∀ t : ℕ, ∃ B, ∀ u, B < u → Center u →
    u%q < t → Recurrent q (u%q) := by
  intro t
  induction t with
  | zero => exact ⟨0,fun _ _ _ hh => by omega⟩
  | succ t ih =>
    classical
    obtain ⟨B,hB⟩ := ih
    by_cases rec : Recurrent q t
    · refine ⟨B,fun u hu hc hr => ?_⟩
      by_cases eq : u%q=t
      · rwa [eq]
      · exact hB u hu hc (by omega)
    · unfold Recurrent at rec
      push_neg at rec
      obtain ⟨C,hC⟩ := rec
      refine ⟨max B C,fun u hu hc hr => ?_⟩
      have ne := hC u (by omega) hc
      exact hB u (by omega) hc (by omega)

/-- Every target class is a sum of two classes in which there are infinitely many twins. -/
theorem recurrent_basis (h : Complete) (q r : ℕ) (hq : 0 < q) :
    ∃ u v, 1 < u ∧ 1 < v ∧ Center u ∧ Center v ∧ Recurrent q (u%q) ∧
      Recurrent q (v%q) ∧ (u+v)%q=r%q := by
  obtain ⟨B,hB⟩ := cutoff q q
  obtain ⟨a,step,_,ar,sm,pr⟩ := avoid_prefix_progression h q r (max B 1) hq
  obtain ⟨⟨u,v,hu,hv,_,eq⟩,avoid⟩ := pr 1 (by decide)
  have ⟨bu,bv⟩ := avoid u v hu hv eq
  refine ⟨u,v,by omega,by omega,hu,hv,hB u (by omega) hu (Nat.mod_lt _ hq),
    hB v (by omega) hv (Nat.mod_lt _ hq),?_⟩
  rw [eq,mul_one,Nat.add_mod,Nat.mod_eq_zero_of_dvd sm,add_zero,Nat.mod_mod,ar]

private theorem center_mod_seven {u : ℕ} (big : 1 < u) (hc : Center u) :
    u%7 ≠ 1 ∧ u%7 ≠ 6 := by
  have exc {q : ℕ} (p : q.Prime) (hq : 7 ∣ q) : q = 7 :=
    ((Nat.dvd_prime p).mp hq |>.resolve_left (by decide)).symm
  constructor
  · intro eq; have := exc hc.2.2 (by omega); omega
  · intro eq; have := exc hc.2.1 (by omega); omega

noncomputable def row (r : ℕ) : Finset (Fin 7) := by
  classical
  exact Finset.univ.filter fun j => ∃ u, 1 < u ∧ Center u ∧ Recurrent 35 (u%35) ∧
    u%5=r ∧ u%7=j.val

private theorem joinRow {u r : ℕ} (big : 1 < u) (hc : Center u)
    (rec : Recurrent 35 (u%35)) (res : u%5=r) :
    (⟨u%7,Nat.mod_lt _ (by decide)⟩ : Fin 7) ∈ row r := by
  classical
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,u,big,hc,rec,res,rfl⟩

def Covers (s t : Finset (Fin 7)) : Prop :=
  ∀ c : Fin 7, ∃ a ∈ s, ∃ b ∈ t, a+b=c

theorem row_constraints (h : Complete) {r : ℕ} (hr : r = 2 ∨ r = 3) :
    Covers (row r) (row r) ∧ Covers (row 0) (row r) := by
  have construct (target : ℕ) (c : Fin 7) :
      ∃ u v, 1 < u ∧ 1 < v ∧ Center u ∧ Center v ∧ Recurrent 35 (u%35) ∧
        Recurrent 35 (v%35) ∧ (u+v)%5=target%5 ∧ (u+v)%7=c.val := by
    obtain ⟨u,v,bu,bv,hu,hv,ru,rv,mod⟩ :=
      recurrent_basis h 35 (21*target+15*c.val) (by decide)
    have := c.isLt
    exact ⟨u,v,bu,bv,hu,hv,ru,rv,by omega,by omega⟩
  constructor
  · intro c
    obtain ⟨u,v,bu,bv,hu,hv,ru,rv,five,seven⟩ := construct (2*r) c
    have ur := center_mod_five hu
    have vr := center_mod_five hv
    refine ⟨_,joinRow bu hu ru (by rcases hr with rfl|rfl <;> omega),_,
      joinRow bv hv rv (by rcases hr with rfl|rfl <;> omega),?_⟩
    apply Fin.ext
    change (u%7+v%7)%7=c.val
    omega
  · intro c
    obtain ⟨u,v,bu,bv,hu,hv,ru,rv,five,seven⟩ := construct r c
    have ur := center_mod_five hu
    have vr := center_mod_five hv
    have cases : u%5=0 ∧ v%5=r ∨ v%5=0 ∧ u%5=r := by
      rcases hr with rfl|rfl <;> omega
    rcases cases with eq | eq
    · exact ⟨_,joinRow bu hu ru eq.1,_,joinRow bv hv rv eq.2,
        Fin.ext (by change (u%7+v%7)%7=c.val; omega)⟩
    · exact ⟨_,joinRow bv hv rv eq.1,_,joinRow bu hu ru eq.2,
        Fin.ext (by change (v%7+u%7)%7=c.val; omega)⟩

end SequenceBridge
#print axioms SequenceBridge.recurrent_basis
#print axioms SequenceBridge.row_constraints
