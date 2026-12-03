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
    // Runs are obtained independently from the direct anchors. For each H
    // compare their exact window count with sliding across prime boundaries.
    std::vector<unsigned> runs;
    unsigned start = 0;
    for (unsigned n = 1; n <= limit; ++n) {
        if (first[n] != first[n - 1]) {
            runs.push_back(n - start);
            start = n;
        }
    }
    runs.push_back(limit + 1 - start);
    std::cout << "window_gap H, nonconstant windows, count*log(limit)/limit, limiting constant\n";
    for (unsigned h : {1u, 2u, 3u, 4u, 7u, 8u, 10u, 16u}) {
        if (h > limit) continue;
        std::uint64_t clipped = 0, direct = 0;
        for (auto len : runs) clipped += std::min(h, len);
        unsigned lastCut = 0;
        for (unsigned n = 1; n <= limit; ++n) {
            if (boundary[n]) lastCut = n;
            if (n >= h && lastCut > n - h) ++direct;
        }
        if (clipped - h != direct) return EXIT_FAILURE;
        unsigned power = 1, k = 0;
        while (2 * power <= h) { power *= 2; ++k; }
        auto predicted = 2 * h + k + 1 + double(h) / power;
        std::cout << h << " " << direct << " " << direct * std::log(limit) / limit
                  << " " << predicted << "\n";
    }
    std::cout << "run length, count, fraction of observed runs\n";
    for (unsigned len = 1; len <= 16; ++len) {
        const auto freq = std::count(runs.begin(), runs.end(), len);
        std::cout << len << " " << freq << " " << double(freq) / runs.size() << "\n";
    }
    // Directly follow the actual map up to its first prime for a spaced sample.
    // The full count below treats prime prefixes as ordinary binary integers.
    for (unsigned n = 1; n <= limit; n += 1009) {
        unsigned value = n;
        while (value > 1 && (value % 2 == 0 || !prime[value]))
            value = value % 2 == 0 ? value / 2 : value - 1;
        if ((value > 1 ? value : 0u) != first[n]) return EXIT_FAILURE;
    }
    const unsigned half = limit / 2;
    if (half >= 1024) {
        std::cout << "max deletions, starts with an odd-prime prefix at that depth or sooner, fraction\n";
        for (unsigned depth : {0u, 1u, 2u, 4u, 6u, 8u}) {
            unsigned fast = 0;
            for (unsigned n = half; n < limit; ++n) {
                unsigned prefix = n;
                bool found = false;
                for (unsigned j = 0; j <= depth; ++j, prefix /= 2)
                    if (prefix % 2 && prime[prefix]) { found = true; break; }
                if (found != (first[n] >= (n >> depth))) return EXIT_FAILURE;
                fast += found;
            }
            std::cout << depth << " " << fast << " " << double(fast)/(limit-half) << "\n";
        }
    }
}
