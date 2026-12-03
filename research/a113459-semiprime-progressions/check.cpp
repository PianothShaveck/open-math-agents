#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>

using u64 = std::uint64_t;

std::vector<int> primes_through(int n) {
    std::vector<bool> prime(n + 1, true);
    std::vector<int> primes;
    for (int p = 2; p <= n; ++p) {
        if (!prime[p]) continue;
        primes.push_back(p);
        for (u64 k = u64(p) * p; k <= u64(n); k += p) prime[k] = false;
    }
    return primes;
}

bool prime_by_division(u64 x, const std::vector<int>& primes) {
    for (int p : primes) {
        if (u64(p) * p > x) return x >= 2;
        if (x % p == 0) return x == u64(p);
    }
    throw std::logic_error("insufficient divisors");
}

bool distinct_semiprime(u64 x, const std::vector<int>& primes) {
    for (int p : primes) {
        if (u64(p) * p > x) return false;
        if (x % p == 0) return u64(p) != x / p && prime_by_division(x / p, primes);
    }
    throw std::logic_error("insufficient divisors");
}

int main() {
    const auto primes = primes_through(100100);
    int count = 0;
    u64 largest_offset = 0;
    for (std::size_t j = 0; primes[j] <= 100000; ++j) {
        u64 p = primes[j], q = primes[j + 1];
        u64 low = p * (p - 1), high = p * q;
        u64 r = low;
        while (r <= high && !prime_by_division(r, primes)) ++r;
        if (r > high) throw std::logic_error("empty prime interval");
        largest_offset = std::max(largest_offset, r - low);
        ++count;
    }
    std::cout << count << " consecutive-prime intervals for p <= 100000; "
              << "largest offset to first prime " << largest_offset << '\n';
    for (u64 q : {5, 7, 11, 13}) {
        const u64 p = 3, n = p * (p - 1), s = p * q;
        for (u64 d = 1; d <= 1000000; ++d) {
            if (std::gcd(d, s) != 1) continue;
            u64 i = 0;
            while (i < n && distinct_semiprime(s + i*d, primes)) ++i;
            if (i != n) continue;
            if (distinct_semiprime(s + n*d, primes)) throw std::logic_error("length bound");
            std::cout << "start " << s << ", first difference " << d << ", terms";
            for (i = 0; i < n; ++i) std::cout << ' ' << s + i*d;
            std::cout << '\n';
            break;
        }
    }
}
