import MultiplicityCones

namespace A271775.Geometry.Multiplicity

set_option maxHeartbeats 0
set_option maxRecDepth 32000

abbrev Choice := Mat × ℤ × ℤ
abbrev FreePiece := Tri × Choice
abbrev ModularPiece := Tri × List Choice

private def freePiecesPiece0 : FreePiece := (((2,0,0),(2,1,1),(2,1,0)),(((7,4,4),(4,1,-8),(4,-8,1)),1,-1))
private def freePiecesPiece1 : FreePiece := (((2,2,0),(2,1,0),(2,2,1)),(((7,4,-4),(4,1,8),(4,-8,-1)),1,1))
private def freePiecesPiece2 : FreePiece := (((2,2,2),(2,2,1),(2,1,1)),(((1,4,8),(4,7,-4),(8,-4,1)),1,-1))
private def freePiecesPiece3 : FreePiece := (((2,2,1),(2,1,1),(2,1,0)),(((7,4,4),(4,1,-8),(4,-8,1)),1,-1))
private def freePiecesPiece4 : FreePiece := (((0,2,0),(1,2,1),(1,2,0)),(((1,-8,-4),(8,-1,4),(4,4,-7)),-1,-1))
private def freePiecesPiece5 : FreePiece := (((2,2,0),(1,2,0),(2,2,1)),(((1,-8,-4),(8,-1,4),(4,4,-7)),-1,-1))
private def freePiecesPiece6 : FreePiece := (((2,2,2),(2,2,1),(1,2,1)),(((1,8,4),(8,1,-4),(4,-4,7)),1,-1))
private def freePiecesPiece7 : FreePiece := (((2,2,1),(1,2,1),(1,2,0)),(((1,-8,-4),(8,-1,4),(4,4,-7)),-1,-1))
private def freePiecesPiece8 : FreePiece := (((0,1,0),(0,1,1),(1,1,1)),(((1,8,4),(8,1,-4),(4,-4,7)),1,-1))

def freePieces : List FreePiece := [freePiecesPiece0,freePiecesPiece1,freePiecesPiece2,freePiecesPiece3,freePiecesPiece4,freePiecesPiece5,freePiecesPiece6,freePiecesPiece7,freePiecesPiece8]

