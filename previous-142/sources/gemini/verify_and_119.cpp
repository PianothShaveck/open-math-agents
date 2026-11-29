#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <mutex>
#include <string>
#include <thread>
#include <vector>
using namespace std;

static void enum_5ap_free(int M, int target_k, vector<uint32_t>& out, bool force_ends = false) {
    vector<vector<uint32_t>> end_aps(M);
    for (int d = 1; 4 * d < M; ++d)
        for (int a = 0; a + 4 * d < M; ++a)
            end_aps[a + 4 * d].push_back((1u<<a)|(1u<<(a+d))|(1u<<(a+2*d))|(1u<<(a+3*d)));
    static const int r5[26] = {0,1,2,3,4,4,5,6,7,8,8,9,10,11,12,12,13,14,15,16,16,16,16,16,17,18};
    auto dfs = [&](auto& self, int pos, int cnt, uint32_t mask) -> void {
        if (pos == M) { if (cnt == target_k) out.push_back(mask); return; }
        if (cnt > target_k) return;
        int rem = M - pos;
        if (cnt + r5[rem] < target_k) return;
        bool must_in = force_ends && (pos == 0 || pos == M - 1);
        bool ok = true;
        for (uint32_t ap : end_aps[pos]) if ((mask & ap) == ap) { ok = false; break; }
        if (ok && cnt < target_k) self(self, pos + 1, cnt + 1, mask | (1u << pos));
        if (!must_in && cnt + r5[rem - 1] >= target_k) self(self, pos + 1, cnt, mask);
    };
    dfs(dfs, 0, 0, 0);
}

static bool verify_5ap_free_full(const vector<int>& S, int N) {
    vector<uint8_t> has(N + 1, 0);
    for (int x : S) { if (x < 1 || x > N || has[x]) return false; has[x] = 1; }
    for (int d = 1; 4 * d < N; ++d)
        for (int a = 1; a + 4 * d <= N; ++a)
            if (has[a] && has[a+d] && has[a+2*d] && has[a+3*d] && has[a+4*d]) return false;
    return true;
}

struct AP5 { uint8_t idxA, idxB, idxC, idxD, idxS; };

static void check_119_70(const vector<uint32_t>& f24_17) {
    int N = 119, rs = 0;
    array<int, 4> R = {1, 2, 3, 4};
    int len[5] = {23, 24, 24, 24, 24};
    int first[5] = {5, 1, 2, 3, 4};
    int pos_of_r[5] = {4, 0, 1, 2, 3};
    vector<AP5> aps;
    for (int d = 1; 4 * d < N; ++d) {
        if (d % 5 == 0) continue;
        for (int a = 1; a + 4 * d <= N; ++a) {
            uint8_t loc[5];
            for (int j = 0; j < 5; ++j) {
                int x = a + j * d;
                int r = x % 5;
                loc[pos_of_r[r]] = (uint8_t)((x - first[r]) / 5);
            }
            aps.push_back({loc[0], loc[1], loc[2], loc[3], loc[4]});
        }
    }
    int n = (int)f24_17.size();
    uint64_t hits2 = 0, hits1 = 0;
    vector<int> wit;
    vector<vector<pair<uint8_t,uint8_t>>> act(23);
    for (int ia = 0; ia < n; ++ia) {
        uint32_t mA = f24_17[ia];
        for (int ib = 0; ib < n; ++ib) {
            uint32_t mB = f24_17[ib];
            for (int s = 0; s < 23; ++s) act[s].clear();
            for (auto& ap : aps)
                if (((mA >> ap.idxA) & 1) && ((mB >> ap.idxB) & 1))
                    act[ap.idxS].push_back({ap.idxC, ap.idxD});
            for (int ic = 0; ic < n; ++ic) {
                uint32_t mC = f24_17[ic];
                uint32_t dmask[23];
                for (int s = 0; s < 23; ++s) {
                    uint32_t dm = 0;
                    for (auto [c, d] : act[s]) if ((mC >> c) & 1) dm |= (1u << d);
                    dmask[s] = dm;
                }
                for (int id = 0; id < n; ++id) {
                    uint32_t mD = f24_17[id];
                    int avail = 0;
                    vector<int> pts;
                    for (int s = 0; s < 23; ++s) {
                        if ((dmask[s] & mD) == 0) { ++avail; pts.push_back(s); }
                    }
                    if (avail >= 1) ++hits1;
                    if (avail >= 2) {
                        ++hits2;
                        if (wit.empty()) {
                            uint32_t ms[4] = {mA, mB, mC, mD};
                            for (int q = 0; q < 4; ++q)
                                for (int j = 0; j < 24; ++j)
                                    if ((ms[q] >> j) & 1) wit.push_back(first[R[q]] + 5 * j);
                            for (int j = 0; j < 2; ++j) wit.push_back(first[0] + 5 * pts[j]);
                            sort(wit.begin(), wit.end());
                        }
                    }
                }
            }
        }
    }
    cout << "[N=119 c0>=2 (17,17,17,17)] |space|=" << (uint64_t)n*n*n*n
         << " hits(>=2)=" << hits2 << " hits(>=1)=" << hits1 << endl;
    if (!wit.empty()) {
        cout << "  N=119 SIZE 70 VALID=" << verify_5ap_free_full(wit, 119) << ":";
        for (int x : wit) cout << " " << x;
        cout << endl;
        ofstream out("/home/miste/lefttosolve/open-math-agents/.oma/142/gemini/witness119-70.txt");
        for (size_t i = 0; i < wit.size(); ++i) { if (i) out << ' '; out << wit[i]; }
        out << '\n';
    }
}

int main() {
    vector<uint32_t> f24_17;
    enum_5ap_free(24, 17, f24_17, false);
    check_119_70(f24_17);
    return 0;
}
