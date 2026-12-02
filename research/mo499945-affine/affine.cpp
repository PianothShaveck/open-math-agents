#include <gmpxx.h>
#include <algorithm>
#include <iostream>
#include <vector>

using Q = mpq_class;
using Vec = std::vector<Q>;
using Matrix = std::vector<Vec>;

Q power(Q x, int n) {
    Q result = 1;
    for (int i = 0; i < n; ++i) result *= x;
    return result;
}

Q choose(unsigned n, unsigned k) {
    mpz_class v;
    mpz_bin_uiui(v.get_mpz_t(), n, k);
    return Q(v);
}

Q basis(int h, int j, Q a, Q b) {
    if (h < 0 || j < 0 || j > h) return 0;
    return choose(h,j) * power(a,j) * power(b,h-j);
}

int rank(Matrix A) {
    int pivot = 0;
    for (int c = 0; c < int(A[0].size()) && pivot < int(A.size()); ++c) {
        int i = pivot;
        while (i < int(A.size()) && A[i][c] == 0) ++i;
        if (i == int(A.size())) continue;
        std::swap(A[i],A[pivot]);
        for (i = pivot+1; i < int(A.size()); ++i) {
            Q scale = A[i][c]/A[pivot][c];
            for (int j = c; j < int(A[i].size()); ++j) A[i][j] -= scale*A[pivot][j];
        }
        ++pivot;
    }
    return pivot;
}

int main() {
    Vec a{1,2,3}, b{0,1,3};
    for (int r = 3; r <= 5; ++r) {
        Vec w{1,1,-(1+power(Q(2),r))/power(Q(3),r)};
        Matrix T(r+1,Vec(r+1)), J(r+1,Vec(9));
        for (int j = 0; j <= r; ++j)
            for (int h = j; h <= r; ++h)
                for (int i = 0; i < 3; ++i) T[j][h] += w[i]*basis(h,j,a[i],b[i]);
        Vec f(r+1);
        f[r] = 1;
        if (T[r][r] != 0) return 1;
        for (int j = r-1; j >= 0; --j) {
            if (T[j][j] == 0) return 2;
            for (int h = j+1; h <= r; ++h) f[j] -= T[j][h]*f[h];
            f[j] /= T[j][j];
        }
        for (int j = 0; j <= r; ++j) {
            Q sum;
            for (int h = j; h <= r; ++h) {
                sum += T[j][h]*f[h];
                for (int i = 0; i < 3; ++i) {
                    J[j][i] += f[h]*basis(h,j,a[i],b[i]);
                    J[j][3+i] += w[i]*h*f[h]*basis(h-1,j-1,a[i],b[i]);
                    J[j][6+i] += w[i]*h*f[h]*basis(h-1,j,a[i],b[i]);
                }
            }
            if (sum != 0) return 3;
        }
        std::cout << "degree " << r << ", rank " << rank(J) << ", coefficients";
        for (auto v : f) std::cout << ' ' << v;
        std::cout << '\n';
        if (rank(J) != r+1) return 4;
    }
}
