#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>

struct Board {
    std::array<int, 64> degrees{};
    std::array<uint64_t, 64> rows{};
    int edges = 0;
};

using Count = int64_t;

Board make_board(const std::vector<int>& order, int threshold) {
    const int n = int(order.size()) + 1;
    Board board;
    for (int d = 1; d < n; ++d) {
        if (order[d - 1] < threshold) continue;
        for (int i = 0; i + d < n; ++i) {
            const int j = i + d;
            board.rows[i] |= uint64_t(1) << j;
            board.rows[j] |= uint64_t(1) << i;
            ++board.degrees[i];
            ++board.degrees[j];
            board.edges += 2;
        }
    }
    return board;
}

Count weighted(const Board& a, const Board& b, const Board& c, int n) {
    Count total = 0;
    for (int i = 0; i < n; ++i) {
        int row_total = 0;
        for (uint64_t row = a.rows[i]; row; row &= row - 1) {
            row_total += c.degrees[std::countr_zero(row)];
        }
        total += b.degrees[i] * row_total;
    }
    return total;
}

Count triples(const Board& a, const Board& b, const Board& c, int n) {
    Count ab = 0, ac = 0, bc = 0, abc = 0;
    for (int i = 0; i < n; ++i) {
        ab += a.degrees[i] * b.degrees[i];
        ac += a.degrees[i] * c.degrees[i];
        bc += b.degrees[i] * c.degrees[i];
        abc += a.degrees[i] * b.degrees[i] * c.degrees[i];
    }
    const Count x = a.edges, y = b.edges, z = c.edges;
    return x*y*z - 2*(ab*z + ac*y + bc*x) + 4*abc
        + 2*y*z + x*z
        + 2*(weighted(a,b,c,n) + weighted(b,a,c,n) + weighted(c,a,b,n))
        - 4*(2*bc + ac) + 4*z;
}

Count direct(const Board& a, const Board& b, const Board& c, int n) {
    Count count = 0;
    for (int i = 0; i < n; ++i) for (int j = 0; j < n; ++j) {
        if (!(a.rows[i] >> j & 1)) continue;
        for (int k = 0; k < n; ++k) if (k != i) {
            for (int l = 0; l < n; ++l) if (l != j && (b.rows[k] >> l & 1)) {
                for (int u = 0; u < n; ++u) if (u != i && u != k) {
                    count += std::popcount(c.rows[u] & ~((uint64_t(1) << j) | (uint64_t(1) << l)));
                }
            }
        }
    }
    return count;
}

struct Query {
    std::array<int, 3> ranks;
    Count baseline;
};

int main() {
    std::mt19937 rng(374067);
    Count tests = 0;
    for (int n = 4; n <= 24; ++n) {
        std::vector<int> identity(n - 1);
        std::iota(identity.begin(), identity.end(), 1);
        std::vector<Board> sorted;
        for (int r = 1; r < n; ++r) sorted.push_back(make_board(identity, r));
        std::vector<Query> queries;
        for (int i = 0; i < n - 1; ++i)
            for (int j = i; j < n - 1; ++j)
                for (int k = j; k < n - 1; ++k) {
                    const Count val = triples(sorted[i], sorted[j], sorted[k], n);
                    if (n <= 8) assert(val == direct(sorted[i], sorted[j], sorted[k], n));
                    queries.push_back({{i,j,k},val});
                }
        auto check = [&](const std::vector<int>& order, bool full) {
            std::vector<Board> current;
            for (int r = 1; r < n; ++r) current.push_back(make_board(order, r));
            const size_t count = full ? queries.size() : 180;
            for (size_t u = 0; u < count; ++u) {
                const auto& q = queries[full ? u : rng() % queries.size()];
                const auto [i,j,k] = q.ranks;
                const Count val = triples(current[i], current[j], current[k], n);
                if (n <= 8 && u == 0) assert(val == direct(current[i], current[j], current[k], n));
                ++tests;
                if (val < q.baseline) {
                    std::cout << "failure order " << n << " ranks " << i+1 << ' ' << j+1 << ' ' << k+1
                              << " counts " << val << ' ' << q.baseline << '\n';
                    for (int r : order) std::cout << r << ' ';
                    std::cout << '\n';
                    std::exit(1);
                }
            }
        };
        for (int i = 0; i < n - 1; ++i) for (int j = i + 1; j < n - 1; ++j) {
            auto order = identity;
            std::swap(order[i], order[j]);
            check(order, true);
        }
        if (n <= 9) {
            auto order = identity;
            do check(order, true); while (std::next_permutation(order.begin(), order.end()));
        } else {
            for (int i = 0; i < 3000; ++i) {
                auto order = identity;
                if (i % 5 == 0) std::shuffle(order.begin(), order.end(), rng);
                else for (int j = 0; j < 1 + i % 4; ++j) std::swap(order[rng() % (n-1)], order[rng() % (n-1)]);
                check(order, false);
            }
        }
        std::cout << "through " << n << " cumulative " << tests << " tests\n" << std::flush;
    }
}
