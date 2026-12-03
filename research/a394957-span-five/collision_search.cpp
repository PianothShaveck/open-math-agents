#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <gmpxx.h>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {

using Fingerprint = std::uint64_t;

struct Entry {
    Fingerprint key;
    std::uint32_t pair;
};

struct Collision {
    unsigned i, j, k, l;
};

// Indices are below 2^16. The sentinel 0 cannot equal an encoded pair.
std::uint32_t pack(unsigned i, unsigned j) {
    return (i << 16 | j) + 1;
}

std::pair<unsigned, unsigned> unpack(std::uint32_t pair) {
    --pair;
    return {pair >> 16, pair & 65535U};
}

std::size_t mix(Fingerprint key) {
    key ^= key >> 30;
    key *= 0xbf58476d1ce4e5b9ULL;
    key ^= key >> 27;
    key *= 0x94d049bb133111ebULL;
    return static_cast<std::size_t>(key ^ (key >> 31));
}

bool square(unsigned n) {
    unsigned root = static_cast<unsigned>(std::sqrt(n));
    while (root * root < n) ++root;
    while (root * root > n) --root;
    return root * root == n;
}

bool classified(unsigned n) {
    return n == 6 || n == 7 || n == 19 || n == 52 ||
        (n >= 12 && (square(n + 2) || square(n + 3) || square(n + 4)));
}

std::vector<Collision> search(unsigned n, std::vector<Entry>& table) {
    const unsigned half = n / 2;
    const std::uint64_t pairs = std::uint64_t(half + 1) * (half + 2) / 2;
    const auto slots = std::bit_ceil((pairs * 5 + 2) / 3);
    table.assign(slots, {0, 0});
    const auto mask = table.size() - 1;
    std::vector<mpz_class> coefficients(half + 1);
    std::vector<Fingerprint> fingerprints(half + 1);
    coefficients[0] = 1;
    fingerprints[0] = 1;
    for (unsigned i = 1; i <= half; ++i) {
        mpz_mul_ui(coefficients[i].get_mpz_t(), coefficients[i - 1].get_mpz_t(), n - i + 1);
        mpz_divexact_ui(coefficients[i].get_mpz_t(), coefficients[i].get_mpz_t(), i);
        fingerprints[i] = coefficients[i].get_ui();
    }

    std::vector<Collision> collisions;
    mpz_class lhs, rhs;
    for (unsigned i = 0; i <= half; ++i) {
        for (unsigned j = i; j <= half; ++j) {
            const auto key = fingerprints[i] + fingerprints[j];
            std::size_t pos = mix(key) & mask;
            bool represented = false;
            while (table[pos].pair != 0) {
                if (table[pos].key == key) {
                    auto [k, l] = unpack(table[pos].pair);
                    lhs = coefficients[i] + coefficients[j];
                    rhs = coefficients[k] + coefficients[l];
                    if (lhs == rhs) {
                        if (!(k < i && i <= j && j < l) ||
                            3 * static_cast<std::uint64_t>(l) <= n + 1)
                            throw std::logic_error("collision violates its necessary order");
                        collisions.push_back({k, l, i, j});
                        represented = true;
                        break;
                    }
                }
                pos = (pos + 1) & mask;
            }
            if (!represented) table[pos] = {key, pack(i, j)};
        }
    }
    return collisions;
}

}  // namespace

int main(int argc, char** argv) {
    static_assert(std::numeric_limits<unsigned long>::digits >= 64);
    if (argc != 3) return 2;
    const auto raw_start = std::stoul(argv[1]);
    const auto raw_last = std::stoul(argv[2]);
    if (raw_start > raw_last || raw_last > 16'000) return 2;
    const auto start = static_cast<unsigned>(raw_start);
    const auto last = static_cast<unsigned>(raw_last);
    std::vector<Entry> table;
    unsigned mismatches = 0;
    unsigned largest_span = 0;
    unsigned collided_rows = 0;
    for (unsigned n = start; n <= last; ++n) {
        const auto collisions = search(n, table);
        const bool observed = !collisions.empty();
        mismatches += observed != classified(n);
        collided_rows += observed;
        if (observed != classified(n))
            std::cout << "unexpected row=" << n << " collision=" << observed << std::endl;
        for (auto [i, j, k, l] : collisions) {
            largest_span = std::max(largest_span, j - i);
            std::cout << n << ' ' << i << ' ' << j << ' ' << k << ' ' << l << '\n';
        }
        if (n % 100 == 0) std::cerr << "checked through " << n << '\n';
    }
    std::cout << "range=[" << start << ',' << last << "] collided_rows=" << collided_rows
              << " largest_span=" << largest_span << " mismatches=" << mismatches << '\n';
    return mismatches != 0;
}
