module

public import StepProfile
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-!
The signed profile is due to @CubeJerry and @eoin-or. The rational profile has
continuous area 579/1904. We use cellwise lower bounds and positive height
gaps. The resulting finite family has certified prime-grid density 3801/12500.
The geometry and integer transfer use CubeJerry's pinned round2 sources,
including the transfer adapted from 555tery.
-/
@[expose] public section
namespace Erdos142WaveSix
open Erdos142BlockCertificate
noncomputable section

def L (i : ℕ) : ℤ := 138*i
def W (i : ℕ) : ℤ := min (731136+100*(i:ℤ)) (6823936-138*((i:ℤ)+1))
def U (i : ℕ) : ℤ := 6823936-276*((i:ℤ)+1)
def P (i : ℕ) : ℤ := min (U i) (731136+200*(i:ℤ))
def V (i : ℕ) : ℤ := min (5361664-200*((i:ℤ)+1)) (3046400+38*(i:ℤ))
def M (i : ℕ) : ℤ := min (V i) (1584128+276*(i:ℤ))

def widths : Widths where
  L i := (L i : ℚ)/6823936
  W i := (W i : ℚ)/6823936
  U i := (U i : ℚ)/6823936
  P i := (P i : ℚ)/6823936
  V i := (V i : ℚ)/6823936
  M i := (M i : ℚ)/6823936

lemma low_nums (i : ℕ) (hi : i < 30464) :
    0 ≤ L i ∧ 0 ≤ W i ∧ L i+W i ≤ 6823936 := by
  unfold L W
  omega

lemma high_nums (i : ℕ) (hi : i < 25599) :
    (-6823936 ≤ P i ∧ P i ≤ 6823936) ∧ (-6823936 ≤ U i ∧ U i ≤ 6823936) ∧
    (-6823936 ≤ V i ∧ V i ≤ 6823936) ∧ (-6823936 ≤ M i ∧ M i ≤ 6823936) ∧
    (0 < P i+V i ∧ 0 < M i+U i) ∧
    (P i+U i+2*V i ≤ 13647872 ∧ P i+U i+2*M i ≤ 13647872) := by
  unfold P U M V
  omega

