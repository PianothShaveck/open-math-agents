import RotCross
import RotCones
import RotMod3
import RotMod7
import RotMod11

namespace A271775.Geometry

theorem select231 (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b)
    (h3 : splitAt 3 (norm (a,b,c))) (h7 : splitAt 7 (norm (a,b,c)))
    (h11 : splitAt 11 (norm (a,b,c))) :
    ∃ m : Mat, regular 231 m ∧ legal 231 m (a,b,c) ∧
      231*height (a,b,c) ≤ 5*margin (act m (a,b,c)) := by
  let v : Vec := (a,b,c)
  obtain ⟨tm,hm,ht⟩ := cone_angles a b c ha hc hcb
  have cx := List.all_eq_true.mp all_cross tm hm
  obtain ⟨i,hi3,hi7,hi11,hdir⟩ := cross_sound cx (local3 v h3) (local7 v h7) (local11 v h11)
  obtain ⟨m,hm',hcov⟩ := dirOK_sound (List.all_eq_true.mp all_dirs tm hm) hdir
  have leg (p : ℕ) (h : (localBits matrices p (red p v)).testBit i = true) : legal p m v := by
    obtain ⟨m',he,hh⟩ := bits_sound h
    rw [hm'] at he
    cases he
    exact legal_red.mp (of_decide_eq_true hh)
  have hleg := leg 3 hi3
  have hleg' := leg 7 hi7
  have hleg'' := leg 11 hi11
  have hreg := of_decide_eq_true (List.all_eq_true.mp all_regular m (List.mem_of_getElem? hm'))
  refine ⟨m,hreg,?_,covers_sound ht hcov⟩
  dsimp only [legal] at hleg hleg' hleg'' ⊢
  change (act m v).1 % 231 = 0 ∧ (act m v).2.1 % 231 = 0 ∧ (act m v).2.2 % 231 = 0
  omega

theorem select9 (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ m : Mat, regular 9 m ∧ 9*height (a,b,c) ≤ 5*margin (act m (a,b,c)) := by
  obtain ⟨tm,hm,ht⟩ := cone_free9 a b c ha hc hcb
  have ⟨hreg,hcov⟩ := of_decide_eq_true (List.all_eq_true.mp all_free tm hm)
  exact ⟨tm.2,hreg,covers_sound ht hcov⟩

end A271775.Geometry
#print axioms A271775.Geometry.select231
#print axioms A271775.Geometry.select9
