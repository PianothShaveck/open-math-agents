import FourPrimeCongruence

namespace DivisorDecimalScreen.FourPrimeInterval

structure Cluster where
  key : FourPrimeState
  prefixes : Span
  quotients : Span
  primes : Span
  congruence : Congruence
  deriving DecidableEq, Repr

def Cluster.Holds (row : Cluster) (s : FourPrimeState) : Prop :=
  {row.key with x := s.x} = baseState s ∧ s.d = 1 ∧ s.q.Prime ∧
    row.prefixes.Holds s.x ∧ row.quotients.Holds (s.x / s.q) ∧
    row.primes.Holds s.q ∧ row.congruence.Holds s.q

private def tighten (x y qs : Span) : Span :=
  ⟨max qs.lo (x.lo/y.hi + 1),
    if y.lo = 0 then qs.hi else min qs.hi ((x.hi-1)/y.lo + 1)⟩

private theorem tighten_cover {x y qs : Span} {n q : ℕ} (hq : 0 < q)
    (hx : x.Holds n) (hy : y.Holds (n/q)) (hqs : qs.Holds q) :
    (tighten x y qs).Holds q := by
  have hlo : x.lo/y.hi < q := by
    have hpos : 0 < y.hi := Nat.zero_lt_of_lt hy.2
    apply (Nat.div_lt_iff_lt_mul hpos).mpr
    exact hx.1.trans_lt (by simpa [Nat.mul_comm] using (Nat.div_lt_iff_lt_mul hq).mp hy.2)
  have hhi (hylo : y.lo ≠ 0) : q < (x.hi-1)/y.lo + 1 := by
    have hle := (Nat.le_div_iff_mul_le hq).mp hy.1
    have hle' : q * y.lo ≤ x.hi-1 := Nat.le_pred_of_lt ((by
      simpa [Nat.mul_comm] using hle : q * y.lo ≤ n).trans_lt hx.2)
    exact Nat.lt_succ_of_le ((Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero hylo)).mpr hle')
  refine ⟨max_le hqs.1 hlo, ?_⟩
  unfold tighten
  dsimp only
  split
  · exact hqs.2
  · exact lt_min hqs.2 (hhi ‹_›)

private def first (c : Congruence) (lo : ℕ) : ℕ :=
  let k := lo / c.period
  let q := c.offset + c.period*k
  if q < lo then q+c.period else q

private theorem first_le {c : Congruence} {lo q : ℕ} (hc : c.Holds q) (hl : lo ≤ q) :
    first c lo ≤ q := by
  have h := Nat.div_le_div_right (c := c.period) hl
  have hq : c.offset + c.period*(q/c.period) = q := by
    rw [← hc.2, Nat.mod_add_div]
  unfold first
  dsimp only
  split
  · rename_i hlt
    have hneq : lo/c.period ≠ q/c.period := by
      intro he
      rw [he, hq] at hlt
      omega
    have hm := Nat.mul_le_mul_left c.period (show lo/c.period+1 ≤ q/c.period by omega)
    rw [Nat.mul_succ] at hm
    omega
  · have hm := Nat.mul_le_mul_left c.period h
    omega

private def correlate (w : ℕ) (key : FourPrimeState) (x y : Segment)
    (qs : Span) (old : Congruence) : Option Cluster := do
  let new ← linear (10^w) x.residue y.residue
  let c ← old.refine new
  let q := tighten x.span y.span qs
  if c.admitsUnit && decide (first c q.lo < q.hi) then
    some ⟨key,x.span,y.span,q,c⟩
  else none

def correlateAll (w : ℕ) (key : FourPrimeState) (x y qs : Span)
    (c : Congruence) : Option (List Cluster) := do
  let xs ← segments w key x
  let ys ← segments w key y
  pure (xs.flatMap fun a => ys.filterMap fun b => correlate w key a b qs c)

