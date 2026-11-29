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

static int max_5ap_free_with_ends(uint32_t avail, int len_s, vector<int>& chosen_pts) {
    // Must include 0 and len_s-1!
    if (!((avail & 1u) && ((avail >> (len_s - 1)) & 1u))) return 0;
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
        bool must = (p == 0 || p == len_s - 1);
        bool ok = true;
        for (int d = 1; p - 4 * d >= 0; ++d) {
            uint32_t ap = (1u<<(p-4*d))|(1u<<(p-3*d))|(1u<<(p-2*d))|(1u<<(p-d));
            if ((m & ap) == ap) { ok = false; break; }
        }
        if (ok) self(self, idx + 1, cnt + 1, m | (1u << p));
        if (!must) self(self, idx + 1, cnt, m);
    };
    dfs(dfs, 0, 0, 0);
    chosen_pts.clear();
    for (int i = 0; i < len_s; ++i) if ((best_m >> i) & 1) chosen_pts.push_back(i);
    return best;
}

struct AP5 { uint8_t idxA, idxB, idxC, idxD, idxS; };

// Fast checker specialized for rs = 1 (N=117), where local indices 0 (x=1) and 23 (x=116) MUST BOTH be unblocked!
// Thus we first compute `surv = (~blk(0)) & (~blk(23)) & valid`; if surv == 0 for all words, SKIP!
// Otherwise count unblocked elements among s in {1..22} ONLY on surviving bits, needing >= need_inner = need_rs - 2!
static uint64_t check_c1_forced_ends(
    const string& label,
    int need_rs,
    const array<int, 4>& R,
    const vector<uint32_t>& listA,
    const vector<uint32_t>& listB,
    const vector<uint32_t>& listC,
    const vector<uint32_t>& listD,
    int nthreads = 12
) {
    auto t0 = chrono::steady_clock::now();
    int N = 117, rs = 1;
    int len[5] = {23, 24, 24, 23, 23};
    int first[5] = {5, 1, 2, 3, 4};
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
    int lenS = len[rs]; // 24
    vector<vector<uint64_t>> hasD(lenD, vector<uint64_t>(nW, 0));
    for (int k = 0; k < nD; ++k) {
        uint32_t m = listD[k];
        for (int j = 0; j < lenD; ++j)
            if ((m >> j) & 1) hasD[j][k >> 6] |= (1ULL << (k & 63));
    }
    uint64_t last_word_mask = (nD % 64 == 0) ? ~0ULL : ((1ULL << (nD % 64)) - 1);

    int nA = (int)listA.size(), nB = (int)listB.size(), nC = (int)listC.size();
    uint64_t total_pairs = (uint64_t)nA * nB;
    int need_inner = need_rs - 2; // need >= 3 among s=1..22 when need_rs=5

    atomic<uint64_t> next_pair{0};
    atomic<uint64_t> surv_ends{0};
    atomic<uint64_t> hits{0};
    mutex mtx;
    vector<int> best_witness;

    auto worker = [&]() {
        vector<uint64_t> surv(nW), blk(nW), c0(nW), c1(nW), c2(nW);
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
                // Step 1: check endpoints s=0 (x=1) and s=23 (x=116)!
                uint32_t dmask_ends = 0;
                for (auto [idxC, idxD] : active_by_S[0])
                    if ((mC >> idxC) & 1) dmask_ends |= (1u << idxD);
                for (auto [idxC, idxD] : active_by_S[23])
                    if ((mC >> idxC) & 1) dmask_ends |= (1u << idxD);

                uint64_t any_surv = 0;
                if (dmask_ends == 0) {
                    for (int w = 0; w < nW; ++w) surv[w] = (w == nW - 1) ? last_word_mask : ~0ULL;
                    any_surv = 1;
                } else {
                    int fj = __builtin_ctz(dmask_ends);
                    dmask_ends &= (dmask_ends - 1);
                    const uint64_t* bp = hasD[fj].data();
                    for (int w = 0; w < nW; ++w) blk[w] = bp[w];
                    while (dmask_ends) {
                        int j = __builtin_ctz(dmask_ends);
                        dmask_ends &= (dmask_ends - 1);
                        const uint64_t* pj = hasD[j].data();
                        for (int w = 0; w < nW; ++w) blk[w] |= pj[w];
                    }
                    for (int w = 0; w < nW; ++w) {
                        uint64_t valid = (w == nW - 1) ? last_word_mask : ~0ULL;
                        surv[w] = (~blk[w]) & valid;
                        any_surv |= surv[w];
                    }
                }
                if (!any_surv) continue;

                // Track surviving non-zero words only!
                int active_words[16];
                int nAW = 0;
                for (int w = 0; w < nW; ++w) {
                    if (surv[w]) {
                        active_words[nAW++] = w;
                        c0[w] = c1[w] = c2[w] = 0;
                        surv_ends.fetch_add(__builtin_popcountll(surv[w]), memory_order_relaxed);
                    }
                }

                // Step 2: count unblocked inner s in 1..22 ONLY on active_words!
                for (int s = 1; s <= 22; ++s) {
                    uint32_t dmask = 0;
                    for (auto [idxC, idxD] : active_by_S[s])
                        if ((mC >> idxC) & 1) dmask |= (1u << idxD);
                    if (dmask == 0) {
                        for (int k = 0; k < nAW; ++k) {
                            int w = active_words[k];
                            uint64_t carry = surv[w];
                            uint64_t t = c0[w] & carry; c0[w] ^= carry; carry = t;
                            t = c1[w] & carry; c1[w] ^= carry; carry = t;
                            c2[w] |= carry;
                        }
                    } else {
                        for (int k = 0; k < nAW; ++k) {
                            int w = active_words[k];
                            uint32_t dm = dmask;
                            uint64_t b = 0;
                            while (dm) {
                                int j = __builtin_ctz(dm);
                                dm &= (dm - 1);
                                b |= hasD[j][w];
                            }
                            uint64_t carry = surv[w] & (~b);
                            if (!carry) continue;
                            uint64_t t = c0[w] & carry; c0[w] ^= carry; carry = t;
                            t = c1[w] & carry; c1[w] ^= carry; carry = t;
                            c2[w] |= carry;
                        }
                    }
                }

                for (int k = 0; k < nAW; ++k) {
                    int w = active_words[k];
                    uint64_t ge = (need_inner == 3) ? (c2[w] | (c1[w] & c0[w]))
                                : (need_inner == 2) ? (c2[w] | c1[w])
                                : (c2[w] | c1[w] | c0[w]);
                    while (ge) {
                        int b = __builtin_ctzll(ge);
                        ge &= (ge - 1);
                        int id = (w << 6) + b;
                        uint32_t mD = listD[id];
                        uint32_t availS = 0;
                        for (int s = 0; s < lenS; ++s) {
                            bool blocked = false;
                            for (auto [idxC, idxD] : active_by_S[s])
                                if (((mC >> idxC) & 1) && ((mD >> idxD) & 1)) { blocked = true; break; }
                            if (!blocked) availS |= (1u << s);
                        }
                        vector<int> chosen;
                        int best_s = max_5ap_free_with_ends(availS, lenS, chosen);
                        if (best_s >= need_rs) {
                            hits.fetch_add(1, memory_order_relaxed);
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
         << " surv_ends=" << surv_ends.load()
         << " hits(>=" << need_rs << ")=" << hits.load()
         << " time=" << el << "s" << endl;
    if (!best_witness.empty()) {
        cout << "  FOUND WITNESS (size " << best_witness.size() << "):";
        for (int x : best_witness) cout << " " << x;
        cout << endl;
    }
    return hits.load();
}

int main() {
    vector<uint32_t> f24_17, f24_16_ends, f23_16, f23_15;
    enum_5ap_free(24, 17, f24_17, false);
    enum_5ap_free(24, 16, f24_16_ends, true);
    enum_5ap_free(23, 16, f23_16, false);
    enum_5ap_free(23, 15, f23_15, false);

    // c1 == 5 (covers c2 == 5 by reflection!) => sum(c2,c3,c4,c0) = 64 (slack = 1 from 17+16+16+16=65!)
    // Sub-profiles:
    // 1A: (c2=16*, c3=16, c4=16, c0=16) -- put listC = f24_16_ends (2885), listA=619, listB=619, listD=619!
    // 1B: (c2=17, c3=15, c4=16, c0=16)
    // 1C: (c2=17, c3=16, c4=15, c0=16)
    // 1D: (c2=17, c3=16, c4=16, c0=15)
    check_c1_forced_ends("c1>=5 | 17,15,16,16", 5, {2, 4, 3, 0}, f24_17, f23_16, f23_15, f23_16, 12);
    check_c1_forced_ends("c1>=5 | 17,16,15,16", 5, {2, 3, 4, 0}, f24_17, f23_16, f23_15, f23_16, 12);
    check_c1_forced_ends("c1>=5 | 17,16,16,15", 5, {2, 3, 0, 4}, f24_17, f23_16, f23_15, f23_16, 12);
    check_c1_forced_ends("c1>=5 | 16*,16,16,16", 5, {3, 4, 2, 0}, f23_16, f23_16, f24_16_ends, f23_16, 12);
    return 0;
}
