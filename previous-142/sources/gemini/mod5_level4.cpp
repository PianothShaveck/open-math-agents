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
    for (int d = 1; 4 * d < M; ++d) {
        for (int a = 0; a + 4 * d < M; ++a) {
            uint32_t m = (1u << a) | (1u << (a + d)) | (1u << (a + 2 * d)) | (1u << (a + 3 * d));
            end_aps[a + 4 * d].push_back(m);
        }
    }
    static const int r5[26] = {0,1,2,3,4,4,5,6,7,8,8,9,10,11,12,12,13,14,15,16,16,16,16,16,17,18};
    auto dfs = [&](auto& self, int pos, int cnt, uint32_t mask) -> void {
        if (pos == M) {
            if (cnt == target_k) out.push_back(mask);
            return;
        }
        if (cnt > target_k) return;
        int rem = M - pos;
        if (cnt + r5[rem] < target_k) return;
        bool must_in = force_ends && (pos == 0 || pos == M - 1);
        bool ok = true;
        for (uint32_t ap : end_aps[pos]) {
            if ((mask & ap) == ap) { ok = false; break; }
        }
        if (ok && cnt < target_k) self(self, pos + 1, cnt + 1, mask | (1u << pos));
        if (!must_in && cnt + r5[rem - 1] >= target_k) {
            self(self, pos + 1, cnt, mask);
        }
    };
    dfs(dfs, 0, 0, 0);
}

static bool verify_5ap_free_full(const vector<int>& S, int N) {
    vector<uint8_t> has(N + 1, 0);
    for (int x : S) {
        if (x < 1 || x > N || has[x]) return false;
        has[x] = 1;
    }
    for (int d = 1; 4 * d < N; ++d)
        for (int a = 1; a + 4 * d <= N; ++a)
            if (has[a] && has[a+d] && has[a+2*d] && has[a+3*d] && has[a+4*d])
                return false;
    return true;
}

static int max_5ap_free_in_mask(uint32_t avail, int len_s, vector<int>& chosen_pts) {
    vector<int> pts;
    for (int i = 0; i < len_s; ++i) if ((avail >> i) & 1) pts.push_back(i);
    int k = (int)pts.size();
    if (k <= 4) { chosen_pts = pts; return k; }
    int best = 0;
    uint32_t best_m = 0;
    auto dfs = [&](auto& self, int idx, int cnt, uint32_t m) -> void {
        if (cnt + (k - idx) <= best) return;
        if (idx == k) { if (cnt > best) { best = cnt; best_m = m; } return; }
        int p = pts[idx];
        bool ok = true;
        for (int d = 1; p - 4 * d >= 0; ++d) {
            uint32_t ap = (1u<<(p-4*d))|(1u<<(p-3*d))|(1u<<(p-2*d))|(1u<<(p-d));
            if ((m & ap) == ap) { ok = false; break; }
        }
        if (ok) self(self, idx + 1, cnt + 1, m | (1u << p));
        self(self, idx + 1, cnt, m);
    };
    dfs(dfs, 0, 0, 0);
    chosen_pts.clear();
    for (int i = 0; i < len_s; ++i) if ((best_m >> i) & 1) chosen_pts.push_back(i);
    return best;
}

struct AP5 { uint8_t idxA, idxB, idxC, idxD, idxS; };

