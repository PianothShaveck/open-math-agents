#include <algorithm>
#include <charconv>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string_view>
#include <vector>

using u64 = std::uint64_t;
constexpr auto missing = std::numeric_limits<std::uint16_t>::max();

static unsigned isqrt(u64 n) {
    auto root = static_cast<unsigned>(std::sqrt(static_cast<double>(n)));
    while (u64(root + 1) * (root + 1) <= n) ++root;
    while (u64(root) * root > n) --root;
    return root;
}

// For a given difference d^2, only the smallest possible z in z^2+w^2
// matters: the smaller it is, the easier it is to satisfy z <= y.
static bool has_gap(unsigned n, unsigned d, const std::vector<std::uint16_t>& small) {
    const unsigned gap = d*d;
    if (u64(gap)*gap > n) return false;
    unsigned y = (isqrt(2*u64(n)-u64(gap)*gap)-gap)/2;
    for (;;) {
        unsigned x = y+gap;
        const unsigned m = n-u64(x)*x-u64(y)*y;
        const unsigned z = small[m];
        if (z <= y) {
            unsigned w = isqrt(m-z*z);
            if (u64(x)*x+u64(y)*y+u64(z)*z+u64(w)*w != n || w < z)
                throw std::logic_error("failed witness");
            return true;
        }
        if (y == 0) return false;
        --y;
    }
}

int main(int argc, char** argv) {
    unsigned limit = 10000000;
    if (argc == 2) {
        std::string_view input(argv[1]);
        auto [p, ec] = std::from_chars(input.begin(),input.end(),limit);
        if (ec != std::errc{} || p != input.end() || limit > 1000000000) return 2;
    }
    std::vector<std::uint16_t> small(std::size_t(limit)+1,missing);
    for (unsigned z=0; 2*u64(z)*z<=limit; ++z) {
        unsigned end = isqrt(limit-u64(z)*z);
        for (unsigned w=z; w<=end; ++w) {
            auto& first = small[u64(z)*z+u64(w)*w];
            if (first == missing) first = static_cast<std::uint16_t>(z);
        }
    }
    unsigned exceptions=0, unresolved=0;
    for (unsigned n=1; n<=limit; n+=2) {
        if (has_gap(n,0,small)) continue;
        ++exceptions;
        unsigned d=1;
        while (u64(d)*d*d*d<=n && !has_gap(n,d,small)) ++d;
        if (u64(d)*d*d*d>n) {++unresolved; std::cout << "unresolved "; }
        std::cout << n << " " << d << "\n";
    }
    std::cout << "limit=" << limit << " no_equal_pair=" << exceptions
              << " unresolved=" << unresolved << "\n";
}
