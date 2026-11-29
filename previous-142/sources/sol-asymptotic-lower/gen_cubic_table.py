from itertools import product
from pathlib import Path
from shifted_blocks import certificate

rows=[]
weights=[]
for neg in (False, True):
    for first in product(range(2),repeat=4):
        s=list(first)+[1-b for b in first]+[first[0]]
        hi=[(j%2==1)==neg for j in range(9)]
        rel, slack = certificate([0,0],[4,3],s,hi,3,3)
        w=tuple(dict(rel).get(i,0) for i in range(9))
        if w not in weights:
            weights.append(w)
        rows.append(weights.index(w))
print(weights)
print(rows)
Path("cubic-farkas.txt").write_text(repr((weights,rows))+"\n")
