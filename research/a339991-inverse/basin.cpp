// Integer certificate for four inverse paths per three bits in weighted count.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>

namespace {
constexpr int modulus = 3 * 5 * 7 * 11 * 13 * 17;
constexpr int cap = 255;
constexpr int seed_residue = 183202;
using Weights = std::vector<std::uint16_t>;

// Each binary extension is injective when its parent and its last bit are specified.
// Odd children must have a certified nontrivial divisor whenever the original seed exceeds 17.
Weights one_step(const Weights& weight, const std::vector<int>& odd_child) {
    Weights next(modulus);
    for (int r = 0; r < modulus; ++r) {
        int even = (2 * r) % modulus;
        int odd = odd_child[r];
        next[r] = weight[even] + (odd < 0 ? 0 : weight[odd]);
    }
    return next;
}

bool valid_word(int r, int word) {
    constexpr std::array<int, 6> primes{3, 5, 7, 11, 13, 17};
    for (int bit = 2; bit >= 0; --bit) {
        int b = (word >> bit) & 1;
        r = 2*r+b;
        if (b && std::none_of(primes.begin(), primes.end(), [r](int p){ return r%p == 0; }))
            return false;
    }
    return true;
}
}

int main(int argc, char** argv) {
    Weights weight(modulus, cap);
    weight[0] = 0;
    std::vector<int> odd_child(modulus, -1);
    for (int r = 0; r < modulus; ++r) {
        int odd = (2*r+1) % modulus;
        if (std::gcd(odd, modulus) > 1) odd_child[r] = odd;
    }
    int rounds = 0;
    while (true) {
        auto sum = one_step(one_step(one_step(weight, odd_child), odd_child), odd_child);
        Weights next = weight;
        for (int r = 0; r < modulus; ++r)
            next[r] = std::min<int>(weight[r], sum[r] / 4);
        if (next == weight) break;
        weight.swap(next);
        ++rounds;
    }
    // Independent check: expand all eight words and trial-divide their odd prefixes.
    for (int r = 0; r < modulus; ++r) {
        unsigned sum = 0;
        for (int word = 0; word < 8; ++word)
            if (valid_word(r, word)) sum += weight[(8*r+word) % modulus];
        if (sum < 4u*weight[r]) throw std::logic_error("failed local inequality");
    }
    if (weight.at(seed_residue) != 152 ||
        *std::max_element(weight.begin(), weight.end()) != cap)
        throw std::logic_error("failed seed or weight bound");
    std::cout << "modulus " << modulus << ", decreasing rounds " << rounds << "\n"
              << "verified all " << modulus << " weighted inequalities\n"
              << "weight[" << seed_residue << "] = " << weight[seed_residue]
              << ", maximum " << cap << "\n";
    if (argc == 2) {
        std::ofstream out(argv[1], std::ios::binary);
        for (auto v : weight) out.put(static_cast<char>(v));
        if (!out) throw std::runtime_error("could not write weight table");
    }
}