private lemma ll_nums (i j t : ℕ) (ht : i+j ≤ 2*t+1) (ht' : 2*t ≤ i+j+1) :
    L i+L j+P t ≤ 6823936 ∧ L i+L j+U t ≤ 6823936 ∧
    W i+W j+V t ≤ 6823936 ∧ W i+W j+M t ≤ 6823936 := by
  unfold L W P U M V
  omega

private lemma lh_nums (i j t : ℕ) (ht : i+j+30464 ≤ 2*t+1) (ht' : 2*t ≤ i+j+30465) :
    P j+2*W i+2*V t ≤ 6823936 ∧ P j+2*W i+2*M t ≤ 6823936 ∧
    M j+2*L i+2*U t ≤ 6823936 ∧ M j+2*L i+2*P t ≤ 6823936 := by
  unfold L W P U M V
  omega

private lemma lower_cap (x : ℤ) (hx : -6823936 ≤ x) : (-1:ℚ) ≤ (x:ℚ)/6823936 := by
  have h : (-6823936:ℚ) ≤ x := by exact_mod_cast hx
  linarith
private lemma upper_cap (x : ℤ) (hx : x ≤ 6823936) : (x:ℚ)/6823936 ≤ 1 := by
  have h : (x:ℚ) ≤ 6823936 := by exact_mod_cast hx
  linarith
private lemma ll_cap (x y z : ℤ) (hx : x+y+z ≤ 6823936) :
    (x:ℚ)/6823936+(y:ℚ)/6823936+(z:ℚ)/6823936 ≤ 1 := by
  have h : (x:ℚ)+y+z ≤ 6823936 := by exact_mod_cast hx
  linarith
private lemma lh_cap (x y z : ℤ) (hx : x+2*y+2*z ≤ 6823936) :
    (x:ℚ)/6823936+2*((y:ℚ)/6823936)+2*((z:ℚ)/6823936) ≤ 1 := by
  have h : (x:ℚ)+2*y+2*z ≤ 6823936 := by exact_mod_cast hx
  linarith
lemma validWidths : Valid 15232 25599 widths := by
  constructor
  · intro i
    obtain ⟨a,b,c⟩ := low_nums i i.isLt
    have a' : (0:ℚ) ≤ L i := by exact_mod_cast a
    have b' : (0:ℚ) ≤ W i := by exact_mod_cast b
    have c' : (L i:ℚ)+W i≤6823936 := by exact_mod_cast c
    dsimp [widths]
    exact ⟨by linarith,by linarith,by linarith⟩
  · intro i
    obtain ⟨⟨a,b⟩,⟨c,d⟩,⟨e,f⟩,⟨g,h⟩,_⟩ := high_nums i i.isLt
    exact ⟨lower_cap _ a,upper_cap _ b,lower_cap _ c,upper_cap _ d,lower_cap _ e,
      upper_cap _ f,lower_cap _ g,upper_cap _ h⟩
  · intro i
    have h := (high_nums i i.isLt).2.2.2.2.2.1
    dsimp [widths]
    field_simp
    exact_mod_cast h
  · intro i
    have h := (high_nums i i.isLt).2.2.2.2.2.2
    dsimp [widths]
    field_simp
    exact_mod_cast h
  · intro i j b
    dsimp only
    intro _
    have hb := b.isLt
    obtain ⟨a,c,d,e⟩ := ll_nums i j ((i.val+j.val+b.val)/2) (by omega) (by omega)
    exact ⟨ll_cap _ _ _ a,ll_cap _ _ _ c,ll_cap _ _ _ d,ll_cap _ _ _ e⟩
  · intro i j b
    dsimp only
    intro _
    have hb := b.isLt
    obtain ⟨a,c,d,e⟩ := lh_nums i j ((i.val+j.val+30464+b.val)/2) (by omega) (by omega)
    exact ⟨lh_cap _ _ _ a,lh_cap _ _ _ c,lh_cap _ _ _ d,lh_cap _ _ _ e⟩

def signedGeometry : Geometry := profileGeometry (d := 15232) (K := 25599) widths validWidths (by decide) (by decide)
  (1/30464000000) (by norm_num) (by norm_num)

theorem separation_pos : 0 < signedGeometry.separation := signedGeometry.separation_pos

abbrev heightCoeff : ℝ := 5568331776000000000002

theorem potential_bounds {s a u : ℝ} (h : signedGeometry.mem s a u) :
    0 ≤ layerPotential heightCoeff s u ∧ layerPotential heightCoeff s u ≤ heightCoeff+1 :=
  layerPotential_bounds signedGeometry (by norm_num) h

theorem potential_gap {sx sy sz ax ay az ux uy uz : ℝ} {j k : ℤ}
    (hx : signedGeometry.mem sx ax ux) (hy : signedGeometry.mem sy ay uy)
    (hz : signedGeometry.mem sz az uz) (hs : 2*sy=sx+sz+(k:ℝ))
    (ha : ax+az-2*ay=(j:ℝ)) :
    (sx-sz)^2+(ax-az)^2 ≤ layerPotential heightCoeff sx ux+
      layerPotential heightCoeff sz uz-2*layerPotential heightCoeff sy uy :=
  geometry_potential_gap signedGeometry (by norm_num)
    (by change 6 ≤ (heightCoeff-2)*(1/30464000000:ℝ)^2; norm_num) hx hy hz hs ha

def lowerCols (i : ℕ) := (2*(L i+W i)).toNat
def posCols (i : ℕ) := (P i+V i).toNat
def negCols (i : ℕ) := (M i+U i).toNat

abbrev LowerIndex := Σ i : Fin 30464, Fin 999998 × Fin (lowerCols i)
abbrev PositiveIndex := Σ i : Fin 25599, Fin 999998 × Fin (posCols i)
abbrev NegativeIndex := Σ i : Fin 25599, Fin 999998 × Fin (negCols i)
abbrev CellIndex := LowerIndex ⊕ PositiveIndex ⊕ NegativeIndex


end
end Erdos142WaveSix
