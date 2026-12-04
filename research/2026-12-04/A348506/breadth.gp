row(p,e) = {
  my(z=p^e, r=((z*p-1)/(p-1))/(z+1), n=factor(numerator(r)), d=factor(denominator(r)));
  print(p," ",e," ",Vec(n[,1])," ",Vec(n[,2])," ",Vec(d[,1])," ",Vec(d[,2]))
};
{
forprime(p=2,300000,
 my(cap=if(p<=43,26,if(p<=200,18,if(p<=1500,10,if(p<=15000,7,3)))));
 for(e=2,cap,row(p,e))
)
}
quit