static uint64_t check_profile(
    const string& label,
    int N,
    int rs,
    int need_rs,
    const array<int, 4>& R,
    const vector<uint32_t>& listA,
    const vector<uint32_t>& listB,
    const vector<uint32_t>& listC,
    const vector<uint32_t>& listD,
    int nthreads = 16,
    const string& save_path = ""
) {
    auto t0 = chrono::steady_clock::now();
    int len[5] = {0,0,0,0,0};
    int first[5] = {5,1,2,3,4};
    for (int r = 0; r < 5; ++r)
        if (first[r] <= N) len[r] = (N - first[r]) / 5 + 1;
    int pos_of_r[5];
    for (int i = 0; i < 4; ++i) pos_of_r[R[i]] = i;
    pos_of_r[rs] = 4;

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

    int nD = (int)listD.size();
    int nW = (nD + 63) / 64;
    int lenD = len[R[3]];
    int lenS = len[rs];
    vector<vector<uint64_t>> hasD(lenD, vector<uint64_t>(nW, 0));
    for (int k = 0; k < nD; ++k) {
        uint32_t m = listD[k];
        for (int j = 0; j < lenD; ++j)
            if ((m >> j) & 1) hasD[j][k >> 6] |= (1ULL << (k & 63));
    }
    uint64_t last_word_mask = (nD % 64 == 0) ? ~0ULL : ((1ULL << (nD % 64)) - 1);

    int nA = (int)listA.size(), nB = (int)listB.size(), nC = (int)listC.size();
    uint64_t total_pairs = (uint64_t)nA * nB;

    atomic<uint64_t> next_pair{0};
    atomic<uint64_t> hits_need{0};
    atomic<uint64_t> hits_minus1{0};
    mutex mtx;
    vector<int> best_witness;

    auto worker = [&]() {
        vector<uint64_t> blk(nW), c0(nW), c1(nW), c2(nW), c3(nW);
        vector<vector<pair<uint8_t, uint8_t>>> active_by_S(lenS);
        while (true) {
            uint64_t p = next_pair.fetch_add(1, memory_order_relaxed);
            if (p >= total_pairs) break;
            int ia = (int)(p / nB), ib = (int)(p % nB);
            uint32_t mA = listA[ia], mB = listB[ib];

            for (int s = 0; s < lenS; ++s) active_by_S[s].clear();
            for (const auto& ap : aps)
                if (((mA >> ap.idxA) & 1) && ((mB >> ap.idxB) & 1))
                    active_by_S[ap.idxS].push_back({ap.idxC, ap.idxD});

            for (int ic = 0; ic < nC; ++ic) {
                uint32_t mC = listC[ic];
                fill(c0.begin(), c0.end(), 0);
                fill(c1.begin(), c1.end(), 0);
                fill(c2.begin(), c2.end(), 0);
                fill(c3.begin(), c3.end(), 0);

                for (int s = 0; s < lenS; ++s) {
                    uint32_t dmask = 0;
                    for (auto [idxC, idxD] : active_by_S[s])
                        if ((mC >> idxC) & 1) dmask |= (1u << idxD);
                    if (dmask == 0) {
                        for (int w = 0; w < nW; ++w) {
                            uint64_t carry = (w == nW - 1) ? last_word_mask : ~0ULL;
                            uint64_t t;
                            t = c0[w] & carry; c0[w] ^= carry; carry = t;
                            t = c1[w] & carry; c1[w] ^= carry; carry = t;
                            t = c2[w] & carry; c2[w] ^= carry; carry = t;
                            c3[w] |= carry;
                        }
                    } else {
                        int fj = __builtin_ctz(dmask);
                        dmask &= (dmask - 1);
                        const uint64_t* bp = hasD[fj].data();
                        for (int w = 0; w < nW; ++w) blk[w] = bp[w];
                        while (dmask) {
                            int j = __builtin_ctz(dmask);
                            dmask &= (dmask - 1);
                            const uint64_t* pj = hasD[j].data();
                            for (int w = 0; w < nW; ++w) blk[w] |= pj[w];
                        }
                        for (int w = 0; w < nW; ++w) {
                            uint64_t valid = (w == nW - 1) ? last_word_mask : ~0ULL;
                            uint64_t carry = (~blk[w]) & valid;
                            if (!carry) continue;
                            uint64_t t;
                            t = c0[w] & carry; c0[w] ^= carry; carry = t;
                            t = c1[w] & carry; c1[w] ^= carry; carry = t;
                            t = c2[w] & carry; c2[w] ^= carry; carry = t;
                            c3[w] |= carry;
                        }
                    }
                }

                for (int w = 0; w < nW; ++w) {
                    uint64_t ge_need = 0, ge_m1 = 0;
                    if (need_rs == 4) {
                        ge_need = c3[w] | c2[w];
                        ge_m1 = ge_need | (c1[w] & c0[w]);
                    } else if (need_rs == 5) {
                        ge_need = c3[w] | (c2[w] & (c1[w] | c0[w]));
                        ge_m1 = c3[w] | c2[w];
                    } else if (need_rs == 3) {
                        ge_need = c3[w] | c2[w] | (c1[w] & c0[w]);
                        ge_m1 = ge_need | c1[w];
                    }
                    if (ge_m1) hits_minus1.fetch_add(__builtin_popcountll(ge_m1), memory_order_relaxed);
                    while (ge_need) {
                        int b = __builtin_ctzll(ge_need);
                        ge_need &= (ge_need - 1);
                        int id = (w << 6) + b;
                        uint32_t mD = listD[id];
                        uint32_t availS = 0;
                        for (int s = 0; s < lenS; ++s) {
                            bool blocked = false;
                            for (auto [idxC, idxD] : active_by_S[s]) {
                                if (((mC >> idxC) & 1) && ((mD >> idxD) & 1)) { blocked = true; break; }
                            }
                            if (!blocked) availS |= (1u << s);
                        }
                        vector<int> chosen;
                        int best_s = max_5ap_free_in_mask(availS, lenS, chosen);
                        if (best_s >= need_rs) {
                            hits_need.fetch_add(1, memory_order_relaxed);
                            lock_guard<mutex> lk(mtx);
                            if (best_witness.empty()) {
                                vector<int> W;
                                uint32_t ms[4] = {mA, mB, mC, mD};
                                for (int q = 0; q < 4; ++q) {
                                    int rq = R[q];
                                    for (int j = 0; j < len[rq]; ++j)
                                        if ((ms[q] >> j) & 1) W.push_back(first[rq] + 5 * j);
                                }
                                for (int j = 0; j < need_rs; ++j)
                                    W.push_back(first[rs] + 5 * chosen[j]);
                                sort(W.begin(), W.end());
                                if (verify_5ap_free_full(W, N)) best_witness = W;
                            }
                        }
                    }
                }
            }
        }
    };

    vector<thread> ths;
    for (int t = 0; t < nthreads; ++t) ths.emplace_back(worker);
    for (auto& th : ths) th.join();

    double el = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
    cout << "[" << label << "] |space|=" << (uint64_t)nA * nB * nC * nD
         << " hits(>=" << need_rs << ")=" << hits_need.load()
         << " hits(>=" << (need_rs-1) << ")=" << hits_minus1.load()
         << " time=" << el << "s" << endl;
    if (!best_witness.empty()) {
        cout << "  FOUND WITNESS (size " << best_witness.size() << "):";
        for (int x : best_witness) cout << " " << x;
        cout << endl;
        if (!save_path.empty()) {
            ofstream out(save_path);
            for (size_t i = 0; i < best_witness.size(); ++i) {
                if (i) out << ' ';
                out << best_witness[i];
            }
            out << '\n';
        }
    }
    return hits_need.load();
}

