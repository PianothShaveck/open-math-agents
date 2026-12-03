"""Verify the finite geometric certificate for the proof of all-odd.txt.

Run this file with ordinary Python 3 (assertions enabled). Only the two
tables of integers are inputs. It does not import the programs that searched
for them. The program can also verify the three free-scaling faces at 9.
"""
from itertools import product
from pathlib import Path

root=Path(__file__).parent
def table(name):
    return [tuple(map(int,line.split())) for line in (root/name).read_text().splitlines()]
def dot(u,v):
    return sum(a*b for a,b in zip(u,v))
def mv(m,v):
    return [dot(row,v) for row in m]
def good(m,tri,q,k):
    pts=[mv(m,v) for v in tri]
    return any(all(5*(s*x-abs(y+t*z)) >= q*k for x,y,z in pts)
               for s,t in product((-1,1),repeat=2))
def subdivide(tri):
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    mids=[add(tri[(i+1)%3],tri[(i+2)%3]) for i in range(3)]
    return [(add(tri[i],tri[i]),mids[(i+2)%3],mids[(i+1)%3]) for i in range(3)]+[tuple(mids)]
def validate_matrix(m,q):
    cols=list(zip(*m))
    assert all(dot(x,y)==(q*q if i==j else 0) for i,x in enumerate(cols)
               for j,y in enumerate(cols))
    assert all(x%2 == (i==j) for i,r in enumerate(m) for j,x in enumerate(r))

faces=[((1,0,0),(1,1,0),(1,1,1)),((0,1,0),(1,1,0),(1,1,1)),((0,1,0),(0,1,1),(1,1,1))]
ms=[tuple(row[i:i+3] for i in (0,3,6)) for row in table("direction-matrices.tsv")]
for m in ms: validate_matrix(m,231)
local=[]
for p in (3,7,11):
    sq={x*x%p for x in range(1,p)}
    representatives=set()
    for v in product(range(p),repeat=3):
        if -dot(v,v)%p in sq:
            c=next(t for t in v if t!=0)
            representatives.add(tuple(t*pow(c,-1,p)%p for t in v))
    local.append([sum(1<<j for j,m in enumerate(ms) if all(t%p==0 for t in mv(m,v)))
                  for v in sorted(representatives)])
assert list(map(len,local))==[6,28,66]
allowed=[a&b&c for a,b,c in product(*local)]
leaves={(f,h,c):tuple(x[i:i+3] for i in (0,3,6)) for f,h,c,*vals in table("direction-cells.tsv")
        for x in [tuple(vals)]}
checked=set()
def visit(f,h,c,tri):
    key=(f,h,c)
    if key in leaves:
        assert leaves[key]==tri
        angular=sum(1<<j for j,m in enumerate(ms) if good(m,tri,231,1<<h))
        assert all(angular&divsible for divsible in allowed)
        checked.add(key)
        return
    assert h<3
    for i,child in enumerate(subdivide(tri)):visit(f,h+1,c*4+i,child)
for f,tri in enumerate(faces):visit(f,0,0,tri)
assert checked==leaves.keys()
print("231: complete ternary direction cover;",len(checked),"closed triangles;",
      len(allowed),"projective types per triangle")

# Free scaling at 9. Generate matrices from integer quaternions of norm
# 9 and verify orthogonality and parity again, independently of the formula.
free=set()
for a,b,c,d in product(range(-3,4),repeat=4):
    if a*a+b*b+c*c+d*d!=9:continue
    m=((9-2*(c*c+d*d),2*(b*c-a*d),2*(b*d+a*c)),
       (2*(b*c+a*d),9-2*(b*b+d*d),2*(c*d-a*b)),
       (2*(b*d-a*c),2*(c*d+a*b),9-2*(b*b+c*c)))
    validate_matrix(m,9)
    free.add(m)
freeLeaves=[]
def visit9(f,h,c,tri):
    for m in sorted(free):
        if good(m,tri,9,1<<h):
            freeLeaves.append((f,h,c,tri,m));return
    assert h<6
    for i,t in enumerate(subdivide(tri)):visit9(f,h+1,c*4+i,t)
for f,tri in enumerate(faces):visit9(f,0,0,tri)
print("9: complete free-scaling direction cover;",len(freeLeaves),"closed triangles")
