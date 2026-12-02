#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>

void require(bool ok) {
    if (!ok) { std::cerr << "check failed\n"; std::exit(1); }
}

bool prime(int p) {
    for (int d = 2; d * d <= p; ++d)
        if (p % d == 0) return false;
    return p >= 2;
}

int main() {
    // Enumerate the actual recurrence; this test does not use a lifting formula.
    std::array<int, 26> small{0, 1};
    for (int k = 2; k <= 25; ++k)
        small[k] = (small[k-1] + small[k-2]) % 180;
    for (int n = 0; n < 36; ++n) {
        bool survives = false;
        for (int k : {2, 10, 14, 22})
            survives |= small[k] % 4 != n % 4 && small[k] % 9 != n % 9;
        require(survives);
    }
    require(small[24] % 36 == 0 && small[25] % 36 == 1);
    std::set<int> five;
    for (int k = 2; k < 22; k += 4) five.insert(small[k] % 5);
    require(five.size() == 5 && small[20] % 5 == 0 && small[21] % 5 == 1);

    int tested = 0;
    for (int p = 7; p <= 500; ++p) {
        if (!prime(p)) continue;
        int a = 0, b = 1, m = 0, square = p*p;
        do {
            int c = (a+b) % p;
            a = b; b = c; ++m;
        } while (a != 0 || b != 1);
        require(m % 2 == 0 && ((p-1) % m == 0 || 2*(p+1) % m == 0));
        std::vector<int> fib(p*m+2);
        fib[1] = 1;
        for (int k = 2; k <= p*m+1; ++k)
            fib[k] = (fib[k-1]+fib[k-2]) % square;
        require(fib[p*m] == 0 && fib[p*m+1] == 1);
        require(fib[m] != 0 || fib[m+1] != 1);
        for (int k = 0; k < m; ++k) {
            if (std::gcd(k,m) != 2) continue;
            require(fib[k] % p != 0 && (2*fib[k+1]-fib[k]) % p != 0);
            std::set<int> lifts;
            for (int j = 0; j < p; ++j) lifts.insert(fib[k+j*m]);
            require(int(lifts.size()) == p);
        }
        for (int c : {2, 10, 14, 22}) {
            std::vector<int> multiplicity(p);
            for (int k = 0; k < m; ++k)
                if ((k-c) % std::gcd(24,m) == 0)
                    ++multiplicity[fib[k] % p];
            int bound = (m % 16 == 8 && m % 3 != 0) ? 2 : 1;
            require(*std::max_element(multiplicity.begin(), multiplicity.end()) <= bound);
        }
        ++tested;
    }
    std::cout << "36 base targets; 5 residues modulo 5; "
              << tested << " prime periods, lifts and fiber bounds verified.\n";
}

