#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <mutex>
#include <random>
#include <string>
#include <thread>
#include <vector>

using namespace std;

// Focused PAWS + 2-swap + Simulated Annealing search strictly inside the ONLY unproven region for N=117, |S|=69:
//   x_1 = x_2 = x_116 = x_117 = 1
//   c_0, c_3, c_4 >= 5  AND  c_1, c_2 >= 6
// (Every profile violating these has been exhaustively proven to have 0 solutions!)

struct Instance {
    int N = 117, target = 69;
    vector<array<int, 5>> edges;
    vector<vector<int>> inc;
    vector<uint8_t> pinned;
    array<int, 5> min_c{5, 6, 6, 5, 5};
    array<int, 5> max_c{16, 17, 17, 16, 16};
};

static Instance build_inst() {
    Instance inst;
    inst.inc.resize(inst.N + 1);
    inst.pinned.assign(inst.N + 1, 0);
    inst.pinned[1] = inst.pinned[2] = inst.pinned[116] = inst.pinned[117] = 1;
    for (int d = 1; 4 * d < inst.N; ++d) {
        for (int a = 1; a + 4 * d <= inst.N; ++a) {
            int idx = (int)inst.edges.size();
            array<int, 5> e;
            for (int j = 0; j < 5; ++j) {
                e[j] = a + j * d;
                inst.inc[e[j]].push_back(idx);
            }
            inst.edges.push_back(e);
        }
    }
    return inst;
}

static bool verify_set(const vector<int>& S, int N) {
    vector<uint8_t> has(N + 1, 0);
    for (int x : S) { if (x < 1 || x > N || has[x]) return false; has[x] = 1; }
    for (int d = 1; 4 * d < N; ++d)
        for (int a = 1; a + 4 * d <= N; ++a)
            if (has[a] && has[a+d] && has[a+2*d] && has[a+3*d] && has[a+4*d]) return false;
    return true;
}

struct State {
    const Instance& inst;
    vector<uint8_t> sel, hits;
    vector<int> w, score, c_score, viol, pos_viol;
    int conflicts = 0, cur_size = 0;
    int64_t w_conflicts = 0;
    array<int, 5> mod5{0,0,0,0,0};

    State(const Instance& in)
        : inst(in), sel(in.N+1,0), hits(in.edges.size(),0), w(in.edges.size(),1),
          score(in.N+1,0), c_score(in.N+1,0), pos_viol(in.edges.size(),-1) {}

    void clear() {
        fill(sel.begin(), sel.end(), 0);
        fill(hits.begin(), hits.end(), 0);
        fill(w.begin(), w.end(), 1);
        fill(score.begin(), score.end(), 0);
        fill(c_score.begin(), c_score.end(), 0);
        viol.clear();
        fill(pos_viol.begin(), pos_viol.end(), -1);
        conflicts = 0; w_conflicts = 0; cur_size = 0;
        mod5 = {0,0,0,0,0};
    }

    void smooth() {
        for (int& we : w) if (we > 1) --we;
        fill(score.begin(), score.end(), 0);
        fill(c_score.begin(), c_score.end(), 0);
        w_conflicts = 0; conflicts = 0;
        viol.clear(); fill(pos_viol.begin(), pos_viol.end(), -1);
        for (size_t e = 0; e < inst.edges.size(); ++e) {
            if (hits[e] == 5) {
                ++conflicts; w_conflicts += w[e];
                pos_viol[e] = (int)viol.size(); viol.push_back((int)e);
                for (int u : inst.edges[e]) { score[u] += w[e]; c_score[u] += 1; }
            } else if (hits[e] == 4) {
                for (int u : inst.edges[e]) if (!sel[u]) { score[u] += w[e]; c_score[u] += 1; break; }
            }
        }
    }

