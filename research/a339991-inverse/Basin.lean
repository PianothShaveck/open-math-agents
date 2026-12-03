import Weights

namespace A339991Basin

def count : Nat → Nat → Nat
  | 0 => fun _ => 1
  | k+1 => step (count k)

private theorem compare_step {a b : Nat} {u v : Nat → Nat}
    (h : ∀ r < period, a*u r ≤ b*v r) (r : Nat) :
    a*step u r ≤ b*step v r := by
  have h₀ := h ((2*r)%period) (Nat.mod_lt _ (by decide))
  have h₁ := h ((2*r+1)%period) (Nat.mod_lt _ (by decide))
  unfold step
  split <;> simp only [Nat.mul_add, Nat.add_zero] <;> omega

theorem growth (hw : ∀ r < period, 4*weight r ≤ step (step (step weight)) r) :
    ∀ k r, r < period → 4^k * weight r ≤ 255 * count (3*k) r := by
  intro k
  induction k with
  | zero =>
    intro r _
    simpa [count] using weight_le r
  | succ k ih =>
    intro r hr
    have h₁ := Nat.mul_le_mul_left (4^k) (hw r hr)
    have h₂ := compare_step (a := 4^k) (b := 255)
      (fun r _ => compare_step (fun s _ => compare_step ih s) r) r
    rw [Nat.pow_succ, Nat.mul_assoc, show 3*(k+1)=3*k+3 by omega]
    exact Nat.le_trans h₁ h₂

/-- Leaves are the actual integers formed by appending a word of the given length. -/
def leaves : Nat → Nat → List Nat
  | 0, m => [m]
  | k+1, m =>
    leaves k (2*m) ++ (if certifiedOdd (2*m+1) then leaves k (2*m+1) else [])

private theorem reduceOdd (m : Nat) :
    certifiedOdd (2*(m%period)+1) = certifiedOdd (2*m+1) := by
  have h (d : Nat) (hd : d ∣ period) :
      (2*(m%period)+1)%d = (2*m+1)%d := by
    rw [Nat.add_mod, Nat.mul_mod, Nat.mod_mod_of_dvd _ hd,
      ← Nat.mul_mod, ← Nat.add_mod]
  unfold certifiedOdd
  rw [h 3 (by decide), h 5 (by decide), h 7 (by decide),
      h 11 (by decide), h 13 (by decide), h 17 (by decide)]

theorem leaves_length (k m : Nat) : (leaves k m).length = count k (m%period) := by
  induction k generalizing m with
  | zero => rfl
  | succ k ih =>
    simp only [leaves, count, step, List.length_append, reduceOdd]
    have h₀ : (2*(m%period))%period = (2*m)%period := by unfold period; omega
    have h₁ : (2*(m%period)+1)%period = (2*m+1)%period := by unfold period; omega
    rw [h₀,h₁,ih]
    split <;> simp [ih]

theorem leaves_interval {k m y : Nat} (h : y ∈ leaves k m) :
    2^k*m ≤ y ∧ y < 2^k*(m+1) := by
  induction k generalizing m with
  | zero =>
    have he : y=m := by simpa [leaves] using h
    simp [he]
  | succ k ih =>
    simp only [leaves, List.mem_append] at h
    rw [Nat.pow_succ, Nat.mul_assoc, Nat.mul_assoc]
    rcases h with h | h
    · obtain ⟨hl,hu⟩ := ih h
      exact ⟨hl, Nat.lt_of_lt_of_le hu (Nat.mul_le_mul_left _ (by omega))⟩
    · split at h
      · obtain ⟨hl,hu⟩ := ih h
        exact ⟨Nat.le_trans (Nat.mul_le_mul_left _ (by omega : 2*m ≤ 2*m+1)) hl,
               by rwa [show 2*(m+1)=2*m+1+1 by omega]⟩
      · contradiction

theorem leaves_nodup (k m : Nat) : (leaves k m).Nodup := by
  induction k generalizing m with
  | zero => simp [leaves]
  | succ k ih =>
    simp only [leaves]
    split
    · refine List.nodup_append.mpr ⟨ih _, ih _, ?_⟩
      intro a ha b hb
      have hu := (leaves_interval ha).2
      have hl := (leaves_interval hb).1
      omega
    · simpa using ih (2*m)

/-- A forward path from a leaf back to its starting prefix, recorded one appended bit at a time. -/
inductive InversePath : Nat → Nat → Prop
  | here (p) : InversePath p p
  | zeroBit {p n} : InversePath p n → InversePath p (2*n)
  | oneBit {p n} : InversePath p n → certifiedOdd (2*n+1) = true → InversePath p (2*n+1)

theorem leaves_path {k p n y : Nat} (start : InversePath p n) (h : y ∈ leaves k n) :
    InversePath p y := by
  induction k generalizing n with
  | zero => have he : y=n := by simpa [leaves] using h
            rwa [he]
  | succ k ih =>
    simp only [leaves, List.mem_append] at h
    rcases h with h | h
    · exact ih (.zeroBit start) h
    · split at h
      · rename_i ok; exact ih (.oneBit start ok) h
      · contradiction

end A339991Basin
