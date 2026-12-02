#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <vector>



static unsigned digit_sum(unsigned n) {
    unsigned sum = 0;
    while (n != 0) {
        sum += n % 10;
        n /= 10;
    }
    return sum;
}

int main() {
    constexpr unsigned max_digits = 25;
    std::vector<bool> generated(9 * max_digits + 1);
    for (unsigned v = 0; v < generated.size(); ++v) {
        const unsigned f = v + digit_sum(v);
        if (f < generated.size()) generated[f] = true;
    }
    mpz_class images = 10;
    unsigned brute_bound = 10;
    for (unsigned k = 1; k < max_digits; ++k) {
        unsigned overlap = 0;
        for (unsigned v = 0; v <= 9*k-2; ++v)
            if (generated[v] && generated[9*k-2-v]) ++overlap;
        images = 10 * images - 9 * overlap;
        if (k < 6) {
            brute_bound *= 10;
            std::vector<bool> direct(brute_bound + 9 * (k+1));
            for (unsigned n = 0; n < brute_bound; ++n)
                direct[n + digit_sum(n)] = true;
            if (std::count(direct.begin(), direct.end(), true) != images) return 1;
        }
        std::cout << k+1 << ' ' << overlap << ' ' << images << '\n';
    }
}

