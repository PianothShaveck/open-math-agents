// Exhaustive filter for the least x with Phi_11(x) x-smooth.
// Scores use integer upper bounds on the base-2 logarithm. Every survivor
// is checked by exact division. The exponent of a repeated prime is exact.
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <gmpxx.h>

using u64 = std::uint64_t;
using u128 = unsigned __int128;

u64 mulmod(u64 a, u64 b, u64 mod) { return u128(a)*b % mod; }
u64 power(u64 a, u64 n, u64 mod) {
    u64 y = 1;
    for (; n; n >>= 1, a = mulmod(a,a,mod))
        if (n & 1) y = mulmod(y,a,mod);
    return y;
}
mpz_class cyclotomic(u64 x,unsigned order) {
    mpz_class v = 1;
    for (unsigned j=1; j<order; ++j) v = v*x + 1;
    return v;
}
unsigned valuation(mpz_class v, u64 p) {
    unsigned e=0;
    while (mpz_divisible_ui_p(v.get_mpz_t(),p)) {
        mpz_divexact_ui(v.get_mpz_t(),v.get_mpz_t(),p); ++e;
    }
    return e;
}
int main(int argc,char **argv) {
    if (argc < 2 || argc > 4) return 1;
    u64 N=std::stoull(argv[1]);
    u64 L=argc>=3 ? std::stoull(argv[2]) : 1;
    unsigned order=argc==4 ? std::stoul(argv[3]) : 11;
    if (order!=3 && order!=5 && order!=7 && order!=11) return 1;
    if (N<2 || N>4000000000ULL || L<1 || L>N) return 1;
    std::vector<bool> composite(N+1);
    for (u64 p=2;p*p<=N;++p) if (!composite[p])
        for (u64 j=p*p;j<=N;j+=p) composite[j]=true;
    std::vector<std::uint8_t> score(N-L+1);
    std::vector<u64> primes{order};
    auto first = [L](u64 r,u64 step){
        if (r >= L) return r;
        return r + (1+(L-r-1)/step)*step;
    };
    auto add = [&](u64 x,unsigned w) {
        unsigned value = score[x-L]+w;
        score[x-L] = value > 255 ? 255 : value;
    };
    for (u64 j=first(order+1,order);j<=N;j+=order) add(j,(std::bit_width(order)+1)/2);
    for (u64 p=2*order+1;p<=N;p+=2*order) {
        if (composite[p]) continue;
        primes.push_back(p);
        u64 r=1;
        for (u64 a=2;r==1;++a) r=power(a,(p-1)/order,p);
        u64 mod=p*p, g=power(r,p,mod), y=1;
        unsigned bits=(std::bit_width(p)+1)/2;
        for (unsigned j=1;j<order;++j) {
            y=mulmod(y,g,mod);
            for (u64 x=first(y%p+p,p);x<=N;x+=p) add(x,bits);
            for (u64 x=first(y,mod);x<=N;x+=mod) if (x>=p)
                add(x,(valuation(cyclotomic(x,order),p)-1)*bits);
        }
    }
    u64 checked=0;
    for (u64 x=std::max<u64>(L,2);x<=N;++x) {
        if (score[x-L] <= ((order-1)/2)*(std::bit_width(x)-1)) continue;
        ++checked;
        auto value=cyclotomic(x,order), residual=value;
        std::vector<std::pair<u64,unsigned>> factors;
        for (u64 p:primes) {
            if (p>x || residual==1) break;
            unsigned e=valuation(residual,p);
            if (!e) continue;
            factors.emplace_back(p,e);
            for (unsigned i=0;i<e;++i) residual/=p;
        }
        if (residual!=1) continue;
        std::cout<<"first x from "<<L<<": "<<x<<" Phi_"<<order<<" "<<value<<" =";
        for (auto [p,e]:factors) std::cout<<" "<<p<<"^"<<e;
        std::cout<<" exact candidates "<<checked<<"\n";
        return 0;
    }
    std::cout<<"no x in ["<<L<<","<<N<<"]; exact candidates "<<checked<<"\n";
}
