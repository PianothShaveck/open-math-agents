// Independent search for small support in cyclotomic polynomials.
// The two bit arrays store Phi_n and its inverse over F_2, modulo X^512.
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <cmath>

using Word = std::uint64_t;
constexpr int words = 8, length = 64 * words;
using Series = std::array<Word,words>;

bool bit(const Series& f,int i){return (f[i/64]>>(i%64)) & 1;}
Series composeMultiply(const Series& f,int p,const Series& g) {
    Series h = g;
    for(int e=1; e*p<length; ++e) {
        if(!bit(f,e)) continue;
        int offset=e*p/64, shift=e*p%64;
        for(int j=offset; j<words; ++j) h[j]^=g[j-offset]<<shift;
        if(shift) for(int j=offset+1; j<words; ++j) h[j]^=g[j-offset-1]>>(64-shift);
    }
    return h;
}

int lowerBound(const Series& f, int degree) {
    // All nonconstant Phi for indices >1 are reciprocal. Only odd
    // coefficients are counted, so pairs provide a rigorous lower bound.
    int n = std::min(length,(degree+1)/2);
    int ones=0;
    for(int j=0;j<n/64;j++) ones+=std::popcount(f[j]);
    if(n%64) ones+=std::popcount(f[n/64]&((Word(1)<<(n%64))-1));
    return 2*ones + ((degree%2==0 && degree/2<length) ? bit(f,degree/2):0);
}

std::vector<int> primes, factors;
unsigned long long nodes=0,survivors=0,dead=0;
int bound, primeCap;

void visit(const Series& f,const Series& inv,int first,int degree) {
    if(!factors.empty()) {
        ++nodes;
        if(lowerBound(f,degree)<=bound) {
            ++survivors;
            for(int p:factors) std::cout << p << ' ';
            std::cout << '\n';
        }
    }
    for(int j=first;j<(int)primes.size();++j) {
        int p=primes[j];
        // For all extensions by primes >=p, the prefix up to x^(p-1)
        // is either f or inv depending on the number of inserted primes.
        // For nonempty extensions, if both prefixes have too many pairs,
        // skip them. Degree of every extension is at least degree*(p-1).
        if(degree*(p-1)>=2*p) {
            auto cnt=[&](const Series& a){
                int z=0;
                for(int l=0;l<p/64;l++) z+=std::popcount(a[l]);
                if(p%64) z+=std::popcount(a[p/64]&((Word(1)<<(p%64))-1));
                return z;
            };
            if(2*cnt(f)>bound && 2*cnt(inv)>bound){++dead;break;}
        }
        Series newF=composeMultiply(f,p,inv);
        Series newInv=composeMultiply(inv,p,f);
        factors.push_back(p);
        visit(newF,newInv,j+1,std::min(2*length+2,degree*(p-1)));
        factors.pop_back();
    }
}

int main(int argc,char**argv){
    bound=argc>1 ? std::atoi(argv[1]):99;
    if(bound<3||bound>=length) return 2;
    primeCap=argc>2 ? std::atoi(argv[2]):bound;
    for(int i=3;i<=primeCap;i+=2){
        bool prime=true;
        for(int t=3;t*t<=i;t+=2)if(i%t==0)prime=false;
        if(prime)primes.push_back(i);
    }
    Series f{},inv;f[0]=3;inv.fill(~Word(0));
    visit(f,inv,0,1);
    std::cerr << "bound="<<bound<<" primeChoices="<<primes.size()<<" nodes="<<nodes
             <<" prunedGroups="<<dead<<" survivors="<<survivors<<"\n";
}
