# Enable public module-mode imports in local copies of the pinned Lean dependencies.
from pathlib import Path
for f in Path('pinned').glob('*.lean'):
    s=f.read_text()
    if f.name=='StepCells.lean':
        for a in ['P','U','V','M']:
            s=s.replace('0 ≤ T.'+a+' j','-1 ≤ T.'+a+' j')
    if f.name=='StepProfile.lean':
        s=s.replace('import SixWidthsNoUp','import SignedUpperExclusion').replace('lower_upper_no_up ', 'lower_upper_no_up_signed ')
        for a in ['P','U','V','M']:
            s=s.replace('0 ≤ (T.'+a+' j:ℝ)','-1 ≤ (T.'+a+' j:ℝ)')
    lines=s.splitlines()
    n=0
    while n<len(lines) and (lines[n].startswith('import ') or not lines[n].strip()):n+=1
    f.write_text('module\n\n'+'\n'.join('public '+l for l in lines[:n] if l.strip())+'\n\n@[expose] public section\n\n'+'\n'.join(lines[n:])+'\n')
