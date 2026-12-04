#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>

using Integer = std::int64_t;

Integer isqrt(Integer n) {
    Integer r = static_cast<Integer>(std::sqrt(static_cast<double>(n)));
    while ((r+1)*(r+1) <= n) ++r;
    while (r*r > n) --r;
    return r;
}

int main() {
    for (Integer bound : {10000, 100000, 1000000, 10000000}) {
        Integer written = 0, excess = 0;
        for (Integer d = 0; d*d*d*d <= bound; ++d) {
            for (Integer y = 0; ; ++y) {
                const Integer x = y+d*d, base = x*x + y*y;
                if (base > bound) break;
                const Integer max_z = std::min(y, isqrt((bound-base)/2));
                for (Integer z = 0; z <= max_z; ++z) {
                    const Integer partial = base+z*z;
                    const Integer max_w = isqrt(bound-partial);
                    written += max_w-z+1;
                    const Integer swap_max = std::min({y, max_w, isqrt(partial/3)});
                    if (swap_max > z) excess += swap_max-z;
                }
            }
        }
        std::cout << bound << " " << written << " " << excess << " "
                  << std::setprecision(10) << 1.0+double(excess)/written << "\n";
    }
}