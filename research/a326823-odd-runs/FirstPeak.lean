import OddExcursions
import SharpRuns

open OMA.S_oeis_a326823
namespace SquareBands

private theorem hasEven (n : ℕ) : ∃ i, (f^[i] n)%2 = 0 := by
  let d := ceilingRoot n ^ 2 - n
  let K := Nat.log 4 (3*d+1) + 1
  have enough := Nat.lt_pow_succ_log_self (by decide : 1 < 4) (3*d+1)
  obtain ⟨i, _, hi⟩ := even_visit_by_gap n K enough.le
  exact ⟨i,hi⟩

noncomputable def firstEven (n : ℕ) := Nat.find (hasEven n)
noncomputable def firstPeak (n : ℕ) := f^[firstEven n] n

private theorem before_even (n j : ℕ) (hj : j < firstEven n) : (f^[j] n)%2=1 := by
  have h := Nat.find_min (hasEven n) hj
  omega

private def weight (n : ℕ) := n+4*n.sqrt+7

private theorem double_weight (n : ℕ) : weight (f n) ≤ 2*weight n := by
  have hf : f n ≤ n+(n.sqrt+1)^2 := by
    unfold f
    split <;> omega
  have low := Nat.sqrt_le' n
  have high := Nat.lt_succ_sqrt' n
  have low' := Nat.sqrt_le' (f n)
  have sq : 2*(f n).sqrt ≤ 3*(n.sqrt+1) := by
    by_contra! bad
    have pow := Nat.pow_lt_pow_left bad (by decide : 2≠0)
    nlinarith
  unfold weight
  nlinarith

