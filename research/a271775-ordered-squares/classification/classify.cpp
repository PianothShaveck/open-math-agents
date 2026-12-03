// Classify uniqueness in the written ordering of OEIS A271775.
// The infinite reductions and rotation bounds are in proof.md.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

namespace {

using Integer = std::int64_t;

constexpr Integer square(Integer x) { return x * x; }
constexpr Integer fourth(Integer x) { return square(square(x)); }

Integer isqrt(Integer n) {
    Integer r = std::sqrt(static_cast<double>(n));
    while (square(r + 1) <= n) ++r;
    while (square(r) > n) --r;
    return r;
}

int residue(Integer n, int modulus) {
    int r = n % modulus;
    return r < 0 ? r + modulus : r;
}

struct Tuple {
    Integer x, y, z, w;
};

bool valid(const Tuple& t, Integer n, Integer gap) {
    return t.x >= t.y && t.y >= t.z && t.w >= t.z && t.z >= 0
        && t.x - t.y == gap
        && square(t.x) + square(t.y) + square(t.z) + square(t.w) == n;
}

Integer max_y(Integer n, Integer gap) {
    return (isqrt(2 * n - square(gap)) - gap) / 2;
}

constexpr std::uint16_t missing = std::numeric_limits<std::uint16_t>::max();
constexpr Integer pair_cap = 2'000'000;
using PairTable = std::vector<std::array<std::uint16_t, 2>>;

PairTable make_pair_table() {
    PairTable table(pair_cap + 1, {missing, missing});
    for (Integer z = 0; 2 * square(z) <= pair_cap; ++z) {
        Integer end = isqrt(pair_cap - square(z));
        for (Integer w = z; w <= end; ++w) {
            auto& record = table[square(z) + square(w)];
            if (record[0] == missing) record[0] = z;
            else if (record[1] == missing) record[1] = z;
        }
    }
    return table;
}

// Each visit has a different d, y or z. These determine the witness uniquely.
bool two_in_table(Integer n, Integer j, const PairTable& table) {
    int count = 0;
    for (Integer d = 0; d <= 8 && square(j) * fourth(d) <= n; ++d) {
        Integer gap = j * square(d);
        for (Integer y = max_y(n, gap); y >= 0; --y) {
            Integer x = y + gap;
            Integer remainder = n - square(x) - square(y);
            if (remainder > pair_cap) break;
            for (Integer z : table[remainder]) {
                if (z == missing || z > y) break;
                Integer w = isqrt(remainder - square(z));
                if (!valid({x, y, z, w}, n, gap)) {
                    throw std::logic_error("invalid table witness");
                }
                if (++count == 2) return true;
            }
        }
    }
    return false;
}

// Exhaustive independently of the shape, gaps and remainder limits of the table.
// Return 0, 1 or 2 (meaning at least 2), and store the first tuple when present.
int count_exact(Integer n, Tuple& first) {
    int count = 0;
    for (Integer d = 0; fourth(d) <= n; ++d) {
        Integer gap = square(d);
        for (Integer y = max_y(n, gap); y >= 0; --y) {
            Integer x = y + gap;
            Integer remainder = n - square(x) - square(y);
            Integer end = std::min(y, isqrt(remainder / 2));
            for (Integer z = 0; z <= end; ++z) {
                Integer w = isqrt(remainder - square(z));
                if (!valid({x, y, z, w}, n, gap)) continue;
                if (++count == 2) return 2;
                first = {x, y, z, w};
            }
        }
    }
    return count;
}

struct Mode {
    int e;
    int m_factor;
    int gap_factor;
    int ternary_divisor;
};

constexpr std::array<Mode, 4> modes{{
    {0, 1, 1, 1}, {1, 2, 1, 1}, {2, 1, 2, 1}, {3, 2, 2, 4},
}};

Integer ternary_residue(Mode mode, Integer u, Integer d) {
    return (2 * mode.m_factor / mode.ternary_divisor) * u
        - (square(mode.gap_factor) / mode.ternary_divisor) * fourth(d);
}

bool negative_split(Integer m, int p) {
    for (int x = 1; x < p; ++x) {
        if (residue(m + square(x), p) == 0) return true;
    }
    return false;
}

bool eligible(Mode mode, int q, Integer u, Integer d) {
    if (mode.e == 1 && d % 2 == 0) return false;
    Integer m = ternary_residue(mode, u, d);
    if (mode.e == 3) {
        int r = residue(m, 8);
        if (r != 1 && r != 2 && r != 3 && r != 5 && r != 6) return false;
    }
    if (q == 231) {
        return negative_split(m, 3) && negative_split(m, 7) && negative_split(m, 11);
    }
    if (q == 9) return residue(m, 81) == 0;
    int r = residue(m, 7);
    return r == 0 || r == 3 || r == 5 || r == 6;
}

Integer cutoff(Mode mode, int q, Integer d) {
    Integer factor = q == 231 ? 76 : (q == 9 ? 10 : 26);
    Integer numerator = factor * square(mode.gap_factor) * fourth(d);
    Integer denominator = 2 * mode.m_factor;
    // At d=0 the norm is positive because u is positive.
    return (numerator + denominator - 1) / denominator;
}

struct Progression {
    int first, step;
    Integer cut;
};

void add_progressions(std::vector<Progression>& out, Mode mode, int q, int step) {
    for (int u = 1; u < step; u += 2) {
        if ((q == 9 && u % 3 != 2) || (q == 231 && u % 3 == 2)) continue;
        int found = 0;
        for (int d = 0; d <= 2 * step; ++d) {
            if (!eligible(mode, q, u, d)) continue;
            if (++found == 2) {
                out.push_back({u, step, cutoff(mode, q, d)});
                break;
            }
        }
        if (found != 2) throw std::logic_error("residue class lacks two eligible gaps");
    }
}

std::vector<Progression> progressions(Mode mode) {
    std::vector<Progression> out;
    if (mode.e == 0 || mode.e == 2) {
        add_progressions(out, mode, 231, 2 * 231);
        add_progressions(out, mode, 9, 2 * 81);
    } else {
        add_progressions(out, mode, 7, 8 * 7);
    }
    return out;
}

void report(Integer n, int count, const Tuple& t) {
    std::cout << "a(" << n << ") = " << count;
    if (count == 1) {
        std::cout << "  (" << t.x << "," << t.y << "," << t.z << "," << t.w << ")";
    }
    std::cout << '\n';
}

} // namespace

