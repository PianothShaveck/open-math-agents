#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>

// Compare the first odd-prime binary prefix with the powers-of-two formula.
int main(int argc, char **argv) {
    const unsigned limit = argc == 2 ? std::stoul(argv[1]) : 1u << 22;
    if (limit == 0 || limit > (1u << 27)) throw std::invalid_argument("limit");
    std::vector<bool> prime(limit + 1, true), boundary(limit + 1);
    prime[0] = prime[1] = false;
    for (unsigned p = 2; p <= limit / p; ++p) {
        if (prime[p])
            for (unsigned j = p * p; j <= limit; j += p) prime[j] = false;
    }
    for (unsigned p = 3; p <= limit; p += 2) {
        if (!prime[p]) continue;
        for (auto base : {p, p + 1})
            for (std::uint64_t q = base; q <= limit; q *= 2) boundary[q] = true;
    }
    std::vector<unsigned> first(limit + 1);
    unsigned count = 0;
    for (unsigned n = 1; n <= limit; ++n) {
        first[n] = (n % 2 && prime[n]) ? n : first[n / 2];
        if ((first[n] != first[n - 1]) != boundary[n]) return EXIT_FAILURE;
        count += boundary[n];
        if (n >= 1024 && (n & (n - 1)) == 0)
            std::cout << n << " " << count << " " << count * std::log(n) / n << "\n";
    }
    std::cout << "Checked " << limit << " adjacent pairs. Columns: limit, distinct-anchor pairs, count*log(limit)/limit.\n";
}