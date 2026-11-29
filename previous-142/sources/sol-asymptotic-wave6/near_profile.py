"""Exact arithmetic for a second signed profile and its prescribed finite area."""
from fractions import Fraction as F
from math import gcd, factorial
from pathlib import Path
import re

T, pn, qn, wn, D = 2000,2459,1784,216,40000000
p,q,w=(F(n,T) for n in (pn,qn,wn))
h=(1-w)/(p+q)
K=int(D*h)-1
S=2*T*D
def low(i):
    return 2*pn*i,min(2*wn*D+2*qn*i,S-2*pn*(i+1))
def upper(i):
    u=S-4*pn*(i+1)
    p0=(4*wn+2*qn-2*T)*D+4*qn*i
    v=min((2*T-4*wn)*D-4*qn*(i+1),(2*T-2*wn-qn)*D+2*(pn-qn)*i)
    return min(u,p0),u,v,min(v,(2*pn-2*T)*D+4*pn*i)
def closure(s):
    L=p*s
    return L,min(w+q*s,1-L)
def full(t):
    U=1-2*p*t;P=min(U,2*w+q-1+2*q*t)
    V=min(1-2*w-2*q*t,1-w-q/2+(p-q)*t)
    return P,U,V,min(V,p-1+2*p*t)
m,v,c,b=(2-p-q/2-w)/(p+q),(q/2-w)/(p+q),(1-q/2-w)/(p+q),1/(2*p)
assert 0<m<v<c<F(1,4)<b<h<F(1,2)
def trap(xs,f):
    return sum((r-l)*(f(l)+f(r))/2 for l,r in zip(xs,xs[1:]))
xs=[F(0),h,F(1,2)];ts=[F(0),m,v,c,b,h]
area=trap(xs,lambda t:sum(closure(t))/2)+trap(ts,lambda t:sum(full(t))/4)
for t in ts:
    P,U,V,M=full(t)
    assert all(-1<=a<=1 for a in (P,U,V,M)) and min(P+V,M+U)>=0 and P+U+2*max(V,M)<=2
for mode in (0,1):
    ys=ts if mode else xs
    shift=F(mode,4)
    cuts=[2*(t-shift) for t in ts]
    vertices={(x,y) for x in xs for y in ys}|{(x,s-x) for s in cuts for x in xs}|{(s-y,y) for s in cuts for y in ys}
    for x,y in vertices:
        t=shift+(x+y)/2
        if 0<=x<=xs[-1] and 0<=y<=ys[-1] and 0<=t<=h:
            L,W=closure(x);P,U,V,M=full(t)
            if mode:
                Pz,Uz,Vz,Mz=full(y)
                assert Pz+2*W+2*max(V,M)<=1 and Mz+2*L+2*max(P,U)<=1
            else:
                Lz,Wz=closure(y)
                assert L+Lz+max(P,U)<=1 and W+Wz+max(V,M)<=1
def columns(i,k):
    if k==0:return 2*sum(low(i))
    P,U,V,M=upper(i)
    return (P+V,M+U)[k-1]
# Candidate changes of affine piece: exact crossings for the cellwise infima.
cross=[F((2*T-2*wn)*D-2*pn,2*(pn+qn)),
       F((4*T-4*wn-2*qn)*D-4*pn,4*(pn+qn)),
       F((qn-2*wn)*D-4*qn,2*(pn+qn)),
       F((4*T-2*wn-qn-2*pn)*D,2*(pn+qn)),
       F((4*T-4*wn-2*pn)*D-4*qn,4*(pn+qn))]
def runs(k,n):
    cuts=sorted({0,n}|{int(x)+1 for x in cross if 0<int(x)+1<n})
    out=[]
    for i,j in zip(cuts,cuts[1:]):
        f=lambda i:columns(i,k)
        step=f(i+1)-f(i)
        assert f(j-1)==f(i)+(j-i-1)*step
        if out and out[-1][2]==step and f(i)-f(i-1)==step:out[-1]=(out[-1][0],j,step)
        else:out.append((i,j,step))
    return out
pieces=[runs(i,n) for i,n in enumerate((D//2,K,K))]
totals=[sum((b-a)*(columns(a,k)+columns(b-1,k))//2 for a,b,step in segments) for k,segments in enumerate(pieces)]
Z=sum(totals);target=F(579,1904)
raw=F(Z,4*S*D)
assert target<raw<area
occupied=target/raw
rows,units=2*occupied.numerator,2*occupied.denominator
margin=(units-rows)//2
heightden=D*units
gap=F(2*margin,heightden)
C=2+6/gap**2
height=(C.numerator+C.denominator-1)//C.denominator+1
assert 0<gap<F(1,D) and C+1<=height
assert F(Z*rows,heightden*4*S)==target
print(f'near triple {p}, {q}, {w}; full {area}; finite area {target}; gap {gap}; height bound {height}')
print(f'columns {Z}, D {D}, K {K}, width unit 1/{4*S}, height unit 1/{heightden}, rows {rows}, trim {margin}')

