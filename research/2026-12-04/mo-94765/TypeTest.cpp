#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>

// The signed statistic uses only digit sums of products from the question.
std::array<int,10000> digits{};
int sumdigits(long long x) {
  return digits[x%10000]+digits[(x/10000)%10000]+digits[x/100000000];
}
int main() {
  for(int n=1;n<10000;++n) digits[n]=digits[n/10]+n%10;
  for(int q: {10,100,1000}) {
    int leastFive=1000000, greatestOther=-1000000;
    for(int x=1;x<10*q;++x) if(x%10) {
      auto pairSum=[&](int t) {return sumdigits(1LL*(5*q+t)*x)+sumdigits(1LL*(5*q-t)*x);};
      int value=0;
      for(int t=2;t<q;t+=2) if(t%5) value+=pairSum(t-1)-pairSum(t);
      assert(value%9==0);
      if(x<3*q) {
        auto nearPair=[&](int t) {return sumdigits(1LL*(q+t)*x)+sumdigits(1LL*(q-t)*x);};
        int near=0;
        for(int t=2;t<q;t+=2) if(t%5) near+=nearPair(t-1)-nearPair(t);
        assert(near%9==0);
        near/=9;
        if(x%5==0) assert(30*near>=11*q);
        else assert(3*near<=q-1);
      }
      value/=9;
      if(x%5==0) {
        assert(90*value>=26*q+10);
        leastFive=std::min(leastFive,value);
      } else {
        assert(9*value<=q-1);
        greatestOther=std::max(greatestOther,value);
      }
    }
    std::cout<<"Q="<<q<<" min (5 divides x)="<<leastFive
             <<" max (5 does not divide x)="<<greatestOther<<'\n';
  }
}
