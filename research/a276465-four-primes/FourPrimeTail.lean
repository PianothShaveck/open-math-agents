import FourPrimeInterval

namespace DivisorDecimalScreen

def FourPrimeState.product (s : FourPrimeState) : ℕ :=
  3^s.a * 7^s.b * s.p^s.c * s.q^s.d

namespace FourPrimeInterval

structure Row where
  key : FourPrimeState
  span : Span
  deriving DecidableEq, Repr

def Row.Holds (row : Row) (s : FourPrimeState) : Prop :=
  {row.key with x := s.x} = s ∧ row.span.Holds s.x

/-- A chain must terminate with the exact product, or reach the last window. -/
def ReachesEnd : ℕ → ℕ → FourPrimeState → Prop
  | 0, _, _ => True
  | fuel+1, w, s => (s.q ≠ 0 ∧ s.x = s.product) ∨
      ∃ t : FourPrimeState, t.valid (w+1) ∧ t.parent w = s ∧
        window (w+1) t.x (t.words (w+1)) = 0 ∧ ReachesEnd fuel (w+1) t

private def lifts (w p e : ℕ) : List ℕ :=
  if e = Nat.log p (10^w-1) then
    List.range' e (Nat.log p (10^(w+1)-1) + 1 - e)
  else [e]

