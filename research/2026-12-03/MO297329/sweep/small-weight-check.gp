\\ Direct polynomial checks of the general threshold and the exact exceptional weight.
weight(f)=#select(a->a!=0, Vec(f));
check(bound)={
  my(cores=0, exceptional=0, ternary=0);
  forstep(n=3,bound,2,
    if(!issquarefree(n),next);
    my(fa=factor(n)[,1],p=fa[#fa],m=n/p,w=weight(polcyclo(n)));
    my(s=if(m==1,0,if(p%m==1,1,if(p%m==m-1,-1,0))));
    if((w<2*p)!=(#fa==1 || (#fa==2 && s!=0)),error("criterion",n));
    if(#fa>=3,ternary++);
    if(s!=0,
       my(d=eulerphi(m),f=polcyclo(m),h=1,S=0);
       for(i=1,m,S+=weight(h);h=(h*x)%f);
       if(w!=((p-s)/m)*S+s || S<2^omega(m)*d,error("exceptional formula",n));
       exceptional++;
    );
    cores++;
  );
  print("squarefree odd cores through ",bound,": ",cores,", with >=3 primes: ",ternary,", exceptional sign formulas: ",exceptional);
}
check(10001);
quit
