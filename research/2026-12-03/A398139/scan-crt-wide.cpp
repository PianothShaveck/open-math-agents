#include <gmpxx.h>
#include <array>
#include <compare>
#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using U = uint64_t;
struct Wide {
    std::array<U, 4> limbs;
    Wide(U n = 0) : limbs{n, 0, 0, 0} {}
    explicit operator U() const { return limbs[0]; }
    explicit operator bool() const {
        return limbs[0] || limbs[1] || limbs[2] || limbs[3];
    }

    bool operator==(const Wide&) const = default;
    std::strong_ordering operator<=>(const Wide& other) const {
        for (int i = 3; i >= 0; --i) {
            if (limbs[i] != other.limbs[i]) return limbs[i] <=> other.limbs[i];
        }
        return std::strong_ordering::equal;
    }

    Wide operator+(const Wide& other) const {
        Wide out;
        unsigned __int128 carry = 0;
        for (unsigned i = 0; i < 4; ++i) {
            carry += static_cast<unsigned __int128>(limbs[i]) + other.limbs[i];
            out.limbs[i] = U(carry);
            carry >>= 64;
        }
        return out;
    }

    Wide operator-(const Wide& other) const {
        Wide out;
        U borrow = 0;
        for (unsigned i = 0; i < 4; ++i) {
            U diff = limbs[i] - other.limbs[i];
            out.limbs[i] = diff - borrow;
            borrow = (limbs[i] < other.limbs[i]) || (diff < borrow);
        }
        return out;
    }

    Wide operator*(U scale) const {
        Wide out;
        unsigned __int128 carry = 0;
        for (unsigned i = 0; i < 4; ++i) {
            carry += static_cast<unsigned __int128>(limbs[i]) * scale;
            out.limbs[i] = U(carry);
            carry >>= 64;
        }
        return out;
    }

    Wide operator/(U d) const {
        Wide out;
        unsigned __int128 remainder = 0;
        for (int i = 3; i >= 0; --i) {
            remainder = (remainder << 64) | limbs[i];
            out.limbs[i] = U(remainder / d);
            remainder %= d;
        }
        return out;
    }

    U operator%(U d) const {
        unsigned __int128 remainder = 0;
        for (int i = 3; i >= 0; --i) {
            remainder = ((remainder << 64) | limbs[i]) % d;
        }
        return U(remainder);
    }

    Wide& operator*=(U d) { return *this = *this * d; }
    Wide& operator/=(U d) { return *this = *this / d; }
};
using Mask = unsigned __int128;
const Mask nonsmooth = ~Mask(0);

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
    std::vector<Wide> left, suffix;
    unsigned right_fixed;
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
        if (primes.size() >= 127) throw std::invalid_argument("support mask too short");
        for (U p : primes) {
            if (p > minimum_prime) break;
            const Wide base = modulus / p;
            U inv = 1;
            while (inv * (base % p) % p != 1) ++inv;
            Wide negative = modulus - base * inv;
            if (p == 2) choices.push_back({0, negative});
            else choices.push_back({0, negative, add(negative, negative)});
        }
        split = choices.size() / 2 - 1;
        right_fixed = choices.size() > 25 ? 4 : 0;
        std::cout << "bound " << str(bound) << " forced through " << minimum_prime
                  << " largest allowable prime " << primes.back() << " modulus " << str(modulus) << std::endl;
    }

    Wide add(Wide x, Wide y) const {
        return x >= modulus - y ? x - (modulus - y) : x + y;
    }

    Wide sub(Wide x, Wide y) const {
        return x >= y ? x - y : modulus - (y - x);
    }

    Mask smooth_mask(Wide m) const {
        Mask result = 0;
        for (unsigned i = 0; i < primes.size(); ++i) {
            U p = primes[i];
            if (Wide(p) * p > m) break;
            if (m % p) continue;
            result |= Mask(1) << i;
            do m /= p; while (m % p == 0);
        }
        if (m == 1) return result;
        if (m > primes.back()) return nonsmooth;
        auto it = std::lower_bound(primes.begin(), primes.end(), U(m));
        if (it == primes.end() || *it != m) return nonsmooth;
        return result | (Mask(1) << (it - primes.begin()));
    }

    bool test(Wide m) {
        ++checked;
        Mask a = smooth_mask(m);
        if (a == nonsmooth) return false;
        ++smooth_first;
        Mask b = smooth_mask(m + 1);
        if (b == nonsmooth) return false;
        ++smooth_pair;
        Mask c = smooth_mask(m + 2);
        if (c == nonsmooth) return false;
        ++smooth_triple;
        Mask full = a | b | c;
        unsigned last = 0;
        for (Mask t = full; (t >>= 1);) ++last;
        if ((full & (full + 1)) != 0) return false;
        std::cout << "COUNTEREXAMPLE " << str(m) << " largest prime "
                  << primes[last] << std::endl;
        return true;
    }

    void left_expand(unsigned i, Wide partial) {
        if (i == split) {
            left.push_back(partial);
            return;
        }
        for (Wide x : choices[i]) left_expand(i + 1, add(partial, x));
    }

    void tail_expand(unsigned i, Wide partial) {
        if (i == choices.size()) {
            suffix.push_back(partial);
            return;
        }
        for (const Wide& x : choices[i]) tail_expand(i + 1, add(partial, x));
    }

    bool raw_range(const Wide& b, const Wide& low, const Wide& high, size_t& cursor) {
        if (b > high) return false;
        Wide lo = b < low ? low - b : Wide(0);
        Wide hi = high - b;
        while (cursor && left[cursor - 1] >= lo) --cursor;
        for (size_t j = cursor; j < left.size() && left[j] <= hi; ++j) {
            if (test(add(left[j], b))) return true;
        }
        return false;
    }

    bool scan_rotated(const Wide& origin) {
        constexpr unsigned low = 441;
        const Wide start_high = modulus + low;
        const Wide stop_high = modulus + bound;
        const Wide wrap = modulus - origin;
        size_t first = left.size(), second = left.size();
        auto cut = std::lower_bound(suffix.begin(), suffix.end(), wrap);
        for (auto i = cut; i != suffix.end(); ++i) {
            const Wide b = *i - wrap;
            if (raw_range(b, low, bound, first) || raw_range(b, start_high, stop_high, second)) return true;
        }
        for (auto i = suffix.begin(); i != cut; ++i) {
            const Wide b = *i + origin;
            if (raw_range(b, low, bound, first) || raw_range(b, start_high, stop_high, second)) return true;
        }
        return false;
    }

    bool right_expand(unsigned i, Wide partial) {
        if (i == split + right_fixed) return scan_rotated(partial);
        for (const Wide& x : choices[i]) {
            if (right_expand(i + 1, add(partial, x))) return true;
        }
        return false;
    }

    void run() {
        left_expand(0, 0);
        std::sort(left.begin(), left.end());
        tail_expand(split + right_fixed, 0);
        std::sort(suffix.begin(), suffix.end());
        std::cout << "stored residues " << left.size() << " and " << suffix.size() << std::endl;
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


