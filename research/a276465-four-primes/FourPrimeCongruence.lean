import FourPrimeTail

namespace DivisorDecimalScreen.FourPrimeInterval

structure Congruence where
  period : ℕ
  offset : ℕ
  deriving DecidableEq, Repr

def Congruence.Holds (c : Congruence) (q : ℕ) : Prop :=
  0 < c.period ∧ q % c.period = c.offset

private def residue (m : ℕ) (u : ℤ) : ℕ := (u % m).toNat

private theorem residue_eq_val {m : ℕ} (hm : 0 < m) (u : ℤ) :
    residue m u = (u : ZMod m).val := by
  have : NeZero m := ⟨hm.ne'⟩
  exact (congrArg Int.toNat (ZMod.val_intCast (n := m) u)).symm

private theorem cast_residue {m : ℕ} (hm : 0 < m) (u : ℤ) :
    (residue m u : ZMod m) = (u : ZMod m) := by
  have : NeZero m := ⟨hm.ne'⟩
  rw [residue_eq_val hm, ZMod.natCast_zmod_val]

/-- Solve the linear congruence `u*q + v = 0` modulo `m`. -/
def linear (m : ℕ) (u v : ℤ) : Option Congruence :=
  let a := residue m u
  let b := residue m (-v)
  let g := a.gcd m
  if b % g = 0 then
    let k := m/g
    some ⟨k, residue k (Nat.gcdA (a/g) k * (b/g : ℕ))⟩
  else none

