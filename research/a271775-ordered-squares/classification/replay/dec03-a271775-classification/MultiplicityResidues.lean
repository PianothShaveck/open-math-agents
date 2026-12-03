import MultiplicityGeometry

namespace A271775.Multiplicity

/-- Residue of a signed difference, calculated with natural numbers. -/
def residualMod (p c k u d : ℕ) : ℕ :=
  (c*(u%p)+p - (k*d^4)%p)%p

private theorem residual_mod_eq {M p c k u d : ℕ} (hp : 0 < p)
    (hM : M+k*d^4 = c*u) : M%p = residualMod p c k u d := by
  let r := u%p
  let v := (k*d^4)%p
  have hv : v ≤ c*r+p := by have := Nat.mod_lt (k*d^4) hp; omega
  have hadd : M+k*d^4 ≡ (c*r+p-v)+v [MOD p] := by
    rw [hM, Nat.sub_add_cancel hv]
    apply ((Nat.mod_modEq u p).mul_left c).symm.trans
    change (c*r)%p = (c*r+p)%p
    rw [Nat.add_mod, Nat.mod_self, add_zero, Nat.mod_mod]
  exact Nat.ModEq.add_right_cancel (Nat.mod_modEq (k*d^4) p).symm hadd

private theorem residual_mod_period {p t c k u d : ℕ} (h : p ∣ t) :
    residualMod p c k (u%t) d = residualMod p c k u d := by
  rw [residualMod, residualMod, Nat.mod_mod_of_dvd u h]

def PairValid (predicate : ℕ → Prop) (gaps : ℕ × ℕ) : Prop :=
  gaps.1 < gaps.2 ∧ predicate gaps.1 ∧ predicate gaps.2

instance (predicate : ℕ → Prop) [DecidablePred predicate] (gaps) :
    Decidable (PairValid predicate gaps) := by
  unfold PairValid
  infer_instance

/-- Search in increasing order for the two distinct least parameters. -/
def selectPair (cap : ℕ) (p : ℕ → Bool) : ℕ × ℕ :=
  let ds := List.range (cap+1)
  let d₁ := (ds.find? p).getD 0
  (d₁,(ds.find? fun d => d₁ < d && p d).getD 0)

def test231 (j r d : ℕ) : Prop := ModularTest (residualMod 231 2 (j^2) r d)
def test81 (j r d : ℕ) : Prop := residualMod 81 2 (j^2) r d = 0
def test7Odd (r d : ℕ) : Prop := d%2 = 1 ∧ sevenTest (residualMod 7 4 1 r d)
def test7Double (r d : ℕ) : Prop :=
  sevenTest (residualMod 7 1 1 r d) ∧ admissibleEight (residualMod 8 1 1 r d)

instance (j r d : ℕ) : Decidable (test231 j r d) := by unfold test231; infer_instance
instance (j r d : ℕ) : Decidable (test81 j r d) := by unfold test81; infer_instance
instance (r d : ℕ) : Decidable (test7Odd r d) := by unfold test7Odd; infer_instance
instance (r d : ℕ) : Decidable (test7Double r d) := by unfold test7Double; infer_instance

def gaps231 (j r : ℕ) : ℕ × ℕ := selectPair 80 fun d => decide (test231 j r d)
def gaps81 (j r : ℕ) : ℕ × ℕ := selectPair 80 fun d => decide (test81 j r d)
def gaps7Odd (r : ℕ) : ℕ × ℕ := selectPair 14 fun d => decide (test7Odd r d)
def gaps7Double (r : ℕ) : ℕ × ℕ := selectPair 14 fun d => decide (test7Double r d)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table231_1 :
    ∀ r : Fin 231, r.val%3 ≠ 2 → PairValid (test231 1 r.val) (gaps231 1 r.val) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table231_2 :
    ∀ r : Fin 231, r.val%3 ≠ 2 → PairValid (test231 2 r.val) (gaps231 2 r.val) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table81_1 :
    ∀ r : Fin 81, r.val%3 = 2 → PairValid (test81 1 r.val) (gaps81 1 r.val) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table81_2 :
    ∀ r : Fin 81, r.val%3 = 2 → PairValid (test81 2 r.val) (gaps81 2 r.val) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table7Odd : ∀ r : Fin 7, PairValid (test7Odd r.val) (gaps7Odd r.val) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table7Double :
    ∀ r : Fin 56, r.val%2 = 1 → PairValid (test7Double r.val) (gaps7Double r.val) := by
  decide +kernel

