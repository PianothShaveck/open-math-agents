from math import comb, gcd, isqrt

def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def carries(n,p):
    q=p; count=0
    while q<=2*n:
        count+=2*(n%q)>=q
        q*=p
    return count
checked=0
for p in range(3,80):
    if not prime(p): continue
    for u in range(1,300):
        for i in range((p+1)//2):
            assert carries(p*u+i,p)==carries(u,p)
            if u<p: assert (carries(u,p)>0)==(2*u>=p)
            checked+=1
print('exact carry identities checked',checked)
checked=0
for M in range(3,22):
    for j in range(1,M):
        T=100
        direct=set()
        for t in range(T):
            m=M*(t+1)-j
            for p in range(max(M,2*j)+1,m+1):
                if prime(p) and m%p==0 and p*p>2*m: direct.add(t)
        switched=[]
        for u in range(1,isqrt((M*T-j)//2)+1):
            for p in range(max(2*u,M,2*j)+1,(M*T-j)//u+1):
                if prime(p) and (p*u+j)%M==0:
                    assert gcd(u,M)==gcd(j,M)
                    switched.append((p*u+j)//M-1)
        assert len(switched)==len(set(switched))
        assert set(switched)==direct
        checked+=1
print('exact complementary counts checked',checked)