    inline void flip(int x) {
        const auto& edges = inst.edges;
        if (sel[x]) {
            sel[x] = 0; --cur_size; --mod5[x % 5];
            for (int e : inst.inc[x]) {
                int h = hits[e], we = w[e];
                if (h == 5) {
                    --conflicts; w_conflicts -= we;
                    int p = pos_viol[e], last = viol.back();
                    viol[p] = last; pos_viol[last] = p; viol.pop_back(); pos_viol[e] = -1;
                    for (int u : edges[e]) if (u != x) { score[u] -= we; c_score[u] -= 1; }
                } else if (h == 4) {
                    for (int u : edges[e]) if (!sel[u] && u != x) { score[u] -= we; c_score[u] -= 1; break; }
                }
                hits[e] = (uint8_t)(h - 1);
            }
        } else {
            sel[x] = 1; ++cur_size; ++mod5[x % 5];
            for (int e : inst.inc[x]) {
                int h = hits[e], we = w[e];
                if (h == 4) {
                    ++conflicts; w_conflicts += we;
                    pos_viol[e] = (int)viol.size(); viol.push_back(e);
                    for (int u : edges[e]) if (u != x) { score[u] += we; c_score[u] += 1; }
                } else if (h == 3) {
                    for (int u : edges[e]) if (!sel[u] && u != x) { score[u] += we; c_score[u] += 1; break; }
                }
                hits[e] = (uint8_t)(h + 1);
            }
        }
    }

    inline void bump() {
        for (int e : viol) {
            w[e] += 1; w_conflicts += 1;
            for (int u : inst.edges[e]) score[u] += 1;
        }
    }
};

