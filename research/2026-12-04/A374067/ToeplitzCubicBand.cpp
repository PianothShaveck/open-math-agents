#include <array>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>

using Num = int64_t;
struct Board {
    std::array<int, 64> degrees{};
    std::array<uint64_t, 64> rows{};
    int edges = 0;
};

Board make_board(int n, uint64_t bits) {
    Board board;
    for (int d = 1; d < n; ++d) {
        if (!(bits >> (d-1) & 1)) continue;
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

std::array<Num, 64> pair_weights(int n, const Board& b, const Board& c, const Board& inter) {
    std::array<Num, 64> weight{}, loss{};
    Num deg_prod = 0;
    for (int i = 0; i < n; ++i) {
        deg_prod += b.degrees[i] * c.degrees[i];
        for (int j = 0; j < n; ++j) {
            bool be = b.rows[i] >> j & 1, ce = c.rows[i] >> j & 1;
            loss[i] += b.degrees[j]*ce + c.degrees[j]*be - (be && ce);
        }
    }
    for (int i = 0; i < n; ++i) for (int j = i+1; j < n; ++j) {
        const Num bev = b.rows[i] >> j & 1, cev = c.rows[i] >> j & 1;
        const Num bd = b.edges - b.degrees[i] - b.degrees[j] + bev;
        const Num cd = c.edges - c.degrees[i] - c.degrees[j] + cev;
        const Num rows = deg_prod - loss[j] - (b.degrees[i]-bev)*(c.degrees[i]-cev);
        const Num cols = deg_prod - loss[i] - (b.degrees[j]-bev)*(c.degrees[j]-cev);
        const Num ei = inter.edges - inter.degrees[i] - inter.degrees[j] + (bev && cev);
        weight[j-i] += 2*(bd*cd - rows - cols + ei);
    }
    return weight;
}

int main() {
    std::mt19937_64 rng(374067);
    for (int n = 3; n <= 25; ++n) {
        const uint64_t mask = (uint64_t(1) << (n-1)) - 1;
        const auto check = [&](uint64_t b, uint64_t c) {
            auto w = pair_weights(n, make_board(n,b), make_board(n,c), make_board(n,b&c));
            for (int d = 1; d+1 < n; ++d) for (int e = d+1; e < n; ++e) {
                if (((b>>(d-1))&1) != ((b>>(e-1))&1) || ((c>>(d-1))&1) != ((c>>(e-1))&1)) continue;
                if (w[d] < w[e]) {
                    std::cout << "failure order " << n << " bits " << b << ' ' << c
                              << " distances " << d << ' ' << e << " weights " << w[d] << ' ' << w[e] << '\n';
                    std::exit(1);
                }
            }
        };
        if (n <= 12) {
            for (uint64_t b = 0; b <= mask; ++b) {
                for (uint64_t c = b; ; c = (c-1) & b) {
                    check(b,c);
                    if (c == 0) break;
                }
            }
        } else {
            for (int t = 0; t < 30000; ++t) {
                auto b = rng() & mask, c = rng() & b;
                check(b,c);
            }
        }
        std::cout << "passed " << n << '\n' << std::flush;
    }
}
