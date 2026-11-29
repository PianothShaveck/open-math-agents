#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using u64 = std::uint64_t;

// For p > 36 dividing x and 0 <= i <= 18, adding i to x changes
// only the units digit, and doubling that digit generates no carry.
static unsigned carries(u64 x, u64 p) {
    unsigned count = 0, carry = 0;
    while (x) {
        carry = (2 * (x % p) + carry >= p);
        count += carry;
        x /= p;
    }
    return count;
}

int main(int argc, char** argv) {
    if (argc != 3) return 2;
    u64 low = std::stoull(argv[1]), high = std::stoull(argv[2]);
    if (low < 19 || high < low || high > (1ULL << 48)) return 2;
    unsigned limit = 36;
    while (u64(limit + 1) * (limit + 1) <= high) ++limit;
    std::vector<bool> composite(limit + 1);
    std::vector<unsigned> primes;
    for (unsigned p = 2; p <= limit; ++p) {
        if (composite[p]) continue;
        primes.push_back(p);
        for (u64 v = u64(p)*p; v <= limit; v += p) composite[v] = true;
    }
    unsigned run = 0, longest = 0, exact = 0;
    u64 runEnd = 0, exactEnd = 0, survivors = 0;
    for (u64 a = low; a <= high; a += 1 << 18) {
        u64 b = std::min(high + 1, a + (1 << 18));
        std::vector<u64> rem(b-a);
        std::vector<bool> good(b-a, true);
        for (u64 x = a; x < b; ++x) rem[x-a] = x;
        for (auto p : primes) {
            for (u64 x = (a+p-1)/p*p; x < b; x += p) {
                auto j = x-a;
                if (!good[j]) continue;
                unsigned e = 0;
                do { rem[j] /= p; ++e; } while (rem[j] % p == 0);
                if (p > 36 && carries(x,p) < e) good[j] = false;
            }
        }
        for (u64 x = a; x < b; ++x) {
            auto p = rem[x-a];
            if (!good[x-a] || (p > 36 && carries(x,p) == 0)) { run = 0; continue; }
            ++run;
            if (run > longest) { longest = run; runEnd = x; }
            if (run >= 19) ++survivors;
            unsigned width = std::min(19u,run);
            if (width <= exact) continue;
            for (auto q : primes) {
                if (q > 36 || width <= exact) break;
                unsigned budget = carries(x,q);
                for (unsigned j = 0; j < width; ++j) {
                    u64 row = x-j;
                    unsigned e = 0;
                    while (row % q == 0) { row /= q; ++e; }
                    if (e > budget) { width = j; break; }
                    budget -= e;
                }
            }
            if (width > exact) { exact = width; exactEnd = x; }
        }
    }
    std::cout << low << " " << high << " longest_large " << longest << " endpoint " << runEnd
              << " full_large " << survivors << " best_exact " << exact << " endpoint " << exactEnd << "\n";
}
