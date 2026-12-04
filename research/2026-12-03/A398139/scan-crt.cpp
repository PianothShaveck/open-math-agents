#include <gmpxx.h>
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using U = uint64_t;
using Wide = unsigned __int128;
const U nonsmooth = std::numeric_limits<U>::max();

Wide parse(const std::string& decimal) {
    Wide value = 0;
    for (char c : decimal) {
        if (c < '0' || c > '9') throw std::invalid_argument("not a decimal");
        value = value * 10 + (c - '0');
    }
    return value;
}

std::string str(Wide value) {
    if (!value) return "0";
    std::string s;
    while (value) {
        s.push_back('0' + value % 10);
        value /= 10;
    }
    std::reverse(s.begin(), s.end());
    return s;
}

struct Search {
    Wide bound, modulus = 1;
    U minimum_prime;
    std::vector<U> primes;
    std::vector<std::vector<Wide>> choices;
    std::vector<Wide> left;
    U checked = 0, smooth_first = 0, smooth_pair = 0, smooth_triple = 0;
    unsigned split;

    Search(const char* limit, U marker) : bound(parse(limit)), minimum_prime(marker) {
        mpz_class product(1), upper(limit);
        upper += 2;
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
            if (p <= minimum_prime) modulus *= p;
        }
        if (modulus <= bound) throw std::invalid_argument("range must fit within one CRT period");
        if (primes.size() >= 63) throw std::invalid_argument("support mask too short");
        for (U p : primes) {
            if (p > minimum_prime) break;
            const Wide base = modulus / p;
            U inv = 1;
            while (inv * (base % p) % p != 1) ++inv;
            Wide negative = modulus - inv * base;
            if (p == 2) choices.push_back({0, negative});
            else choices.push_back({0, negative, add(negative, negative)});
        }
        split = choices.size() / 2;
        std::cout << "bound " << str(bound) << " forced through " << minimum_prime
                  << " largest allowable prime " << primes.back() << " modulus " << str(modulus) << std::endl;
    }

    Wide add(Wide x, Wide y) const {
        return x >= modulus - y ? x - (modulus - y) : x + y;
    }

    Wide sub(Wide x, Wide y) const {
        return x >= y ? x - y : modulus - (y - x);
    }

    U smooth_mask(Wide m) const {
        U result = 0;
        for (unsigned i = 0; i < primes.size(); ++i) {
            U p = primes[i];
            if (Wide(p) * p > m) break;
            if (m % p) continue;
            result |= U(1) << i;
            do m /= p; while (m % p == 0);
        }
        if (m == 1) return result;
        if (m > primes.back()) return nonsmooth;
        auto it = std::lower_bound(primes.begin(), primes.end(), U(m));
        if (it == primes.end() || *it != m) return nonsmooth;
        return result | (U(1) << (it - primes.begin()));
    }

    bool test(Wide m) {
        ++checked;
        U a = smooth_mask(m);
        if (a == nonsmooth) return false;
        ++smooth_first;
        U b = smooth_mask(m + 1);
        if (b == nonsmooth) return false;
        ++smooth_pair;
        U c = smooth_mask(m + 2);
        if (c == nonsmooth) return false;
        ++smooth_triple;
        U full = a | b | c;
        if ((full & (full + 1)) != 0) return false;
        std::cout << "COUNTEREXAMPLE " << str(m) << " largest prime "
                  << primes[std::bit_width(full) - 1] << std::endl;
        return true;
    }

    void left_expand(unsigned i, Wide partial) {
        if (i == split) {
            left.push_back(partial);
            return;
        }
        for (Wide x : choices[i]) left_expand(i + 1, add(partial, x));
    }

    bool interval(Wide lo, Wide hi, Wide right) {
        auto i = std::lower_bound(left.begin(), left.end(), lo);
        for (; i != left.end() && *i <= hi; ++i) if (test(add(*i, right))) return true;
        return false;
    }

    bool right_expand(unsigned i, Wide partial) {
        if (i == choices.size()) {
            Wide lo = sub(441, partial), hi = sub(bound, partial);
            if (lo <= hi) return interval(lo, hi, partial);
            return interval(0, hi, partial) || interval(lo, modulus - 1, partial);
        }
        for (Wide x : choices[i]) {
            if (right_expand(i + 1, add(partial, x))) return true;
        }
        return false;
    }

    void run() {
        left_expand(0, 0);
        std::sort(left.begin(), left.end());
        std::cout << "stored residues " << left.size() << std::endl;
        right_expand(split, 0);
        std::cout << "finished CRT candidates " << checked << " smooth first " << smooth_first
                  << " smooth pair " << smooth_pair << " smooth triple " << smooth_triple << std::endl;
    }
};

int main(int argc, char** argv) {
    if (argc != 3) throw std::invalid_argument("provide bound and forced prime cap");
    Search search(argv[1], std::stoull(argv[2]));
    search.run();
}
