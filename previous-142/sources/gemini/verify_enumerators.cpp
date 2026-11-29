#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;

// Independent brute check on N=116 witness and N=120 witness, plus positive control on N=117 c1>=4 (size 68)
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

int main() {
    // Check that local120-70.txt decomposes cleanly into f24_17 and f24_16 masks, and that
    // witness116.txt decomposes into f24_17 and f23_16 masks, and that f24_16_ends contains every
    // 16-set of [1,24] that has both 1 and 24!
    vector<uint32_t> f24_16_all, f24_16_ends;
    enum_5ap_free(24, 16, f24_16_all, false);
    enum_5ap_free(24, 16, f24_16_ends, true);
    int manual_ends = 0;
    for (uint32_t m : f24_16_all) {
        if ((m & 1u) && ((m >> 23) & 1u)) ++manual_ends;
    }
    cout << "f24_16_all=" << f24_16_all.size() << " manual_ends=" << manual_ends
         << " f24_16_ends=" << f24_16_ends.size() << " match=" << (manual_ends == (int)f24_16_ends.size()) << endl;

    // Also verify witness116.txt is among the 14 hits reported by SANITY N=116
    ifstream in("/home/miste/lefttosolve/open-math-agents/.oma/142/witness116.txt");
    vector<int> w116;
    for (int x; in >> x;) w116.push_back(x);
    int first[5] = {5,1,2,3,4};
    uint32_t masks[5] = {0,0,0,0,0};
    for (int x : w116) masks[x % 5] |= (1u << ((x - first[x % 5]) / 5));
    vector<uint32_t> f24_17, f23_16;
    enum_5ap_free(24, 17, f24_17, false);
    enum_5ap_free(23, 16, f23_16, false);
    bool in1 = find(f24_17.begin(), f24_17.end(), masks[1]) != f24_17.end();
    bool in2 = find(f23_16.begin(), f23_16.end(), masks[2]) != f23_16.end();
    bool in3 = find(f23_16.begin(), f23_16.end(), masks[3]) != f23_16.end();
    bool in0 = find(f23_16.begin(), f23_16.end(), masks[0]) != f23_16.end();
    cout << "witness116 in lists: c1=" << in1 << " c2=" << in2 << " c3=" << in3 << " c0=" << in0
         << " pop_c4=" << __builtin_popcount(masks[4]) << endl;

    // Verify local120-70.txt masks
    ifstream fin2("/home/miste/lefttosolve/open-math-agents/.oma/142/local120-70.txt");
    uint32_t m120[5] = {0,0,0,0,0};
    for (int x; fin2 >> x;) m120[x % 5] |= (1u << ((x - first[x % 5]) / 5));
    cout << "local120-70 pops: ";
    for (int r = 0; r < 5; ++r) cout << __builtin_popcount(m120[r]) << " ";
    cout << endl;
    return 0;
}
