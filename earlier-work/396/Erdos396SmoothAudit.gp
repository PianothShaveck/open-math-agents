\\ Independent exclusion using only smoothness, with no Kummer sieve.
\\ On [A,B], p > sqrt(2*B) dividing x cannot divide binomial(2*n,n)
\\ when n=x+i, 0<=i<=18, n<=B: the only possible level is p, and 2*i<p.
\\ PARI/GP script; a segment crossing a block boundary keeps its suffix.
A=2^42-2^26-18; B=2^42-1;
audit()={
  my(run=0,best=0,last=0,h=2^19,pr=primes([2,sqrtint(2*B)]));
  forstep(a=A,B,h,
    my(b=min(a+h-1,B),v=vector(b-a+1,j,1));
    for(k=1,#pr,
      my(p=pr[k],q=p);
      while(q<=b,
        forstep(x=a+(-a)%q,b,q,v[x-a+1]*=p);
        q*=p));
    for(j=1,#v,
      if(v[j]==a+j-1,run++;if(run>best,best=run;last=a+j-1),run=0)));
  print("longest smooth run = ",best,", first endpoint = ",last);
}
audit()