theorem cone_freePieces (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ t ∈ freePieces, Cone t.1 (a,b,c) := by
  by_cases hab : b ≤ a
  ·
    by_cases h0_0 : 0 ≤ ((1)*a+(-2)*b)
    ·
      refine ⟨freePiecesPiece0,by decide +kernel,((1)*a+(-2)*b),((2)*c),((2)*b+(-2)*c),2,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [freePiecesPiece0,scale,mix] <;> ring
    by_cases h0_1 : 0 ≤ ((-1)*a+(2)*b+(-2)*c)
    ·
      refine ⟨freePiecesPiece1,by decide +kernel,((-1)*a+(2)*b+(-2)*c),((2)*a+(-2)*b),((2)*c),2,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [freePiecesPiece1,scale,mix] <;> ring
    by_cases h0_2 : 0 ≤ ((-1)*a+(2)*c)
    ·
      refine ⟨freePiecesPiece2,by decide +kernel,((-1)*a+(2)*c),((2)*b+(-2)*c),((2)*a+(-2)*b),2,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [freePiecesPiece2,scale,mix] <;> ring
    refine ⟨freePiecesPiece3,by decide +kernel,((-1)*a+(2)*b),((1)*a+(-2)*b+(2)*c),((1)*a+(-2)*c),2,by omega,by omega,by omega,by decide,?_⟩
    ext <;> dsimp [freePiecesPiece3,scale,mix] <;> ring
  · by_cases hac : c ≤ a
    ·
      by_cases h0_0 : 0 ≤ ((-2)*a+(1)*b)
      ·
        refine ⟨freePiecesPiece4,by decide +kernel,((-2)*a+(1)*b),((2)*c),((2)*a+(-2)*c),2,by omega,by omega,by omega,by decide,?_⟩
        ext <;> dsimp [freePiecesPiece4,scale,mix] <;> ring
      by_cases h0_1 : 0 ≤ ((2)*a+(-1)*b+(-2)*c)
      ·
        refine ⟨freePiecesPiece5,by decide +kernel,((2)*a+(-1)*b+(-2)*c),((-2)*a+(2)*b),((2)*c),2,by omega,by omega,by omega,by decide,?_⟩
        ext <;> dsimp [freePiecesPiece5,scale,mix] <;> ring
      by_cases h0_2 : 0 ≤ ((-1)*b+(2)*c)
      ·
        refine ⟨freePiecesPiece6,by decide +kernel,((-1)*b+(2)*c),((2)*a+(-2)*c),((-2)*a+(2)*b),2,by omega,by omega,by omega,by decide,?_⟩
        ext <;> dsimp [freePiecesPiece6,scale,mix] <;> ring
      refine ⟨freePiecesPiece7,by decide +kernel,((2)*a+(-1)*b),((-2)*a+(1)*b+(2)*c),((1)*b+(-2)*c),2,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [freePiecesPiece7,scale,mix] <;> ring
    ·
      refine ⟨freePiecesPiece8,by decide +kernel,((1)*b+(-1)*c),((-1)*a+(1)*c),((1)*a),1,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [freePiecesPiece8,scale,mix] <;> ring

private def modularPiecesPiece0 : ModularPiece := (((2,0,0),(2,1,1),(2,1,0)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece1 : ModularPiece := (((4,4,0),(4,4,1),(4,3,0)),[(((2,6,-3),(3,2,6),(6,-3,-2)),1,-1),(((2,6,3),(3,2,-6),(6,-3,2)),1,-1),(((3,6,-2),(2,-3,-6),(6,-2,3)),1,1),(((3,6,2),(2,-3,6),(6,-2,-3)),1,-1),(((6,2,-3),(3,-6,2),(2,3,6)),1,1),(((6,2,3),(3,-6,-2),(2,3,-6)),1,1),(((6,3,-2),(2,-6,-3),(3,-2,6)),1,1),(((6,3,2),(2,-6,3),(3,-2,-6)),1,-1)])
private def modularPiecesPiece2 : ModularPiece := (((4,2,0),(4,3,0),(4,3,1)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece3 : ModularPiece := (((8,8,4),(8,8,3),(8,7,3)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece4 : ModularPiece := (((8,6,2),(8,7,3),(8,7,2)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece5 : ModularPiece := (((16,16,4),(16,16,5),(16,15,4)),[(((2,6,-3),(3,2,6),(6,-3,-2)),1,-1),(((2,6,3),(3,2,-6),(6,-3,2)),1,-1),(((3,6,-2),(2,-3,-6),(6,-2,3)),1,1),(((3,6,2),(2,-3,6),(6,-2,-3)),1,-1),(((6,2,-3),(3,-6,2),(2,3,6)),1,1),(((6,2,3),(3,-6,-2),(2,3,-6)),1,1),(((6,3,-2),(2,-6,-3),(3,-2,6)),1,1),(((6,3,2),(2,-6,3),(3,-2,-6)),1,-1)])
private def modularPiecesPiece6 : ModularPiece := (((16,14,4),(16,15,4),(16,15,5)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece7 : ModularPiece := (((16,16,6),(16,15,5),(16,16,5)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece8 : ModularPiece := (((16,15,5),(16,16,5),(16,15,4)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece9 : ModularPiece := (((8,7,2),(8,8,3),(8,7,3)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece10 : ModularPiece := (((4,3,1),(4,4,1),(4,3,0)),[(((2,6,-3),(3,2,6),(6,-3,-2)),1,-1),(((2,6,3),(3,2,-6),(6,-3,2)),1,-1),(((3,6,-2),(2,-3,-6),(6,-2,3)),1,1),(((3,6,2),(2,-3,6),(6,-2,-3)),1,-1),(((6,2,-3),(3,-6,2),(2,3,6)),1,1),(((6,2,3),(3,-6,-2),(2,3,-6)),1,1),(((6,3,-2),(2,-6,-3),(3,-2,6)),1,1),(((6,3,2),(2,-6,3),(3,-2,-6)),1,-1)])
private def modularPiecesPiece11 : ModularPiece := (((2,2,2),(2,2,1),(2,1,1)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])
private def modularPiecesPiece12 : ModularPiece := (((2,2,1),(2,1,1),(2,1,0)),[(((7,0,0),(0,7,0),(0,0,7)),1,-1)])

def modularPieces : List ModularPiece := [modularPiecesPiece0,modularPiecesPiece1,modularPiecesPiece2,modularPiecesPiece3,modularPiecesPiece4,modularPiecesPiece5,modularPiecesPiece6,modularPiecesPiece7,modularPiecesPiece8,modularPiecesPiece9,modularPiecesPiece10,modularPiecesPiece11,modularPiecesPiece12]

theorem cone_modularPieces (a b c : ℤ) (hc : 0 ≤ c) (hcb : c ≤ b) (hba : b ≤ a) :
    ∃ t ∈ modularPieces, Cone t.1 (a,b,c) := by
  by_cases h0_0 : 0 ≤ ((1)*a+(-2)*b)
  ·
    refine ⟨modularPiecesPiece0,by decide +kernel,((1)*a+(-2)*b),((2)*c),((2)*b+(-2)*c),2,by omega,by omega,by omega,by decide,?_⟩
    ext <;> dsimp [modularPiecesPiece0,scale,mix] <;> ring
  by_cases h0_1 : 0 ≤ ((-1)*a+(2)*b+(-2)*c)
  ·
    by_cases h1_0 : 0 ≤ ((-3)*a+(4)*b+(-4)*c)
    ·
      refine ⟨modularPiecesPiece1,by decide +kernel,((-3)*a+(4)*b+(-4)*c),((4)*c),((4)*a+(-4)*b),4,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [modularPiecesPiece1,scale,mix] <;> ring
    by_cases h1_1 : 0 ≤ ((3)*a+(-4)*b)
    ·
      refine ⟨modularPiecesPiece2,by decide +kernel,((3)*a+(-4)*b),((-2)*a+(4)*b+(-4)*c),((4)*c),4,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [modularPiecesPiece2,scale,mix] <;> ring
    by_cases h1_2 : 0 ≤ ((-1)*a+(4)*c)
    ·
      by_cases h2_0 : 0 ≤ ((-3)*a+(8)*c)
      ·
        refine ⟨modularPiecesPiece3,by decide +kernel,((-3)*a+(8)*c),((-4)*a+(8)*b+(-8)*c),((8)*a+(-8)*b),8,by omega,by omega,by omega,by decide,?_⟩
        ext <;> dsimp [modularPiecesPiece3,scale,mix] <;> ring
      by_cases h2_1 : 0 ≤ ((7)*a+(-8)*b)
      ·
        refine ⟨modularPiecesPiece4,by decide +kernel,((7)*a+(-8)*b),((-2)*a+(8)*c),((-4)*a+(8)*b+(-8)*c),8,by omega,by omega,by omega,by decide,?_⟩
        ext <;> dsimp [modularPiecesPiece4,scale,mix] <;> ring
      by_cases h2_2 : 0 ≤ ((-5)*a+(8)*b+(-8)*c)
      ·
        by_cases h3_0 : 0 ≤ ((-11)*a+(16)*b+(-16)*c)
        ·
          refine ⟨modularPiecesPiece5,by decide +kernel,((-11)*a+(16)*b+(-16)*c),((-4)*a+(16)*c),((16)*a+(-16)*b),16,by omega,by omega,by omega,by decide,?_⟩
          ext <;> dsimp [modularPiecesPiece5,scale,mix] <;> ring
        by_cases h3_1 : 0 ≤ ((15)*a+(-16)*b)
        ·
          refine ⟨modularPiecesPiece6,by decide +kernel,((15)*a+(-16)*b),((-10)*a+(16)*b+(-16)*c),((-4)*a+(16)*c),16,by omega,by omega,by omega,by decide,?_⟩
          ext <;> dsimp [modularPiecesPiece6,scale,mix] <;> ring
        by_cases h3_2 : 0 ≤ ((-5)*a+(16)*c)
        ·
          refine ⟨modularPiecesPiece7,by decide +kernel,((-5)*a+(16)*c),((16)*a+(-16)*b),((-10)*a+(16)*b+(-16)*c),16,by omega,by omega,by omega,by decide,?_⟩
          ext <;> dsimp [modularPiecesPiece7,scale,mix] <;> ring
        refine ⟨modularPiecesPiece8,by decide +kernel,((11)*a+(-16)*b+(16)*c),((-15)*a+(16)*b),((5)*a+(-16)*c),16,by omega,by omega,by omega,by decide,?_⟩
        ext <;> dsimp [modularPiecesPiece8,scale,mix] <;> ring
      refine ⟨modularPiecesPiece9,by decide +kernel,((3)*a+(-8)*c),((-7)*a+(8)*b),((5)*a+(-8)*b+(8)*c),8,by omega,by omega,by omega,by decide,?_⟩
      ext <;> dsimp [modularPiecesPiece9,scale,mix] <;> ring
    refine ⟨modularPiecesPiece10,by decide +kernel,((3)*a+(-4)*b+(4)*c),((-3)*a+(4)*b),((1)*a+(-4)*c),4,by omega,by omega,by omega,by decide,?_⟩
    ext <;> dsimp [modularPiecesPiece10,scale,mix] <;> ring
  by_cases h0_2 : 0 ≤ ((-1)*a+(2)*c)
  ·
    refine ⟨modularPiecesPiece11,by decide +kernel,((-1)*a+(2)*c),((2)*b+(-2)*c),((2)*a+(-2)*b),2,by omega,by omega,by omega,by decide,?_⟩
    ext <;> dsimp [modularPiecesPiece11,scale,mix] <;> ring
  refine ⟨modularPiecesPiece12,by decide +kernel,((-1)*a+(2)*b),((1)*a+(-2)*b+(2)*c),((1)*a+(-2)*c),2,by omega,by omega,by omega,by decide,?_⟩
  ext <;> dsimp [modularPiecesPiece12,scale,mix] <;> ring

end A271775.Geometry.Multiplicity
