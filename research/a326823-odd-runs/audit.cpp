#define main search_main
#include "search.cpp"
#undef main
#include <random>

// Use GMP integer square root and individual original operations, including
// intermediates bigger than 2^64. Determine the end of one block by parity.
bool check_one(word a) {
    mpz_class n=a;
    if(n%2 == 0) {
        do { n/=2; } while(n%2 == 0);
    } else {
        mpz_class root=sqrt(n)+1;
        if(root%2==0) n+=root*root;
        else {
            do {
                mpz_class s=sqrt(n)+1;
                n+=s*s;
                if(n%2 != 0) return false;
                n/=2;
            } while(n%2 != 0);
            while(n%2==0) n/=2;
        }
    }
    word result=advance(a);
    // Zero from the fast path means that it requests the full GMP fallback.
    return result==0 || n==result;
}

int main() {
    for(word n=1;n<=1000000;++n) if(!check_one(n)) return 1;
    std::mt19937_64 rng(20261202);
    for(int i=0;i<100000;++i) {
        word n=rng()|1;
        if(!check_one(n)) return 1;
    }
    std::cout<<"1000000 consecutive and 100000 seeded 64-bit inputs passed"<<std::endl;
    return 0;
}
