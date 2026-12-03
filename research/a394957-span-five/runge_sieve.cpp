#include <algorithm>
#include <cassert>
#include <cstdint>
#include <gmpxx.h>
#include <iostream>
#include <stdexcept>
#include <vector>

namespace {

using Integer = mpz_class;
using Rational = mpq_class;

struct Convergent {
    Integer numerator, denominator;
};

Integer evaluate(const Integer& h, const Integer& m) {
    Integer left = m * (m + 1);
    left *= (m + 2) * (m + 3);
    left *= m + 4;
    Integer d = 2 * m - h + 9;
    Integer right = h * d;
    right *= (d + 1) * (d + 2);
    right *= d + 3;
    return left - right;
}

Rational ratio(const Integer& numerator, const Integer& denominator) {
    Rational result(numerator, denominator);
    result.canonicalize();
    return result;
}

Rational read_ratio() {
    Integer numerator, denominator;
    if (!(std::cin >> numerator >> denominator) || denominator <= 0)
        throw std::invalid_argument("invalid rational parameter");
    return ratio(numerator, denominator);
}

Integer round(const Rational& value, bool up) {
    Integer result;
    if (up) {
        mpz_cdiv_q(result.get_mpz_t(), mpq_numref(value.get_mpq_t()),
                   mpq_denref(value.get_mpq_t()));
    } else {
        mpz_fdiv_q(result.get_mpz_t(), mpq_numref(value.get_mpq_t()),
                   mpq_denref(value.get_mpq_t()));
    }
    return result;
}

Integer nonnegative_mod(const Integer& value, const Integer& modulus) {
    Integer result;
    mpz_mod(result.get_mpz_t(), value.get_mpz_t(), modulus.get_mpz_t());
    return result;
}

std::vector<Convergent> convergents(const Rational& alpha) {
    Integer numerator = alpha.get_num(), denominator = alpha.get_den();
    Convergent old{0, 1}, previous{1, 0};
    std::vector<Convergent> result;
    while (denominator > 0) {
        Integer quot = numerator / denominator;
        result.push_back({quot * previous.numerator + old.numerator,
                          quot * previous.denominator + old.denominator});
        old = previous;
        previous = result.back();
        numerator -= quot * denominator;
        numerator.swap(denominator);
    }
    return result;
}

bool small_values(unsigned start) {
    using Wide = __int128_t;
    unsigned long count = 0;
    for (unsigned h = 1; h < start; ++h) {
        const unsigned least = h >= 4 ? h - 3 : 1;
        const unsigned greatest = std::max(11U, 81 * h);
        for (unsigned m = least; m <= greatest; ++m) {
            const Wide d = 2 * static_cast<Wide>(m) - h + 9;
            const Wide left = static_cast<Wide>(m) * (m + 1) * (m + 2) * (m + 3) * (m + 4);
            const Wide right = h * d * (d + 1) * (d + 2) * (d + 3);
            if (left == right) {
                std::cout << "solution h=" << h << " m=" << m << '\n';
                return false;
            }
            ++count;
        }
    }
    std::cout << "small pairs checked=" << count << '\n';
    return true;
}

}  // namespace

int main() {
    unsigned start, error;
    Integer limit;
    if (!(std::cin >> start >> limit >> error) || start < 1 || start > 1000 ||
        limit < start || error == 0) return 2;
    const Rational alpha = read_ratio();
    const Rational beta = read_ratio();
    if (alpha <= 0) return 2;
    if (!small_values(start)) return 1;
    const auto cf = convergents(alpha);
    auto active = cf.begin();
    std::uint64_t total = 0;
    std::uint64_t shell_count = 0;
    std::uint64_t max_shell = 0;
    for (Integer lower = start; lower <= limit; lower *= 2) {
        const Integer last = 2 * lower - 1;
        const Integer upper = std::min(last, limit);
        while (active + 1 != cf.end() && (active + 1)->denominator <= lower) ++active;
        const auto& [p, q] = *active;
        const Rational width = ratio(error * q, lower) + upper * abs(q * alpha - p);
        const Integer left = round(q * beta - width, true);
        const Integer right = round(q * beta + width, false);
        Integer inverse;
        if (q != 1 && mpz_invert(inverse.get_mpz_t(), p.get_mpz_t(), q.get_mpz_t()) == 0)
            throw std::logic_error("non-coprime convergent");

        std::uint64_t count = 0;
        for (Integer e = left; e <= right; ++e) {
            const Integer base = lower + nonnegative_mod(-inverse * e - lower, q);
            for (Integer h = base; h <= upper; h += q) {
                assert((p * h + e) % q == 0);
                Integer m = (p * h + e) / q;
                ++count;
                if (m >= 1 && h <= m + 3 && evaluate(h, m) == 0) {
                    std::cout << "solution h=" << h << " m=" << m << '\n';
                    return 1;
                }
            }
        }
        ++shell_count;
        max_shell = std::max(max_shell, count);
        total += count;
        std::cout << lower << ' ' << upper << ' ' << p << ' ' << q << ' '
                  << inverse << ' ' << left << ' ' << right << ' ' << count << '\n';
    }
    std::cout << "shells=" << shell_count << " candidates=" << total
              << " max_shell=" << max_shell << " solutions=0\n";
}
