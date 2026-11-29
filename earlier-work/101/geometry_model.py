import itertools,json,pathlib
# F4 = F2[w]/(w^2+w+1). V=F4^2 for exhaustive closure test.
mul=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]]
V=list(itertools.product(range(4),repeat=2));B={p for p in V if 0 in p}
lines=set()
for p,q in itertools.combinations(V,2):
 v=tuple(a^b for a,b in zip(p,q))
 lines.add(frozenset(tuple(a^mul[t][b] for a,b in zip(p,v)) for t in range(4)))
rich=sorted([l for l in lines if not l&B],key=lambda l:sorted(l))
split=rich[:len(V)**2//180]
for l in split:
 lines.remove(l)
 lines.update(frozenset(e) for e in itertools.combinations(l,2))
checked=valid=0
for bits in range(1<<len(B)):
 G={x for i,x in enumerate(sorted(B)) if bits>>i&1}
 sec=[l for l in lines if len(l&G)>=2]
 C=G|{p for p in V if sum(p in l for l in sec)>=2}
 if all(len(l&C)<3 or len(l&G)>=2 for l in lines if len(l)==4):
  valid+=1
  assert len(V)**2<=4*(len(V)-len(C))**2
 checked+=1
print('F4^2: lines',len(lines),'G subsets',checked,'closure antecedent valid',valid)
# Exact conservative inequalities for arbitrarily large d.
for d in range(4,15):
 m=4**d;n=m*m;b=2*m-1
 # >=3 C lines: (binom(c,2)-total lines)/5, at c>n/2.
 r=n*n//180
 assert n*n-4*n-120*r>60*b*(b-1) # >=3 C rich lines > binom(b,2)
 lower=n*(n-1)//12-b*(n-1)//3-n*(m-1)//6-r
 assert 16*lower>=n*n
 assert 3*n*n<=4*(n-b)*(n-b-1)
 assert n*n<=32*6*r
 print('d',d,'n',n,'A lower',lower,'all inequalities pass')
