#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>

using word = std::uint64_t;

word next_state(word n) {
    if (n%2 == 0) return n/2;
    word r = static_cast<word>(std::sqrt(static_cast<long double>(n)));
    while (r > n/r) --r;
    while (r+1 <= n/(r+1)) ++r;
    const word s = r+1;
    if (s > (std::numeric_limits<word>::max()-n)/s)
        throw std::overflow_error("use a wider integer");
    return n+s*s;
}

int main() {
    constexpr word blocks = 100;
    constexpr word cutoff = (10*blocks+1)*(10*blocks+1);
    word max_steps = 0, seed = 0, max_value = 0, total = 0;
    for (word n=1; n<cutoff; ++n) {
        word x = n, steps = 0;
        while (x >= n && x != 1 && x != 11) {
            x = next_state(x);
            max_value = std::max(max_value,x);
            if (++steps > 10000) throw std::runtime_error("unresolved orbit");
        }
        if (steps > max_steps) { max_steps=steps; seed=n; }
        total+=steps;
    }
    std::cout << "seeds 1.." << cutoff-1 << ", worst " << max_steps
              << " at " << seed << ", max value " << max_value
              << ", steps " << total << '\n';
}
