#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = std::int64_t;
using Triple = std::array<Integer, 3>;
using Quad = std::array<Integer, 4>;

Integer square(Integer value) {
    return value * value;
}

class SquareTable {
public:
    explicit SquareTable(Integer limit) : roots(limit + 1, -1) {
        for (Integer k = 0; square(k) <= limit; ++k) {
            roots[square(k)] = k;
        }
    }

    Integer root(Integer value) const {
        return roots.at(value);
    }

    Triple three_squares(Integer total) const {
        for (Integer a = 0; square(a) <= total; ++a) {
            const Integer rest = total - square(a);
            for (Integer b = 0; 2 * square(b) <= rest; ++b) {
                const Integer c = root(rest - square(b));
                if (c >= 0) {
                    Triple coordinates{a, b, c};
                    std::sort(coordinates.rbegin(), coordinates.rend());
                    return coordinates;
                }
            }
        }
        throw std::runtime_error("No three-square witness for " + std::to_string(total));
    }

private:
    std::vector<std::int32_t> roots;
};

enum class Case { ThreeSquares, EvenExponent, OddExponent };

Quad represent_even(Integer n, const SquareTable& squares, Case& branch) {
    const Integer m = n / 2;
    Integer core = m;
    Integer exponent = 0;
    while (core != 0 && core % 4 == 0) {
        core /= 4;
        ++exponent;
    }

    if (core % 8 != 7) {
        branch = Case::ThreeSquares;
        const auto [a, b, c] = squares.three_squares(m);
        return {a, a, b - c, b + c};
    }

    Quad result;
    if (exponent % 2 == 0) {
        branch = Case::EvenExponent;
        const auto [a, b, c] = squares.three_squares(4 * core - 1);
        result = {(a + 1) / 2, (a - 1) / 2, (b - c) / 2, (b + c) / 2};
    } else {
        branch = Case::OddExponent;
        const auto [a, b, c] = squares.three_squares(core - 1);
        result = {2 * (a + 1), 2 * (a - 1), 2 * (b - c), 2 * (b + c)};
    }

    for (Integer j = 0; j < exponent / 2; ++j) {
        for (auto& coordinate : result) {
            coordinate *= 4;
        }
    }
    return result;
}

bool verify(Integer n, const Quad& result, const SquareTable& squares) {
    const auto [x, y, z, w] = result;
    return z >= 0 && z <= y && y <= x && z <= w
        && square(x) + square(y) + square(z) + square(w) == n
        && squares.root(x - y) >= 0;
}

int main() {
    constexpr Integer limit = 1'000'000;
    const SquareTable squares(2 * limit);
    std::array<Integer, 3> counts{};
    for (Integer n = 0; n <= limit; n += 2) {
        Case branch{};
        const Quad result = represent_even(n, squares, branch);
        if (!verify(n, result, squares)) {
            std::cerr << "Invalid witness for n=" << n << '\n';
            return 1;
        }
        ++counts[static_cast<std::size_t>(branch)];
        if (n == 0 || n == 14 || n == 56 || n == 224 || n == 896) {
            const auto [x, y, z, w] = result;
            std::cout << n << " -> (" << x << ", " << y << ", " << z << ", " << w << ")\n";
        }
    }
    std::cout << "Verified " << limit / 2 + 1 << " even inputs in [0, " << limit << "]\n"
              << "Three-square case: " << counts[0] << '\n'
              << "Exceptional case, even exponent: " << counts[1] << '\n'
              << "Exceptional case, odd exponent: " << counts[2] << '\n';
}
