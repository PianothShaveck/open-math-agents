#include <iostream>
#include <vector>
int main() {
  constexpr int lim = 1000;
  std::vector<int> s(lim*lim);
  for(int n=1;n<lim*lim;++n) s[n]=s[n/10]+n%10;
  int tested=0, maximum=0;
  for(int b=2;b<lim;++b) if(b%10)
    for(int a=1;a<b;++a) if(a%10) {
      int n=1;
      while(n<b && s[n*a]==s[n*b])++n;
      if(n==b) {std::cout<<"unseparated "<<a<<' '<<b<<'\n';return 1;}
      ++tested;
      if(maximum<n)maximum=n;
    }
  std::cout<<tested<<" normalized pairs with b<1000, all separated; largest least multiplier "<<maximum<<'\n';
}
