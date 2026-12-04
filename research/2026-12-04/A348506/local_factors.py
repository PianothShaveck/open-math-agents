from ast import literal_eval
from fractions import Fraction
from pathlib import Path
import re

def rows(path):
    out={}
    for line in Path(path).read_text().splitlines():
        p,e=map(int,line.split(maxsplit=2)[:2])
        ap,ae,bp,be=(literal_eval(g) for g in re.findall(r'\[[^]]*\]',line))
        val=dict(zip(ap,ae))
        val.update((q,-v) for q,v in zip(bp,be))
        out[p,e]=val
    return out

def ratio(p,e):
    return Fraction(p**(e+1)-1,(p-1)*(p**e+1))
