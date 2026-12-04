import Mathlib

namespace OrderedFourSquares

set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
set_option synthInstance.maxSize 1024

/-- The square root of the gap is unique in the natural numbers. -/
@[ext] structure Rep (n : ℕ) where
  x : ℕ
  y : ℕ
  z : ℕ
  w : ℕ
  d : ℕ
  norm_eq : x^2 + y^2 + z^2 + w^2 = n
  gap_eq : x = y + d^2
  zy : z ≤ y
  zw : z ≤ w

def scale {n : ℕ} (a : Rep n) : Rep (16*n) where
  x := 4*a.x
  y := 4*a.y
  z := 4*a.z
  w := 4*a.w
  d := 2*a.d
  norm_eq := by linarith [a.norm_eq]
  gap_eq := by rw [a.gap_eq]; ring
  zy := by have := a.zy; omega
  zw := by have := a.zw; omega

private theorem sq_res (x : ℕ) :
    (x^2 % 8 = 0 ∧ x%2=0) ∨ (x^2 % 8=4 ∧ x%2=0) ∨
    (x^2 % 8=1 ∧ x%2=1) := by
  have hr := Nat.mod_lt x (by decide : 0 < 8)
  have hp : x % 2 = x % 8 % 2 := by omega
  rw [hp, Nat.pow_mod x 2 8]
  generalize x%8 = r at *
  interval_cases r <;> decide

private theorem all_even {x y z w : ℕ}
    (h : (x^2+y^2+z^2+w^2)%8=0) :
    x%2=0 ∧ y%2=0 ∧ z%2=0 ∧ w%2=0 := by
  have hm : (x^2%8+y^2%8+z^2%8+w^2%8)%8=0 := by omega
  rcases sq_res x with hx|hx|hx <;> rcases sq_res y with hy|hy|hy <;>
    rcases sq_res z with hz|hz|hz <;> rcases sq_res w with hw|hw|hw <;>
    omega

private theorem divide_norm {x y z w n : ℕ} (hs : x^2+y^2+z^2+w^2=4*n)
    (hx : x=2*(x/2)) (hy : y=2*(y/2)) (hz : z=2*(z/2)) (hw : w=2*(w/2)) :
    (x/2)^2+(y/2)^2+(z/2)^2+(w/2)^2=n := by
  conv at hs => lhs; rw [hx, hy, hz, hw]
  nlinarith

