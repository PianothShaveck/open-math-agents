// Search residue profiles near the Wave 1 70-point witness in [1,119].
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

using Bits = unsigned __int128;
using Clock = std::chrono::steady_clock;
constexpr int n = 119;
constexpr int target = 70;
constexpr int residues = 5;

bool free_fibre(std::uint32_t mask, int width) {
    for (int d = 1; 4 * d < width; ++d)
        if (mask & (mask >> d) & (mask >> (2 * d)) & (mask >> (3 * d)) & (mask >> (4 * d)))
            return false;
    return true;
}

int size(Bits mask) {
    return std::popcount(static_cast<std::uint64_t>(mask)) +
           std::popcount(static_cast<std::uint64_t>(mask >> 64));
}

struct Search {
    std::array<std::array<std::vector<Bits>, 18>, residues> domains;
    std::array<Bits, residues> fibre{};
    std::uint64_t checked = 0;

    Search() {
        for (int r = 0; r < residues; ++r) {
            const int first = r == 0 ? residues : r;
            const int width = (n - first) / residues + 1;
            std::array<Bits, 24> sites{};
            for (int i = 0; i < width; ++i) {
                sites[i] = Bits{1} << (first + residues * i - 1);
                fibre[r] |= sites[i];
            }
            for (std::uint32_t mask = 1; mask < (1U << width); ++mask) {
                const int card = std::popcount(mask);
                if (card < 15 || card > 17 || !free_fibre(mask, width)) continue;
                Bits mapped = 0;
                for (auto bits = mask; bits; bits &= bits - 1) mapped |= sites[std::countr_zero(bits)];
                domains[r][card].push_back(mapped);
            }
        }
    }

    Bits complete(Bits dense, int sparse, int needed) {
        ++checked;
        Bits available = fibre[sparse];
        const Bits possible = dense | available;
        for (int d = 1; 4 * d < n; ++d) {
            if (d % residues == 0) continue;
            const Bits starts = possible & (possible >> d) & (possible >> (2 * d)) &
                                (possible >> (3 * d)) & (possible >> (4 * d));
            const Bits used = starts | (starts << d) | (starts << (2 * d)) |
                              (starts << (3 * d)) | (starts << (4 * d));
            available &= ~used;
            if (size(available) < needed) return 0;
        }
        // Try every needed-size selection if the remaining fibre contains an AP.
        for (Bits sub = available; sub; sub = (sub - 1) & available) {
            if (size(sub) != needed) continue;
            bool free = true;
            for (int d = residues; 4 * d < n; d += residues) {
                if (sub & (sub >> d) & (sub >> (2 * d)) & (sub >> (3 * d)) & (sub >> (4 * d))) {
                    free = false;
                    break;
                }
            }
            if (free) return dense | sub;
        }
        return 0;
    }

    Bits enumerate(int r, Bits dense, int sparse, int needed,
                   const std::array<int, residues>& profile, const Clock::time_point& deadline) {
        if (r == residues) return complete(dense, sparse, needed);
        if (r == sparse) return enumerate(r + 1, dense, sparse, needed, profile, deadline);
        for (Bits mask : domains[r][profile[r]]) {
            if (r < residues - 2 && Clock::now() >= deadline) break;
            if (Bits answer = enumerate(r + 1, dense | mask, sparse, needed, profile, deadline))
                return answer;
        }
        return 0;
    }
};

void record(Bits mask, const char* output) {
    if (size(mask) != target) throw std::logic_error("invalid witness size");
    for (int d = 1; 4 * d < n; ++d) {
        if (mask & (mask >> d) & (mask >> (2 * d)) & (mask >> (3 * d)) & (mask >> (4 * d)))
            throw std::logic_error("witness contains a 5-AP");
    }
    std::ofstream file(output, std::ios::app);
    file << n << ' ' << target;
    for (int x = 1; x <= n; ++x)
        if (mask & (Bits{1} << (x - 1))) file << ' ' << x;
    file << '\n';
}

