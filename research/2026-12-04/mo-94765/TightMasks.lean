import Gap
namespace DecimalForward
theorem tight_masks : ∀ h : Fin 5, ∀ r : Fin 10, 0<h.val → 0<r.val →
    covers r.val (h.val+1) (h.val+2) := by decide +kernel

/-- An interval long enough for the smaller clock to advance cannot have matching ranks throughout. -/
theorem rank_time (a b M start stop : ℕ) (ab : a<b) (mp : 0<M) (ss : start ≤ stop)
    (crossing : (start+1)*a ≤ start*b) (long : start*a+M ≤ stop*a) :
    ∃ t : ℕ, t ≤ stop ∧ t*a/M<t*b/M := by
  by_contra! same
  have const (t : ℕ) (ht : start ≤ t) (bound : t ≤ stop) : t*a/M=start*a/M := by
    induction t, ht using Nat.le_induction with
    | base => rfl
    | succ t ht ih =>
      have old:=ih (by omega)
      have s:=same t (by omega)
      have extra:=Nat.mul_le_mul_right (t-start) ab.le
      have ex : t=start+(t-start) := by omega
      have cross : (t+1)*a ≤ t*b := by
        conv_lhs => rw [ex]
        conv_rhs => rw [ex]
        nlinarith only [crossing,extra]
      have l := Nat.div_le_div_right (c:=M) cross
      have r : t*a/M ≤ (t+1)*a/M := Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_succ t))
      omega
  have c:=const stop ss (le_refl _)
  have increase := Nat.div_le_div_right (c:=M) long
  rw [Nat.add_div_right _ mp] at increase
  omega
#print axioms tight_masks
#print axioms rank_time
end DecimalForward
