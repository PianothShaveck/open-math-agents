from functools import cache
from itertools import combinations
from collections import Counter
N=23
edges=[sum(1<<(a+j*d) for j in range(5)) for d in range(1,6) for a in range(1,N-4*d+1)]
def bits(m):
 while m:
  b=m & -m;m-=b;yield b
def pack(E,need,mask=0,st=0):
 if need==0:return ()
 if (N-mask.bit_count())//5<need:return None
 for i in range(st,len(E)-need+1):
  e=E[i]
  if not e&mask:
   ans=pack(E,need-1,mask|e,i+1)
   if ans is not None:return (e,)+ans
 return None
@cache
def tree(m):
 k=6-m.bit_count()
 active=[e for e in edges if not m&e]
 if not active:raise RuntimeError('valid transversal')
 cover=pack(active,k+1)
 if cover:return ('pack',cover)
 # An edge of least-covered coordinates tends to eliminate fewer remaining
 # constraints in each branch and gives short packing certificates.
 cost=lambda e:sum(sum(bool(x&f) for f in active)**2 for x in bits(e))
 e=min(active,key=cost)
 return ('split',e,tuple((x,tree(m|x)) for x in bits(e)))
root=tree(0)
def visit(t):
 yield t[0]
 if t[0]=='split':
  for _,u in t[2]:yield from visit(u)
print(Counter(visit(root)),tree.cache_info())
