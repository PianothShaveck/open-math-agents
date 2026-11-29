from pathlib import Path
def read(p):return Path(p).read_text()
p='OeisA249609.conjecture.R1.H2.R1.H2.R1.H1.R1.H3.R1.H2.R1';sub=p+'.H1.R1';ns=lambda s:'OMA.R_'+s.replace('.','_')
ref=read('ref')
content='import OMAReductions.'+ns(p)[4:]+'\nimport Mathlib.Tactic\n\n/-!\n# Two binomial witnesses above 33 modulo 105\n\nColumn 20 settles seven of the fifteen lifts modulo 9450. Column 21 settles\n76 further lifts modulo 198450. The three residual hypotheses are grouped\nby the original residues 33, 1398 and 1818 modulo 1890.\n\nThe periodicity lemma comes from the ancestor reduction. The digit division\nadapts the method used in the sibling reduction for 3240*q+209.\n-/\n\nnamespace '+ns(sub)+'\n\n'
content+=ref[ref.index('open OMA.'):ref.index('/-- Folding')]+read('alg')+ref[ref.index('private def appendDigit'):ref.index('private theorem divideCertificate')]+read('seg')+read('trace')+ref[ref.index('private theorem divideCertificate'):ref.index('private def digits18')].replace('209','2705')
Path('Core.lean').write_text(content)