int main() {
    vector<uint32_t> f24_17, f24_16_ends, f23_16, f23_15;
    enum_5ap_free(24, 17, f24_17, false);
    enum_5ap_free(24, 16, f24_16_ends, true); // 1,116 and 2,117 forced in S by r5(115)=67!
    enum_5ap_free(23, 16, f23_16, false);
    enum_5ap_free(23, 15, f23_15, false);
    cout << "Sizes: f24_17=" << f24_17.size() << ", f24_16_ends=" << f24_16_ends.size()
         << ", f23_16=" << f23_16.size() << ", f23_15=" << f23_15.size() << endl;

    string save = "/home/miste/lefttosolve/open-math-agents/.oma/142/gemini/witness117-69-mod5.txt";

    // Sanity check: N=120 has a known 70-set with mod5=[16, 4, 16, 17, 17] -> rs=1, need=4!
    // Wait: at N=120, classes 0,2 have length 24 (f24_16 has 4011), let's just check N=117 directly
    // (we already verified N=116 and let's check all 6 non-equivalent level-4 cases for N=117!)

    // === CASE c4 == 4 (sum of others = 65; slack = 1 from [17,17,16,16]) ===
    // 4A: (c1=17, c2=16*, c3=16, c0=16) -- covers (16*,17,16,16) by reflection x -> 118-x!
    check_profile("c4>=4 | 17,16*,16,16", 117, 4, 4, {1, 3, 2, 0}, f24_17, f23_16, f24_16_ends, f23_16, 16, save);
    // 4B: (c1=17, c2=17, c3=15, c0=16) -- covers (17,17,16,15) by reflection!
    check_profile("c4>=4 | 17,17,15,16", 117, 4, 4, {1, 2, 3, 0}, f24_17, f24_17, f23_15, f23_16, 16, save);

    // === CASE c0 == 4 (covers c3 == 4 by reflection! sum of others = 65; slack = 1) ===
    // 0A: (c1=17, c2=16*, c3=16, c4=16)
    check_profile("c0>=4 | 17,16*,16,16", 117, 0, 4, {1, 3, 2, 4}, f24_17, f23_16, f24_16_ends, f23_16, 16, save);
    // 0B: (c1=16*, c2=17, c3=16, c4=16)
    check_profile("c0>=4 | 16*,17,16,16", 117, 0, 4, {2, 3, 1, 4}, f24_17, f23_16, f24_16_ends, f23_16, 16, save);
    // 0C: (c1=17, c2=17, c3=15, c4=16)
    check_profile("c0>=4 | 17,17,15,16", 117, 0, 4, {1, 2, 3, 4}, f24_17, f24_17, f23_15, f23_16, 16, save);
    // 0D: (c1=17, c2=17, c3=16, c4=15)
    check_profile("c0>=4 | 17,17,16,15", 117, 0, 4, {1, 2, 4, 3}, f24_17, f24_17, f23_15, f23_16, 16, save);

    return 0;
}
