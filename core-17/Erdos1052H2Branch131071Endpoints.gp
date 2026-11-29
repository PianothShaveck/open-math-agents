\\ Two genuine divisors of a common 17-seed above the 316-prime prefix.
\\ Every ordinary child is explicitly supplied. The residual seed is open.
default(parisizemax, 512000000);

lucas_trace(n,h,k) = {
  my(z=lift(Mod(x, Mod(1,n)*x^2-Mod(h,n)*x+1)^k));
  lift(Mod(h,n)*polcoef(z,1)+2*polcoef(z,0))
};

certify(n,fac) = {
  my(rem=n+1);
  for(i=1,#fac,
    if(rem%fac[i], error("missing factor"));
    while(rem%fac[i]==0, rem/=fac[i]));
  if(rem!=1,error("incomplete factorization"));
  for(h=3,200,
    if(kronecker(h^2-4,n)!=-1,next);
    if(lucas_trace(n,h,n+1)!=2,next);
    if(vector(#fac,i,gcd(lucas_trace(n,h,(n+1)/fac[i])-2,n))==vector(#fac,i,1),
      return(h)));
  error("missing Lucas trace")
};

endpoint(k,pairs) = {
  my(p=2^k-1, z=Mod(4,p), parents=List([2,p]));
  if(!isprime(k),error("Mersenne exponent"));
  for(i=1,k-2,z=z^2-2);
  if(z!=0,error("Lucas-Lehmer"));
  for(i=1,#pairs,
    my(q=2^pairs[i][1]*17^pairs[i][2]-1);
    certify(q,[2,17]);
    listput(parents,q));
  my(ds=Vec(parents), t=prod(i=1,#ds,ds[i])-1);
  my(h=certify(t,ds));
  if(valuation(t-1,2)!=1101 || t%17!=14 || kronecker(17,t)!=-1,error("order"));
  print("endpoint bits ",logint(t,2)+1,", Lucas trace ",h);
  [t,ds]
};

check_pair(data) = {
  my(A=endpoint(data[1][1],data[1][2]), B=endpoint(data[2][1],data[2][2]));
  if(setintersect(Set(A[2]),Set(B[2]))!=[2],error("shared child"));
  if(vecmin(concat(A[2][2..#A[2]],B[2][2..#B[2]]))<2^1100,error("cutoff"));
  my(e0=lcm(A[1]-1,B[1]-1)/2);
  if(valuation(e0,2)!=1100 || gcd(e0,A[1]*B[1])!=1,error("shared exponent"));
  for(i=1,2,
    my(t=[A[1],B[1]][i]);
    if(Mod(17,t)^e0!=-1 || Mod(17,t^2)^e0==-1,error("seed multiplicity"));
    if(Mod(17,t)^(2^1100)==-1,error("unexpected primitive factor")));
  print("Both have valuation one in the same 17-seed; e0 bits ",logint(e0,2)+1);
};
