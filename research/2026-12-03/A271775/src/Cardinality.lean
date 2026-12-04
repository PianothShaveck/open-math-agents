import DoubleBitset
import MultiplicityFinal

namespace A271775MultiplicityBits

open OrderedFourSquares A271775.Multiplicity

theorem double_cards {u : ℕ} (h : Double u) :
    2 ≤ Nat.card (Rep u) ∧ 2 ≤ Nat.card (Rep (4*u)) := by
  obtain ⟨y,y',hlt,⟨z,w,hzy,hzw,hn⟩,⟨z',w',hzy',hzw',hn'⟩⟩ := h
  let a : Rep u := ⟨y,y,z,w,0,by omega,by simp,hzy,hzw⟩
  let b : Rep u := ⟨y',y',z',w',0,by omega,by simp,hzy',hzw'⟩
  let c : Rep (4*u) :=
    ⟨2*y,2*y,2*z,2*w,0,by nlinarith,by simp,by omega,by omega⟩
  let d : Rep (4*u) :=
    ⟨2*y',2*y',2*z',2*w',0,by nlinarith,by simp,by omega,by omega⟩
  refine ⟨card_ge_two (a := a) (b := b) ?_, card_ge_two (a := c) (b := d) ?_⟩
  · intro he
    have e : y = y' := congrArg Rep.y he
    omega
  · intro he
    have e : 2*y = 2*y' := congrArg Rep.y he
    omega

end A271775MultiplicityBits
