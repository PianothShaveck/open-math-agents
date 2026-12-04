import Mathlib

namespace A271775.Geometry

abbrev Vec := ℤ × ℤ × ℤ
abbrev Mat := Vec × Vec × Vec
abbrev Tri := Vec × Vec × Vec
def dot (u v : Vec) : ℤ := u.1*v.1+u.2.1*v.2.1+u.2.2*v.2.2
def norm (v : Vec) : ℤ := dot v v
def act (m : Mat) (v : Vec) : Vec := (dot m.1 v, dot m.2.1 v, dot m.2.2 v)
def margin (v : Vec) : ℤ := |v.1| - abs (|v.2.1| - |v.2.2|)
def height (v : Vec) : ℤ := max v.1 v.2.1
def col1 (m : Mat) : Vec := (m.1.1,m.2.1.1,m.2.2.1)
def col2 (m : Mat) : Vec := (m.1.2.1,m.2.1.2.1,m.2.2.2.1)
def col3 (m : Mat) : Vec := (m.1.2.2,m.2.1.2.2,m.2.2.2.2)
def regular (q : ℤ) (m : Mat) : Prop :=
  norm (col1 m)=q^2 ∧ norm (col2 m)=q^2 ∧ norm (col3 m)=q^2 ∧
  dot (col1 m) (col2 m)=0 ∧ dot (col1 m) (col3 m)=0 ∧ dot (col2 m) (col3 m)=0 ∧
  m.1.1%2=1 ∧ m.1.2.1%2=0 ∧ m.1.2.2%2=0 ∧
  m.2.1.1%2=0 ∧ m.2.1.2.1%2=1 ∧ m.2.1.2.2%2=0 ∧
  m.2.2.1%2=0 ∧ m.2.2.2.1%2=0 ∧ m.2.2.2.2%2=1
instance (q) (m) : Decidable (regular q m) := by unfold regular; infer_instance
def legal (p : ℤ) (m : Mat) (v : Vec) : Prop :=
  (act m v).1 % p=0 ∧ (act m v).2.1 % p=0 ∧ (act m v).2.2 % p=0
instance (p m v) : Decidable (legal p m v) := by unfold legal; infer_instance
theorem regular_norm {q m} (h : regular q m) (v : Vec) : norm (act m v) = q^2 * norm v := by
  rcases h with ⟨h1,h2,h3,h4,h5,h6,_⟩
  calc
    norm (act m v) = norm (col1 m)*v.1^2 + norm (col2 m)*v.2.1^2 + norm (col3 m)*v.2.2^2
        + 2*dot (col1 m) (col2 m)*v.1*v.2.1 + 2*dot (col1 m) (col3 m)*v.1*v.2.2
        + 2*dot (col2 m) (col3 m)*v.2.1*v.2.2 := by simp [col1,col2,col3,act,norm,dot]; ring
    _ = _ := by rw [h1,h2,h3,h4,h5,h6]; unfold norm dot; ring

private theorem dot_mod (r v : Vec) (p : ℤ) :
    dot r v % p = (r.1%p*(v.1%p)+r.2.1%p*(v.2.1%p)+r.2.2%p*(v.2.2%p))%p := by
  have this (x : ℤ) : x ≡ x%p [ZMOD p] := (Int.mod_modEq _ _).symm
  exact (((this _).mul (this _)).add ((this _).mul (this _))).add ((this _).mul (this _))

theorem regular_parity {q m} (h : regular q m) (v : Vec) :
    (act m v).1%2=v.1%2 ∧ (act m v).2.1%2=v.2.1%2 ∧ (act m v).2.2%2=v.2.2%2 := by
  rcases h with ⟨_,_,_,_,_,_,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
  simp [act,dot_mod _ _ 2,h1,h2,h3,h4,h5,h6,h7,h8,h9]

def red (p : ℤ) (v : Vec) : Vec := (v.1%p,v.2.1%p,v.2.2%p)
theorem legal_red {p m v} : legal p m (red p v) ↔ legal p m v := by
  have eqr (r : Vec) : dot r (red p v)%p = dot r v%p := by
    rw [dot_mod r (red p v),dot_mod r v]; simp [red]
  simp only [legal,act,eqr]

theorem norm_red (p : ℤ) (v : Vec) : norm (red p v)%p = norm v%p := by
  rw [norm,dot_mod,show norm v=dot v v from rfl, dot_mod v v]; simp [red]

def mix (x y z : ℤ) (t : Tri) : Vec :=
  (x*t.1.1+y*t.2.1.1+z*t.2.2.1,x*t.1.2.1+y*t.2.1.2.1+z*t.2.2.2.1,
   x*t.1.2.2+y*t.2.1.2.2+z*t.2.2.2.2)
