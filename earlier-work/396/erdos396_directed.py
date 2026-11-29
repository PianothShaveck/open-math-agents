import math, subprocess, sys, time
M=2431*math.factorial(18)
L=math.isqrt(M*15//12)
assert 12*L*L==15*M
lo,hi=map(int,sys.argv[1:])
N=hi-lo
P=100000
sieve=bytearray(b'\1')*(P+1)
for p in range(2,math.isqrt(P)+1):
    if sieve[p]: sieve[p*p::p]=bytes((P-p*p)//p+1)
marks=[bytearray(N),bytearray(N)]
for p in range(1009,P+1):
    if not sieve[p]: continue
    for a,m in zip((L,2*L),marks):
        start=(pow(a,-1,p)-lo)%p
        if start<N: m[start::p]=b'\1'*((N-1-start)//p+1)
xs=[x for x,u,v in zip(range(lo,hi),*marks) if u and v]
print("screened",N,"retained",len(xs),flush=True)
gp=r'''
default(factor_proven,1);
good(n,p,e)={my(w=p,k=0); while(w<=2*n, if(2*(n%w)>=w,k++); w*=p); k>=e};
row(n,q)={my(f=factor(q)); for(i=1,matsize(f)[1], if(!good(n,f[i,1],f[i,2]),return(0))); 1};
square(n,r)={my(f=factor(r-1),g=factor(r+1)); for(i=1,matsize(f)[1],if(!good(n,f[i,1],f[i,2]),return(0))); for(i=1,matsize(g)[1],if(!good(n,g[i,1],g[i,2]),return(0))); 1};
check(x)={my(r=L*x,X=12*r^2,n=X-1, mask=0, s=0); if(!square(n,r)||!square(n,2*r),return()); locks++; for(j=1,18, if(j==3||j==12||row(n,X/j-1),s++;mask+=2^(j-1)); if(s+18-j<=best,return())); if(s>best,best=s;print("best ",s," x ",x," t ",15*x^2-1," mask ",mask)); if(s==18,quit)};
'''
p=subprocess.Popen(['gp','-q'],stdin=subprocess.PIPE,text=True)
p.stdin.write(gp+f'L={L}; best=0; locks=0;\n')
for x in xs: p.stdin.write(f'check({x});\n')
p.stdin.write('print("both square rows passed ",locks);\n')
p.stdin.close()
sys.exit(p.wait())