theorem scale_surjective {n : ℕ} (hn : Even n) : Function.Surjective (@scale n) := by
  obtain ⟨k, hk⟩ := hn
  intro a
  have h8 : (a.x^2+a.y^2+a.z^2+a.w^2)%8=0 := by rw [a.norm_eq]; omega
  obtain ⟨hx,hy,hz,hw⟩ := all_even h8
  have hn' := divide_norm (n := 4*n) (by linarith [a.norm_eq] :
    a.x^2+a.y^2+a.z^2+a.w^2=4*(4*n))
    (by omega) (by omega) (by omega) (by omega)
  obtain ⟨hx',hy',hz',hw'⟩ := all_even (show
    ((a.x/2)^2+(a.y/2)^2+(a.z/2)^2+(a.w/2)^2)%8=0 by rw [hn']; omega)
  have hxr : a.x = 4*(a.x/4) := by omega
  have hyr : a.y = 4*(a.y/4) := by omega
  have hzr : a.z = 4*(a.z/4) := by omega
  have hwr : a.w = 4*(a.w/4) := by omega
  have hd : a.d%2=0 := by
    have hg := a.gap_eq
    rcases sq_res a.d with hd|hd|hd <;> omega
  have hdr : a.d = 2*(a.d/2) := by omega
  refine ⟨⟨a.x/4, a.y/4, a.z/4, a.w/4, a.d/2, ?_, ?_, ?_, ?_⟩, ?_⟩
  · have hs := a.norm_eq
    conv at hs => lhs; rw [hxr, hyr, hzr, hwr]
    nlinarith
  · have hg := a.gap_eq
    conv at hg => lhs; rw [hxr]
    conv at hg => rhs; rw [hyr, hdr]
    nlinarith
  · have := a.zy; omega
  · have := a.zw; omega
  · apply Rep.ext <;> simp only [scale] <;> omega

theorem scale_injective {n : ℕ} : Function.Injective (@scale n) := by
  intro a b h
  apply Rep.ext
  all_goals first
    | exact Nat.eq_of_mul_eq_mul_left (by decide) (congrArg Rep.x h)
    | exact Nat.eq_of_mul_eq_mul_left (by decide) (congrArg Rep.y h)
    | exact Nat.eq_of_mul_eq_mul_left (by decide) (congrArg Rep.z h)
    | exact Nat.eq_of_mul_eq_mul_left (by decide) (congrArg Rep.w h)
    | exact Nat.eq_of_mul_eq_mul_left (by decide) (congrArg Rep.d h)

theorem count_period {n : ℕ} (hn : Even n) : Nat.card (Rep (16*n)) = Nat.card (Rep n) :=
  (Nat.card_congr (Equiv.ofBijective scale ⟨scale_injective, scale_surjective hn⟩)).symm

private def test46 (x y z w d : ℕ) : Bool :=
  !(x^2+y^2+z^2+w^2 == 46 && x == y+d^2 && z ≤ y && z ≤ w) ||
    (x == 5 && y == 4 && z == 1 && w == 2 && d == 1)

private theorem unique46fin : ∀ x y z w : Fin 7, ∀ d : Fin 3,
    test46 x y z w d = true := by decide +kernel

theorem unique46 (a : Rep 46) : a.x=5 ∧ a.y=4 ∧ a.z=1 ∧ a.w=2 ∧ a.d=1 := by
  have hs := a.norm_eq
  have aux {x : ℕ} (h : x^2 ≤ 46) : x < 7 := by
    by_contra! h'; nlinarith [Nat.mul_self_le_mul_self h']
  have hx : a.x < 7 := aux (by omega)
  have hy : a.y < 7 := aux (by omega)
  have hz : a.z < 7 := aux (by omega)
  have hw : a.w < 7 := aux (by omega)
  have hd : a.d < 3 := by
    by_contra! h
    nlinarith [a.gap_eq, Nat.mul_self_le_mul_self h]
  have h := unique46fin ⟨_,hx⟩ ⟨_,hy⟩ ⟨_,hz⟩ ⟨_,hw⟩ ⟨_,hd⟩
  simp [test46, hs, a.gap_eq.symm, a.zy, a.zw] at h
  tauto

def witness46 : Rep 46 := ⟨5,4,1,2,1,by decide,by decide,by decide,by decide⟩

theorem count_46 : Nat.card (Rep 46) = 1 := by
  let _ : Unique (Rep 46) :=
    ⟨⟨witness46⟩, fun a => by
      obtain ⟨hx,hy,hz,hw,hd⟩ := unique46 a
      apply Rep.ext <;> assumption⟩
  exact Nat.card_unique

theorem infinite_missing (k : ℕ) : Nat.card (Rep (16^k*46)) = 1 := by
  induction k with
  | zero => simpa using count_46
  | succ k ih =>
    rw [pow_succ', mul_assoc, count_period]
    · exact ih
    · exact Even.mul_left (by decide : Even 46) _

private def uniqueTest (n x₀ y₀ z₀ w₀ d₀ x y z : ℕ) : Bool :=
  let w := (n - (x^2+y^2+z^2)).sqrt
  let d := (x-y).sqrt
  !(x^2+y^2+z^2+w^2 == n && x == y+d^2 && z ≤ y && z ≤ w) ||
    (x == x₀ && y == y₀ && z == z₀ && w == w₀ && d == d₀)

private theorem bounded_unique {n h : ℕ} (a : Rep n) (b : Rep n) (hn : n < h^2)
    (hc : ∀ x y z : Fin h, uniqueTest n b.x b.y b.z b.w b.d x y z = true) : a = b := by
  have hs := a.norm_eq
  have aux {x : ℕ} (hx : x^2 ≤ n) : x < h := by
    by_contra! h'; nlinarith [Nat.mul_self_le_mul_self h']
  have h' := hc ⟨a.x,aux (by omega)⟩ ⟨a.y,aux (by omega)⟩ ⟨a.z,aux (by omega)⟩
  have hnw : n - (a.x^2+a.y^2+a.z^2) = a.w^2 := by omega
  have hg : a.x-a.y = a.d^2 := by have := a.gap_eq; omega
  simp [uniqueTest, hnw, hg, hs, a.gap_eq.symm, a.zy, a.zw] at h'
  apply Rep.ext <;> tauto

def witness248 : Rep 248 := ⟨12,8,2,6,2,by decide,by decide,by decide,by decide⟩
def witness376 : Rep 376 := ⟨14,10,4,8,2,by decide,by decide,by decide,by decide⟩

theorem count_248 : Nat.card (Rep 248) = 1 := by
  let _ : Unique (Rep 248) := ⟨⟨witness248⟩, fun a =>
    bounded_unique (h:=16) a witness248 (by decide) (by decide +kernel)⟩
  exact Nat.card_unique

theorem count_376 : Nat.card (Rep 376) = 1 := by
  let _ : Unique (Rep 376) := ⟨⟨witness376⟩, fun a =>
    bounded_unique (h:=20) a witness376 (by decide) (by decide +kernel)⟩
  exact Nat.card_unique

theorem all_three_families (k : ℕ) (n : ℕ) (hn : n ∈ [46,248,376]) :
    Nat.card (Rep (16^k*n)) = 1 := by
  have he : Even n := by simp at hn; rcases hn with rfl|rfl|rfl <;> decide
  induction k with
  | zero =>
    simp at hn
    rcases hn with rfl|rfl|rfl <;> simpa using
      (by first | exact count_46 | exact count_248 | exact count_376 :
        Nat.card (Rep _) = 1)
  | succ k ih => rw [pow_succ', mul_assoc, count_period (he.mul_left _)]; exact ih

#print axioms infinite_missing
#print axioms all_three_families
end OrderedFourSquares
