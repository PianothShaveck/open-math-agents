// Exact monotone-interval checker. Each variable is an exponent in [lo,infty)
// or one fixed exponent. Squarefree primes correspond to exponent one.
#include <gmpxx.h>
#include <algorithm>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <map>
#include <utility>
#include <vector>

using Q = mpq_class;
using Z = mpz_class;
struct Base {
  unsigned p, lo;
  bool fixed;
};
using Box = std::vector<Base>;
std::map<std::pair<unsigned,unsigned>,Q> cache;
unsigned long long nodes;

Q ratio(unsigned p,unsigned e) {
  auto key=std::make_pair(p,e);
  auto it=cache.find(key);
  if(it!=cache.end()) return it->second;
  Z x;
  mpz_ui_pow_ui(x.get_mpz_t(),p,e);
  Q r(p*x-1,(p-1)*(x+1));
  r.canonicalize();
  cache.emplace(key,r);
  return r;
}
void report(const Box& box) {
  Z n=1;
  for(auto b:box) if(b.lo>1) {
    Z power;mpz_ui_pow_ui(power.get_mpz_t(),b.p,b.lo);
    n*=power;
  }
  std::cout<<" core "<<n<<std::flush;
}
void walk(Box& box,const Q& lower,const Q& upper,const Q& target) {
  ++nodes;
  if(lower==target){report(box);return;}
  if(lower>target || upper<=target) return;
  int pick=-1, unfixed=0;
  Q largest=0;
  for(size_t i=0;i<box.size();++i) if(!box[i].fixed) {
    ++unfixed;
    auto b=box[i];
    Q width=Q(b.p,b.p-1)/ratio(b.p,b.lo);
    if(width>largest) {largest=width;pick=static_cast<int>(i);}
  }
  if(unfixed==0)return;
  auto &b=box[pick];
  Q lowFactor=ratio(b.p,b.lo), hiFactor(b.p,b.p-1);
  if(unfixed==1) {
    Q need=target*lowFactor/lower;
    Z A=need.get_num(), B=need.get_den(), den=b.p*B-(b.p-1)*A;
    Z num=(b.p-1)*A+B;
    if(den<=0 || num%den!=0)return;
    Z power=num/den, residual;
    Z p=b.p;
    unsigned e=mpz_remove(residual.get_mpz_t(),power.get_mpz_t(),p.get_mpz_t());
    if(residual==1 && e>=b.lo){
      unsigned prev=b.lo;b.lo=e;report(box);b.lo=prev;
    }
    return;
  }
  b.fixed=true;
  walk(box,lower,upper*lowFactor/hiFactor,target);
  b.fixed=false;
  ++b.lo;
  walk(box,lower*ratio(b.p,b.lo)/lowFactor,upper,target);
  --b.lo;
}
int main(int argc,char** argv){
  Box box;Q hi=1;
  for(int j=1;j<argc;++j){
    unsigned p=std::strtoul(argv[j],nullptr,10);
    if(p<2 || mpz_probab_prime_p(Z(p).get_mpz_t(),32)!=2 || (j>1 && p<=box.back().p)) return 2;
    box.push_back({p,1,false});hi*=Q(p,p-1);
  }
  for(unsigned c=2;Q(c)<hi;++c) {
    nodes=0;
    std::cout<<"pmax "<<box.back().p<<" target "<<c<<std::flush;
    walk(box,Q(1),hi,Q(c));
    std::cout<<" nodes "<<nodes<<" done"<<std::endl;
  }
}
