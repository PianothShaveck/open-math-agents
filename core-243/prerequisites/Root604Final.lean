import Root604Batch073
namespace Root604Fr
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem root0_impossible {t : ℕ} {Q : Finset ℕ} (ht : 33 ≤ t)
    (hQ : ∀ p ∈ Q, p.Prime ∧ p ≠ 2 ∧ p ≠ 3)
    (h23 : 23 ∉ Q) (h137 : 137 ∉ Q) (h547 : 547 ∉ Q)
    (E : (2^(2^t)+1)*256*(∏ p ∈ Q, (p+1)) =
      2^(2^t+1)*243*(∏ p ∈ Q, p))
    (incl : ∀ p ∈ ([31,19,17,13,11,7,5] : List ℕ), p ∈ Q)
    (closed : ∀ p ∈ Q, p < 32 → p ∈ ([31,19,17,13,11,7,5] : List ℕ)) : False := by
  have C := context604 ht hQ h23 h137 h547 E
  have hs := state_root0 ht hQ E incl closed
  have hd := d293 C
  have he : c293 = root0 := by rfl
  rw [he] at hd
  exact hd _ (link_root0 C hs) hs
end Root604Fr
#print axioms Root604Fr.root0_impossible
