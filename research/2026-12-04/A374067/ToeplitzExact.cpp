#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = __uint128_t;

std::ostream& operator<<(std::ostream& out, Integer value) {
    std::string digits;
    do {
        digits += char('0' + value % 10);
        value /= 10;
    } while (value);
    std::reverse(digits.begin(), digits.end());
    return out << digits;
}

class Search {
    static constexpr int max_order = 15;
    int n;
    int first_distance;
    int last_distance;
    int first_second_distance;
    int last_second_distance;
    int first_third_distance;
    int last_third_distance;
    uint32_t full;
    std::vector<Integer> front;
    std::vector<Integer> back;
    std::vector<uint8_t> sizes;
    std::array<std::array<unsigned, max_order>, max_order> matrix{};
    std::array<unsigned, max_order> band{};
    std::array<unsigned, max_order> primes{1,2,3,5,7,11,13,17,19,23,29,31,37,41,43};
    std::array<bool, max_order> fixed{};
    Integer incumbent = 0;
    uint64_t nodes = 0;
    uint64_t pruned = 0;
    uint64_t leaves = 0;
    uint64_t minimizers = 0;

    static int distance(int i, int j) { return std::abs(i - j); }

    void reset_matrix() {
        for (int i = 0; i < n; ++i) for (int j = 0; j < n; ++j) {
            matrix[i][j] = band[distance(i,j)];
        }
    }

    Integer permanent() {
        front[0] = 1;
        for (uint32_t m = 1; m <= full; ++m) {
            const unsigned i = sizes[m]-1;
            Integer sum = 0;
            for (auto bits = m; bits; bits &= bits-1) {
                const uint32_t bit = bits & (0 - bits);
                const unsigned column = std::countr_zero(bit);
                sum += front[m^bit] * matrix[i][column];
            }
            front[m] = sum;
        }
        return front[full];
    }

    auto gradient() {
        std::array<Integer, max_order> slope{};
        back[full] = 1;
        for (uint32_t m = full; m-- > 0;) {
            const unsigned i = sizes[m];
            Integer sum = 0;
            for (auto bits = full^m; bits; bits &= bits-1) {
                const uint32_t bit = bits & (0 - bits);
                const unsigned column = std::countr_zero(bit);
                sum += back[m|bit] * matrix[i][column];
                const int d = distance(i,column);
                if (!fixed[d]) slope[d] += front[m] * back[m|bit];
            }
            back[m] = sum;
        }
        return slope;
    }

    void search(int rank) {
        ++nodes;
        if (rank == 1) {
            ++leaves;
            reset_matrix();
            const auto v = permanent();
            if (v == incumbent) ++minimizers;
            if (v < incumbent) {
                std::cout << "counterexample permanent=" << v << " order:";
                for (int d = 0; d < n; ++d) std::cout << ' ' << band[d];
                std::cout << '\n';
                std::exit(1);
            }
            return;
        }
        reset_matrix();
        Integer lower = permanent();
        // Monotonicity suffices if even the minimal completion is above incumbent.
        if (lower > incumbent) {
            ++pruned;
            return;
        }
        const auto slope = gradient();
        std::vector<int> free;
        for (int d = 1; d < n; ++d) if (!fixed[d]) free.push_back(d);
        std::sort(free.begin(), free.end(), [&](int a, int b) {
            if (slope[a] != slope[b]) return slope[a] < slope[b];
            return a > b;
        });
        for (int i = 0; i < rank; ++i) lower += slope[free[i]] * (primes[rank-i]-2);
        if (lower > incumbent) {
            ++pruned;
            return;
        }
        for (int d : free) {
            if (rank == n-1 && (d < first_distance || d > last_distance)) continue;
            if (rank == n-2 && (d < first_second_distance || d > last_second_distance)) continue;
            if (rank == n-3 && (d < first_third_distance || d > last_third_distance)) continue;
            fixed[d] = true;
            band[d] = primes[rank];
            search(rank-1);
            band[d] = 2;
            fixed[d] = false;
            if (rank == n-1) std::cout << "fixed farthest value at distance " << d
                << " cumulative nodes " << nodes << " pruned " << pruned << " leaves " << leaves << '\n' << std::flush;
        }
    }

public:
    Search(int n, int lo, int hi, int lo2, int hi2, int lo3, int hi3)
        : n(n), first_distance(lo), last_distance(hi),
          first_second_distance(lo2), last_second_distance(hi2),
          first_third_distance(lo3), last_third_distance(hi3), full((uint32_t(1) << n)-1), front(full+1), back(full+1), sizes(full+1) {
        if (n < 2 || n > max_order) throw std::invalid_argument("supported orders 2 through 15");
        for (uint32_t m = 0; m <= full; ++m) sizes[m] = std::popcount(m);
    }

    void run() {
        band = primes;
        reset_matrix();
        incumbent = permanent();
        fixed[0] = true;
        band.fill(2);
        band[0] = 1;
        std::cout << "order " << n << " increasing permanent " << incumbent << '\n' << std::flush;
        search(n-1);
        std::cout << "verified " << n << " largest-value distances [" << first_distance << "," << last_distance << "] second [" << first_second_distance << "," << last_second_distance << "] third [" << first_third_distance << "," << last_third_distance << "] nodes " << nodes << " pruned " << pruned
                  << " leaves " << leaves << " minimizers " << minimizers << '\n';
    }
};

int main(int argc, char **argv) {
    if (argc != 2 && argc != 4 && argc != 6 && argc != 8) throw std::invalid_argument("provide the matrix order and up to three distance intervals");
    const int n = std::stoi(argv[1]);
    if (n < 2 || n > 15) throw std::invalid_argument("supported orders 2 through 15");
    const int lo = argc >= 4 ? std::stoi(argv[2]) : 1;
    const int hi = argc >= 4 ? std::stoi(argv[3]) : n-1;
    if (lo < 1 || hi > n-1 || lo > hi) throw std::invalid_argument("invalid distance interval");
    const int lo2 = argc >= 6 ? std::stoi(argv[4]) : 1;
    const int hi2 = argc >= 6 ? std::stoi(argv[5]) : n-1;
    if (lo2 < 1 || hi2 > n-1 || lo2 > hi2) throw std::invalid_argument("invalid second distance interval");
    const int lo3 = argc == 8 ? std::stoi(argv[6]) : 1;
    const int hi3 = argc == 8 ? std::stoi(argv[7]) : n-1;
    if (lo3 < 1 || hi3 > n-1 || lo3 > hi3) throw std::invalid_argument("invalid third distance interval");
    Search(n,lo,hi,lo2,hi2,lo3,hi3).run();
}
