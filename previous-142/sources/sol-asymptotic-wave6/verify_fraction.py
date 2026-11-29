"""Exact profile and finite-cell verification for the CubeJerry / eoin-or construction."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial

p,q,w = F(69,56), F(25,28), F(3,28)
r = p+q
m,v,c,b,h = (2-p-q/2-w)/r, (q/2-w)/r, (1-q/2-w)/r, 1/(2*p), (1-w)/r
lo = (F(0),h,F(1,2))
hi = (F(0),m,v,c,b,h)
assert list(hi) == sorted(set(hi)) and h < F(1,2)
def lower(s):
    return p*s, min(w+q*s,1-p*s)
def upper(s):
    U=1-2*p*s
    P=min(U,2*w+q-1+2*q*s)
    V=min(1-2*w-2*q*s,1-w-q/2+(p-q)*s)
    return P,U,V,min(V,p-1+2*p*s)
def trapezoids(breaks, f):
    return sum((y-x)*(f(x)+f(y))/2 for x,y in zip(breaks,breaks[1:]))
area=trapezoids(lo,lambda s:sum(lower(s))/2)+trapezoids(hi,lambda t:sum(upper(t))/4)
assert area==F(579,1904)
count=0
def check(*ineqs):
    global count
    assert all(ineqs)
    count+=len(ineqs)
for s in lo:
    L,W=lower(s)
    check(0<=L,L<=1,0<=W,W<=1,L+W<=1)
for t in hi:
    P,U,V,M=upper(t)
    for x in (P,U,V,M): check(-1<=x,x<=1)
    check(0<=P+V,0<=M+U,P+U+2*V<=2,P+U+2*M<=2)
    if t<h: assert P+V>0 and M+U>0
for k in (0,1):
    delta=F(k,4)
    ends=hi if k else lo
    lines=[(1,0,x) for x in lo]+[(0,1,y) for y in ends]+[(1,1,2*(t-delta)) for t in hi]
    corners=set()
    for (ax,ay,az),(bx,by,bz) in combinations(lines,2):
        det=ax*by-ay*bx
        if not det: continue
        x,y=(by*az-ay*bz)/det,(ax*bz-bx*az)/det
        t=delta+(x+y)/2
        if 0<=x<=lo[-1] and 0<=y<=ends[-1] and 0<=t<=h: corners.add((x,y,t))
    for x,y,t in corners:
        L,W=lower(x)
        P,U,V,M=upper(t)
        if k:
            py,uy,vy,my=upper(y)
            check(*(py+2*W+2*a<=1 for a in (V,M)),*(my+2*L+2*a<=1 for a in (P,U)))
        else:
            ly,wy=lower(y)
            check(*(L+ly+a<=1 for a in (P,U)),*(W+wy+a<=1 for a in (V,M)))
assert count==207
# Integer cell endpoints, with common angular unit 1/(4*S).
D=60928
S=112*D
K=25599
rows=999998
def nums(i):
    L=138*i
    W=min(12*D+100*i,S-138*(i+1))
    U=S-276*(i+1)
    P=min(U,12*D+200*i)
    V=min(88*D-200*(i+1),50*D+38*i)
    M=min(V,26*D+276*i)
    return L,W,P,U,V,M
columns=0
for i in range(D//2):
    L,W,*_=nums(i)
    assert 0<=L and 0<=W and L+W<=S
    assert all(F(a,S)<=b for t in (i,i+1) for a,b in zip((L,W),lower(F(t,D))))
    columns+=2*(L+W)
for j in range(K):
    P,U,V,M=nums(j)[2:]
    assert all(-S<=x<=S for x in (P,U,V,M))
    assert 0<P+V and 0<M+U and P+U+2*max(V,M)<=2*S
    assert all(F(a,S)<=b for t in (j,j+1) for a,b in zip((P,U,V,M),upper(F(t,D))))
    columns+=P+V+M+U
g=F(2,10**6*D)
C=2+6/g**2
assert 0<g<F(1,D) and (C-2)*g**2/2==3 and C/2>=3
# Different cells: angular loss <=2, squared angular distance <=1, curvature pays 3.
# Same-cell cross-label discrepancy -1/2: 4Q >= 2d^2+1/2 >= (|d|+1/2)^2.
# Last difference is (|d|-1/2)^2. Downward height wrap has curvature >=1/2.
finite=F(columns*rows,10**6*D*4*S)
rho=F(30408,100000)
gridloss=F(999999,1000000)**2
assert rho<finite*gridloss<finite<area
def exp_lower(x,n=30): return sum(x**i/factorial(i) for i in range(n))
a,b1,c1,d1=map(F,('0.405466','1.19045','2.772589','5.545178'))
# Keep all log and root certificates rational.
assert exp_lower(a)>F(3,2) and exp_lower(c1)>16 and exp_lower(d1)>256
assert exp_lower(b1)>1/area
assert 4**4*8*a*b1*c1<F('7.236')**4
assert 5**5*16*a*b1*c1*d1<13**5
assert exp_lower((F('2.18219')/2)**2)>1/rho
print(f'{count} continuous vertex inequalities; continuous area {area}')
print(f'columns {columns}; finite area {finite}; gap {g}; height {C+1}; grid rho {rho}')
print('strict coefficient checks passed')


# For the full, ungapped profile, the affine formulas for this progression
# stay in their stated arcs for every rational 0<e<=1/1000. Each difference
# being tested is affine in e. Check the closure at 0 and strictness at 1/1000.
t=F(1,16)
def bad(e):
    x=(2*w+q-1+2*q*(t+e)-1)/4-e/4
    z=(-2*p*(t-e))/4-e/4
    y=(x+z)/2-F(1,4)
    witnesses=[]
    for h0,fold,pos in ((t+e,x,True),(t,y,True),(t-e,z,False)):
        P,U,V,M=upper(h0)
        l,r= (-(1+V)/4,(P-1)/4) if pos else (-(1+M)/4,(U-1)/4)
        witnesses.extend([fold-l,r-fold])
    assert x+F(1,2)+z==2*(y+F(1,2))
    assert abs(x)<=F(1,4) and abs(z)<=F(1,16) and y<=-F(1,3)
    return witnesses
assert all(a>=0 for a in bad(F(0))) and all(a>0 for a in bad(F(1,1000)))
assert F(1,16)+F(1,1000)<m
assert F(2,1000)+4*(F(1,4)**2+F(1,16)**2-2*F(1,3)**2)<0
# A nine-term modular quadratic carried by a single retained lower cell.
angle=[F((-1)**(j+1),8) for j in range(9)]
L,W=nums(20000)[:2]
assert all(-F(L,2*S)<a<F(W,2*S) for a in angle)
diffs=angle
for _ in range(3):diffs=[y-x for x,y in zip(diffs,diffs[1:])]
assert diffs==[1,-1,1,-1,1,-1]
stencil=[1,-1,-3,3,3,-3,-1,1]
assert sum(stencil[::2])==sum(stencil[1::2])==0
assert exp_lower((F('2.18212')/2)**2,12)>1/area
print('Ungapped potential counterexample, quadratic stencil obstruction, and benchmark coefficient certified.')

orbit=[F(j-3,32) for j in range(9)]
assert all(-F(L,2*S)<a<F(W,2*S) for a in orbit)
z=[(8*a)%1 for a in orbit]
assert z[3]-3*z[2]+3*z[1]-z[0]==-1
assert sum(k*t*t for k,t in zip(stencil,z))==-3
