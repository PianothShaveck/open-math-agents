from fractions import Fraction as F
from itertools import product
for p in [3,5,7,11]:
 h=(p-1)//2; v=[F(1),1-F(1,3*p)]; T=[[F(h+1),F(3*h,4)],[F(h),F(3*(h+1),4)]]
 assert all(sum(T[i][j]*v[j] for j in range(2))<=F(8*p,9)*v[i] for i in range(2))
 for L in range(1,5):
  w=F(0)
  for digits in product(range(p),repeat=L):
   c=s=0
   for d in digits: c=int(2*d+c>=p);s+=c
   w+=F(3,4)**s
  assert w<=F(9,8)*F(8*p,9)**L
assert 2*8**6<9**6
assert F(81,16)+F(512,105)+1<11
print('Exact rational replay passed; p=3,5,7,11, lengths 1..4. Constants:',F(81,16)+F(512,105)+1)
