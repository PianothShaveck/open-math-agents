import StrideCache

namespace A271775MultiplicityBits

def explicitBucket (step : ℕ) (ws : List ℕ) : ℕ :=
  ws.foldl (fun b w => b ||| ((1:ℕ) <<< ((w^2/2)/step))) 0

private theorem explicitLoop_sound {step r p : ℕ} (ws : List ℕ)
    (hw : ∀ w ∈ ws, w%2 = p ∧ (w^2/2)%step = r) (b : ℕ)
    (hb : SquareBucketSound step r p b) :
    SquareBucketSound step r p (ws.foldl (fun b w => b ||| ((1:ℕ) <<< ((w^2/2)/step))) b) := by
  induction ws generalizing b with
  | nil => exact hb
  | cons w ws ih =>
    simp only [List.foldl_cons]
    apply ih (fun v hv => hw v (List.mem_cons_of_mem _ hv))
    intro i hi
    rw [Nat.testBit_or,Bool.or_eq_true] at hi
    rcases hi with hi | hi
    · exact hb i hi
    · rw [Nat.testBit_shiftLeft,Bool.and_eq_true] at hi
      have hle := of_decide_eq_true hi.1
      have hz := Nat.testBit_one_eq_true_iff_self_eq_zero.mp hi.2
      have he : i = (w^2/2)/step := by omega
      obtain ⟨hp,hr⟩ := hw w (List.mem_cons_self ..)
      exact ⟨w,hp,by rw [he,← hr,Nat.mod_add_div]⟩

def cacheSquares (step : ℕ) (sq : ℕ → ℕ → ℕ) (ws : ℕ → ℕ → List ℕ) : Prop :=
  ∀ r : Fin step, ∀ p : Fin 2,
    (ws r.val p.val).all (fun w => decide (w%2 = p.val ∧ (w^2/2)%step = r.val)) = true ∧
    explicitBucket step (ws r.val p.val) = sq r.val p.val

theorem cacheSquares_sound {step sq ws} (h : cacheSquares step sq ws) :
    ∀ a < step, ∀ p < 2, SquareBucketSound step a p (sq a p) := by
  intro a ha p hp
  obtain ⟨hcheck,heq⟩ := h ⟨a,ha⟩ ⟨p,hp⟩
  rw [← heq]
  exact explicitLoop_sound _ (fun w hw => of_decide_eq_true (List.all_eq_true.mp hcheck w hw))
    0 (by simp [SquareBucketSound])

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem squareRows81 : ∀ a < 81, ∀ p < 2, SquareBucketSound 81 a p (squareInput81 a p) :=
  cacheSquares_sound (step := 81) (ws := squareKeys81) (by unfold cacheSquares; decide +kernel)

theorem squareRows231 :
    ∀ a < 231, ∀ p < 2, SquareBucketSound 231 a p (squareInput231 a p) :=
  cacheSquares_sound (step := 231) (ws := squareKeys231) (by unfold cacheSquares; decide +kernel)

end A271775MultiplicityBits
