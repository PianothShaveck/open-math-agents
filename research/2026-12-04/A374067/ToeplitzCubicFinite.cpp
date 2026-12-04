#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

constexpr int max_order = 166;

struct Board {
    std::array<int, max_order> deg{};
    std::array<bool, max_order> setback{};
    std::vector<std::pair<int,int>> edges;
    std::vector<int> active;
};

Board make_board(int n, const std::vector<int>& setbacks) {
    Board board;
    for (int r : setbacks) {
        board.setback[r] = true;
        const int d = n-r;
        for (int i = 0; i < r; ++i) {
            const int j = i+d;
            board.edges.emplace_back(i,j);
            board.edges.emplace_back(j,i);
            ++board.deg[i];
            ++board.deg[j];
        }
    }
    for (int i = 0; i < n; ++i) if (board.deg[i]) board.active.push_back(i);
    return board;
}

enum class Kind { nested, allZero };

struct Results {
    uint64_t checked = 0;
    uint64_t virtual_failures = 0;
    bool reported_virtual = false;
    uint64_t all_zero_failures = 0;
    bool reported_all_zero = false;
};

void check(int n, const std::vector<int>& b_set, const std::vector<int>& c_set, Kind kind, Results& results) {
    const Board b = make_board(n,b_set), c = make_board(n,c_set);
    const int64_t x = b.edges.size(), y = c.edges.size();
    std::array<int, max_order> mixed{}, common_deg{}, correlation{};
    int64_t product_sum = 0;
    int64_t common = 0;
    for (auto [i,j] : b.edges) {
        mixed[i] += c.deg[j];
        if (c.setback[n-std::abs(i-j)]) {
            ++common_deg[i];
            ++common;
        }
    }
    for (auto [i,j] : c.edges) mixed[i] += b.deg[j];
    for (int i : b.active) product_sum += b.deg[i] * c.deg[i];
    for (int i : b.active) {
        for (int j : c.active) if (j > i) {
            correlation[j-i] += b.deg[i] * c.deg[j];
        }
    }
    std::array<std::array<int64_t, max_order>,4> prefix{};
    for (int category = 0; category < 4; ++category) {
        const int64_t e = category / 2, f = category % 2;
        for (int i = 0; i < n-1; ++i) {
            const int64_t u = b.deg[i], v = c.deg[i];
            const int64_t g = -(x+2*e)*v -(y+2*f)*u+2*u*v+mixed[i]-2*common_deg[i];
            prefix[category][i+1] = prefix[category][i] + g;
        }
    }
    const auto weight = [&](int d, int category) {
        const int64_t e = category / 2, f = category % 2;
        const int64_t constant = (x+e)*(y+f)-2*product_sum+common+3*e*f;
        return (n-d)*constant + 2*prefix[category][n-d] + 2*correlation[d];
    };
    std::array<int64_t,4> previous{};
    std::array<bool,4> seen{};
    std::array<int64_t,2> earlier_virtual{};
    std::array<bool,2> seen_virtual{};
    int64_t earlier_all_zero = 0;
    for (int d = 1; d < n; ++d) {
        const auto all_zero = weight(d,0);
        if (d > 1 && all_zero > earlier_all_zero) {
            ++results.all_zero_failures;
            if (!results.reported_all_zero) {
                results.reported_all_zero = true;
                std::cout << "first all-zero failure n=" << n << " d=" << d << " B:";
                for (int r : b_set) std::cout << ' ' << r;
                std::cout << " C:";
                for (int r : c_set) std::cout << ' ' << r;
                std::cout << '\n';
            }
        }
        earlier_all_zero = all_zero;
        if (kind == Kind::allZero) continue;
        const int e = b.setback[n-d], f = c.setback[n-d];
        const int category = 2*e+f;
        const int64_t current = weight(d,category);
        if (seen[category] && current > previous[category]) {
            std::cerr << "actual weight comparison failed n=" << n << " d=" << d << " category=" << category
                      << " current=" << current << " previous=" << previous[category] << "\nB setbacks:";
            for (int r : b_set) std::cerr << ' ' << r;
            std::cerr << "\nC setbacks:";
            for (int r : c_set) std::cerr << ' ' << r;
            std::cerr << '\n';
            std::exit(1);
        }
        previous[category] = current;
        seen[category] = true;
        const int64_t virtual_current = weight(d,f);
        if (seen_virtual[f] && virtual_current > earlier_virtual[f]) {
            ++results.virtual_failures;
            if (!results.reported_virtual) {
                results.reported_virtual = true;
                std::cout << "first virtual failure n=" << n << " d=" << d << " f=" << f << " B:";
                for (int r : b_set) std::cout << ' ' << r;
                std::cout << " C:";
                for (int r : c_set) std::cout << ' ' << r;
                std::cout << '\n';
            }
        }
        earlier_virtual[f] = virtual_current;
        seen_virtual[f] = true;
    }
    ++results.checked;
}

