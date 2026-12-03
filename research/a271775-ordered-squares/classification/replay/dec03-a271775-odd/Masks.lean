import Geometry

namespace A271775.Geometry

def bits {α : Type} : List α → (α → Bool) → Nat
  | [], _ => 0
  | x::xs, f => (bits xs f <<< 1) ||| (if f x then 1 else 0)

theorem bits_sound {α : Type} {xs : List α} {f : α → Bool} {i : Nat}
    (h : (bits xs f).testBit i = true) : ∃ x, xs[i]? = some x ∧ f x := by
  induction xs generalizing i with
  | nil => simp [bits] at h
  | cons x xs ih =>
    cases i with
    | zero =>
      refine ⟨x,by simp,?_⟩
      cases hx : f x <;> simp_all [bits]
    | succ i =>
      have hh : (bits xs f).testBit i = true := by
        cases hx : f x <;> simpa [bits,hx,Nat.testBit_one_eq_true_iff_self_eq_zero] using h
      obtain ⟨y,hy,hfy⟩ := ih hh
      exact ⟨y,by simpa using hy,hfy⟩

def localBits (ms : List Mat) (p : ℤ) (v : Vec) : Nat := bits ms (fun m => decide (legal p m v))
def splitAt (p : ℕ) (n : ℤ) : Bool :=
  (List.range p).any fun x => x != 0 && (n+(x:ℤ)^2) % (p:ℤ) == 0
def dirOK (ms : List Mat) (q : ℤ) (tri : Tri) (mask : ℕ) : Bool :=
  (List.range mask.log2.succ).all fun i =>
    !mask.testBit i || (ms[i]?.any fun m => decide (covers q m tri))

theorem dirOK_sound {ms q tri mask i} (h : dirOK ms q tri mask = true)
    (hi : mask.testBit i = true) : ∃ m, ms[i]? = some m ∧ covers q m tri := by
  have lt : i < mask.log2.succ := by
    by_contra! hn
    have bad := Nat.testBit_lt_two_pow (show mask < 2^i by
      calc mask < 2^(mask.log2+1) := Nat.lt_log2_self
           _ ≤ 2^i := Nat.pow_le_pow_right (by decide) hn)
    simp_all
  have hg := List.all_eq_true.mp h i (List.mem_range.mpr lt)
  simp only [hi,Bool.not_true,Bool.false_or] at hg
  rcases hm : ms[i]? with _|m <;> simp_all

def cross (ma mb mc : List Nat) (ang : Nat) : Bool :=
  ma.all fun x => mb.all fun y => mc.all fun z => ((x &&& y &&& z &&& ang) != 0)
theorem cross_sound {ma mb mc ang x y z} (h : cross ma mb mc ang = true)
    (hx : x ∈ ma) (hy : y ∈ mb) (hz : z ∈ mc) :
    ∃ i, (x.testBit i ∧ y.testBit i ∧ z.testBit i ∧ ang.testBit i) := by
  have hh := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h x hx) y hy) z hz
  obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero (show x &&& y &&& z &&& ang ≠ 0 by simpa using hh)
  refine ⟨i,?_⟩
  simpa only [Nat.testBit_and, Bool.and_eq_true, and_assoc] using hi

theorem split_red (p : ℕ) (v : Vec) :
    splitAt p (norm (red p v)) = splitAt p (norm v) := by
  unfold splitAt
  congr 1
  funext x
  have h : (norm (red p v)+(x:ℤ)^2) % p = (norm v+(x:ℤ)^2) % p :=
    (show norm (red p v) ≡ norm v [ZMOD (p:ℤ)] from norm_red _ _).add_right _
  simp only [h]

end A271775.Geometry
