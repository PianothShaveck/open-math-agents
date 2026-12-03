import FourPrimeObligation

namespace DivisorDecimalScreen.FourPrimeInterval

private theorem baseState_eq {w : ℕ} {s : FourPrimeState} (hv : s.valid w) (hq : s.q = 0) :
    baseState s = s := by
  have hd : s.d = 0 := by
    rcases hv.2.2.2 with ⟨_,hd⟩ | ⟨hp,_,_,_⟩
    · exact hd
    · exact (hp.ne_zero hq).elim
  cases s
  simp_all [baseState]

private def enterPlan (fuel w : ℕ) (key : FourPrimeState) (x : Span) : Option (List Obligation) :=
  let qs : Span := ⟨max (10^(w-1)) (key.p+1), 10^w⟩
  (correlateAll w key x ⟨0,10⟩ qs Congruence.unrestricted).map
    (List.map (Obligation.clustered fuel w))

private theorem enterPlan_sound {fuel w : ℕ} {key s : FourPrimeState} {x : Span}
    {tasks : List Obligation} (h : enterPlan fuel w key x = some tasks) (hc : AllSound tasks)
    (hw : 3 ≤ w) (hv : s.valid w) (hkey : {key with x := s.x} = baseState s)
    (hq : 10^(w-1) ≤ s.q) (hx : x.Holds s.x)
    (hz : window w s.x (s.words w) = 0) :
    ¬ ReachesEnd fuel w s := by
  have hqpos : 0 < s.q := (Nat.pow_pos (by decide : 0 < 10)).trans_le hq
  have hv' := hv
  obtain ⟨_,_,_,hqv,_,_,_,_,_,_,_,_,hhi⟩ := hv'
  obtain ⟨hp,hpq,hqw,_⟩ := hqv.resolve_left (fun h => hqpos.ne' h.1)
  have eq : 10^w = 10^(w-1)*10 := by
    rw [← pow_succ, Nat.sub_add_cancel (by omega : 1 ≤ w)]
  have hq10 : 10 ≤ s.q :=
    (Nat.pow_le_pow_right (by decide : 0 < (10 : ℕ)) (show 1 ≤ w-1 by omega)).trans hq
  have hsquare : 10^w ≤ s.q^2 := by
    rw [eq, pow_two]
    exact Nat.mul_le_mul hq hq10
  have hd := exponent_one hv hp.ne_zero hsquare
  have hy : (⟨0,10⟩ : Span).Holds (s.x/s.q) := by
    refine ⟨Nat.zero_le _, (Nat.div_lt_iff_lt_mul hqpos).mpr ?_⟩
    rw [Nat.mul_comm]
    exact hhi.trans_le (eq ▸ Nat.mul_le_mul_right 10 hq)
  have hkeyp' := congrArg FourPrimeState.p hkey
  have hkeyp : key.p = s.p := hkeyp'
  let qs : Span := ⟨max (10^(w-1)) (key.p+1), 10^w⟩
  have hqs : qs.Holds s.q := ⟨max_le hq (hkeyp ▸ hpq), hqw⟩
  change (correlateAll w key x ⟨0,10⟩ qs Congruence.unrestricted).map
    (List.map (Obligation.clustered fuel w)) = some tasks at h
  cases hn : correlateAll w key x ⟨0,10⟩ qs Congruence.unrestricted with
  | none => simp [hn] at h
  | some rows =>
    simp only [hn, Option.map_some, Option.some.injEq] at h
    subst tasks
    obtain ⟨row,hr,hrs⟩ := correlateAll_cover hkey hv hp hd hx hy hqs
      (Congruence.holds_unrestricted _) hz hn
    exact hc _ (List.mem_map_of_mem hr) _ hrs

private def absentPlan : ℕ → ℕ → Row → Option (List Obligation)
  | 0, _, _ => none
  | fuel+1, w, row =>
      collect (baseExtensions w row.key) fun key => do
        let absent ← collect (windowScan (w+1) key row.span.lift) fun span =>
          absentPlan fuel (w+1) ⟨key,span⟩
        let entering ← enterPlan fuel (w+1) key row.span.lift
        pure (absent ++ entering)

private theorem absentPlan_sound {fuel w : ℕ} {row : Row} {s : FourPrimeState}
    {tasks : List Obligation} (h : absentPlan fuel w row = some tasks) (hc : AllSound tasks)
    (hs : row.Holds s) (hw : 3 ≤ w)
    (hv : s.valid w) (hq : s.q = 0) :
    ¬ ReachesEnd fuel w s := by
  induction fuel generalizing w row s tasks with
  | zero => simp [absentPlan] at h
  | succ fuel ih =>
    simp only [absentPlan] at h
    rintro (⟨hne,_⟩ | ⟨t,ht,hp,hz,he⟩)
    · exact hne hq
    · have hkey : {row.key with x := s.x} = baseState s := hs.1.trans (baseState_eq hv hq).symm
      let key := {baseState t with x := 0}
      have hmem : key ∈ baseExtensions w row.key := mem_baseExtensions hkey ht hp
      obtain ⟨next,hnext,hsub⟩ := collect_cover h hmem
      have hsound : AllSound next := fun task hm => hc task (hsub task hm)
      let absent := collect (windowScan (w+1) key row.span.lift) fun span =>
        absentPlan fuel (w+1) ⟨key,span⟩
      let enter := enterPlan fuel (w+1) key row.span.lift
      change (do let a ← absent; let b ← enter; some (a ++ b)) = some next at hnext
      obtain ⟨as, ha⟩ : ∃ as, absent = some as := by
        cases he : absent with
        | none => simp [he, Option.bind] at hnext
        | some => exact ⟨_, rfl⟩
      obtain ⟨es, hb⟩ : ∃ es, enter = some es := by
        cases he : enter with
        | none => simp [ha, he, Option.bind] at hnext
        | some => exact ⟨_, rfl⟩
      simp [ha, hb, Option.bind] at hnext
      subst next
      have heq : t.x / 10 = s.x := congrArg FourPrimeState.x hp
      have hx : row.span.lift.Holds t.x := Span.holds_lift (heq ▸ hs.2)
      have hkt : {key with x := t.x} = baseState t := by cases t; rfl
      by_cases hqt : t.q = 0
      · have hk' : {key with x := t.x} = t := hkt.trans (baseState_eq ht hqt)
        obtain ⟨span,hspan,htx⟩ := windowScan_cover ht hx hz
        have hspan' : span ∈ windowScan (w+1) key row.span.lift := by
          rw [← windowScan_x (w+1) key row.span.lift]
          have he : {key with x := 0} = {t with x := 0} := by
            rw [← hk']
          rw [he, windowScan_x]
          exact hspan
        obtain ⟨sub, hplan, hsubset⟩ := collect_cover ha hspan'
        exact ih hplan (fun task hm => (allSound_append hsound).1 task (hsubset task hm))
          ⟨hk',htx⟩ (by omega) ht hqt he
      · have hlarge : 10^w ≤ t.q := by
          by_contra! hsmall
          have hproj := congrArg FourPrimeState.q hp
          exact hqt (by simpa [FourPrimeState.parent, FourPrimeState.visible, hsmall, hq] using hproj)
        exact enterPlan_sound hb (allSound_append hsound).2
          (by omega) ht hkt (by simpa using hlarge) hx hz he

def startKeys (p : ℕ) : List FourPrimeState :=
  (List.range' 2 (Nat.log 3 999 - 1)).flatMap fun a =>
  (List.range' 1 (Nat.log 7 999)).flatMap fun b =>
  (List.range' 1 (Nat.log p 999)).map fun c => ⟨p,0,a,b,c,0,0⟩

private theorem mem_startKeys {s : FourPrimeState} (h : s.valid 3) :
    {baseState s with x := 0} ∈ startKeys s.p := by
  obtain ⟨_,_,_,_,ha,hb,hc,la,lb,lc,_,_,_⟩ := h
  change s.a ≤ Nat.log 3 999 at la
  change s.b ≤ Nat.log 7 999 at lb
  change s.c ≤ Nat.log s.p 999 at lc
  simp only [startKeys, List.mem_flatMap, List.mem_map, List.mem_range'_1]
  exact ⟨_, ⟨ha, by omega⟩, _, ⟨hb, by omega⟩, _, ⟨hc, by omega⟩, rfl⟩

private def startSpan : Span := ⟨900,1000⟩

private def smallKeys (key : FourPrimeState) : List FourPrimeState :=
  (((List.range' (key.p+1) (100-(key.p+1))).filter fun q => Nat.minFac q == q)).flatMap
    fun q => (List.range' 1 (Nat.log q 999)).map fun d => {key with q := q, d := d}

private theorem mem_smallKeys {s key : FourPrimeState}
    (hs : s.valid 3) (hk : {key with x := s.x} = baseState s)
    (hkx : key.x = 0) (hn : s.q ≠ 0) (hq : s.q < 100) :
    {s with x := 0} ∈ smallKeys key := by
  obtain ⟨_,_,_,hqv,_,_,_,_,_,_,hd,_,_⟩ := hs
  obtain ⟨hprime,hpq,_,hpos⟩ := hqv.resolve_left (fun h => hn h.1)
  have hkp' := congrArg FourPrimeState.p hk
  have hkp : key.p = s.p := hkp'
  change s.d ≤ Nat.log s.q 999 at hd
  simp only [smallKeys, List.mem_flatMap, List.mem_filter, List.mem_range'_1,
    beq_iff_eq, hkp, List.mem_map]
  refine ⟨s.q, ⟨⟨hpq, by omega⟩, hprime.minFac_eq⟩, s.d, ⟨hpos, by omega⟩, ?_⟩
  have he := congrArg (fun key : FourPrimeState => {key with x := 0, q := s.q, d := s.d}) hk
  simpa [baseState, hkp, hkx] using he

private def smallPlan (key : FourPrimeState) : List Obligation :=
  (smallKeys key).flatMap fun small =>
    (windowScan 3 small startSpan).map fun span => .concrete 10 3 ⟨small,span⟩

def seedPlan (key : FourPrimeState) : Option (List Obligation) := do
  let absent ← collect (windowScan 3 key startSpan) fun span => absentPlan 10 3 ⟨key,span⟩
  let entering ← enterPlan 10 3 key startSpan
  pure (absent ++ smallPlan key ++ entering)

def startPlan (p : ℕ) : Option (List Obligation) :=
  if Nat.minFac p == p then collect (startKeys p) seedPlan else some []

theorem startPlan_sound {s : FourPrimeState} {tasks : List Obligation}
    (h : startPlan s.p = some tasks) (hc : AllSound tasks) (hs : s.valid 3)
    (hz : window 3 s.x (s.words 3) = 0) :
    ¬ ReachesEnd 10 3 s := by
  have hp := hs.1
  let key := {baseState s with x := 0}
  have hk : {key with x := s.x} = baseState s := by cases s; rfl
  simp only [startPlan, hp.minFac_eq, beq_self_eq_true, if_true] at h
  obtain ⟨seed, hseed, hsub⟩ := collect_cover h (mem_startKeys hs)
  have hsound : AllSound seed := fun task hm => hc task (hsub task hm)
  let absent := collect (windowScan 3 key startSpan) fun span =>
    absentPlan 10 3 ⟨key,span⟩
  let enter := enterPlan 10 3 key startSpan
  change (do let a ← absent; let b ← enter; some (a ++ smallPlan key ++ b)) = some seed at hseed
  obtain ⟨as, ha⟩ : ∃ as, absent = some as := by
    cases he : absent with
    | none => simp [he, Option.bind] at hseed
    | some => exact ⟨_, rfl⟩
  obtain ⟨es, hb⟩ : ∃ es, enter = some es := by
    cases he : enter with
    | none => simp [ha, he, Option.bind] at hseed
    | some => exact ⟨_, rfl⟩
  simp [ha, hb, Option.bind] at hseed
  subst seed
  obtain ⟨habsent, hrest⟩ := allSound_append hsound
  obtain ⟨hsmall, henter⟩ := allSound_append hrest
  have hx : startSpan.Holds s.x := by
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,ha,hb⟩ := hs
    exact ⟨ha,hb⟩
  by_cases he : s.q = 0
  · have hk' := hk.trans (baseState_eq hs he)
    obtain ⟨span,hspan,hxs⟩ := windowScan_cover hs hx hz
    have hm : span ∈ windowScan 3 key startSpan := by
      rw [← windowScan_x 3 key startSpan]
      have hkk : {key with x := 0} = {s with x := 0} := by rw [← hk']
      rw [hkk, windowScan_x]
      exact hspan
    obtain ⟨sub,hplan,hsubset⟩ := collect_cover ha hm
    exact absentPlan_sound hplan (fun task hm => habsent task (hsubset task hm))
      ⟨hk',hxs⟩ (by decide) hs he
  · by_cases hqsmall : s.q < 100
    · let small := {s with x := 0}
      have hm := mem_smallKeys hs hk rfl he hqsmall
      obtain ⟨span,hspan,hxs⟩ := windowScan_cover hs hx hz
      have ht : .concrete 10 3 ⟨small,span⟩ ∈ smallPlan key := List.mem_flatMap.mpr
        ⟨small, hm, List.mem_map_of_mem (windowScan_x 3 s _ ▸ hspan)⟩
      exact hsmall _ ht s ⟨by cases s; rfl,hxs⟩ he
    · exact enterPlan_sound hb henter (by decide) hs hk (by omega) hx hz

def startCheck (p : ℕ) : Bool :=
  match startPlan p with
  | none => false
  | some tasks => tasks.all Obligation.check

def StartCertified (p : ℕ) : Prop :=
  ∃ tasks, startPlan p = some tasks ∧ AllSound tasks

structure SeedProof where
  key : FourPrimeState
  tasks : List Obligation
  plan : seedPlan key = some tasks
  sound : AllSound tasks

theorem startCertified_of_seeds {p : ℕ} (proofs : List SeedProof)
    (hk : proofs.map SeedProof.key = startKeys p) : StartCertified p := by
  by_cases hp : (Nat.minFac p == p) = true
  · have h (xs : List SeedProof) : ∃ tasks,
        collect (xs.map SeedProof.key) seedPlan = some tasks ∧ AllSound tasks := by
      induction xs with
      | nil => exact ⟨[], rfl, allSound_nil⟩
      | cons x xs ih =>
        obtain ⟨tasks, ht, hs⟩ := ih
        refine ⟨x.tasks ++ tasks, ?_, allSound_append_of x.sound hs⟩
        change (do let a ← seedPlan x.key; let b ← collect (xs.map SeedProof.key) seedPlan
                   some (a ++ b)) = some (x.tasks ++ tasks)
        simp [x.plan, ht, Option.bind]
    obtain ⟨tasks, hplan, hs⟩ := h proofs
    exact ⟨tasks, by simpa [startPlan, hp, hk] using hplan, hs⟩
  · exact ⟨[], by simp [startPlan, hp], allSound_nil⟩

theorem startCertified_of_check {p : ℕ} (h : startCheck p = true) : StartCertified p := by
  cases hp : startPlan p with
  | none => simp [startCheck, hp] at h
  | some tasks => exact ⟨tasks, hp, allSound_of_check (by simpa [startCheck, hp] using h)⟩

def checkedPrimes (lo count : ℕ) : Bool := (List.range' lo count).all startCheck

theorem checkedPrimes_sound {lo count p : ℕ} (h : checkedPrimes lo count = true)
    (hlo : lo ≤ p) (hhi : p < lo+count) : startCheck p = true :=
  List.all_eq_true.mp h p (List.mem_range'_1.mpr ⟨hlo,hhi⟩)

def CertifiedRange (lo hi : ℕ) : Prop :=
  ∀ ⦃p⦄, lo ≤ p → p < hi → StartCertified p

theorem certifiedRange_of_check {lo count : ℕ} (h : checkedPrimes lo count = true) :
    CertifiedRange lo (lo+count) :=
  fun _ hl hh => startCertified_of_check (checkedPrimes_sound h hl hh)

theorem certifiedRange_join {lo mid hi : ℕ}
    (left : CertifiedRange lo mid) (right : CertifiedRange mid hi) :
    CertifiedRange lo hi := by
  intro p hl hh
  by_cases hm : p < mid
  · exact left hl hm
  · exact right (Nat.le_of_not_gt hm) hh

theorem certifiedRange_single {p : ℕ} (h : StartCertified p) :
    CertifiedRange p (p+1) := by
  intro q hq hq'
  rwa [show q = p by omega]

end DivisorDecimalScreen.FourPrimeInterval
