from pathlib import Path
from verify_fraction import nums,D,K,columns
data=[("lowerCols",[0,25600,30464],lambda i:2*sum(nums(i)[:2])),("posCols",[0,9728,12800,25599],lambda i:nums(i)[2]+nums(i)[4]),("negCols",[0,6145,9728,25599],lambda i:nums(i)[3]+nums(i)[5])]
s='\nopen Finset\n'
for name,divs,f in data:
    total=sum(map(f,range(divs[-1])))
    s+=f'\nprivate lemma {name}_sum : ∑ i ∈ range {divs[-1]}, {name} i = {total} := by\n'
    for j,(a,b) in enumerate(zip(divs,divs[1:])):
        n=b-a
        v=f(a);step=f(a+1)-v
        assert all(f(i)==v+step*(i-a) for i in range(a,b))
        t=sum(map(f,range(a,b)))
        s+=f'  have s{j} := sum_segment {name} {a} {n} {t} {v} ({step}) (by\n    intro i hi\n    unfold {name} '+{'lowerCols':'L W','posCols':'P U V','negCols':'M V U'}[name]+'\n    omega) (by norm_num)\n'
    for a,b in list(zip(divs,divs[1:]))[:0:-1]:
        s+=f'  rw [show {b} = {a}+{b-a} by decide, sum_range_add]\n'
    s+='  simp only [Nat.zero_add] at s0\n  rw ['+', '.join('s'+str(j) for j in range(len(divs)-1))+']\n'
s+='''
private lemma cell_card : Fintype.card CellIndex=999998*505717255168 := by
  classical
  simp only [CellIndex, LowerIndex, PositiveIndex, NegativeIndex, Fintype.card_sum,
    Fintype.card_sigma, Fintype.card_prod, Fintype.card_fin, ← Finset.mul_sum]
  rw [← Finset.sum_range, ← Finset.sum_range, ← Finset.sum_range]
  rw [lowerCols_sum,posCols_sum,negCols_sum]

/-- Counted area of the finite family of disjoint open microrectangles. -/
theorem finite_area :
    (Fintype.card CellIndex:ℚ)/(60928000000*27295744) = 246931759635493/812048384000000 := by
  rw [cell_card]
  norm_num

theorem uniform_density :
    UniformDensity (3801/12500) 5568331776000000000003 60928000000000000 := by
  apply uniformDensity_of_cells cells (by decide) (by decide) 1000000 (by decide)
    (3801/12500) heightCoeff
  · rw [cell_card]
    norm_num
  · norm_num
  · change 6 ≤ (heightCoeff-2)*(1/30464000000:ℝ)^2
    norm_num
  · norm_num
'''
# Give the exact area statement a public index type.
f=Path('WaveSixSignedBlock.lean')
f.write_text(f.read_text().rsplit('\nend\nend Erdos142WaveSix',1)[0]+'\n'+Path('cells.part').read_text().replace('private abbrev','abbrev').replace('private def lowerCols','def lowerCols').replace('private def posCols','def posCols').replace('private def negCols','def negCols')+s+'\nend\nend Erdos142WaveSix\n')
