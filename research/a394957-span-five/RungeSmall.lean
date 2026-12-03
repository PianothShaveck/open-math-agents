import RungeSmallDef
import RungeRange

namespace PascalSpanFive
namespace Small

theorem find_cut {start h : ℤ} {cuts : List ℤ}
    (hc : checkCuts start cuts = true) (hle : start ≤ h) (hlt : h < start + cuts.length) :
    ∃ cut : ℤ, cutOK h cut := by
  induction cuts generalizing start with
  | nil => simp at hlt; omega
  | cons cut cuts ih =>
    change (decide (cutOK start cut) && checkCuts (start+1) cuts) = true at hc
    have ⟨head, tail⟩ := Bool.and_eq_true_iff.mp hc
    by_cases h : start = h
    · subst start
      exact ⟨cut, of_decide_eq_true head⟩
    · exact ih tail (by omega) (by simp only [List.length_cons, Nat.cast_add, Nat.cast_one] at hlt; omega)

theorem reject_small {h m : ℤ} {cuts : List ℤ} (hc : checkCuts 2 cuts = true)
    (one : oneCheck = true) (hh : 0 < h) (hm : 0 < m) (hmh : h ≤ m+3)
    (hlt : h < 2+cuts.length) : curve h m ≠ 0 := by
  by_cases he : h = 1
  · subst h
    intro root
    have hb := upper_small hh hm hmh root
    norm_num at hb
    let i := (m-1).toNat
    have hi : i ∈ List.range 81 := List.mem_range.mpr (by dsimp only [i]; omega)
    have he : (i : ℤ)+1 = m := by dsimp only [i]; omega
    have test := of_decide_eq_true (List.all_eq_true.mp one i hi)
    exact test (he ▸ root)
  · have hh2 : 2 ≤ h := by omega
    obtain ⟨cut, low, before, after⟩ := find_cut hc hh2 hlt
    exact reject_at_crossing hh2 hm hmh low before after

end Small
end PascalSpanFive
