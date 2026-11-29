// Exhaust a family of 5-AP-free subsets of [1,117] with prescribed mod-5 sizes.
// Requires 1,2,116,117; for a size-69 set that follows from r5(115)=67.
// A run at a different total is a control with the same endpoint requirements.
// Compile with: g++ -O3 -std=c++20 -fopenmp fiber_search.cpp -o fiber_search
// Run with: OMP_NUM_THREADS=8 ./fiber_search 69 1 6
// The hit count records compatible triples and may count a set more than once.
// A sparse class without required endpoints uses overlapping covers by pairs.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <omp.h>
#include <optional>
#include <vector>

using Mask = uint32_t;
using Profile = std::array<int, 5>;
using Pools = std::array<std::vector<Mask>, 5>;
constexpr int N = 117;
constexpr Mask bit(int i) { return Mask{1} << i; }
int first(int residue) { return residue == 0 ? 5 : residue; }
int width(int r) { return (N - first(r)) / 5 + 1; }
Mask required(int r) { return r == 1 || r == 2 ? bit(0) | bit(width(r) - 1) : 0; }
bool progression_free(Mask m, int length) {
    for (int d = 1; 4 * d < length; ++d) {
        Mask adjacent = m & (m >> d);
        if (adjacent & (adjacent >> (2 * d)) & (m >> (4 * d)))
            return false;
    }
    return true;
}
struct Edge {
    Mask a, b, c, d;
    int s;
};
using Permutation = std::array<int, 4>;
std::vector<Edge> rainbow(int sparse, Permutation order) {
    std::vector<Edge> out;
    for (int d = 1; 4 * d < N; ++d)
        if (d % 5)
            for (int a = 1; a + 4 * d <= N; ++a) {
                Profile index{};
                for (int j = 0; j < 5; ++j) {
                    int x = a + j * d;
                    index[x % 5] = (x - first(x % 5)) / 5;
                }
                out.push_back({bit(index[order[0]]), bit(index[order[1]]), bit(index[order[2]]),
                               bit(index[order[3]]), index[sparse]});
            }
    return out;
}

// possible[F] means that some legal fourth-fibre mask avoids all bits in F.
// This table is generated from the complete pool of fourth-fibre choices.
std::vector<uint8_t> possible_table(const std::vector<Mask> &choices, int w) {
    Mask universe = bit(w) - 1;
    std::vector<uint8_t> possible(universe + 1);
    for (Mask choice : choices) {
        Mask holes = universe ^ choice;
        Mask f = holes;
        while (true) {
            possible[f] = 1;
            if (!f)
                break;
            f = (f - 1) & holes;
        }
    }
    return possible;
}

struct Completion {
    Mask sparse;
    Mask dense;
};
std::optional<Completion> complete(int target, int w, Mask forced, Mask banned,
                                   const std::array<Mask, 24> &blocks,
                                   const std::vector<uint8_t> &possible,
                                   const std::vector<Mask> &choices) {
    std::array<int, 24> options;
    int count = 0;
    for (int i = 0; i < w; ++i)
        if (!(forced & bit(i)) && possible[banned | blocks[i]])
            options[count++] = i;
    // When adding a sparse site, the union of forbidden D sites only grows.
    // Check every remaining sparse subset whose union a D-mask can avoid.
    auto visit = [&](auto &self, int from, int need, Mask selected,
                     Mask forbidden) -> std::optional<Completion> {
        if (need == 0) {
            if (!progression_free(selected, w))
                return std::nullopt;
            for (Mask dense : choices)
                if (!(dense & forbidden))
                    return Completion{selected, dense};
            std::abort(); // possible[forbidden] had a witness.
        }
        for (int j = from; j + need <= count; ++j) {
            int site = options[j];
            Mask next = forbidden | blocks[site];
            if (possible[next]) {
                auto result = self(self, j + 1, need - 1, selected | bit(site), next);
                if (result)
                    return result;
            }
        }
        return std::nullopt;
    };
    return visit(visit, 0, target - std::popcount(forced), forced, banned);
}