private theorem liftSplit {M R p : ℕ} (hp : p ∣ 231) (hr : M%231 = R)
    (h : SplitAt p R) : SplitAt p M := by
  obtain ⟨r, hn, hz⟩ := h
  have he : M%p = R%p := by rw [← Nat.mod_mod_of_dvd M hp, hr]
  refine ⟨r, hn, ?_⟩
  rw [← Nat.add_mod_mod (r.val^2) M, he, Nat.add_mod_mod]
  exact hz

private theorem lift231 {j u d : ℕ} (hsize : (j*d^2)^2 ≤ 2*u)
    (h : test231 j (u%231) d) : ModularTest (2*u-(j*d^2)^2) := by
  have hpower : (j*d^2)^2 = j^2*d^4 := by ring
  have hM : (2*u-(j*d^2)^2)+j^2*d^4 = 2*u := by omega
  have hr := residual_mod_eq (by decide : 0 < 231) hM
  unfold test231 at h
  rw [residual_mod_period (by decide : 231 ∣ 231)] at h
  exact ⟨liftSplit (by decide) hr h.1, liftSplit (by decide) hr h.2.1,
    liftSplit (by decide) hr h.2.2⟩

private theorem lift81 {j u d : ℕ} (hsize : (j*d^2)^2 ≤ 2*u)
    (h : test81 j (u%81) d) : 81 ∣ 2*u-(j*d^2)^2 := by
  have hpower : (j*d^2)^2 = j^2*d^4 := by ring
  have hM : (2*u-(j*d^2)^2)+j^2*d^4 = 2*u := by omega
  have hr := residual_mod_eq (by decide : 0 < 81) hM
  unfold test81 at h
  rw [residual_mod_period (by decide : 81 ∣ 81)] at h
  exact Nat.dvd_of_mod_eq_zero (hr.trans h)

def oddGaps (j u : ℕ) : ℕ × ℕ :=
  if u%3 = 2 then gaps81 j (u%81) else gaps231 j (u%231)

def oddCovered (j u : ℕ) : Prop :=
  (if u%3 = 2 then 10 else 76) * (j*(oddGaps j u).2^2)^2 ≤ 2*u

def evenOddCovered (u : ℕ) : Prop :=
  26*(gaps7Odd (u%7)).2^4 ≤ 4*u

def evenDoubleCovered (u : ℕ) : Prop :=
  26*(gaps7Double (u%56)).2^4 ≤ u

theorem odd_two_gaps (geom231 : ModularGeometry) (geom81 : ScaleNine)
    {j u : ℕ} (hj : j = 1 ∨ j = 2) (hu : Odd u) (hsize : oddCovered j u) :
    PairValid (fun d => GoodWithGap u (j*d^2)) (oddGaps j u) := by
  by_cases hu3 : u%3 = 2
  · simp only [oddCovered, oddGaps, if_pos hu3] at hsize ⊢
    let r : Fin 81 := ⟨u%81,Nat.mod_lt _ (by decide)⟩
    have hr : r.val%3 = 2 := by dsimp [r]; omega
    have hp : PairValid (test81 j r.val) (gaps81 j r.val) :=
      hj.elim (fun h => h ▸ table81_1 r hr) (fun h => h ▸ table81_2 r hr)
    have good (d : ℕ) (hle : d ≤ (gaps81 j r.val).2) (ht : test81 j r.val d) :
        GoodWithGap u (j*d^2) := by
      have hgap := Nat.pow_le_pow_left (Nat.mul_le_mul_left j (Nat.pow_le_pow_left hle 2)) 2
      have hsz : 10*(j*d^2)^2 ≤ 2*u := (Nat.mul_le_mul_left 10 hgap).trans hsize
      exact oddGap81 geom81 hu hsz (lift81 (by omega) ht)
    exact ⟨hp.1, good _ hp.1.le hp.2.1, good _ le_rfl hp.2.2⟩
  · simp only [oddCovered, oddGaps, if_neg hu3] at hsize ⊢
    let r : Fin 231 := ⟨u%231,Nat.mod_lt _ (by decide)⟩
    have hr : r.val%3 ≠ 2 := by dsimp [r]; omega
    have hp : PairValid (test231 j r.val) (gaps231 j r.val) :=
      hj.elim (fun h => h ▸ table231_1 r hr) (fun h => h ▸ table231_2 r hr)
    have good (d : ℕ) (hle : d ≤ (gaps231 j r.val).2) (ht : test231 j r.val d) :
        GoodWithGap u (j*d^2) := by
      have hgap := Nat.pow_le_pow_left (Nat.mul_le_mul_left j (Nat.pow_le_pow_left hle 2)) 2
      have hsz : 76*(j*d^2)^2 ≤ 2*u := (Nat.mul_le_mul_left 76 hgap).trans hsize
      exact oddGap231 geom231 hu hsz (lift231 (by omega) ht)
    exact ⟨hp.1, good _ hp.1.le hp.2.1, good _ le_rfl hp.2.2⟩

