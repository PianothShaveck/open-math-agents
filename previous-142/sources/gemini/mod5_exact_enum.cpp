#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <mutex>
#include <thread>
#include <vector>

using namespace std;

// Enumerate all 5-AP-free subsets of {0, ..., M-1} of size >= min_k (and exact k)
static void enum_5ap_free(int M, int target_k, vector<uint32_t>& out) {
    // Precompute for each pos i, all 5-APs ending at i: masks of the previous 4 elements
    vector<vector<uint32_t>> end_aps(M);
    for (int d = 1; 4 * d < M; ++d) {
        for (int a = 0; a + 4 * d < M; ++a) {
            uint32_t m = (1u << a) | (1u << (a + d)) | (1u << (a + 2 * d)) | (1u << (a + 3 * d));
            end_aps[a + 4 * d].push_back(m);
        }
    }
    // Simple exact r5 upper bounds for pruning suffix [pos..M-1]
    static const int r5[26] = {0,1,2,3,4,4,5,6,7,8,8,9,10,11,12,12,13,14,15,16,16,16,16,16,17,18};

    auto dfs = [&](auto& self, int pos, int cnt, uint32_t mask) -> void {
        if (cnt == target_k) {
            out.push_back(mask);
            return;
        }
        int rem = M - pos;
        if (cnt + r5[rem] < target_k) return;
        if (pos == M) return;
        // Try including pos
        bool ok = true;
        for (uint32_t ap : end_aps[pos]) {
            if ((mask & ap) == ap) { ok = false; break; }
        }
        if (ok) self(self, pos + 1, cnt + 1, mask | (1u << pos));
        // Try excluding pos
        if (cnt + r5[rem - 1] >= target_k) {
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

// Check if a bitmask `avail` of elements in C_s (size len_s) contains a 5-AP-free subset of size >= need
static int max_5ap_free_in_mask(uint32_t avail, int len_s) {
    vector<int> pts;
    for (int i = 0; i < len_s; ++i) if ((avail >> i) & 1) pts.push_back(i);
    int k = (int)pts.size();
    if (k <= 4) return k;
    // Check if any 5-AP is contained in avail
    bool any_ap = false;
    for (int d = 1; 4 * d < len_s; ++d) {
        for (int a = 0; a + 4 * d < len_s; ++a) {
            uint32_t m = (1u<<a)|(1u<<(a+d))|(1u<<(a+2*d))|(1u<<(a+3*d))|(1u<<(a+4*d));
            if ((avail & m) == m) { any_ap = true; break; }
        }
        if (any_ap) break;
    }
    if (!any_ap) return k;
    // Small exact DP/backtracking if k >= 5 and contains a 5-AP
    int best = 4;
    auto dfs = [&](auto& self, int idx, int cnt, uint32_t m) -> void {
        if (cnt + (k - idx) <= best) return;
        if (idx == k) { if (cnt > best) best = cnt; return; }
        int p = pts[idx];
        // check 5-APs ending at p
        bool ok = true;
        for (int d = 1; p - 4 * d >= 0; ++d) {
            uint32_t ap = (1u<<(p-4*d))|(1u<<(p-3*d))|(1u<<(p-2*d))|(1u<<(p-d));
            if ((m & ap) == ap) { ok = false; break; }
        }
        if (ok) self(self, idx + 1, cnt + 1, m | (1u << p));
        self(self, idx + 1, cnt, m);
    };
    dfs(dfs, 0, 0, 0);
    return best;
}

// Generic exact checker:
// Given N, sparse class `rs` (in 0..4), and the other 4 classes (rA, rB, rC, rD) with candidate lists
// (listA, listB, listC, listD), find max possible |S_rs| (and any tuple achieving >= need_rs).
// Uses bitslicing over listD!
struct AP5 {
    uint8_t idxA, idxB, idxC, idxD, idxS;
};

static void check_profile(
    const string& label,
    int N,
    int rs,
    int need_rs,
    const array<int, 4>& R, // rA, rB, rC, rD
    const vector<uint32_t>& listA,
    const vector<uint32_t>& listB,
    const vector<uint32_t>& listC,
    const vector<uint32_t>& listD,
    int nthreads = 16
) {
    auto t0 = chrono::steady_clock::now();
    // Map each element x in [1, N] to (class r = x % 5, local index = (x - first_r) / 5)
    int len[5] = {0,0,0,0,0};
    int first[5] = {5,1,2,3,4};
    for (int r = 0; r < 5; ++r) {
        if (first[r] <= N) len[r] = (N - first[r]) / 5 + 1;
    }
    int pos_of_r[5];
    for (int i = 0; i < 4; ++i) pos_of_r[R[i]] = i;
    pos_of_r[rs] = 4;

    // Collect all 5-APs in [1, N] with 5 nmid d
    vector<AP5> aps;
    for (int d = 1; 4 * d < N; ++d) {
        if (d % 5 == 0) continue;
        for (int a = 1; a + 4 * d <= N; ++a) {
            uint8_t loc[5];
            for (int j = 0; j < 5; ++j) {
                int x = a + j * d;
                int r = x % 5;
                int li = (x - first[r]) / 5;
                loc[pos_of_r[r]] = (uint8_t)li;
            }
            aps.push_back({loc[0], loc[1], loc[2], loc[3], loc[4]});
        }
    }

    // Precompute bitsets over listD: hasD[idxD][word] = 1 iff listD[k] has bit idxD
    int nD = (int)listD.size();
    int nW = (nD + 63) / 64;
    int lenD = len[R[3]];
    int lenS = len[rs];
    vector<vector<uint64_t>> hasD(lenD, vector<uint64_t>(nW, 0));
    for (int k = 0; k < nD; ++k) {
        uint32_t m = listD[k];
        for (int j = 0; j < lenD; ++j) {
            if ((m >> j) & 1) hasD[j][k >> 6] |= (1ULL << (k & 63));
        }
    }
    uint64_t last_word_mask = (nD % 64 == 0) ? ~0ULL : ((1ULL << (nD % 64)) - 1);

    // Group APs by (idxA, idxB) or store them cleanly for fast filtering per (A, B)
    int nA = (int)listA.size(), nB = (int)listB.size(), nC = (int)listC.size();
    uint64_t total_pairs = (uint64_t)nA * nB;

    atomic<uint64_t> next_pair{0};
    atomic<int> global_max_avail{0};
    atomic<int> global_max_5apfree{0};
    atomic<uint64_t> hits_need{0};
    mutex mtx;
    vector<int> best_witness;

    auto worker = [&]() {
        vector<uint64_t> blk(nW), c0(nW), c1(nW), c2(nW), c3(nW);
        // Active APs grouped by idxS: store (idxC, idxD)
        vector<vector<pair<uint8_t, uint8_t>>> active_by_S(lenS);

        while (true) {
            uint64_t p = next_pair.fetch_add(1, memory_order_relaxed);
            if (p >= total_pairs) break;
            int ia = (int)(p / nB);
            int ib = (int)(p % nB);
            uint32_t mA = listA[ia];
            uint32_t mB = listB[ib];

            for (int s = 0; s < lenS; ++s) active_by_S[s].clear();
            for (const auto& ap : aps) {
                if (((mA >> ap.idxA) & 1) && ((mB >> ap.idxB) & 1)) {
                    active_by_S[ap.idxS].push_back({ap.idxC, ap.idxD});
                }
            }

            // Now sweep all C
            for (int ic = 0; ic < nC; ++ic) {
                uint32_t mC = listC[ic];
                // Bitslice count of UNBLOCKED s in [0..lenS-1] across all nD sets!
                // We only need up to 15 (4 bits: c0, c1, c2, c3)
                fill(c0.begin(), c0.end(), 0);
                fill(c1.begin(), c1.end(), 0);
                fill(c2.begin(), c2.end(), 0);
                fill(c3.begin(), c3.end(), 0);

                for (int s = 0; s < lenS; ++s) {
                    // Find which idxD are active for this s and mC
                    uint32_t dmask = 0;
                    for (auto [idxC, idxD] : active_by_S[s]) {
                        if ((mC >> idxC) & 1) dmask |= (1u << idxD);
                    }
                    if (dmask == 0) {
                        // ALL D leave s unblocked! Add 1 to every slot in c0..c3
                        for (int w = 0; w < nW; ++w) {
                            uint64_t carry = (w == nW - 1) ? last_word_mask : ~0ULL;
                            uint64_t t;
                            t = c0[w] & carry; c0[w] ^= carry; carry = t;
                            t = c1[w] & carry; c1[w] ^= carry; carry = t;
                            t = c2[w] & carry; c2[w] ^= carry; carry = t;
                            c3[w] |= carry; // saturate at >=8
                        }
                    } else {
                        // blk = OR over j in dmask of hasD[j]
                        int first_j = __builtin_ctz(dmask);
                        dmask &= (dmask - 1);
                        const uint64_t* base_p = hasD[first_j].data();
                        for (int w = 0; w < nW; ++w) blk[w] = base_p[w];
                        while (dmask) {
                            int j = __builtin_ctz(dmask);
                            dmask &= (dmask - 1);
                            const uint64_t* pj = hasD[j].data();
                            for (int w = 0; w < nW; ++w) blk[w] |= pj[w];
                        }
                        // unblocked = ~blk & valid_mask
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

                // Check if any D has count >= need_rs (or beats global_max_avail)
                for (int w = 0; w < nW; ++w) {
                    uint64_t ge_need = 0;
                    if (need_rs == 3) {
                        ge_need = c3[w] | c2[w] | (c1[w] & c0[w]);
                    } else if (need_rs == 4) {
                        ge_need = c3[w] | c2[w];
                    } else if (need_rs == 5) {
                        ge_need = c3[w] | (c2[w] & (c1[w] | c0[w]));
                    } else {
                        ge_need = (w == nW - 1) ? last_word_mask : ~0ULL;
                    }
                    // Also track max avail
                    if (ge_need) {
                        while (ge_need) {
                            int b = __builtin_ctzll(ge_need);
                            ge_need &= (ge_need - 1);
                            int id = (w << 6) + b;
                            uint32_t mD = listD[id];
                            // Reconstruct exact unblocked mask of S
                            uint32_t availS = 0;
                            for (int s = 0; s < lenS; ++s) {
                                bool blocked = false;
                                for (auto [idxC, idxD] : active_by_S[s]) {
                                    if (((mC >> idxC) & 1) && ((mD >> idxD) & 1)) {
                                        blocked = true;
                                        break;
                                    }
                                }
                                if (!blocked) availS |= (1u << s);
                            }
                            int cnt_avail = __builtin_popcount(availS);
                            int old_ma = global_max_avail.load(memory_order_relaxed);
                            while (cnt_avail > old_ma && !global_max_avail.compare_exchange_weak(old_ma, cnt_avail)) {}

                            int best_s = max_5ap_free_in_mask(availS, lenS);
                            int old_mf = global_max_5apfree.load(memory_order_relaxed);
                            while (best_s > old_mf && !global_max_5apfree.compare_exchange_weak(old_mf, best_s)) {}

                            if (best_s >= need_rs) {
                                hits_need.fetch_add(1, memory_order_relaxed);
                                lock_guard<mutex> lk(mtx);
                                if (best_witness.empty()) {
                                    // Build full witness
                                    vector<int> W;
                                    uint32_t ms[4] = {mA, mB, mC, mD};
                                    for (int q = 0; q < 4; ++q) {
                                        int rq = R[q];
                                        for (int j = 0; j < len[rq]; ++j)
                                            if ((ms[q] >> j) & 1) W.push_back(first[rq] + 5 * j);
                                    }
                                    // Add `need_rs` 5-AP-free elements from availS
                                    int added = 0;
                                    for (int j = 0; j < lenS && added < need_rs; ++j) {
                                        if ((availS >> j) & 1) {
                                            W.push_back(first[rs] + 5 * j);
                                            ++added;
                                        }
                                    }
                                    sort(W.begin(), W.end());
                                    if (verify_5ap_free_full(W, N)) best_witness = W;
                                }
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
    cout << "[" << label << "] N=" << N << " rs=" << rs << " need=" << need_rs
         << " |space|=" << (uint64_t)nA * nB * nC * nD
         << " hits=" << hits_need.load()
         << " max_avail=" << global_max_avail.load()
         << " max_5apfree=" << global_max_5apfree.load()
         << " time=" << el << "s" << endl;
    if (!best_witness.empty()) {
        cout << "  WITNESS (size " << best_witness.size() << "):";
        for (int x : best_witness) cout << " " << x;
        cout << endl;
    }
}

int main() {
    vector<uint32_t> f24_17, f23_16, f24_16, f23_15;
    enum_5ap_free(24, 17, f24_17);
    enum_5ap_free(23, 16, f23_16);
    enum_5ap_free(24, 16, f24_16);
    enum_5ap_free(23, 15, f23_15);
    cout << "Sizes: f24_17=" << f24_17.size() << ", f23_16=" << f23_16.size()
         << ", f24_16=" << f24_16.size() << ", f23_15=" << f23_15.size() << endl;

    // 0. Sanity check on N=116: witness116.txt has mod5=[16, 17, 16, 16, 3], i.e., rs=4, need=3
    check_profile("SANITY N=116 c4>=3 (17,16,16,16)", 116, 4, 3, {1, 2, 3, 0}, f24_17, f23_16, f23_16, f23_16, 16);

    // 1. N=117, c4 == 3 => MUST have c1=17, c2=17, c3=16, c0=16!
    check_profile("N=117 c4>=3 (c1=17,c2=17,c3=16,c0=16)", 117, 4, 3, {1, 2, 3, 0}, f24_17, f24_17, f23_16, f23_16, 16);

    // 2. N=117, c0 == 3 (covers c3 == 3 by reflection!) => MUST have c1=17, c2=17, c3=16, c4=16!
    check_profile("N=117 c0>=3 (c1=17,c2=17,c3=16,c4=16)", 117, 0, 3, {1, 2, 3, 4}, f24_17, f24_17, f23_16, f23_16, 16);

    // 3. N=117, c1 == 4 (covers c2 == 4 by reflection!) => MUST have c2=17, c3=16, c4=16, c0=16!
    // Also we know 1 and 116 MUST be in S_1 (from r5(115)=67), which is even stricter; testing unconstrained c1>=4 is strictly stronger!
    check_profile("N=117 c1>=4 (c2=17,c3=16,c4=16,c0=16)", 117, 1, 4, {2, 3, 4, 0}, f24_17, f23_16, f23_16, f23_16, 16);

    return 0;
}
