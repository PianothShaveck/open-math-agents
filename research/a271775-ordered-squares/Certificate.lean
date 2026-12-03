import Even

namespace A271775

namespace Certificate

/-- A witness supplies the four coordinates and the square root of the gap. -/
structure Witness where
  x : ℕ
  y : ℕ
  z : ℕ
  w : ℕ
  d : ℕ

def Witness.check (n : ℕ) (v : Witness) : Bool :=
  decide (n = v.x^2 + v.y^2 + v.z^2 + v.w^2 ∧ v.y ≤ v.x ∧ v.z ≤ v.y ∧
    v.z ≤ v.w ∧ v.x - v.y = v.d*v.d)

theorem Witness.sound {n : ℕ} {v : Witness} (ok : v.check n = true) : Good n := by
  obtain ⟨hs, hyx, hzy, hzw, hd⟩ := of_decide_eq_true ok
  exact ⟨v.x, v.y, v.z, v.w, hs, hyx, hzy, hzw, v.d, hd⟩

/-- Check consecutive witnesses for a progression with step 50. -/
def check (start : ℕ) : List Witness → Bool
  | [] => true
  | v :: vs => v.check start && check (start+50) vs

theorem sound {start : ℕ} {vs : List Witness} (ok : check start vs = true) :
    ∀ k : ℕ, k < vs.length → Good (start+50*k) := by
  induction vs generalizing start with
  | nil => simp
  | cons v vs ih =>
    obtain ⟨hv, hvs⟩ := Bool.and_eq_true_iff.mp ok
    intro k hk
    cases k with
    | zero => simpa using Witness.sound hv
    | succ k =>
      have h := ih hvs k (by simpa using hk)
      rwa [show start+50*(k+1) = start+50+50*k by omega]

/-- Restrict the progression index to an interval. -/
def Covers (base lo hi : ℕ) : Prop :=
  ∀ k : ℕ, lo ≤ k → k < hi → Good (base+50*k)

theorem chunk (base lo len : ℕ) (vs : List Witness) (hlen : vs.length = len)
    (ok : check (base+50*lo) vs = true) : Covers base lo (lo+len) := by
  intro k hlo hhi
  have h := sound ok (k-lo) (by omega)
  rwa [show base+50*k = (base+50*lo)+50*(k-lo) by omega]

theorem join {base lo mid hi : ℕ}
    (left : Covers base lo mid) (right : Covers base mid hi) : Covers base lo hi := by
  intro k hlo hhi
  rcases Nat.lt_or_ge k mid with h | h
  · exact left k hlo h
  · exact right k h hhi

end Certificate

end A271775
