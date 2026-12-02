#include <gmpxx.h>
#include <iostream>

mpz_class root(const mpz_class& n) {
    mpz_class r;
    mpz_sqrt(r.get_mpz_t(), n.get_mpz_t());
    return r;
}

mpz_class peak(mpz_class n) {
    while (mpz_odd_p(n.get_mpz_t())) {
        const mpz_class s = root(n) + 1;
        n += s * s;
    }
    return n;
}

int main() {
    for (unsigned n = 64; n <= 200000; ++n)
        if (peak(n) > 224 * mpz_class(n) * root(n)) return 1;
    mpz_class p = 17, q = 12, w = 1;
    for (unsigned k = 0; k <= 128; ++k, w *= 4) {
        while (q < 12*w) {
            const mpz_class next = 3*q + 2*p;
            p = 4*q + 3*p;
            q = next;
        }
        const mpz_class n = 4*q*q - (4*w-1)/3;
        if (p*p != 2*q*q+1 || q > 84*w || n*root(n) > 168*peak(n))
            return 2;
    }
    std::cout << "Upper checked on [64,200000]; lower checked for k=0..128.\n";
}