int main(int argc, char** argv) {
    if (argc != 5) {
        std::cerr << "usage: sparse119 SECONDS SEED NEAR_WITNESS OUTPUT\n";
        return 2;
    }
    const auto deadline = Clock::now() + std::chrono::seconds(std::stoi(argv[1]));
    std::mt19937 rng(std::stoul(argv[2]));
    std::ifstream seed(argv[3]);
    Bits near = 0;
    for (int x; seed >> x;) {
        if (x < 1 || x > n) throw std::runtime_error("seed point outside [1,119]");
        near |= Bits{1} << (x - 1);
    }
    if (size(near) != target) throw std::runtime_error("expected a seed file containing 70 distinct points");

    Search search;
    for (int r = 0; r < residues; ++r) {
        // Try replacing one whole fibre while retaining the other four from the near-witness.
        const Bits dense = near & ~search.fibre[r];
        bool valid = true;
        for (int d = 1; 4 * d < n; ++d)
            if (dense & (dense >> d) & (dense >> (2 * d)) & (dense >> (3 * d)) & (dense >> (4 * d)))
                valid = false;
        if (valid) {
            if (Bits answer = search.complete(dense, r, target - size(dense))) {
                record(answer, argv[4]);
                return 0;
            }
        }
        for (auto& domain : search.domains[r]) {
            std::shuffle(domain.begin(), domain.end(), rng);
            std::stable_sort(domain.begin(), domain.end(), [&](Bits a, Bits b) {
                return size(a & near) > size(b & near);
            });
        }
    }

    // Maximal dense fibres give the minimum possible sparse count in each residue.
    constexpr std::array<int, residues> maxima{16, 17, 17, 17, 17};
    for (int sparse = 0; sparse < residues && Clock::now() < deadline; ++sparse) {
        auto checked = search.checked;
        int dense_size = 0;
        for (int r = 0; r < residues; ++r) if (r != sparse) dense_size += maxima[r];
        const int needed = target - dense_size;
        if (Bits answer = search.enumerate(0, 0, sparse, needed, maxima, deadline)) {
            record(answer, argv[4]);
            return 0;
        }
        std::cout << "sparse residue " << sparse << " size " << needed
                  << " checked " << search.checked - checked
                  << (Clock::now() < deadline ? " (exhausted)" : " (time limit)") << std::endl;
    }

    // The one-violation seed has residue 0 of size 3 and one other fibre of size 16.
    for (int lowered = 1; lowered < residues && Clock::now() < deadline; ++lowered) {
        const auto checked = search.checked;
        auto profile = maxima;
        --profile[lowered];
        if (Bits answer = search.enumerate(0, 0, 0, 3, profile, deadline)) {
            record(answer, argv[4]);
            return 0;
        }
        std::cout << "sparse residue 0 size 3, residue " << lowered << " size 16 checked "
                  << search.checked - checked
                  << (Clock::now() < deadline ? " (exhausted)" : " (time limit)") << std::endl;
    }

    // Broaden the profiles by giving up points in a few dense fibres.
    auto checked = search.checked;
    while (Clock::now() < deadline) {
        const int sparse = rng() % residues;
        auto profile = maxima;
        const int reductions = 1 + rng() % 4;
        for (int i = 0; i < reductions; ++i) {
            const int r = rng() % residues;
            if (r != sparse && profile[r] > 15) --profile[r];
        }
        Bits dense = 0;
        for (int r = 0; r < residues; ++r) {
            if (r == sparse) continue;
            const auto& candidates = search.domains[r][profile[r]];
            const auto locality = rng() % 4 ? candidates.size() : std::min(candidates.size(), 24UL);
            dense |= candidates[rng() % locality];
        }
        if (Bits answer = search.complete(dense, sparse, target - size(dense))) {
            record(answer, argv[4]);
            return 0;
        }
    }
    std::cout << "sampled dense tuples " << search.checked - checked << std::endl;
}
