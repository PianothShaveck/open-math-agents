#include <gmpxx.h>
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

using U = uint64_t;
const U nonsmooth = std::numeric_limits<U>::max();

struct Search {
    U bound, cutoff;
    std::vector<U> primes;
    U checked = 0, passed = 0, solutions = 0;
    bool stop;

    Search(U cap, U lower, bool stop_at_hit) : bound(cap), cutoff(lower), stop(stop_at_hit) {
        mpz_class product(1), upper(cap + 2);
        upper *= upper * upper;
        for (U p = 2;; ++p) {
            bool prime = true;
            for (U q : primes) {
                if (q * q > p) break;
                if (p % q == 0) { prime = false; break; }
            }
            if (!prime) continue;
            product *= p;
            if (product > upper) break;
            primes.push_back(p);
        }
        if (primes.size() >= 63) throw std::invalid_argument("support mask too short");
        std::cout << "bound " << bound << " prime cap " << primes.back() << std::endl;
    }

    U smooth_mask(U m) const {
        U result = 0;
        for (unsigned i = 0; i < primes.size(); ++i) {
            U p = primes[i];
            if (p * p > m) break;
            if (m % p) continue;
            result |= U(1) << i;
            do m /= p; while (m % p == 0);
        }
        if (m == 1) return result;
        auto it = std::lower_bound(primes.begin(), primes.end(), m);
        if (it == primes.end() || *it != m) return nonsmooth;
        return result | (U(1) << (it - primes.begin()));
    }

    bool test(U m, U mask, unsigned pmax) {
        if (m <= cutoff) return false;
        ++checked;
        U obligations = ((U(2) << pmax) - 1) & ~mask;
        while (obligations) {
            unsigned i = std::bit_width(obligations) - 1;
            U remainder = m % primes[i];
            if (remainder + 2 < primes[i]) return false;
            obligations ^= U(1) << i;
        }
        ++passed;
        U second = smooth_mask(m + 1);
        if (second == nonsmooth) return false;
        U third = smooth_mask(m + 2);
        if (third == nonsmooth) return false;
        U full = mask | second | third;
        if ((full & (full + 1)) != 0) return false;
        ++solutions;
        std::cout << "hit " << m << " largest prime " << primes[std::bit_width(full) - 1] << std::endl;
        return stop;
    }

    bool generate(U value, U mask, unsigned pi) {
        for (unsigned i = pi; i < primes.size(); ++i) {
            U p = primes[i];
            if (value > bound / p) break;
            U current = value;
            U updated = mask | (U(1) << i);
            do {
                current *= p;
                if (test(current, updated, i) || generate(current, updated, i + 1)) return true;
            } while (current <= bound / p);
        }
        return false;
    }
};

int main(int argc, char** argv) {
    if (argc != 3) throw std::invalid_argument("provide bound and cutoff");
    U B = std::stoull(argv[1]);
    U lower = std::stoull(argv[2]);
    Search scan(B, lower, lower >= 440);
    if (lower == 0 && B >= 1) std::cout << "hit 1 largest prime 3\n";
    scan.generate(1, 0, 0);
    std::cout << "finished smooth candidates " << scan.checked << " compatible with required divisors "
              << scan.passed << " hits " << scan.solutions << std::endl;
}