void check(const Profile &sizes, int sparse, const Pools &pools) {
    Permutation r{};
    int pos = 0;
    for (int i = 0; i < 5; ++i)
        if (i != sparse)
            r[pos++] = i;
    std::stable_sort(r.begin(), r.end(),
                     [&](int i, int j) { return pools[i].size() < pools[j].size(); });
    // A,B,C are fixed in increasing order of pool size. D remains implicit.
    const auto edges = rainbow(sparse, r);
    const auto possible = possible_table(pools[r[3]], width(r[3]));
    std::vector<Mask> seeds;
    if (required(sparse))
        seeds.push_back(required(sparse));
    else {
        // Among z occupied positions there is a pair in the same part of
        // any partition into z-1 parts. These overlapping cases cover all sets.
        int groups = sizes[sparse] - 1;
        for (int i = 0; i < width(sparse); ++i)
            for (int j = i + groups; j < width(sparse); j += groups)
                seeds.push_back(bit(i) | bit(j));
    }
    uint64_t triples = 0, survivors = 0, hits = 0;
    const auto start = omp_get_wtime();
    for (Mask forced : seeds) {
        std::vector<Edge> end_edges;
        for (auto e : edges)
            if (forced & bit(e.s))
                end_edges.push_back(e);
#pragma omp parallel for schedule(dynamic, 1) reduction(+ : triples, survivors, hits)
        for (size_t ia = 0; ia < pools[r[0]].size(); ++ia) {
            Mask a = pools[r[0]][ia];
            std::vector<Edge> a_ends, a_edges;
            for (auto e : end_edges)
                if (a & e.a)
                    a_ends.push_back(e);
            for (auto e : edges)
                if (a & e.a)
                    a_edges.push_back(e);
            for (Mask b : pools[r[1]]) {
                std::array<Mask, 24> effects{};
                for (auto e : a_ends)
                    if (b & e.b)
                        effects[std::countr_zero(e.c)] |= e.d;
                // For C, three byte lookups collect the forbidden D sites from
                // the two mandatory sparse sites. Reject an impossible D immediately.
                Mask table[3][256]{};
                for (int k = 0; k < 3; ++k)
                    for (unsigned m = 1; m < 256; ++m)
                        table[k][m] = table[k][m & (m - 1)] | effects[8 * k + std::countr_zero(m)];
                using Sites = std::array<Mask, 24>;
                std::array<std::array<Sites, 64>, 4> bundles;
                bool built = false;
                for (Mask c : pools[r[2]]) {
                    ++triples;
                    Mask banned = table[0][c & 255] | table[1][(c >> 8) & 255] | table[2][c >> 16];
                    if (!possible[banned])
                        continue;
                    ++survivors;
                    std::array<Mask, 24> blocks{};
                    // Combine blockers from all other sparse sites in four six-bit
                    // chunks. Only build the larger table if the two-site test passes.
                    if (!built) {
                        std::array<Sites, 24> single{};
                        for (auto e : a_edges)
                            if (b & e.b)
                                single[std::countr_zero(e.c)][e.s] |= e.d;
                        for (int k = 0; k < 4; ++k) {
                            bundles[k][0].fill(0);
                            for (unsigned m = 1; m < 64; ++m) {
                                auto &previous = bundles[k][m & (m - 1)];
                                auto &next = single[6 * k + std::countr_zero(m)];
                                for (int s = 0; s < 24; ++s)
                                    bundles[k][m][s] = previous[s] | next[s];
                            }
                        }
                        built = true;
                    }
                    for (int s = 0; s < 24; ++s) {
                        blocks[s] = bundles[0][c & 63][s] | bundles[1][(c >> 6) & 63][s] |
                                    bundles[2][(c >> 12) & 63][s] | bundles[3][c >> 18][s];
                    }
                    auto result = complete(sizes[sparse], width(sparse), forced, banned, blocks,
                                           possible, pools[r[3]]);
                    if (!result)
                        continue;
                    ++hits;
                    if (hits == 1) {
                        std::array<Mask, 5> witness{};
                        witness[r[0]] = a;
                        witness[r[1]] = b;
                        witness[r[2]] = c;
                        witness[r[3]] = result->dense;
                        witness[sparse] = result->sparse;
#pragma omp critical
                        {
                            std::cout << "witness";
                            for (int x = 1; x <= N; ++x)
                                if (witness[x % 5] & bit((x - first(x % 5)) / 5))
                                    std::cout << ' ' << x;
                            std::cout << std::endl;
                        }
                    }
                }
            }
        }
    }
    std::cout << "profile";
    for (int sz : sizes)
        std::cout << ' ' << sz;
    std::cout << " | triples " << triples << " | survive ends " << survivors
              << " | admitting completion " << hits << " | seconds " << omp_get_wtime() - start
              << std::endl;
}

int main(int argc, char **argv) {
    if (argc != 4 && argc != 9) {
        std::cerr << "usage: fiber_search total sparse_residue sparse_size [c0 c1 c2 c3 c4]\n";
        return 2;
    }
    int total = std::atoi(argv[1]), sparse = std::atoi(argv[2]), sz = std::atoi(argv[3]);
    if ((sparse < 0 || sparse >= 5) || sz < 2 || sz > 17 || total < 1 || total > N)
        return 2;
    Profile max_size{};
    std::array<std::array<std::vector<Mask>, 25>, 5> all;
    for (int r = 0; r < 5; ++r) {
        if (r == sparse)
            continue;
        int w = width(r);
        for (Mask m = 0; m < bit(w); ++m) {
            if ((m & required(r)) != required(r) || !progression_free(m, w))
                continue;
            int k = std::popcount(m);
            max_size[r] = std::max(max_size[r], k);
            if (k >= 10)
                all[r][k].push_back(m);
        }
    }
    if (argc == 9) {
        int sum = 0;
        for (int i = 0; i < 5; ++i) {
            int v = std::atoi(argv[4 + i]);
            if (i != sparse && (v > max_size[i] || v < 10))
                return 2;
            sum += v;
        }
        if (sum != total)
            return 2;
    }
    int cap = sz;
    for (int x : max_size)
        cap += x;
    int deficit = cap - total;
    // All explored dense sizes must be present in the precomputed pools.
    for (int r = 0; r < 5; ++r)
        if (r != sparse && max_size[r] - deficit < 10)
            return 2;
    Profile sizes = max_size;
    sizes[sparse] = sz;
    auto recur = [&](auto &self, int r, int left) -> void {
        if (r == 5) {
            if (left)
                return;
            if (argc == 9)
                for (int i = 0; i < 5; ++i)
                    if (sizes[i] != std::atoi(argv[4 + i]))
                        return;
            Pools pools;
            for (int i = 0; i < 5; ++i)
                if (i != sparse)
                    pools[i] = all[i][sizes[i]];
            check(sizes, sparse, pools);
            return;
        }
        if (r == sparse) {
            self(self, r + 1, left);
            return;
        }
        for (int loss = 0; loss <= left; ++loss) {
            sizes[r] = max_size[r] - loss;
            self(self, r + 1, left - loss);
        }
    };
    if (deficit < 0 || (argc == 9 && std::atoi(argv[4 + sparse]) != sz))
        return 2;
    recur(recur, 0, deficit);
    return 0;
}