def scale (k : ℤ) (v : Vec) : Vec := (k*v.1,k*v.2.1,k*v.2.2)
def Cone (t : Tri) (v : Vec) : Prop := ∃ x y z k : ℤ,
  0≤x ∧ 0≤y ∧ 0≤z ∧ 0<k ∧ scale k v = mix x y z t

theorem cone_nonneg {t v} (h : Cone t v) (r : Vec)
    (h1 : 0≤dot r t.1) (h2 : 0≤dot r t.2.1) (h3 : 0≤dot r t.2.2) : 0≤dot r v := by
  obtain ⟨x,y,z,k,hx,hy,hz,hk,eqn⟩ := h
  have hh : k*dot r v = x*dot r t.1+y*dot r t.2.1+z*dot r t.2.2 := by
    calc
      k*dot r v = dot r (scale k v) := by dsimp [dot,scale]; ring
      _ = dot r (mix x y z t) := by rw [eqn]
      _ = _ := by dsimp [dot,mix]; ring
  by_contra! hneg
  have := mul_neg_of_pos_of_neg hk hneg
  linarith only [this,hh,mul_nonneg hx h1,mul_nonneg hy h2,mul_nonneg hz h3]

def Three (r : Vec) (t : Tri) : Prop := 0 ≤ dot r t.1 ∧ 0 ≤ dot r t.2.1 ∧ 0 ≤ dot r t.2.2
instance (r t) : Decidable (Three r t) := by unfold Three; infer_instance
def lin (q : ℤ) (m : Mat) (s u e : ℤ) (first : Bool) : Vec :=
  (5*(s*m.1.1+e*(m.2.1.1+u*m.2.2.1))-(if first then q else 0),
   5*(s*m.1.2.1+e*(m.2.1.2.1+u*m.2.2.2.1))-(if first then 0 else q),
   5*(s*m.1.2.2+e*(m.2.1.2.2+u*m.2.2.2.2)))
def Signed (q : ℤ) (m : Mat) (t : Tri) (s u : ℤ) : Prop :=
  Three (lin q m s u 1 true) t ∧ Three (lin q m s u (-1) true) t ∧
  Three (lin q m s u 1 false) t ∧ Three (lin q m s u (-1) false) t
instance (q m t s u) : Decidable (Signed q m t s u) := by unfold Signed; infer_instance
def covers (q : ℤ) (m : Mat) (t : Tri) : Prop :=
  Signed q m t 1 1 ∨ Signed q m t 1 (-1) ∨ Signed q m t (-1) 1 ∨ Signed q m t (-1) (-1)
instance (q m t) : Decidable (covers q m t) := by unfold covers; infer_instance

private theorem sign_lower {x y z big : ℤ}
    (s u : ℤ) (hs : s=1 ∨ s= -1) (hu : u=1 ∨ u= -1)
    (hp : big ≤ 5*(s*x+(y+u*z))) (hm : big ≤ 5*(s*x-(y+u*z))) :
    big ≤ 5*(|x|-abs (|y|-|z|)) := by
  rcases le_total 0 (|y|-|z|) with hdiff|hdiff <;>
    first | rw [abs_of_nonneg hdiff] | rw [abs_of_nonpos hdiff]
  all_goals rcases hs with rfl|rfl <;> rcases hu with rfl|rfl <;>
    rcases le_total 0 x with hx|hx <;> rcases le_total 0 y with hy|hy <;>
    rcases le_total 0 z with hz|hz <;> simp_all [abs_of_nonneg,abs_of_nonpos] <;> omega

theorem covers_sound {q m t v} (ht : Cone t v) (h : covers q m t) :
    q*height v ≤ 5*margin (act m v) := by
  have get {r : Vec} (good : Three r t) := cone_nonneg ht r good.1 good.2.1 good.2.2
  obtain ⟨s,u,hs,hu,cert⟩ : ∃ s u : ℤ, (s=1 ∨ s= -1) ∧ (u=1 ∨ u= -1) ∧ Signed q m t s u := by
    rcases h with h|h|h|h
    · exact ⟨1,1,by decide,by decide,h⟩
    · exact ⟨1,-1,by decide,by decide,h⟩
    · exact ⟨-1,1,by decide,by decide,h⟩
    · exact ⟨-1,-1,by decide,by decide,h⟩
  obtain ⟨h1,h2,h3,h4⟩ := cert
  have h1' := get h1
  have h2' := get h2
  have h3' := get h3
  have h4' := get h4
  apply sign_lower (x := (act m v).1) (y := (act m v).2.1) (z := (act m v).2.2) s u hs hu
  all_goals
    dsimp [dot,lin] at h1' h2' h3' h4'
    dsimp [height,act,dot]
    rcases le_total v.1 v.2.1 with h|h
    · rw [max_eq_right h]; linarith only [h3',h4']
    · rw [max_eq_left h]; linarith only [h1',h2']

end A271775.Geometry
