\\ Independent small-prime check of the order-two condition in Kellner 6.2.
\\ For odd character omega^(l-1), p B_(1,chi)=sum_a a chi(a).
\\ The Teichmuller lift of a mod p^3 equals a^(p^2) mod p^3.
check(top) = {
  my(pairs=0, special=0, first=List());
  bernvec(top\2);
  forprime(p=3,top,
    forstep(l=2,p-3,2,
      if(numerator(bernfrac(l))%p==0,
        my(q=p^3, exponent=1+p^2*(l-1));
        my(res=lift(sum(a=1,p-1,Mod(a,q)^exponent)));
        if(res%p^2, error("missing first-order divisibility", [p,l]));
        if(res==0,special++);
        if(p<=100,listput(first,[p,l,res/p^2]));
        pairs++;
      )
    )
  );
  print("p <= ",top,"; irregular pairs = ",pairs,"; special pairs = ",special);
  print("[p, l, B_(1,chi)/p mod p] for p<=100: ",Vec(first));
}
check(997);
quit