theorem correlateAll_cover {w : ℕ} {key s : FourPrimeState} {x y qs : Span} {c : Congruence}
    (hk : {key with x := s.x} = baseState s)
    (hv : s.valid w) (hp : s.q.Prime) (hd : s.d = 1)
    (hx : x.Holds s.x) (hy : y.Holds (s.x/s.q)) (hqs : qs.Holds s.q)
    (hc : c.Holds s.q) (hz : window w s.x (s.words w) = 0)
    {rows : List Cluster} (h : correlateAll w key x y qs c = some rows) :
    ∃ row ∈ rows, row.Holds s := by
  have hvb := baseState_valid hv
  have hhi : s.x < 10^w := by
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,_,h⟩ := hv
    exact h
  have hyhi := (Nat.div_le_self s.x s.q).trans_lt hhi
  have he := mul_window_eq hv hp.ne_zero hd
  rw [hz, mul_zero] at he
  unfold correlateAll at h
  cases hxs : segments w key x with
  | none => simp [hxs, Option.bind] at h
  | some xs =>
    cases hys : segments w key y with
    | none => simp [hxs, hys, Option.bind] at h
    | some ys =>
      simp [hxs, hys, Option.bind] at h
      subst rows
      rw [← segments_x w key s.x, hk] at hxs hys
      obtain ⟨a,ha,hax,hae⟩ := segments_cover hvb hx hhi hxs
      obtain ⟨b,hb,hby,hbe⟩ := segments_cover hvb hy hyhi hys
      rw [← hae, ← hbe, mul_comm] at he
      obtain ⟨new, hn, hnq⟩ := linear_cover (by positivity) he.symm
      obtain ⟨c', hc', hq'⟩ := Congruence.refine_cover hc hnq
      have hqt := tighten_cover hp.pos hax hby hqs
      have hfirst := (first_le hq' hqt.1).trans_lt hqt.2
      have hcp : s.q.Coprime 10 := by
        have hsq : s.p < s.q := by
          rcases hv.2.2.2 with ⟨hq0,_⟩ | ⟨_,h,_⟩
          · exact (hp.ne_zero hq0).elim
          · exact h
        apply hp.coprime_iff_not_dvd.mpr
        intro hdvd
        have := Nat.le_of_dvd (by decide : 0 < 10) hdvd
        have := hv.2.1
        omega
      have hunit := c'.admitsUnit_of_coprime hq' hcp
      refine ⟨⟨key,a.span,b.span,tighten a.span b.span qs,c'⟩, ?_,
        hk,hd,hp,hax,hby,hqt,hq'⟩
      apply List.mem_flatMap.mpr
      refine ⟨a, ha, List.mem_filterMap.mpr ⟨b,hb,?_⟩⟩
      simp [correlate, hn, hc', hunit, hfirst, Option.bind]

def Cluster.materialize (row : Cluster) : List Row :=
  (row.congruence.candidates row.primes).map fun q =>
    ⟨{row.key with q := q, d := 1},
      ⟨max row.prefixes.lo (row.quotients.lo*q), min row.prefixes.hi (row.quotients.hi*q)⟩⟩

theorem Cluster.materialize_cover {row : Cluster} {s : FourPrimeState} (h : row.Holds s) :
    ∃ concrete ∈ row.materialize, concrete.Holds s := by
  obtain ⟨hkey,hd,hp,hx,hy,hq,hc⟩ := h
  refine ⟨_, List.mem_map.mpr ⟨s.q, Congruence.mem_candidates hc hq hp, rfl⟩, ?_, ?_⟩
  · cases s
    simp_all [baseState]
  · exact ⟨max_le hx.1 ((Nat.le_div_iff_mul_le hp.pos).mp hy.1),
      lt_min hx.2 ((Nat.div_lt_iff_lt_mul hp.pos).mp hy.2)⟩

theorem exponent_one {w : ℕ} {s : FourPrimeState}
    (hv : s.valid w) (hq : s.q ≠ 0) (hs : 10^w ≤ s.q^2) : s.d = 1 := by
  obtain ⟨_,_,_,hqv,_,_,_,_,_,_,hd,_,_⟩ := hv
  obtain ⟨hprime,hpq,hlt,hpos⟩ := hqv.resolve_left (fun h => hq h.1)
  by_contra! hne
  have hpow : s.q^2 ≤ s.q^s.d := Nat.pow_le_pow_right hprime.pos (by omega)
  have hlog : s.q^s.d ≤ 10^w-1 := (Nat.pow_le_pow_right hprime.pos hd).trans
    (Nat.pow_log_le_self _ (by have := hprime.pos; omega))
  omega

def clusterCheck : ℕ → ℕ → Cluster → Bool
  | 0, _, _ => false
  | fuel+1, w, row =>
      if 10^(w+1) ≤ row.primes.lo^2 then
        decide (¬ row.quotients.Holds row.key.product) &&
          (baseExtensions w row.key).all (fun key =>
            match correlateAll (w+1) key row.prefixes.lift row.quotients.lift
                row.primes row.congruence with
            | none => false
            | some next => next.all (clusterCheck fuel (w+1)))
      else row.materialize.all (tailCheck (fuel+1) w)

theorem clusterCheck_sound {fuel w : ℕ} {row : Cluster} {s : FourPrimeState}
    (h : clusterCheck fuel w row = true) (hs : row.Holds s) :
    ¬ ReachesEnd fuel w s := by
  induction fuel generalizing w row s with
  | zero => simp [clusterCheck] at h
  | succ fuel ih =>
    by_cases hsq : 10^(w+1) ≤ row.primes.lo^2
    · simp only [clusterCheck, if_pos hsq, Bool.and_eq_true, List.all_eq_true] at h
      rintro (⟨_,he⟩ | ⟨t,ht,hp,hz,he⟩)
      · obtain ⟨hk,hd,hp,_,hy,_,_⟩ := hs
        have hprod : row.key.product = (baseState s).product := by
          rw [← hk]
          rfl
        have hmul : s.product = (baseState s).product * s.q := by
          simp [FourPrimeState.product, baseState, hd]
        have hdiv : s.x/s.q = row.key.product := by
          rw [he, hmul, Nat.mul_div_cancel _ hp.pos, hprod]
        exact (of_decide_eq_true h.1) (hdiv ▸ hy)
      · obtain ⟨hk,_,hprime,hx,hy,hq,hc⟩ := hs
        have qeq : t.q = s.q := by
          have he := congrArg FourPrimeState.q hp
          change (if t.q < 10^w then t.q else 0) = s.q at he
          split at he
          · exact he
          · exact (hprime.ne_zero he.symm).elim
        have htq : t.q.Prime := qeq ▸ hprime
        have htd : t.d = 1 := exponent_one ht htq.ne_zero
          (hsq.trans (Nat.pow_le_pow_left (qeq ▸ hq.1) _))
        have hxt : t.x / 10 = s.x := congrArg FourPrimeState.x hp
        have hyt : (t.x/t.q)/10 = s.x/s.q := by
          rw [Nat.div_div_eq_div_mul, mul_comm, ← Nat.div_div_eq_div_mul, hxt, qeq]
        let key := {baseState t with x := 0}
        have hkey : key ∈ baseExtensions w row.key := mem_baseExtensions hk ht hp
        have hcheck := h.2 key hkey
        cases hn : correlateAll (w+1) key row.prefixes.lift row.quotients.lift
            row.primes row.congruence with
        | none => simp [hn] at hcheck
        | some next =>
          have hhkey : {key with x := t.x} = baseState t := by cases t; rfl
          obtain ⟨r, hr, hrt⟩ := correlateAll_cover hhkey ht htq htd
            (Span.holds_lift (hxt ▸ hx)) (Span.holds_lift (hyt ▸ hy))
            (qeq ▸ hq) (qeq ▸ hc) hz hn
          exact ih (List.all_eq_true.mp (by simpa [hn] using hcheck) r hr) hrt he
    · simp only [clusterCheck, if_neg hsq, List.all_eq_true] at h
      obtain ⟨concrete, hc, hcs⟩ := Cluster.materialize_cover hs
      exact tailCheck_sound (h _ hc) hcs hs.2.2.1.ne_zero

end DivisorDecimalScreen.FourPrimeInterval