private theorem height_weight (n i : ℕ) : weight (f^[i] n) ≤ 2^i*weight n := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [Function.iterate_succ_apply',pow_succ]
    have h := double_weight (f^[i] n)
    nlinarith

theorem firstPeak_upper (n : ℕ) :
    firstPeak n ≤ 16*(3*(ceilingRoot n ^ 2-n)+1)*(n+4*n.sqrt+7) := by
  let d := ceilingRoot n ^ 2 - n
  let X := 3*d+1
  let K := Nat.log 4 X+1
  have cap := (Nat.lt_pow_succ_log_self (by decide : 1 < 4) X).le
  obtain ⟨i,hi,hit⟩ := even_visit_by_gap n K cap
  have le : firstEven n ≤ i := Nat.find_min' (hasEven n) hit
  have expo := Nat.pow_le_pow_right (by decide : 0 < 2) (le.trans hi)
  have e : (2:ℕ)^(2*K+2) = 4^K*4 := by rw [pow_add,pow_mul]; norm_num
  rw [e] at expo
  have lg := Nat.pow_log_le_self 4 (show X≠0 by dsimp [X]; omega)
  have powcap : 4^K ≤ X*4 := by dsimp [K]; rw [pow_succ]; omega
  have bound : 2^(firstEven n) ≤ 16*X := by omega
  have h := (height_weight n (firstEven n)).trans (Nat.mul_le_mul_right _ bound)
  change weight (firstPeak n) ≤ 16*X*weight n at h
  change firstPeak n ≤ 16*X*weight n
  exact le_trans (by unfold weight; omega) h

theorem cubic_scale_upper {n : ℕ} (hn : 64 ≤ n) :
    firstPeak n ≤ 224*n*n.sqrt := by
  have hs : 8 ≤ n.sqrt := Nat.le_sqrt'.mpr (by omega)
  have sq := Nat.sqrt_le' n
  have wg : n+4*n.sqrt+7 ≤ 2*n := by
    have h := Nat.mul_le_mul_right n.sqrt hs
    nlinarith
  have goal : 3*(ceilingRoot n ^ 2-n)+1 ≤ 7*n.sqrt := by
    unfold ceilingRoot
    have e : (n.sqrt+1)^2 ≤ n+2*n.sqrt+1 := by nlinarith
    omega
  have h := Nat.mul_le_mul (Nat.mul_le_mul_left 16 goal) wg
  exact (firstPeak_upper n).trans (by nlinarith only [h])

private theorem gap_formula (k offset : ℕ) :
    3*excursionGap k offset+offset=3+offset*4^k := by
  induction k generalizing offset with
  | zero => simp [excursionGap,Nat.add_comm]
  | succ k ih =>
    rw [excursionGap,pow_succ]
    have h := ih (4*offset)
    nlinarith

private theorem pell_cover (B : ℕ) (hb : 12 ≤ B) :
    ∃ q p : ℕ, B ≤ q ∧ q ≤ 7*B ∧ p^2=2*q^2+1 := by
  have hex : ∃ j, B ≤ (pellPairs j).1 := by
    refine ⟨B,?_⟩
    cases h : pellPairs B with
    | mk q p =>
      have h' := pellPairs_spec B
      rw [h] at h'
      exact (by have := h'.1; simpa using (show B≤q by omega))
  let j := Nat.find hex
  have minj : B ≤ (pellPairs j).1 := Nat.find_spec hex
  have top : (pellPairs j).1 ≤ 7*B := by
    cases hd : j with
    | zero => simp [pellPairs]; omega
    | succ i =>
      have lt : ¬ B ≤ (pellPairs i).1 := Nat.find_min hex (show i<j by omega)
      cases h : pellPairs i with
      | mk q p =>
        rw [h] at lt
        have spec := pellPairs_spec i
        rw [h] at spec
        obtain ⟨h0,_,_,hp⟩ := spec
        have pbound : p ≤ 2*q := by
          by_contra! bad
          have sq := Nat.pow_lt_pow_left bad (by decide : 2≠0)
          nlinarith
        simp only [pellPairs,h]
        change ¬ B ≤ q at lt
        omega
  cases h : pellPairs j with
  | mk q p =>
    rw [h] at minj top
    have spec := pellPairs_spec j
    rw [h] at spec
    exact ⟨q,p,minj,top,spec.2.2.2⟩

theorem cubic_scale_attained (lower : ℕ) :
    ∃ n, lower<n ∧ n*n.sqrt ≤ 168*firstPeak n := by
  let k := Nat.log 4 lower + 1
  let W := 4^k
  have large : lower<W := Nat.lt_pow_succ_log_self (by decide) _
  have positive : 0<W := pow_pos (by decide) _
  obtain ⟨q,p,lo,hi,pell⟩ := pell_cover (12*W) (by omega)
  let g := excursionGap k 4
  have sf := gap_formula k 4
  change 3*g+4=3+4*W at sf
  have qp : q ≤ p := by
    by_contra! bad
    have sq := Nat.pow_lt_pow_left bad (by decide : 2≠0)
    omega
  let n := (2*q)^2-g
  have ge : n+g=(2*q)^2 := Nat.sub_add_cancel (by nlinarith)
  have run := run_from_gap k (s:=2*q) (t:=2*p) (offset:=4) (by omega) (by omega)
    (by omega) (by omega) (by decide) (by nlinarith) ge (by change g+4 ≤ 2*q; omega)
  have horizon : 2*k ≤ firstEven n := by
    by_contra! bad
    have a := run (firstEven n) bad.le
    have b := Nat.find_spec (hasEven n)
    change (f^[firstEven n] n)%2=0 at b
    omega
  have growth := grows_during_run n (firstEven n) (before_even n)
  change 2^(firstEven n)*n ≤ firstPeak n at growth
  have ew : (2:ℕ)^(2*k)=W := by rw [pow_mul]; rfl
  have up := Nat.pow_le_pow_right (by decide : 0<2) horizon
  rw [ew] at up
  have big := (Nat.mul_le_mul_right n up).trans growth
  have root : n.sqrt ≤ 2*q := by
    have e : n ≤ (2*q)^2 := by omega
    simpa using Nat.sqrt_le_sqrt e
  refine ⟨n,by nlinarith,?_⟩
  have h := Nat.mul_le_mul_left n (show n.sqrt ≤ 168*W by omega)
  nlinarith only [h,big]

theorem iterate_height_bound (n i : ℕ) :
    f^[i] n ≤ 2^i*(n+4*n.sqrt+7) := by
  have h := height_weight n i
  unfold weight at h
  omega

#print axioms cubic_scale_upper
#print axioms cubic_scale_attained
end SquareBands
