\\ Exact tests for the rational evaluations and absence of an associated action.
check(n)={
  my(p=if(isprime(n),n,factor(n)[1,1]),D=divisors(n),f,H,values);
  if(isprime(n),
    if(p==2,return);
    f=sum(j=0,p-2,x^j)^p;
    values=vector(#D,k,lift(Mod(f,polcyclo(D[k]))));
    if(values[2]!=-1 || (polcoef(values[1],0)-1)%p==0,error("prime",n)),
    values=vector(#D,k,
       my(m=polcyclo(D[k]),v=Mod(1,m));for(u=1,n-1,if(gcd(n,u)==1,H=sum(j=0,p-1,Mod(x,m)^(u*j));v*=H));lift(v^2));
    if(polcoef(values[#D],0)<=0 || values[setsearch(D,p)]!=0,error("composite",n))
  );
  for(k=1,#D,if(poldegree(values[k])>0,error("nonrational",n)));
}
iferr(for(n=3,50,check(n)),E,print(E);quit(1));
print("All prime and composite constructions passed for n=3..50.");
quit