int main(int argc, char** argv) {
    int seconds = (argc > 1) ? stoi(argv[1]) : 35;
    int nthreads = (argc > 2) ? stoi(argv[2]) : 10;
    Instance inst = build_inst();

    atomic<bool> found{false};
    atomic<uint64_t> total_steps{0};
    atomic<int> global_min_conf{999};
    atomic<uint64_t> conf1_hits{0};
    mutex mtx;
    vector<int> solution;
    array<int, 5> best_mod5{0,0,0,0,0};

    auto t0 = chrono::steady_clock::now();

    auto worker = [&](int tid) {
        mt19937_64 rng(0x517cc1b727220a95ULL ^ (uint64_t)(tid + 1) * 0x9e3779b97f4a7c15ULL);
        State st(inst);
        vector<int> tabu(inst.N + 1, 0), rem;
        uint64_t steps = 0, c1 = 0;
        int lmin = 999;

        // Also enforce exact max_c (16, 17, 17, 16, 16) AND min_c (5, 6, 6, 5, 5)!
        // Half the threads explore freely in [min_c, max_c];
        // Half target specific promising profiles near c_min = 5 or 6 or balanced!
        while (!found.load(memory_order_relaxed)) {
            if (chrono::steady_clock::now() - t0 >= chrono::seconds(seconds)) break;
            st.clear();
            fill(tabu.begin(), tabu.end(), 0);
            for (int x = 1; x <= inst.N; ++x) if (inst.pinned[x]) st.flip(x);

            // Init inside valid box [min_c, max_c]
            for (int r = 0; r < 5; ++r) {
                vector<int> cls;
                for (int x = 1; x <= inst.N; ++x) if (x % 5 == r && !st.sel[x]) cls.push_back(x);
                shuffle(cls.begin(), cls.end(), rng);
                for (int x : cls) {
                    if (st.mod5[r] >= inst.min_c[r]) break;
                    st.flip(x);
                }
            }
            // Fill rest greedily/randomly respecting max_c
            vector<int> pool;
            for (int x = 1; x <= inst.N; ++x) if (!st.sel[x]) pool.push_back(x);
            shuffle(pool.begin(), pool.end(), rng);
            for (int x : pool) {
                if (st.cur_size == inst.target) break;
                if (st.mod5[x % 5] < inst.max_c[x % 5]) st.flip(x);
            }

            int bump_cnt = 0, stag = 0;
            int smooth_p = 200 + (int)(rng() % 300);
            int max_it = 35000;

            for (int it = 1; it <= max_it; ++it) {
                ++steps;
                if (st.conflicts < lmin) {
                    lmin = st.conflicts;
                    lock_guard<mutex> lk(mtx);
                    if (lmin < global_min_conf.load()) {
                        global_min_conf.store(lmin);
                        best_mod5 = st.mod5;
                    }
                }
                if (st.conflicts == 1) ++c1;
                if (st.conflicts == 0) {
                    vector<int> sol;
                    for (int x = 1; x <= inst.N; ++x) if (st.sel[x]) sol.push_back(x);
                    if ((int)sol.size() == inst.target && verify_set(sol, inst.N)) {
                        lock_guard<mutex> lk(mtx);
                        if (!found.exchange(true)) solution = sol;
                    }
                    break;
                }

                rem.clear();
                for (int x = 1; x <= inst.N; ++x) {
                    if (st.sel[x] && !inst.pinned[x] && st.c_score[x] > 0) rem.push_back(x);
                }

                int bx = -1, by = -1, ties = 0;
                int64_t bwd = (1LL << 60);
                int bcd = 1000000;

                for (int x : rem) {
                    bool xt = (tabu[x] > it);
                    int rx = x % 5;
                    int64_t wb = st.w_conflicts;
                    int cb = st.conflicts;
                    st.flip(x);
                    bool must_same_r = (st.mod5[rx] < inst.min_c[rx]);
                    for (int y = 1; y <= inst.N; ++y) {
                        if (st.sel[y] || y == x) continue;
                        int ry = y % 5;
                        if (must_same_r && ry != rx) continue;
                        if (st.mod5[ry] >= inst.max_c[ry]) continue;
                        int nc = st.conflicts + st.c_score[y];
                        if (nc == 0) { bx = x; by = y; bwd = -(1LL<<50); break; }
                        if (xt || tabu[y] > it) continue;
                        int64_t wd = (st.w_conflicts + st.score[y]) - wb;
                        int cd = nc - cb;
                        if (wd < bwd || (wd == bwd && cd < bcd)) { bwd = wd; bcd = cd; bx = x; by = y; ties = 1; }
                        else if (wd == bwd && cd == bcd && (int)(rng() % (++ties)) == 0) { bx = x; by = y; }
                    }
                    st.flip(x);
                    if (bwd == -(1LL<<50)) break;
                }

                if (bx == -1) {
                    int x = rem[rng() % rem.size()];
                    int rx = x % 5;
                    st.flip(x);
                    vector<int> ys;
                    for (int y = 1; y <= inst.N; ++y) {
                        if (st.sel[y] || y == x) continue;
                        if (st.mod5[rx] < inst.min_c[rx] && (y % 5) != rx) continue;
                        if (st.mod5[y % 5] >= inst.max_c[y % 5]) continue;
                        ys.push_back(y);
                    }
                    int y = ys[rng() % ys.size()];
                    st.flip(y);
                    tabu[x] = it + 3; tabu[y] = it + 3;
                } else {
                    if (bwd < 0) {
                        st.flip(bx); st.flip(by);
                        tabu[bx] = it + 3 + (int)(rng() % 5);
                        tabu[by] = it + 3 + (int)(rng() % 4);
                        stag = 0;
                    } else if (bwd == 0 && (rng() % 100) < 80) {
                        st.flip(bx); st.flip(by);
                        tabu[bx] = it + 3 + (int)(rng() % 6);
                        tabu[by] = it + 3 + (int)(rng() % 5);
                        ++stag;
                    } else {
                        st.bump();
                        if (++bump_cnt % smooth_p == 0) st.smooth();
                        ++stag;
                        st.flip(bx); st.flip(by);
                        tabu[bx] = it + 3 + (int)(rng() % 6);
                        tabu[by] = it + 3 + (int)(rng() % 5);
                    }
                }
            }
        }
        total_steps.fetch_add(steps, memory_order_relaxed);
        conf1_hits.fetch_add(c1, memory_order_relaxed);
    };

    vector<thread> ths;
    for (int t = 0; t < nthreads; ++t) ths.emplace_back(worker, t);
    for (auto& th : ths) th.join();

    double el = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
    cout << "REMAINING REGION [c0,c3,c4>=5, c1,c2>=6]: found=" << found.load()
         << " min_conf=" << global_min_conf.load()
         << " best_mod5=[" << best_mod5[0] << "," << best_mod5[1] << "," << best_mod5[2] << "," << best_mod5[3] << "," << best_mod5[4] << "]"
         << " conf1_hits=" << conf1_hits.load()
         << " steps=" << total_steps.load()
         << " time=" << el << "s" << endl;
    if (found.load()) {
        cout << "SOLUTION:";
        for (int x : solution) cout << " " << x;
        cout << endl;
        ofstream out("/home/miste/lefttosolve/open-math-agents/.oma/142/gemini/witness117-69-found.txt");
        for (size_t i = 0; i < solution.size(); ++i) { if (i) out << ' '; out << solution[i]; }
        out << '\n';
    }
    return 0;
}