void generate(std::vector<int>& current, int left, int first, int sum_limit,
              std::vector<std::vector<int>>& out) {
    if (!left) { out.push_back(current); return; }
    for (int r = first; left*r+left*(left-1)/2 < sum_limit; ++r) {
        current.push_back(r);
        generate(current,left-1,r+1,sum_limit-r,out);
        current.pop_back();
    }
}

int main(int argc, char **argv) {
    if (argc != 1 && argc != 3) {
        std::cerr << "Provide no arguments or the first and last matrix orders.\n";
        return 2;
    }
    const int lo = argc == 3 ? std::atoi(argv[1]) : 7;
    const int hi = argc == 3 ? std::atoi(argv[2]) : max_order;
    assert(7 <= lo && lo <= hi && hi <= max_order);
    std::vector<std::pair<std::vector<int>,std::vector<int>>> pairs;
    for (int m = 1; m <= 5; ++m) {
        std::vector<std::vector<int>> candidates;
        std::vector<int> empty;
        const int limit = std::max(7*m,14);
        generate(empty,m,1,limit,candidates);
        for (const auto& c : candidates) {
            for (int mask = 1; mask < (1<<m); ++mask) {
                std::vector<int> b;
                for (int i = 0; i < m; ++i) if (mask>>i&1) b.push_back(c[i]);
                pairs.emplace_back(std::move(b),c);
            }
        }
    }
    for (int m = 2; m <= 4; ++m) {
        std::vector<std::vector<int>> candidates;
        std::vector<int> special{1,2};
        generate(special,m-2,3,12*m-3,candidates);
        for (auto &c : candidates) pairs.emplace_back(special,std::move(c));
    }
    std::vector<std::pair<std::vector<int>,std::vector<int>>> mixed;
    for (int m = 1; m <= 4; ++m) {
        std::vector<std::vector<int>> candidates;
        std::vector<int> empty;
        generate(empty,m,1,std::max(7*m,14),candidates);
        for (const auto& a : candidates) for (const auto& b : candidates) {
            if (a >= b) continue;
            int common = 0;
            for (int t : a) common += std::binary_search(b.begin(),b.end(),t);
            if (common == m-1) mixed.emplace_back(a,b);
        }
    }
    for (int keep = 1; keep <= 2; ++keep) for (int r = 3; keep+r<24; ++r) {
        mixed.emplace_back(std::vector<int>{1,2}, std::vector<int>{keep,r});
    }
    Results r;
    for (int n = lo; n <= hi; ++n) {
        for (const auto& [b,c] : pairs) if (c.back() < n) {
            check(n,b,c,Kind::nested,r);
            check(n,c,b,Kind::nested,r);
        }
        for (const auto& [a,b] : mixed) if (a.back() < n && b.back() < n) {
            check(n,a,b,Kind::allZero,r);
        }
        std::cout << "through " << n << " exact cases " << r.checked
                  << " virtual increases " << r.virtual_failures << " all-zero increases " << r.all_zero_failures << '\n' << std::flush;
    }
    return (r.virtual_failures || r.all_zero_failures) ? 1 : 0;
}
