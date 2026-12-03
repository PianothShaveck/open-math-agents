import RungeSieveDef
import RungeCurve

namespace PascalSpanFive
namespace Sieve

theorem Batch.row_certificate {a : Parameters} {s : Row} {batches : List (Batch a)}
    (h : s ∈ batches.flatMap Batch.rows) : s.Valid a ∧ s.check = true := by
  obtain ⟨batch, _, hrow⟩ := List.mem_flatMap.mp h
  have hr := List.all_eq_true.mp batch.checked s hrow
  exact ⟨of_decide_eq_true (Bool.and_eq_true_iff.mp hr).1, (Bool.and_eq_true_iff.mp hr).2⟩

theorem partition_covers {start finish h : ℤ} {rows : List Row}
    (valid : partition start finish rows = true) (hlo : start ≤ h) (hhi : h ≤ finish) :
    ∃ s ∈ rows, s.lower ≤ h ∧ h ≤ s.upper := by
  induction rows generalizing start with
  | nil =>
    have eq : start = finish + 1 := of_decide_eq_true valid
    omega
  | cons s ss ih =>
    change (decide (s.lower = start ∧ s.lower ≤ s.upper) &&
      partition (s.upper + 1) finish ss) = true at valid
    have ⟨head, tail⟩ := Bool.and_eq_true_iff.mp valid
    have ⟨left, _⟩ : s.lower = start ∧ s.lower ≤ s.upper := of_decide_eq_true head
    by_cases hright : h ≤ s.upper
    · exact ⟨s, by simp, left.symm ▸ hlo, hright⟩
    · obtain ⟨r, hr, hrl, hru⟩ := ih tail (by omega)
      exact ⟨r, List.mem_cons_of_mem _ hr, hrl, hru⟩

private theorem e_range {s : Row} {a : Parameters} (hd : 0 < a.denominator)
    (hs : s.Valid a) {h m : ℤ} (hlo : s.lower ≤ h) (hhi : h ≤ s.upper)
    (ha : a.Close h m) :
    s.left ≤ s.q * m - s.p * h ∧ s.q * m - s.p * h ≤ s.right := by
  obtain ⟨hpos, _, hq, _, hleft, hright⟩ := hs
  let g := a.denominator * m - a.slope * h - a.intercept
  let u := s.q * a.slope - s.p * a.denominator
  let e := s.q * m - s.p * h
  have hg : h * |g| ≤ a.tolerance * a.denominator := ha
  have he : a.denominator * e - s.q * a.intercept = s.q * g + h * u := by
    dsimp [e, g, u]
    ring
  have hterm₁ : s.lower * (s.q * |g|) ≤ a.tolerance * a.denominator * s.q := by
    calc
      _ = s.q * (s.lower * |g|) := by ring
      _ ≤ s.q * (h * |g|) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hlo (abs_nonneg _)) hq.le
      _ ≤ s.q * (a.tolerance * a.denominator) := mul_le_mul_of_nonneg_left hg hq.le
      _ = _ := by ring
  have hterm₂ : s.lower * (h * |u|) ≤ s.lower * s.upper * |u| := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hhi (abs_nonneg _)) hpos.le
  have hbound : s.lower * |a.denominator * e - s.q * a.intercept| ≤ s.width a := by
    rw [he]
    calc
      _ ≤ s.lower * (|s.q * g| + |h * u|) :=
        mul_le_mul_of_nonneg_left (abs_add_le ..) hpos.le
      _ = s.lower * (s.q * |g|) + s.lower * (h * |u|) := by
        rw [abs_mul, abs_mul, abs_of_nonneg hq.le, abs_of_nonneg (hpos.le.trans hlo), mul_add]
      _ ≤ _ := add_le_add hterm₁ hterm₂
  have hscaled : |s.lower * (a.denominator * e - s.q * a.intercept)| ≤ s.width a := by
    rw [abs_mul, abs_of_nonneg hpos.le]
    exact hbound
  have ⟨lower, upper⟩ := abs_le.mp hscaled
  change s.left ≤ e ∧ e ≤ s.right
  constructor
  · by_contra! h
    have h' : s.lower * (a.denominator * e - s.q * a.intercept) ≤
        s.lower * (a.denominator * (s.left - 1) - s.q * a.intercept) :=
      mul_le_mul_of_nonneg_left (sub_le_sub_right
        (mul_le_mul_of_nonneg_left (by omega) hd.le) _) hpos.le
    omega
  · by_contra! h
    have h' : s.lower * (a.denominator * (s.right + 1) - s.q * a.intercept) ≤
        s.lower * (a.denominator * e - s.q * a.intercept) :=
      mul_le_mul_of_nonneg_left (sub_le_sub_right
        (mul_le_mul_of_nonneg_left (by omega) hd.le) _) hpos.le
    omega

theorem reject {s : Row} {a : Parameters} (hd : 0 < a.denominator)
    (hs : s.Valid a) (check : s.check = true) {h m : ℤ} (hlo : s.lower ≤ h)
    (hhi : h ≤ s.upper) (ha : a.Close h m) : curve h m ≠ 0 := by
  let e := s.q * m - s.p * h
  have ⟨hel, her⟩ := e_range hd hs hlo hhi ha
  change s.left ≤ e at hel
  change e ≤ s.right at her
  obtain ⟨_, _, hq, bezout, _, _⟩ := hs
  have hval : h - s.lower = (-s.inverse * e - s.lower) +
      (s.cofactor * h + s.inverse * m) * s.q := by
    have hb := congrArg (fun z : ℤ => z * h) bezout
    dsimp only [e]
    linarith only [hb]
  have hmod := congrArg (fun z : ℤ => z % s.q) hval
  rw [Int.add_mul_emod_self_right] at hmod
  let k := (h - s.lower) / s.q
  have hmul := Int.emod_add_ediv_mul (h - s.lower) s.q
  have heq : h = s.first e + s.q * k := by
    rw [hmod] at hmul
    unfold Row.first
    dsimp only [k]
    rw [mul_comm s.q]
    omega
  have hk : 0 ≤ k := Int.ediv_nonneg (by omega) hq.le
  have hcap : k ≤ (s.upper - s.first e) / s.q :=
    (Int.le_ediv_iff_mul_le hq).mpr (by rw [mul_comm]; omega)
  let i := (e - s.left).toNat
  have hi : i ∈ s.range := List.mem_range.mpr (by dsimp only [i]; omega)
  have hidx : k.toNat ∈ s.column e := List.mem_range.mpr (by omega)
  have hei : s.left + (i : ℤ) = e := by dsimp only [i]; omega
  have hm : (s.p * h + e) / s.q = m := by
    rw [show s.p * h + e = m * s.q by dsimp only [e]; ring,
      Int.mul_ediv_cancel _ hq.ne']
  have r := List.all_eq_true.mp check i hi
  simp only [hei] at r
  have v := of_decide_eq_true (List.all_eq_true.mp r k.toNat hidx)
  have hc : s.candidate e k.toNat = (h, m) := by
    unfold Row.candidate
    rw [Int.toNat_of_nonneg hk, ← heq]
    change (h, (s.p * h + e) / s.q) = (h, m)
    rw [hm]
  simpa only [hc] using v

end Sieve
end PascalSpanFive
