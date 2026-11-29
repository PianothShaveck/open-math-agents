from near_profile import *

def subst(s, values):
    return re.sub(r'\b[0-9]+\b',lambda m:str(values.get(int(m[0]),m[0])),s)
conf={60928:D,6823936:S,13647872:2*S,30464:D//2,30465:D//2+1,25599:K,15232:D//4,
      731136:2*wn*D,100:2*qn,138:2*pn,276:4*pn,200:4*qn,5361664:(2*T-4*wn)*D,
      3046400:(2*T-2*wn-qn)*D,38:2*(pn-qn),1584128:(2*pn-2*T)*D,
      999998:rows,1000000:units,60928000000:heightden,27295744:4*S,
      5568331776000000000002:height-1}
def common(s):
    s=s.replace('1/30464000000',f'GAPMARK')
    return subst(s,conf).replace('GAPMARK',f'{gap.numerator}/{gap.denominator}').replace('Erdos142WaveSix','Erdos142WaveSix.Near')
core=Path('pinned/SignedProfileCore.lean').read_text()
core=common(core).replace('The rational profile has','The original rational profile has')
a=core.index('/-!');b=core.index('-/',a)
core=core[:a]+'/-! Nearby rational signed profile attaining the benchmark after trimming.\nThe parameters are p=2459/2000, q=223/250, w=27/250.\n'+core[b:]
Path('pinned/NearProfileCore.lean').write_text(core)
s=Path('pinned/SignedProfileCount.lean').read_text()
a=s.index('private lemma lowerCols_sum');b=s.index('private lemma sigma_card')
out=''
for k,(name,segments,total) in enumerate(zip(['lowerCols','posCols','negCols'],pieces,totals)):
    out+=f'private lemma {name}_sum : ∑ i ∈ range {segments[-1][1]}, {name} i = {total} := by\n'
    joins='s0'
    for j,(l,r,step) in enumerate(segments):
        n=r-l
        segtotal=n*(columns(l,k)+columns(r-1,k))//2
        out+=f'  have s{j} := sum_segment {name} {l} {n} {segtotal} {columns(l,k)} ({step}) (by\n    intro i hi\n    unfold {name} '+['L W','P U V','M V U'][k]+'\n    omega) (by norm_num)\n'
        if j:joins=f'(sum_join {name} {l} {n} _ _ {joins} s{j})'
    out+='  simp only [Nat.zero_add] at s0\n  exact '+joins+'\n\n'
s=s[:a]+out+s[b:]
s=common(s).replace('import SignedProfileCore','import NearProfileCore')
s=subst(s,dict(zip([259785657344,105715497472,140216100352,505717255168],totals+[Z])))
Path('pinned/NearProfileCount.lean').write_text(s)
s=Path('WaveSixSignedBlock.lean').read_text();s=s[:s.index('theorem uniform_density')]
s=common(s).replace('import SignedProfileCount','import NearProfileCount')
s=s.replace('*'+str(units)+'+1+t','*'+str(units)+'+'+str(margin)+'+t')
s=s.replace('246931759635493/812048384000000','579/1904')
s += f"""
/-- This many microrectangles of known widths lie in a single fixed geometry. -/
theorem exact_area_family : ∃ c : CellFamily signedGeometry {heightden} {4*S} CellIndex,
    Function.Injective c.coords ∧
    (Fintype.card CellIndex:ℚ)/({heightden}*{4*S}) = 579/1904 :=
  ⟨cells,cells.injective,finite_area⟩

end
end Erdos142WaveSix.Near
"""
Path('pinned/NearProfileCells.lean').write_text(s)

