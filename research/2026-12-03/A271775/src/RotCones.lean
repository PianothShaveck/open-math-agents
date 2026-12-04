import RotData
namespace A271775.Geometry
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem cone_angles (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ tm ∈ angles, Cone tm.1 (a,b,c) := by
  by_cases hab : b ≤ a
  ·
    by_cases hh0_0 : 0 ≤ ((1)*a+(-2)*b)
    ·
      refine ⟨(((2,0,0),(2,1,0),(2,1,1)),1329227995784915872903807060280344576), by decide +kernel, ((1)*a+(-2)*b),((2)*b+(-2)*c),((2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    by_cases hh0_1 : 0 ≤ ((-1)*a+(2)*b+(-2)*c)
    ·
      by_cases hh1_0 : 0 ≤ ((-3)*a+(4)*b+(-4)*c)
      ·
        refine ⟨(((4,4,0),(4,4,1),(4,3,0)),1329065711983843706055686099814318336), by decide +kernel, ((-3)*a+(4)*b+(-4)*c),((4)*c),((4)*a+(-4)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_1 : 0 ≤ ((-1)*a+(4)*c)
      ·
        refine ⟨(((4,4,2),(4,3,1),(4,4,1)),1329227995784915872903807060280344576), by decide +kernel, ((-1)*a+(4)*c),((4)*a+(-4)*b),((-2)*a+(4)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_2 : 0 ≤ ((3)*a+(-4)*b)
      ·
        refine ⟨(((4,2,0),(4,3,0),(4,3,1)),1329227995784915872903807060280344576), by decide +kernel, ((3)*a+(-4)*b),((-2)*a+(4)*b+(-4)*c),((4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((4,3,1),(4,3,0),(4,4,1)),1329227995784915872903807060280344576), by decide +kernel, ((3)*a+(-4)*b+(4)*c),((1)*a+(-4)*c),((-3)*a+(4)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    by_cases hh0_2 : 0 ≤ ((-1)*a+(2)*c)
    ·
      refine ⟨(((2,2,2),(2,1,1),(2,2,1)),1329227995784915872903807060280344576), by decide +kernel, ((-1)*a+(2)*c),((2)*a+(-2)*b),((2)*b+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    refine ⟨(((2,2,1),(2,1,1),(2,1,0)),1329227995784915872903807060280344576), by decide +kernel, ((-1)*a+(2)*b),((1)*a+(-2)*b+(2)*c),((1)*a+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
    ext <;> dsimp [scale,mix] <;> ring
  · by_cases hac : c ≤ a
    ·
      by_cases hh0_0 : 0 ≤ ((-2)*a+(1)*b)
      ·
        by_cases hh1_0 : 0 ≤ ((-4)*a+(1)*b)
        ·
          refine ⟨(((0,4,0),(1,4,0),(1,4,1)),7969209665402071429219), by decide +kernel, ((-4)*a+(1)*b),((4)*a+(-4)*c),((4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_1 : 0 ≤ ((4)*a+(-1)*b+(-4)*c)
        ·
          refine ⟨(((2,4,0),(2,4,1),(1,4,0)),7969209665401568112739), by decide +kernel, ((4)*a+(-1)*b+(-4)*c),((4)*c),((-4)*a+(2)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_2 : 0 ≤ ((-1)*b+(4)*c)
        ·
          refine ⟨(((2,4,2),(1,4,1),(2,4,1)),42349800157367941893063939327541803), by decide +kernel, ((-1)*b+(4)*c),((-4)*a+(2)*b),((4)*a+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        refine ⟨(((2,4,1),(1,4,1),(1,4,0)),7969209665402071429219), by decide +kernel, ((4)*a+(-1)*b),((-4)*a+(1)*b+(4)*c),((1)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_1 : 0 ≤ ((2)*a+(-1)*b+(-2)*c)
      ·
        by_cases hh1_0 : 0 ≤ ((4)*a+(-3)*b+(-4)*c)
        ·
          refine ⟨(((4,4,0),(4,4,1),(3,4,0)),743472616975269496061340097220706403), by decide +kernel, ((4)*a+(-3)*b+(-4)*c),((4)*c),((-4)*a+(4)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_1 : 0 ≤ ((-1)*b+(4)*c)
        ·
          refine ⟨(((4,4,2),(3,4,1),(4,4,1)),54681789919376541509996631743270944), by decide +kernel, ((-1)*b+(4)*c),((-4)*a+(4)*b),((4)*a+(-2)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_2 : 0 ≤ ((-4)*a+(3)*b)
        ·
          refine ⟨(((2,4,0),(3,4,0),(3,4,1)),41873118962620658943966004422115433), by decide +kernel, ((-4)*a+(3)*b),((4)*a+(-2)*b+(-4)*c),((4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        refine ⟨(((3,4,1),(3,4,0),(4,4,1)),41873435875270718302656063028068449), by decide +kernel, ((-4)*a+(3)*b+(4)*c),((1)*b+(-4)*c),((4)*a+(-3)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_2 : 0 ≤ ((-1)*b+(2)*c)
      ·
        refine ⟨(((2,2,2),(1,2,1),(2,2,1)),52735626861932814864758653738549768), by decide +kernel, ((-1)*b+(2)*c),((-2)*a+(2)*b),((2)*a+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_0 : 0 ≤ ((4)*a+(-3)*b)
      ·
        refine ⟨(((4,4,2),(3,4,2),(3,4,1)),52085641490109127695731383578792032), by decide +kernel, ((4)*a+(-3)*b),((-4)*a+(2)*b+(4)*c),((2)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_1 : 0 ≤ ((-4)*a+(1)*b+(4)*c)
      ·
        refine ⟨(((2,4,2),(2,4,1),(3,4,2)),52085322101597879232212803476521773), by decide +kernel, ((-4)*a+(1)*b+(4)*c),((2)*b+(-4)*c),((4)*a+(-2)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_2 : 0 ≤ ((1)*b+(-4)*c)
      ·
        refine ⟨(((2,4,0),(3,4,1),(2,4,1)),41873118962620658943966004422115433), by decide +kernel, ((1)*b+(-4)*c),((4)*a+(-2)*b),((-4)*a+(2)*b+(4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((2,4,1),(3,4,1),(3,4,2)),52409840655237416493064489506177385), by decide +kernel, ((-4)*a+(3)*b),((4)*a+(-1)*b+(-4)*c),((-1)*b+(4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    ·
      by_cases hh0_0 : 0 ≤ ((1)*b+(-2)*c)
      ·
        by_cases hh1_0 : 0 ≤ ((1)*b+(-4)*c)
        ·
          refine ⟨(((0,4,0),(0,4,1),(1,4,1)),159084937117231792005155), by decide +kernel, ((1)*b+(-4)*c),((-4)*a+(4)*c),((4)*a), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_1 : 0 ≤ ((-4)*a+(-1)*b+(4)*c)
        ·
          by_cases hh2_0 : 0 ≤ ((-8)*a+(-3)*b+(8)*c)
          ·
            refine ⟨(((0,8,4),(1,8,4),(0,8,3)),164721161196903293618553880), by decide +kernel, ((-8)*a+(-3)*b+(8)*c),((8)*a),((4)*b+(-8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_1 : 0 ≤ ((8)*a+(-1)*b)
          ·
            refine ⟨(((2,8,4),(1,8,3),(1,8,4)),252201579132747776), by decide +kernel, ((8)*a+(-1)*b),((4)*b+(-8)*c),((-8)*a+(-2)*b+(8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_2 : 0 ≤ ((3)*b+(-8)*c)
          ·
            refine ⟨(((0,8,2),(0,8,3),(1,8,3)),252201579132747776), by decide +kernel, ((3)*b+(-8)*c),((-8)*a+(-2)*b+(8)*c),((8)*a), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          refine ⟨(((1,8,3),(0,8,3),(1,8,4)),252201579132747776), by decide +kernel, ((8)*a+(3)*b+(-8)*c),((-8)*a+(1)*b),((-3)*b+(8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_2 : 0 ≤ ((4)*a+(-1)*b)
        ·
          by_cases hh2_0 : 0 ≤ ((8)*a+(-3)*b)
          ·
            refine ⟨(((4,8,4),(3,8,3),(3,8,4)),42349800154156732682465453822574639), by decide +kernel, ((8)*a+(-3)*b),((4)*b+(-8)*c),((-8)*a+(8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_1 : 0 ≤ ((3)*b+(-8)*c)
          ·
            refine ⟨(((2,8,2),(2,8,3),(3,8,3)),9903546582662828722212839587), by decide +kernel, ((3)*b+(-8)*c),((-8)*a+(8)*c),((8)*a+(-2)*b), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_2 : 0 ≤ ((-8)*a+(-1)*b+(8)*c)
          ·
            refine ⟨(((2,8,4),(3,8,4),(2,8,3)),203099538452051569919789080), by decide +kernel, ((-8)*a+(-1)*b+(8)*c),((8)*a+(-2)*b),((4)*b+(-8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          refine ⟨(((2,8,3),(3,8,4),(3,8,3)),42349800154808419256538256002646571), by decide +kernel, ((-8)*a+(3)*b),((-3)*b+(8)*c),((8)*a+(1)*b+(-8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        refine ⟨(((1,4,2),(1,4,1),(0,4,1)),9903846497033739061171102753), by decide +kernel, ((-1)*b+(4)*c),((4)*a+(1)*b+(-4)*c),((-4)*a+(1)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_1 : 0 ≤ ((-2)*a+(-1)*b+(2)*c)
      ·
        refine ⟨(((0,2,2),(1,2,2),(0,2,1)),99509106823560639537542728720), by decide +kernel, ((-2)*a+(-1)*b+(2)*c),((2)*a),((2)*b+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_2 : 0 ≤ ((2)*a+(-1)*b)
      ·
        refine ⟨(((2,2,2),(1,2,1),(1,2,2)),783467753295811300892477704), by decide +kernel, ((2)*a+(-1)*b),((2)*b+(-2)*c),((-2)*a+(2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_0 : 0 ≤ ((-3)*b+(4)*c)
      ·
        refine ⟨(((2,4,4),(2,4,3),(1,4,3)),222442350989284131752378368), by decide +kernel, ((-3)*b+(4)*c),((4)*a+(2)*b+(-4)*c),((-4)*a+(2)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_1 : 0 ≤ ((4)*a+(1)*b+(-4)*c)
      ·
        refine ⟨(((2,4,2),(1,4,2),(2,4,3)),203099537875590817616365848), by decide +kernel, ((4)*a+(1)*b+(-4)*c),((-4)*a+(2)*b),((-2)*b+(4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_2 : 0 ≤ ((-4)*a+(1)*b)
      ·
        refine ⟨(((0,4,2),(1,4,3),(1,4,2)),79702066162715004681003863064), by decide +kernel, ((-4)*a+(1)*b),((-2)*b+(4)*c),((4)*a+(2)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((1,4,2),(1,4,3),(2,4,3)),203099537875450080136399128), by decide +kernel, ((3)*b+(-4)*c),((-4)*a+(-1)*b+(4)*c),((4)*a+(-1)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring

theorem cone_free9 (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ tm ∈ free9, Cone tm.1 (a,b,c) := by
  by_cases hab : b ≤ a
  ·
    refine ⟨(((1,0,0),(1,1,0),(1,1,1)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((1)*a+(-1)*b),((1)*b+(-1)*c),((1)*c), 1, by omega, by omega, by omega, by decide, ?_⟩
    ext <;> dsimp [scale,mix] <;> ring
  · by_cases hac : c ≤ a
    ·
      by_cases hh0_0 : 0 ≤ ((-2)*a+(1)*b)
      ·
        refine ⟨(((0,2,0),(1,2,0),(1,2,1)),((-1,-8,-4),(-8,-1,4),(-4,4,-7))), by decide +kernel, ((-2)*a+(1)*b),((2)*a+(-2)*c),((2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_1 : 0 ≤ ((2)*a+(-1)*b+(-2)*c)
      ·
        refine ⟨(((2,2,0),(2,2,1),(1,2,0)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((2)*a+(-1)*b+(-2)*c),((2)*c),((-2)*a+(2)*b), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_2 : 0 ≤ ((-1)*b+(2)*c)
      ·
        refine ⟨(((2,2,2),(1,2,1),(2,2,1)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((-1)*b+(2)*c),((-2)*a+(2)*b),((2)*a+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((2,2,1),(1,2,1),(1,2,0)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((2)*a+(-1)*b),((-2)*a+(1)*b+(2)*c),((1)*b+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    ·
      refine ⟨(((0,1,0),(0,1,1),(1,1,1)),((-1,-8,-4),(-8,-1,4),(-4,4,-7))), by decide +kernel, ((1)*b+(-1)*c),((-1)*a+(1)*c),((1)*a), 1, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring

end A271775.Geometry
