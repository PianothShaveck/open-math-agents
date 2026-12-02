#include <gmpxx.h>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>

using U = unsigned long;
struct Pair { U a, b; };

// (F_n,F_{n+1}) by binary doubling, low moduli only.
Pair fib_pair(const mpz_class& n, U mod) {
    U a=0, b=1;
    for (long i=static_cast<long>(mpz_sizeinbase(n.get_mpz_t(),2))-1; i>=0; --i) {
        const U c=a*((2*b+mod-a)%mod)%mod;
        const U d=(a*a+b*b)%mod;
        if (mpz_tstbit(n.get_mpz_t(),i)) { a=d; b=(c+d)%mod; }
        else { a=c; b=d; }
    }
    return {a,b};
}

U lucas(const mpz_class& k, U mod) {
    const auto f=fib_pair(k,mod);
    return (2*f.b+mod-f.a)%mod;
}
U rem(const mpz_class& x, U q) { return mpz_fdiv_ui(x.get_mpz_t(),q); }
mpz_class lcm(const mpz_class& a,U b) {
    mpz_class x;
    mpz_lcm_ui(x.get_mpz_t(),a.get_mpz_t(),b);
    return x;
}
bool prime(U n) {
    for (U d=2;d*d<=n;++d) if(n%d==0) return false;
    return n>=2;
}
struct Level { U p,m; mpz_class jump; };
struct System {
    mpz_class period;
    std::vector<Level> levels;
    explicit System(U z) {
        period=1;
        for (U p=2;p<=z+1;++p) if(prime(p)) period*=p;
        for (U p=2;p<=z;++p) if(prime(p)) {
            const U m=p*p;
            const U lucas_period=(p==2?6:p==5?20:p*(p*p-1));
            mpz_class jump=lcm(period,lucas_period);
            if(rem(jump,p)!=0 || rem(jump,m)==0 ||
               lucas(jump,m)!=2%m || lucas(jump+1,m)!=1) throw std::logic_error("period");
            levels.push_back({p,m,jump});
            period=jump*p;
        }
    }
    mpz_class witness(const mpz_class& n) const {
        mpz_class k=1;
        for (const auto& layer:levels) {
            const U p=layer.p,m=layer.m;
            const auto v=lucas(k,m);
            if(v%p==0) throw std::logic_error("Lucas unit");
            if(rem(k,m)*v%m==rem(n,m)) k+=layer.jump;
        }
        for(const auto& layer:levels) for(U h=0;h<3;++h) {
            const mpz_class idx=k+period*h;
            if(rem(idx,layer.m)*lucas(idx,layer.m)%layer.m==rem(n,layer.m))
                throw std::logic_error("failed witness");
        }
        return k;
    }
};
int main(){
    for(U z:{5UL,7UL,29UL,97UL}){
        System sys(z);
        const U count=(z<=7?44100:1500);
        for(U i=0;i<count;++i) {
            mpz_class n=i;
            if(z>7) n=(n*n+1)*12345678901234567UL;
            sys.witness(n);
        }
        std::cout << "z=" << z << " targets=" << count
                  << " period=" << sys.period << '\n';
    }
}
