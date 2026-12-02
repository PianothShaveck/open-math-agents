import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FinCases

namespace CompositionSlopes.AffineSeeds
open Matrix Finset

private def slopes : Fin 3 → ℚ := ![1, 2, 3]
private def offsets : Fin 3 → ℚ := ![0, 1, 3]
private def weights (d : ℕ) : Fin 3 → ℚ := ![1, 1, -(1+2^d)/3^d]

/-- Coefficient of x^j in (s*x+b)^h, also valid for j>h. -/
private def term (h j : ℕ) (s b : ℚ) : ℚ := (h.choose j : ℚ)*s^j*b^(h-j)

private def relationCoeff (d : ℕ) (f : Fin (d+1) → ℚ) (j : Fin (d+1)) : ℚ :=
  ∑ i : Fin 3, ∑ h : Fin (d+1), weights d i * f h * term h.val j.val (slopes i) (offsets i)

/-- Entries correspond to the weight, slope and translation columns in that order. -/
private def jacobian (d : ℕ) (f : Fin (d+1) → ℚ) : Matrix (Fin (d+1)) (Fin 9) ℚ :=
  fun j c =>
    let i : Fin 3 := ⟨c.val % 3, Nat.mod_lt _ (by decide)⟩
    let s := slopes i
    let b := offsets i
    ∑ h : Fin (d+1), if c.val < 3 then f h * term h.val j.val s b
      else if c.val < 6 then
        if j.val = 0 then 0 else weights d i * h.val * f h * term (h.val-1) (j.val-1) s b
      else weights d i * h.val * f h * term (h.val-1) j.val s b

private theorem surjective_of_rightInverse {m n : ℕ}
    {A : Matrix (Fin m) (Fin n) ℚ} {B : Matrix (Fin n) (Fin m) ℚ}
    (h : A*B=1) : Function.Surjective A.mulVec := by
  intro v
  exact ⟨B.mulVec v, by rw [Matrix.mulVec_mulVec,h,Matrix.one_mulVec]⟩

private def f3 : Fin 4 → ℚ := ![(69/5), 18, (15/2), 1]
private def rhs3 : Matrix (Fin 9) (Fin 4) ℚ := ![![(-200/61), (403/61), (-806/61), (1612/61)], ![(70/61), (-138/61), (276/61), (-552/61)], ![0, 0, 0, 0], ![(-40/61), (640/549), (-386/183), (237/61)], ![(-20/61), (1463/2196), (-254/183), (359/122)], ![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0]]

theorem seed3_relation : ∀ j, relationCoeff 3 f3 j = 0 := by decide +kernel
theorem seed3_regular : Function.Surjective (jacobian 3 f3).mulVec := by
  apply surjective_of_rightInverse (B := rhs3)
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

private def f4 : Fin 5 → ℚ := ![(125793/2900), (20007/280), (297/7), (54/5), 1]
private def rhs4 : Matrix (Fin 9) (Fin 5) ℚ := ![![(-19360678400/4637936277), (36613256960/4637936277), (-209085719500/13913808831), (14850528090/515326253), (-28678417763/515326253)], ![(-244615000/515326253), (537208560/515326253), (-2421818175/1030652506), (5563043145/1030652506), (-12876241869/1030652506)], ![0, 0, 0, 0, 0], ![(569212000/272819781), (-19673366720/4637936277), (122384693725/13913808831), (-19097606505/1030652506), (20362855534/515326253)], ![(55134800/515326253), (-122492440/515326253), (280856100/515326253), (-1322478765/1030652506), (1586008026/515326253)], ![0, 0, 0, 0, 0], ![(1891878800/515326253), (-3740656080/515326253), (15132123965/1030652506), (-31192595795/1030652506), (65284442883/1030652506)], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]

theorem seed4_relation : ∀ j, relationCoeff 4 f4 j = 0 := by decide +kernel
theorem seed4_regular : Function.Surjective (jacobian 4 f4).mulVec := by
  apply surjective_of_rightInverse (B := rhs4)
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

private def f5 : Fin 6 → ℚ := ![(1459485/10268), (9531/34), (29025/136), (315/4), (85/6), 1]
private def rhs5 : Matrix (Fin 9) (Fin 6) ℚ := ![![(30981985512/92824787), (-5947236684/8438617), (711478985918/464123935), (-1587665373813/464123935), (7229534827011/928247870), (-6679046331293/371299148)], ![(27216750984/92824787), (-474398328/767147), (623594564876/464123935), (-1390185049266/464123935), (3162544436151/464123935), (-2919816307521/185649574)], ![0, 0, 0, 0, 0, 0], ![(-3742624392/92824787), (719641212/8438617), (-86257881782/464123935), (192889586457/464123935), (-880251243087/928247870), (814981312925/371299148)], ![(-11040061188/92824787), (2116715526/8438617), (-252940195663/464123935), (1127728475451/928247870), (-5130778063131/1856495740), (4736818868679/742598296)], ![0, 0, 0, 0, 0, 0], ![(-7476716076/92824787), (1437724170/8438617), (-172302595209/464123935), (154071316743/185649574), (-702796968261/371299148), (3251801885355/742598296)], ![(-22058482566/92824787), (384472425/767147), (-1010720981137/928247870), (901223074071/371299148), (-4100069307357/742598296), (18925212973275/1485196592)], ![0, 0, 0, 0, 0, 0]]

theorem seed5_relation : ∀ j, relationCoeff 5 f5 j = 0 := by decide +kernel
theorem seed5_regular : Function.Surjective (jacobian 5 f5).mulVec := by
  apply surjective_of_rightInverse (B := rhs5)
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

#print axioms seed3_regular
#print axioms seed4_regular
#print axioms seed5_regular
end CompositionSlopes.AffineSeeds
