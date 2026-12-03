import Geometry

namespace A271775.Geometry.Multiplicity

def Gram (q : ℤ) (m : Mat) : Prop :=
  norm (col1 m)=q^2 ∧ norm (col2 m)=q^2 ∧ norm (col3 m)=q^2 ∧
  dot (col1 m) (col2 m)=0 ∧ dot (col1 m) (col3 m)=0 ∧ dot (col2 m) (col3 m)=0

instance (q m) : Decidable (Gram q m) := by unfold Gram; infer_instance

theorem gram_norm {q m} (h : Gram q m) (v : Vec) : norm (act m v) = q^2 * norm v := by
  rcases h with ⟨h1,h2,h3,h4,h5,h6⟩
  calc
    norm (act m v) = norm (col1 m)*v.1^2 + norm (col2 m)*v.2.1^2 + norm (col3 m)*v.2.2^2
        + 2*dot (col1 m) (col2 m)*v.1*v.2.1 + 2*dot (col1 m) (col3 m)*v.1*v.2.2
        + 2*dot (col2 m) (col3 m)*v.2.1*v.2.2 := by simp [col1,col2,col3,act,norm,dot]; ring
    _ = _ := by rw [h1,h2,h3,h4,h5,h6]; unfold norm dot; ring

def pairBound (q : ℤ) (r u v : Vec) : Prop := q^2*dot u v ≤ dot r u*dot r v

instance (q r u v) : Decidable (pairBound q r u v) := by unfold pairBound; infer_instance

/-- Comparisons of the diagonal and off-diagonal terms of the squared norm
    after expressing a vector as a positive combination of the vertices. -/
def QuadraticLine (q : ℤ) (r : Vec) (t : Tri) : Prop :=
  Three r t ∧
  pairBound q r t.1 t.1 ∧ pairBound q r t.2.1 t.2.1 ∧ pairBound q r t.2.2 t.2.2 ∧
  pairBound q r t.1 t.2.1 ∧ pairBound q r t.1 t.2.2 ∧ pairBound q r t.2.1 t.2.2

instance (q r t) : Decidable (QuadraticLine q r t) := by unfold QuadraticLine; infer_instance

theorem quadraticLine_sound {q r t v} (hc : Cone t v) (h : QuadraticLine q r t) :
    0 ≤ dot r v ∧ q^2*norm v ≤ (dot r v)^2 := by
  obtain ⟨hp,h11,h22,h33,h12,h13,h23⟩ := h
  refine ⟨cone_nonneg hc r hp.1 hp.2.1 hp.2.2,?_⟩
  obtain ⟨x,y,z,k,hx,hy,hz,hk,eqn⟩ := hc
  have hmix : q^2 * norm (mix x y z t) ≤ (dot r (mix x y z t))^2 := by
    calc
      _ = x^2*(q^2*dot t.1 t.1) + y^2*(q^2*dot t.2.1 t.2.1) + z^2*(q^2*dot t.2.2 t.2.2)
        + (2*x*y)*(q^2*dot t.1 t.2.1) + (2*x*z)*(q^2*dot t.1 t.2.2)
        + (2*y*z)*(q^2*dot t.2.1 t.2.2) := by simp [norm,dot,mix]; ring
      _ ≤ x^2*(dot r t.1*dot r t.1) + y^2*(dot r t.2.1*dot r t.2.1) + z^2*(dot r t.2.2*dot r t.2.2)
        + (2*x*y)*(dot r t.1*dot r t.2.1) + (2*x*z)*(dot r t.1*dot r t.2.2)
        + (2*y*z)*(dot r t.2.1*dot r t.2.2) := by
          unfold pairBound at h11 h22 h33 h12 h13 h23
          have i11 := mul_le_mul_of_nonneg_left h11 (sq_nonneg x)
          have i22 := mul_le_mul_of_nonneg_left h22 (sq_nonneg y)
          have i33 := mul_le_mul_of_nonneg_left h33 (sq_nonneg z)
          have i12 := mul_le_mul_of_nonneg_left h12 (show 0 ≤ 2*x*y by positivity)
          have i13 := mul_le_mul_of_nonneg_left h13 (show 0 ≤ 2*x*z by positivity)
          have i23 := mul_le_mul_of_nonneg_left h23 (show 0 ≤ 2*y*z by positivity)
          linarith only [i11,i22,i33,i12,i13,i23]
      _ = _ := by simp [dot,mix]; ring
  rw [← eqn] at hmix
  have hn : q^2 * norm (scale k v) = k^2*(q^2*norm v) := by simp [norm,dot,scale]; ring
  have hd : (dot r (scale k v))^2 = k^2*(dot r v)^2 := by simp [dot,scale]; ring
  rw [hn,hd] at hmix
  exact le_of_mul_le_mul_left hmix (by positivity)

