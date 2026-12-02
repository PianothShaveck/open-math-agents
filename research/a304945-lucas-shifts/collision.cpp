#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <utility>
#include <vector>

int main() {
    std::uint64_t norm_tests = 0, pair_tests = 0;
    int most = 0;
    for (int q = 7; q <= 179; ++q) {
        bool prime = true;
        for (int j = 2; j*j <= q; ++j) if (q % j == 0) prime = false;
        if (!prime) continue;
        auto mod = [q](long long x) { return int((x % q + q) % q); };
        for (int D : {2, 6, 30, 210}) {
            if (D % q == 0) continue;
            for (int k0 : {1, 13, 61}) {
                int M = q + q/2, limit = k0 + D*M;
                std::vector<int> F(limit+1), L(limit+1), hit(M);
                F[1] = L[1] = 1;
                L[0] = 2;
                for (int j = 2; j <= limit; ++j) {
                    F[j] = mod(F[j-1]+F[j-2]); L[j] = mod(L[j-1]+L[j-2]);
                }
                for (int t = 0; t < M; ++t) hit[t] = mod(1LL*(k0+t*D)*L[k0+t*D]);
                for (int start : {0, q}) {
                    const int end = std::min(start+q,M);
                    for (int h = 1; h < end-start; ++h) {
                        std::vector<int> counts(q);
                        int d = h*D;
                        for (int t = start; t+h < end; ++t) {
                            int k = k0+t*D, u = L[k], v = L[k+d];
                            if (mod(1LL*v*v-1LL*L[d]*v*u+1LL*u*u) != mod(5LL*F[d]*F[d]))
                                return 1;
                            ++norm_tests;
                            if (hit[t] && hit[t] == hit[t+h]) {
                                most = std::max(most,++counts[hit[t]]);
                                ++pair_tests;
                                if (most > 4) return 2;
                            }
                        }
                    }
                }
            }
        }
    }
    std::cout << norm_tests << " norm identities, " << pair_tests
              << " nonzero equal-residue pairs, maximum per gap and residue " << most << '\n';
}
