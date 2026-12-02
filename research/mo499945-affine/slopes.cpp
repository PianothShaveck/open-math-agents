#include <algorithm>
#include <iostream>
#include <vector>
#include <gmpxx.h>

using Z = mpz_class;
using std::vector;

// Fraction-free elimination over the integers. Row scaling preserves rational rank.
int rank(vector<vector<Z>> a) {
    int pivot = 0;
    for (int j = 0; j < int(a.front().size()) && pivot < int(a.size()); ++j) {
        int s = pivot;
        while (s < int(a.size()) && a[s][j] == 0) ++s;
        if (s == int(a.size())) continue;
        std::swap(a[s],a[pivot]);
        for (int i = pivot+1; i < int(a.size()); ++i) {
            if (a[i][j] == 0) continue;
            Z v = a[i][j], u = a[pivot][j];
            for (int t = j; t < int(a[i].size()); ++t)
                a[i][t] = u*a[i][t]-v*a[pivot][t];
        }
        ++pivot;
    }
    return pivot;
}

int moment_rank(const vector<int>& slopes, int degree, int missing) {
    vector<Z> powers(slopes.size(),1);
    vector<vector<Z>> matrix;
    for (int j = 0; j <= degree; ++j) {
        if (j != missing) matrix.push_back(powers);
        for (size_t i = 0; i < slopes.size(); ++i) powers[i] *= slopes[i];
    }
    return rank(matrix);
}

int main() {
    const vector<int> all = {-4,-3,-2,-1,1,2,3,4};
    int lower = 0, upper = 0;
    for (int mask = 1; mask < (1<<all.size()); ++mask) {
        vector<int> s;
        int sum = 0;
        for (size_t i = 0; i < all.size(); ++i) if (mask & (1<<i)) {
            s.push_back(all[i]);
            sum += all[i];
        }
        int k = s.size();
        if (k < 2) continue;
        if ((moment_rank(s,k,k-1) < k) != (sum == 0)) return 1;
        ++lower;
        for (int m = 0; m <= k+1; ++m) {
            if (moment_rank(s,k+1,m) != k) return 2;
            ++upper;
        }
    }
    std::cout << lower << " boundary matrices, " << upper << " one-gap matrices verified\n";
}