def marginRow (K : ℤ) (m : Mat) (s u e : ℤ) : Vec :=
  let ((a,b,c),(d,f,g),(h,i,j)) := m
  (K*(s*a+e*(d+u*h)), K*(s*b+e*(f+u*i)), K*(s*c+e*(g+u*j)))

def QuadraticCover (q K : ℤ) (m : Mat) (t : Tri) (s u : ℤ) : Prop :=
  (s=1 ∨ s= -1) ∧ (u=1 ∨ u= -1) ∧
  QuadraticLine q (marginRow K m s u 1) t ∧ QuadraticLine q (marginRow K m s u (-1)) t

instance (q K m t s u) : Decidable (QuadraticCover q K m t s u) := by
  unfold QuadraticCover
  infer_instance

private theorem signed_margin {w : Vec} {s u h : ℤ}
    (hs : s=1 ∨ s= -1) (hu : u=1 ∨ u= -1)
    (hp : h ≤ s*w.1+(w.2.1+u*w.2.2)) (hm : h ≤ s*w.1-(w.2.1+u*w.2.2)) :
    h ≤ margin w := by
  rcases w with ⟨x,y,z⟩
  dsimp [margin] at hp hm ⊢
  rcases le_total 0 (|y|-|z|) with hdiff|hdiff <;>
    first | rw [abs_of_nonneg hdiff] | rw [abs_of_nonpos hdiff]
  all_goals rcases hs with rfl|rfl <;> rcases hu with rfl|rfl <;>
    rcases le_total 0 x with hx|hx <;> rcases le_total 0 y with hy|hy <;>
    rcases le_total 0 z with hz|hz <;> simp_all [abs_of_nonneg,abs_of_nonpos] <;> omega

theorem quadraticCover_sound {q K m t v s u} (hK : 0 < K) (hc : Cone t v)
    (h : QuadraticCover q K m t s u) :
    0 ≤ margin (act m v) ∧ q^2 * norm v ≤ (K * margin (act m v))^2 := by
  obtain ⟨hs,hu,hp,hm⟩ := h
  let w := act m v
  let plus := s*w.1+(w.2.1+u*w.2.2)
  let minus := s*w.1-(w.2.1+u*w.2.2)
  let low := min plus minus
  have Hplus : dot (marginRow K m s u 1) v = K*plus := by
    dsimp [marginRow,dot,plus,w,act]; ring
  have Hminus : dot (marginRow K m s u (-1)) v = K*minus := by
    dsimp [marginRow,dot,minus,w,act]; ring
  have hlow : 0 ≤ K*low ∧ q^2*norm v ≤ (K*low)^2 := by
    rcases le_total plus minus with hh|hh
    · have h' := quadraticLine_sound hc hp
      rw [Hplus] at h'
      simpa only [low,min_eq_left hh] using h'
    · have h' := quadraticLine_sound hc hm
      rw [Hminus] at h'
      simpa only [low,min_eq_right hh] using h'
  have hle : low ≤ margin w :=
    signed_margin hs hu (min_le_left plus minus) (min_le_right plus minus)
  have hmul := mul_le_mul_of_nonneg_left hle hK.le
  have hpos : 0 ≤ margin w := by
    by_contra! hh
    have hn := mul_neg_of_pos_of_neg hK hh
    linarith only [hlow.1,hmul,hn]
  refine ⟨hpos,hlow.2.trans ?_⟩
  exact (sq_le_sq₀ hlow.1 (hlow.1.trans hmul)).2 hmul

end A271775.Geometry.Multiplicity