theorem even_odd_two_gaps (geom : RotateSeven) {u : ℕ} (hu : Odd u) (hsize : evenOddCovered u) :
    PairValid (fun d => GoodWithGap (2*u) (d^2)) (gaps7Odd (u%7)) := by
  let r : Fin 7 := ⟨u%7,Nat.mod_lt _ (by decide)⟩
  have hp := table7Odd r
  have good (d : ℕ) (hle : d ≤ (gaps7Odd r.val).2) (ht : test7Odd r.val d) :
      GoodWithGap (2*u) (d^2) := by
    have hb := Nat.pow_le_pow_left hle 4
    have hs : 26*d^4 ≤ 4*u := by change _ ≤ (gaps7Odd (u%7)).2^4 at hb; unfold evenOddCovered at hsize; omega
    have hm : (4*u-d^4)+1*d^4 = 4*u := by omega
    have he := residual_mod_eq (by decide : 0 < 7) hm
    obtain ⟨hd,h7⟩ := ht
    change sevenTest (residualMod 7 4 1 (u%7) d) at h7
    rw [residual_mod_period (by decide : 7 ∣ 7), ← he] at h7
    exact evenGapSevenOdd geom hu hd hs (by simpa [sevenTest] using h7)
  exact ⟨hp.1, good _ hp.1.le hp.2.1, good _ le_rfl hp.2.2⟩

theorem even_double_two_gaps (geom : RotateSeven) {u : ℕ}
    (hu : Odd u) (hsize : evenDoubleCovered u) :
    PairValid (fun d => GoodWithGap (2*u) (2*d^2)) (gaps7Double (u%56)) := by
  let r : Fin 56 := ⟨u%56,Nat.mod_lt _ (by decide)⟩
  have hr : r.val%2 = 1 := by obtain ⟨t,ht⟩ := hu; dsimp [r]; omega
  have hp := table7Double r hr
  have good (d : ℕ) (hle : d ≤ (gaps7Double r.val).2) (ht : test7Double r.val d) :
      GoodWithGap (2*u) (2*d^2) := by
    have hb := Nat.pow_le_pow_left hle 4
    have hs : 26*d^4 ≤ u := by change _ ≤ (gaps7Double (u%56)).2^4 at hb; unfold evenDoubleCovered at hsize; omega
    have hm : (u-d^4)+1*d^4 = 1*u := by omega
    have he7 := residual_mod_eq (by decide : 0 < 7) hm
    have he8 := residual_mod_eq (by decide : 0 < 8) hm
    obtain ⟨h7,h8⟩ := ht
    change sevenTest (residualMod 7 1 1 (u%56) d) at h7
    change admissibleEight (residualMod 8 1 1 (u%56) d) at h8
    rw [residual_mod_period (by decide : 7 ∣ 56), ← he7] at h7
    rw [residual_mod_period (by decide : 8 ∣ 56), ← he8] at h8
    exact evenGapSevenDouble geom hu hs (by simpa [sevenTest] using h7)
      (by simpa [admissibleEight] using h8)
  exact ⟨hp.1, good _ hp.1.le hp.2.1, good _ le_rfl hp.2.2⟩

#print axioms odd_two_gaps
#print axioms even_odd_two_gaps
#print axioms even_double_two_gaps

end A271775.Multiplicity
