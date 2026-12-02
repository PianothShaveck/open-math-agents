#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <set>
#include <gmpxx.h>

using word = uint64_t;
using cpp_int = mpz_class;
using wide = unsigned __int128;

// For odd n an odd next root keeps the whole paired add/halve cascade in the same square band.
// If g=s*s-n, after v2(g) pairs we have s*s-odd, an even value; halve it completely.
// Each nonzero return is an actual forward iterate. GMP replays long trajectories.
word advance(word n) {
    if (!(n&1)) return n >> __builtin_ctzll(n);
    word r = static_cast<word>(std::sqrt(static_cast<double>(n)));
    while (wide(r)*r > n) --r;
    while (wide(r+1)*(r+1) <= n) ++r;
    word s=r+1;
    wide sq=wide(s)*s;
    if (s&1) {
        word g=static_cast<word>(sq-n);
        wide even=sq-(g>>__builtin_ctzll(g));
        if (even > std::numeric_limits<word>::max()) return 0;
        word a=static_cast<word>(even);
        return a>>__builtin_ctzll(a);
    }
    if (sq+n > std::numeric_limits<word>::max()) return 0;
    return static_cast<word>(sq+n);
}

bool exact_orbit(word start,word cutoff) {
    std::set<cpp_int> seen;
    cpp_int n=start;
    while (n>=cutoff && n!=11 && n!=1) {
        if (!seen.insert(n).second) {
            std::cout<<"CYCLE seed "<<start<<" repeated "<<n<<std::endl;
            return false;
        }
        if (seen.size()>=500000) {
            std::cout<<"UNRESOLVED seed "<<start<<std::endl;
            return false;
        }
        if ((n&1)==0) n>>=1;
        else {cpp_int s=sqrt(n)+1;n+=s*s;}
    }
    return true;
}

int main(int argc,char** argv) {
    if(argc!=3) return 1;
    word n=std::stoull(argv[1])|1ULL;
    const auto end=std::chrono::system_clock::from_time_t(std::stoll(argv[2]));
    const word batch=1000001;
    while(std::chrono::system_clock::now()<end) {
        word first=n;
        for(word k=0;k<batch;++k,n+=2) {
            if(n<=1 || n==11) continue;
            word x=n; unsigned j=0;
            do {
                word y=advance(x);
                if (!y || ++j>600) {
                    if(!exact_orbit(n,n)) return 2;
                    break;
                }
                x=y;
            } while(x>=n && x!=11);
        }
        std::cout<<"checked odd seeds "<<first<<".."<<n-2<<std::endl;
    }
    return 0;
}
