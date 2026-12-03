import FourPrimeCluster

namespace DivisorDecimalScreen.FourPrimeInterval

inductive Obligation
  | concrete (fuel w : ℕ) (row : Row)
  | clustered (fuel w : ℕ) (row : Cluster)
  deriving DecidableEq, Repr

def Obligation.check : Obligation → Bool
  | .concrete fuel w row => tailCheck fuel w row
  | .clustered fuel w row => clusterCheck fuel w row

def Obligation.Sound : Obligation → Prop
  | .concrete fuel w row => ∀ s, row.Holds s → s.q ≠ 0 → ¬ ReachesEnd fuel w s
  | .clustered fuel w row => ∀ s, row.Holds s → ¬ ReachesEnd fuel w s

theorem Obligation.sound {o : Obligation} (h : o.check = true) : o.Sound := by
  cases o with
  | concrete => exact fun _ hs hq => tailCheck_sound h hs hq
  | clustered => exact fun _ hs => clusterCheck_sound h hs

def Cluster.below (row : Cluster) (q : ℕ) : Cluster :=
  {row with primes := {row.primes with hi := min row.primes.hi q}}

def Cluster.from (row : Cluster) (q : ℕ) : Cluster :=
  {row with primes := {row.primes with lo := max row.primes.lo q}}

theorem Obligation.clustered_split {fuel w : ℕ} {row : Cluster} (q : ℕ)
    (lower : (clustered fuel w (row.below q)).Sound)
    (upper : (clustered fuel w (row.from q)).Sound) :
    (clustered fuel w row).Sound := by
  intro s hs
  obtain ⟨hk,hd,hp,hx,hy,hq,hc⟩ := hs
  by_cases h : s.q < q
  · exact lower s ⟨hk,hd,hp,hx,hy,⟨hq.1,lt_min hq.2 h⟩,hc⟩
  · exact upper s ⟨hk,hd,hp,hx,hy,⟨max_le hq.1 (Nat.le_of_not_gt h),hq.2⟩,hc⟩

def AllSound (tasks : List Obligation) : Prop :=
  ∀ task ∈ tasks, task.Sound

theorem allSound_of_check {tasks : List Obligation} (h : tasks.all Obligation.check = true) :
    AllSound tasks :=
  fun _ hm => Obligation.sound (List.all_eq_true.mp h _ hm)

theorem allSound_append {xs ys : List Obligation} (h : AllSound (xs ++ ys)) :
    AllSound xs ∧ AllSound ys :=
  ⟨fun _ hm => h _ (List.mem_append_left _ hm), fun _ hm => h _ (List.mem_append_right _ hm)⟩

theorem allSound_append_of {xs ys : List Obligation} (hx : AllSound xs) (hy : AllSound ys) :
    AllSound (xs ++ ys) := by
  intro task hm
  exact (List.mem_append.mp hm).elim (hx task) (hy task)

theorem allSound_cons {x : Obligation} {xs : List Obligation}
    (hx : x.Sound) (hs : AllSound xs) : AllSound (x :: xs) := by
  intro task hm
  rcases List.mem_cons.mp hm with rfl | hm
  · exact hx
  · exact hs _ hm

theorem allSound_nil : AllSound [] :=
  fun _ h => (List.not_mem_nil h).elim

def collect (xs : List α) (f : α → Option (List β)) : Option (List β) :=
  xs.foldr (fun a rest => do
    let ys ← f a
    let zs ← rest
    pure (ys ++ zs)) (some [])

theorem collect_cover {xs : List α} {f : α → Option (List β)} {out : List β}
    (h : collect xs f = some out) {x : α} (hx : x ∈ xs) :
    ∃ ys, f x = some ys ∧ ∀ y ∈ ys, y ∈ out := by
  induction xs generalizing out with
  | nil => simp at hx
  | cons a xs ih =>
    change (do
      let ys ← f a
      let zs ← collect xs f
      some (ys ++ zs)) = some out at h
    cases ha : f a with
    | none => simp [ha, Option.bind] at h
    | some ys =>
      cases ht : collect xs f with
      | none => simp [ha, ht, Option.bind] at h
      | some zs =>
        simp [ha, ht, Option.bind] at h
        subst out
        rcases List.mem_cons.mp hx with rfl | hx
        · exact ⟨ys,ha,fun _ hm => List.mem_append_left _ hm⟩
        · obtain ⟨ts,he,hm⟩ := ih ht hx
          exact ⟨ts,he,fun _ hr => List.mem_append_right _ (hm _ hr)⟩

end DivisorDecimalScreen.FourPrimeInterval
