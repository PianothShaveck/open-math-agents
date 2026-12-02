weight(m) = {
  my(w=m/gcd(m,24), divisors=factor(m)[,1]);
  foreach(divisors,q,if(q>=5,w=w/q*(q-2)));
  w
};
multiplicity(m) = 1+(m%16==8 && m%3!=0);
matrixgcd(m) = gcd(fibonacci(m),fibonacci(m+1)-1);
primitivepart(m) = {
  my(a=matrixgcd(m), divisors=factor(m)[,1]);
  foreach(divisors,q,
    my(h=gcd(a,matrixgcd(m/q)));
    while(h>1, a/=h; h=gcd(a,h))
  );
  a
};
verify(limit) = {
  my(cert=readvec("factors.txt"), j=0, last=0);
  forstep(m=2,24*(2*limit)^2,2,
    if(weight(m)>limit*multiplicity(m),next);
    j++; last=m;
    if(j>#cert || cert[j][1]!=m,error("missing period ",m));
    my(f=cert[j][2], a=primitivepart(m));
    if(f!=Set(f) || prod(i=1,#f,f[i])!=a,error("bad factors at ",m));
    foreach(f,p,if(!isprime(p),error("composite factor at ",m)))
  );
  if(j!=#cert,error("extra records"));
  print(j," candidate periods verified; largest ",last,"; cover needs at least ",limit+1," WSS primes.")
};
iferr(verify(64),E,print(E);quit(1));
quit(0);