private theorem mem_lifts {w p e f : ℕ}
    (he : e = FourPrimeState.cap w p f)
    (hf : f ≤ Nat.log p (10^(w+1)-1)) :
    f ∈ lifts w p e := by
  unfold lifts
  unfold FourPrimeState.cap at he
  split
  · simp only [List.mem_range'_1]
    have := min_le_left f (Nat.log p (10^w-1))
    omega
  · have eq : e = f := by omega
    simp [eq]

def baseExtensions (w : ℕ) (s : FourPrimeState) : List FourPrimeState :=
  (lifts w 3 s.a).flatMap fun a =>
  (lifts w 7 s.b).flatMap fun b =>
  (lifts w s.p s.c).map fun c => ⟨s.p,0,a,b,c,0,0⟩

def extensions (w : ℕ) (s : FourPrimeState) : List FourPrimeState :=
  (baseExtensions w s).flatMap fun key =>
  (lifts w s.q s.d).map fun d => {key with q := s.q, d := d}

theorem mem_baseExtensions {w : ℕ} {s t key : FourPrimeState}
    (hs : {key with x := s.x} = baseState s) (ht : t.valid (w+1))
    (hp : t.parent w = s) :
    {baseState t with x := 0} ∈ baseExtensions w key := by
  have p := congrArg FourPrimeState.p hp
  have a := congrArg FourPrimeState.a hp
  have b := congrArg FourPrimeState.b hp
  have c := congrArg FourPrimeState.c hp
  obtain ⟨_,_,_,_,_,_,_,ha,hb,hc,_,_,_⟩ := ht
  have r (f : FourPrimeState → ℕ) (hf : f {key with x := s.x} = f key)
      (hf' : f (baseState s) = f s) : f key = f s :=
    hf.symm.trans ((congrArg f hs).trans hf')
  simp only [baseExtensions, r FourPrimeState.p rfl rfl, r FourPrimeState.a rfl rfl,
    r FourPrimeState.b rfl rfl, r FourPrimeState.c rfl rfl, ← p,
    FourPrimeState.parent, List.mem_flatMap, List.mem_map]
  exact ⟨_, mem_lifts a.symm ha, _, mem_lifts b.symm hb, _, mem_lifts c.symm hc, rfl⟩

theorem mem_extensions {w : ℕ} {s t : FourPrimeState} {row : Row}
    (hs : row.Holds s) (hq : s.q ≠ 0) (ht : t.valid (w+1))
    (hp : t.parent w = s) :
    {t with x := 0} ∈ extensions w row.key := by
  have hver : t.q < 10^w := by
    by_contra! h
    exact hq (by simpa [FourPrimeState.parent, FourPrimeState.visible, Nat.not_lt.mpr h] using
      (congrArg FourPrimeState.q hp).symm)
  have fields : s.p = t.p ∧ s.q = t.q ∧ s.a = FourPrimeState.cap w 3 t.a ∧
      s.b = FourPrimeState.cap w 7 t.b ∧ s.c = FourPrimeState.cap w t.p t.c ∧
      s.d = FourPrimeState.cap w t.q t.d := by
    rw [← hp]
    simp [FourPrimeState.parent, FourPrimeState.visible, hver]
  obtain ⟨_,eq,_,_,_,ed⟩ := fields
  have ht' := ht
  obtain ⟨_,_,_,_,_,_,_,_,_,_,hd,_,_⟩ := ht'
  have r (f : FourPrimeState → ℕ) (hf : f {row.key with x := s.x} = f row.key) :
      f row.key = f s := hf.symm.trans (congrArg f hs.1)
  have hb : baseState {row.key with x := s.x} = baseState s := congrArg baseState hs.1
  have hb' : {baseState row.key with x := s.x} = baseState s := hb
  have hm := mem_baseExtensions hb' ht hp
  have he : baseExtensions w (baseState row.key) = baseExtensions w row.key := by
    cases row.key
    rfl
  rw [he] at hm
  refine List.mem_flatMap.mpr ⟨_, hm, List.mem_map.mpr ⟨t.d, ?_, ?_⟩⟩
  · rw [r FourPrimeState.q rfl, r FourPrimeState.d rfl, eq]
    exact mem_lifts ed hd
  · rw [r FourPrimeState.q rfl, eq]
    cases t
    rfl

theorem windowScan_x (w : ℕ) (t : FourPrimeState) (r : Span) :
    windowScan w {t with x := 0} r = windowScan w t r := by
  cases t
  rfl

def advance (w : ℕ) (row : Row) : List Row :=
  (extensions w row.key).flatMap fun key =>
    (windowScan (w+1) key row.span.lift).map fun span => ⟨key, span⟩

theorem advance_cover {w : ℕ} {row : Row} {s t : FourPrimeState}
    (hs : row.Holds s) (hq : s.q ≠ 0) (ht : t.valid (w+1))
    (hp : t.parent w = s) (hz : window (w+1) t.x (t.words (w+1)) = 0) :
    ∃ next ∈ advance w row, next.Holds t := by
  have hx : t.x / 10 = s.x := congrArg FourPrimeState.x hp
  have hr : row.span.lift.Holds t.x := Span.holds_lift (hx ▸ hs.2)
  obtain ⟨span, hspan, htx⟩ := windowScan_cover ht hr hz
  refine ⟨⟨{t with x := 0}, span⟩, ?_, ?_⟩
  · exact List.mem_flatMap.mpr ⟨_, mem_extensions hs hq ht hp,
      List.mem_map.mpr ⟨_, windowScan_x _ _ _ ▸ hspan, rfl⟩⟩
  · exact ⟨by cases t; rfl, htx⟩

def shortCheck (row : Row) : Bool :=
  decide (row.key.product < row.span.lo ∨ row.span.hi ≤ row.key.product)

theorem shortCheck_sound {row : Row} {s : FourPrimeState} (hs : row.Holds s)
    (h : shortCheck row = true) : s.x ≠ s.product := by
  have prodEq : row.key.product = s.product := by
    rw [← hs.1]
    rfl
  have hc := of_decide_eq_true h
  change row.key.product < row.span.lo ∨ row.span.hi ≤ row.key.product at hc
  have hx := hs.2
  unfold Span.Holds at hx
  omega

def tailCheck : ℕ → ℕ → Row → Bool
  | 0, _, _ => false
  | fuel+1, w, row => shortCheck row &&
      (advance w row).all (tailCheck fuel (w+1))

theorem tailCheck_sound {fuel w : ℕ} {row : Row} {s : FourPrimeState}
    (h : tailCheck fuel w row = true) (hs : row.Holds s) (hq : s.q ≠ 0) :
    ¬ ReachesEnd fuel w s := by
  induction fuel generalizing w row s with
  | zero => simp [tailCheck] at h
  | succ fuel ih =>
    simp only [tailCheck, Bool.and_eq_true, List.all_eq_true] at h
    rintro (he | ⟨t,ht,hp,hz,he⟩)
    · exact shortCheck_sound hs h.1 he.2
    · obtain ⟨next, hn, hnt⟩ := advance_cover hs hq ht hp hz
      have hqt : t.q ≠ 0 := by
        intro he
        exact hq (by simpa [FourPrimeState.parent, FourPrimeState.visible, he]
          using (congrArg FourPrimeState.q hp).symm)
      exact ih (h.2 _ hn) hnt hqt he

end FourPrimeInterval
end DivisorDecimalScreen