theorem linear_cover {m q : ℕ} {u v : ℤ} (hm : 0 < m)
    (h : (u : ZMod m) * (q : ZMod m) + (v : ZMod m) = 0) :
    ∃ c, linear m u v = some c ∧ c.Holds q := by
  let a := residue m u
  let b := residue m (-v)
  let g := a.gcd m
  let k := m/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_right _ hm
  have hga : g ∣ a := Nat.gcd_dvd_left _ _
  have hgm : g ∣ m := Nat.gcd_dvd_right _ _
  have hk : 0 < k := Nat.div_pos (Nat.le_of_dvd hm hgm) hg
  have he : a*q ≡ b [MOD m] := by
    apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
    rw [Nat.cast_mul, cast_residue hm u, cast_residue hm (-v), Int.cast_neg]
    exact eq_neg_of_add_eq_zero_left h
  have hgb : g ∣ b := (he.dvd_iff hgm).mp (hga.trans (dvd_mul_right _ _))
  have ha' : g * (a/g) = a := Nat.mul_div_cancel' hga
  have hb' : g * (b/g) = b := Nat.mul_div_cancel' hgb
  have hm' : g * k = m := Nat.mul_div_cancel' hgm
  have hc : (a/g)*q ≡ b/g [MOD k] := by
    apply Nat.ModEq.mul_left_cancel' hg.ne'
    rwa [← mul_assoc, ha', hb', hm']
  have hc' := (ZMod.natCast_eq_natCast_iff _ _ _).mpr hc
  push_cast at hc'
  have gcdEq : (a/g).gcd k = 1 := by
    change (a/g).gcd (m/g) = 1
    rw [Nat.gcd_div hga hgm, Nat.div_self hg]
  have inv : ((a/g : ℕ) : ZMod k) * (Nat.gcdA (a/g) k : ZMod k) = 1 := by
    let a' := a/g
    have hbez := Nat.gcd_eq_gcd_ab a' k
    rw [show a'.gcd k = 1 from gcdEq] at hbez
    have hcast := congrArg (fun z : ℤ => (z : ZMod k)) hbez
    simpa only [Int.cast_add, Int.cast_mul, Int.cast_natCast, Int.cast_one, Nat.cast_one,
      ZMod.natCast_self, zero_mul, add_zero] using hcast.symm
  let z : ℤ := Nat.gcdA (a/g) k * (b/g : ℕ)
  refine ⟨⟨k,residue k z⟩, ?_, hk, ?_⟩
  · simp only [linear, Nat.mod_eq_zero_of_dvd hgb, if_pos, a, b, g, k, z]
  · have eq : (q : ZMod k) = (residue k z : ZMod k) := by
      rw [cast_residue hk z]
      change (q : ZMod k) = (Nat.gcdA (a/g) k * (b/g : ℕ) : ℤ)
      rw [Int.cast_mul, Int.cast_natCast, ← hc', ← mul_assoc, mul_comm _ ((a/g : ℕ) : ZMod k),
        inv, one_mul]
    have hqmod := (ZMod.natCast_eq_natCast_iff _ _ _).mp eq
    have : NeZero k := ⟨hk.ne'⟩
    have hlow : residue k z < k := by
      rw [residue_eq_val hk]
      exact ZMod.val_lt _
    simpa [Nat.ModEq, Nat.mod_eq_of_lt hlow] using hqmod

def Congruence.unrestricted : Congruence := ⟨1,0⟩

theorem Congruence.holds_unrestricted (q : ℕ) : unrestricted.Holds q := by
  exact ⟨by decide, Nat.mod_one _⟩

def Congruence.admitsUnit (c : Congruence) : Bool :=
  c.offset.gcd (c.period.gcd 10) == 1

theorem Congruence.admitsUnit_of_coprime {c : Congruence} {q : ℕ} (h : c.Holds q)
    (hq : q.Coprime 10) : c.admitsUnit = true := by
  have ho : c.offset < c.period := h.2 ▸ Nat.mod_lt q h.1
  have hm : q ≡ c.offset [MOD c.period] := by
    change q % c.period = c.offset % c.period
    rw [Nat.mod_eq_of_lt ho, h.2]
  have hg := (hm.of_dvd (Nat.gcd_dvd_left c.period 10)).gcd_eq
  have hc := hq.of_dvd_right (Nat.gcd_dvd_right c.period 10)
  simp [admitsUnit, ← hg, hc.gcd_eq_one]

/-- Keep the stronger period when intersecting two compatible conditions.
Incomparable periods may leave additional candidates for the later checker. -/
def Congruence.refine (old new : Congruence) : Option Congruence :=
  let g := old.period.gcd new.period
  if old.offset % g = new.offset % g then
    some (if old.period ≤ new.period then new else old)
  else none

theorem Congruence.refine_cover {old new : Congruence} {q : ℕ}
    (ho : old.Holds q) (hn : new.Holds q) :
    ∃ c, old.refine new = some c ∧ c.Holds q := by
  have hmod : old.offset % old.period.gcd new.period =
      new.offset % old.period.gcd new.period := by
    rw [← ho.2, ← hn.2, Nat.mod_mod_of_dvd q (Nat.gcd_dvd_left _ _),
      Nat.mod_mod_of_dvd q (Nat.gcd_dvd_right _ _)]
  unfold refine
  rw [if_pos hmod]
  split <;> exact ⟨_, rfl, by assumption⟩

def Congruence.candidates (c : Congruence) (r : Span) : List ℕ :=
  ((List.range' (r.lo/c.period) ((r.hi-1)/c.period + 1 - r.lo/c.period)).map
    (fun i => c.offset + c.period*i)).filter
    (fun q => decide (r.Holds q) && Nat.minFac q == q)

theorem Congruence.mem_candidates {c : Congruence} {r : Span} {q : ℕ}
    (h : c.Holds q) (hr : r.Holds q) (hp : q.Prime) :
    q ∈ c.candidates r := by
  have he : c.offset + c.period * (q/c.period) = q := by
    rw [← h.2, Nat.mod_add_div]
  have hlo := Nat.div_le_div_right (c := c.period) hr.1
  have hhi := Nat.div_le_div_right (c := c.period) (show q ≤ r.hi-1 by
    have := hr.2
    omega)
  have hmem : q/c.period ∈ List.range' (r.lo/c.period)
      ((r.hi-1)/c.period + 1 - r.lo/c.period) := by
    simp only [List.mem_range'_1]
    omega
  refine List.mem_filter.mpr ⟨List.mem_map.mpr ⟨_, hmem, he⟩, ?_⟩
  simp [hr, hp.minFac_eq]

end DivisorDecimalScreen.FourPrimeInterval