int main() {
    PairTable table = make_pair_table();
    std::vector<Integer> odd_unique, even_unique;
    bool missing_index = false;
    for (Mode mode : modes) {
        Integer checked = 0, largest = 0, exact = 0, exact_max = 0;
        for (auto [first, step, cut] : progressions(mode)) {
            for (Integer u = first; u < cut; u += step) {
                ++checked;
                largest = std::max(largest, u);
                Integer m = mode.m_factor * u;
                if (two_in_table(m, mode.gap_factor, table)) continue;

                Integer n = u << mode.e;
                Tuple t{};
                ++exact;
                exact_max = std::max(exact_max, n);
                int count = count_exact(n, t);
                if (count >= 2) continue;
                report(n, count, t);
                if (count == 0) missing_index = true;
                else (mode.e == 0 ? odd_unique : even_unique).push_back(n);
            }
        }
        std::cout << "e=" << mode.e << " checked=" << checked
            << " largest_core=" << largest << " exact=" << exact
            << " largest_exact_index=" << exact_max << std::endl;
    }
    // Dilation by 4 preserves square gaps. Therefore a(16u) can be <= 1
    // only when a(u) is <= 1. In case of any zero, stop before using this.
    if (missing_index) return 1;
    for (Integer u : odd_unique) {
        Tuple t{};
        int count = count_exact(16 * u, t);
        if (count < 2) report(16 * u, count, t);
        if (count == 0) return 1;
        if (count == 1) even_unique.push_back(16 * u);
    }
    std::cout << "e=4 exact=" << odd_unique.size() << '\n';
    std::sort(odd_unique.begin(), odd_unique.end());
    std::sort(even_unique.begin(), even_unique.end());
    std::cout << "Odd indices:";
    for (auto n : odd_unique) std::cout << " " << n;
    std::cout << "\nEven seeds:";
    for (auto n : even_unique) std::cout << " " << n;
    std::cout << "\nAlso a(0) = 1.\n";
}
