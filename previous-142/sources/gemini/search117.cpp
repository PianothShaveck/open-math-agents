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

struct Instance {
    int N;
    int target;
    vector<array<int, 5>> edges;
    vector<vector<int>> inc;
    vector<uint8_t> pinned;
};

static Instance build_instance(int N, int target, bool pin_ends) {
    Instance inst;
    inst.N = N;
    inst.target = target;
    inst.inc.resize(N + 1);
    inst.pinned.assign(N + 1, 0);
    if (pin_ends && N == 117 && target == 69) {
        // Exact theorem from OEIS A003004 r5(115) = 67:
        // |S cap [1,115]| <= 67 => 116,117 in S; |S cap [3,117]| <= 67 => 1,2 in S.
        inst.pinned[1] = inst.pinned[2] = inst.pinned[116] = inst.pinned[117] = 1;
    }
    for (int d = 1; 4 * d < N; ++d) {
        for (int a = 1; a + 4 * d <= N; ++a) {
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
    for (int x : S) {
        if (x < 1 || x > N || has[x]) return false;
        has[x] = 1;
    }
    for (int d = 1; 4 * d < N; ++d) {
        for (int a = 1; a + 4 * d <= N; ++a) {
            if (has[a] && has[a + d] && has[a + 2 * d] && has[a + 3 * d] && has[a + 4 * d])
                return false;
        }
    }
    return true;
}

struct SolverState {
    const Instance& inst;
    vector<uint8_t> sel;
    vector<uint8_t> hits;
    vector<int> w;
    vector<int> score;   // sum of w[e] for inc e with hits[e] - sel[v] == 4
    vector<int> c_score; // unweighted count of inc e with hits[e] - sel[v] == 4
    vector<int> viol;
    vector<int> pos_viol;
    int conflicts = 0;
    int64_t w_conflicts = 0;
    int cur_size = 0;

    SolverState(const Instance& in)
        : inst(in),
          sel(in.N + 1, 0),
          hits(in.edges.size(), 0),
          w(in.edges.size(), 1),
          score(in.N + 1, 0),
          c_score(in.N + 1, 0),
          pos_viol(in.edges.size(), -1) {}

    void reset_weights() {
        fill(w.begin(), w.end(), 1);
        recompute_scores();
    }

    void smooth_weights() {
        for (size_t e = 0; e < w.size(); ++e) {
            if (w[e] > 1) w[e] -= 1;
        }
        recompute_scores();
    }

    void recompute_scores() {
        fill(score.begin(), score.end(), 0);
        fill(c_score.begin(), c_score.end(), 0);
        w_conflicts = 0;
        conflicts = 0;
        viol.clear();
        fill(pos_viol.begin(), pos_viol.end(), -1);
        for (size_t e = 0; e < inst.edges.size(); ++e) {
            int h = hits[e];
            if (h == 5) {
                ++conflicts;
                w_conflicts += w[e];
                pos_viol[e] = (int)viol.size();
                viol.push_back((int)e);
                for (int u : inst.edges[e]) {
                    score[u] += w[e];
                    c_score[u] += 1;
                }
            } else if (h == 4) {
                for (int u : inst.edges[e]) {
                    if (!sel[u]) {
                        score[u] += w[e];
                        c_score[u] += 1;
                        break;
                    }
                }
            }
        }
    }

    void clear_state() {
        fill(sel.begin(), sel.end(), 0);
        fill(hits.begin(), hits.end(), 0);
        fill(w.begin(), w.end(), 1);
        fill(score.begin(), score.end(), 0);
        fill(c_score.begin(), c_score.end(), 0);
        viol.clear();
        fill(pos_viol.begin(), pos_viol.end(), -1);
        conflicts = 0;
        w_conflicts = 0;
        cur_size = 0;
    }

    inline void add_viol(int e) {
        pos_viol[e] = (int)viol.size();
        viol.push_back(e);
    }

    inline void rem_viol(int e) {
        int p = pos_viol[e];
        int last = viol.back();
        viol[p] = last;
        pos_viol[last] = p;
        viol.pop_back();
        pos_viol[e] = -1;
    }

    inline void flip(int x) {
        const auto& edges = inst.edges;
        if (sel[x]) {
            sel[x] = 0;
            --cur_size;
            for (int e : inst.inc[x]) {
                int h = hits[e];
                int we = w[e];
                if (h == 5) {
                    --conflicts;
                    w_conflicts -= we;
                    rem_viol(e);
                    for (int u : edges[e]) {
                        if (u != x) {
                            score[u] -= we;
                            c_score[u] -= 1;
                        }
                    }
                } else if (h == 4) {
                    for (int u : edges[e]) {
                        if (!sel[u] && u != x) {
                            score[u] -= we;
                            c_score[u] -= 1;
                            break;
                        }
                    }
                }
                hits[e] = (uint8_t)(h - 1);
            }
        } else {
            sel[x] = 1;
            ++cur_size;
            for (int e : inst.inc[x]) {
                int h = hits[e];
                int we = w[e];
                if (h == 4) {
                    ++conflicts;
                    w_conflicts += we;
                    add_viol(e);
                    for (int u : edges[e]) {
                        if (u != x) {
                            score[u] += we;
                            c_score[u] += 1;
                        }
                    }
                } else if (h == 3) {
                    for (int u : edges[e]) {
                        if (!sel[u] && u != x) {
                            score[u] += we;
                            c_score[u] += 1;
                            break;
                        }
                    }
                }
                hits[e] = (uint8_t)(h + 1);
            }
        }
    }

    inline void bump_violated_weights() {
        for (int e : viol) {
            w[e] += 1;
            w_conflicts += 1;
            for (int u : inst.edges[e]) {
                score[u] += 1;
            }
        }
    }
};

static vector<int> load_seed(const string& path) {
    vector<int> v;
    ifstream in(path);
    int x;
    while (in >> x) v.push_back(x);
    return v;
}

int main(int argc, char** argv) {
    int N = (argc > 1) ? stoi(argv[1]) : 117;
    int target = (argc > 2) ? stoi(argv[2]) : 69;
    int seconds = (argc > 3) ? stoi(argv[3]) : 30;
    int nthreads = (argc > 4) ? stoi(argv[4]) : 16;
    string out_path = (argc > 5) ? argv[5] : "";
    bool pin_ends = (argc > 6) ? (stoi(argv[6]) != 0) : true;

    Instance inst = build_instance(N, target, pin_ends);

    string base = "/home/miste/lefttosolve/open-math-agents/.oma/142/";
    vector<pair<int, vector<int>>> seeds;
    auto s116 = load_seed(base + "witness116.txt");
    if (!s116.empty()) seeds.push_back({116, s116});
    auto s118 = load_seed(base + "local118-69.txt");
    if (!s118.empty()) seeds.push_back({118, s118});
    auto s120 = load_seed(base + "local120-70.txt");
    if (!s120.empty()) seeds.push_back({120, s120});

    atomic<bool> found{false};
    atomic<uint64_t> total_steps{0};
    atomic<uint64_t> total_restarts{0};
    atomic<int> global_min_conf{999999};
    atomic<uint64_t> conf1_hits{0};
    mutex out_mtx;
    vector<int> solution;

    auto t_start = chrono::steady_clock::now();

    auto worker = [&](int tid) {
        mt19937_64 rng(0x9e3779b97f4a7c15ULL ^ (uint64_t)(tid + 1) * 0xbf58476d1ce4e5b9ULL ^ (uint64_t)N * 1315423911ULL);
        SolverState st(inst);
        vector<int> tabu(N + 1, 0);
        vector<int> rem_cands;
        rem_cands.reserve(N);

        uint64_t local_steps = 0;
        uint64_t local_restarts = 0;
        uint64_t local_conf1 = 0;
        int local_min = 999999;

        // Thread specialization:
        // tid % 4 == 0,1: pure random / greedy init + PAWS exact 1-swap
        // tid % 4 == 2: diverse seed (120/118/116/periodic) + heavy perturbation + PAWS exact 1-swap
        // tid % 4 == 3: random / seed + PAWS with occasional 2-swap kicks
        int mode = tid % 4;

        while (!found.load(memory_order_relaxed)) {
            if (chrono::steady_clock::now() - t_start >= chrono::seconds(seconds)) break;
            ++local_restarts;

            st.clear_state();
            fill(tabu.begin(), tabu.end(), 0);

            for (int x = 1; x <= N; ++x) {
                if (inst.pinned[x]) st.flip(x);
            }

            int init_type = 0;
            if (mode == 0 || mode == 1) {
                init_type = (local_restarts % 3 == 0) ? 1 : 0; // 0: random, 1: greedy independent set + fill
            } else if (mode == 2 && !seeds.empty()) {
                init_type = 2; // perturbed external seed
            } else {
                init_type = (int)(rng() % 4); // mix of random, greedy, seed, periodic
            }

            if (init_type == 1) {
                // Randomized greedy 5-AP-free set, then random fill to target
                vector<int> order;
                for (int x = 1; x <= N; ++x) if (!st.sel[x]) order.push_back(x);
                shuffle(order.begin(), order.end(), rng);
                for (int x : order) {
                    if (st.cur_size == target) break;
                    if (st.c_score[x] == 0) st.flip(x);
                }
            } else if (init_type == 2 && !seeds.empty()) {
                auto& sd = seeds[rng() % seeds.size()];
                int sN = sd.first;
                bool refl = rng() & 1;
                int shift = (int)(rng() % (max(1, abs(N - sN) + 1)));
                if (N < sN) shift = -shift;
                for (int v : sd.second) {
                    int x = (refl ? (sN + 1 - v) : v) + shift;
                    if (x >= 1 && x <= N && !st.sel[x]) st.flip(x);
                }
                // Heavy perturbation: remove k random non-pinned elements
                int kick = 6 + (int)(rng() % 20);
                for (int k = 0; k < kick; ++k) {
                    int x = 1 + (int)(rng() % N);
                    if (st.sel[x] && !inst.pinned[x]) st.flip(x);
                }
            } else if (init_type == 3) {
                // Periodic mod-25 or mod-5 template + perturbation
                int p = (rng() & 1) ? 25 : 5;
                int phase = (int)(rng() % p);
                if (p == 5) {
                    int skip = (int)(rng() % 5);
                    for (int x = 1; x <= N; ++x) {
                        if (!st.sel[x] && (x + phase) % 5 != skip && st.cur_size < target) {
                            if ((rng() % 100) < 85) st.flip(x);
                        }
                    }
                } else {
                    // 16-of-25 base-5 mask shifted
                    for (int x = 1; x <= N; ++x) {
                        int r = (x + phase) % 25;
                        if (!st.sel[x] && (r % 5) != 4 && (r / 5) != 4) st.flip(x);
                    }
                }
            }

            // Adjust size to exact target
            while (st.cur_size > target) {
                int x = 1 + (int)(rng() % N);
                if (st.sel[x] && !inst.pinned[x]) st.flip(x);
            }
            while (st.cur_size < target) {
                int x = 1 + (int)(rng() % N);
                if (!st.sel[x]) st.flip(x);
            }

            int max_iters = (mode == 3) ? 40000 : 25000;
            int bump_count = 0;
            int smooth_period = 200 + (int)(rng() % 300);
            int tabu_base = 2 + (int)(rng() % 6);
            int stag = 0;

            for (int it = 1; it <= max_iters; ++it) {
                ++local_steps;
                if (st.conflicts < local_min) local_min = st.conflicts;
                if (st.conflicts == 1) ++local_conf1;

                if (st.conflicts == 0) {
                    vector<int> sol;
                    for (int x = 1; x <= N; ++x) if (st.sel[x]) sol.push_back(x);
                    if ((int)sol.size() == target && verify_set(sol, N)) {
                        lock_guard<mutex> lk(out_mtx);
                        if (!found.exchange(true)) {
                            solution = sol;
                        }
                    }
                    break;
                }

                // Exact 1-swap evaluation over all non-pinned selected vertices in violated edges!
                rem_cands.clear();
                for (int x = 1; x <= N; ++x) {
                    if (st.sel[x] && !inst.pinned[x] && st.c_score[x] > 0) {
                        rem_cands.push_back(x);
                    }
                }

                int best_x = -1, best_y = -1;
                int64_t best_wdelta = (1LL << 60);
                int best_cdelta = 1000000;
                int best_ties = 0;

                int asp_x = -1, asp_y = -1; // aspiration: reaches conflicts == 0

                for (int x : rem_cands) {
                    bool x_tabu = (tabu[x] > it);
                    int64_t w_before = st.w_conflicts;
                    int c_before = st.conflicts;
                    st.flip(x); // remove x

                    // Now find best y to add
                    for (int y = 1; y <= N; ++y) {
                        if (st.sel[y] || y == x) continue;
                        int new_c = st.conflicts + st.c_score[y];
                        if (new_c == 0) {
                            asp_x = x;
                            asp_y = y;
                            break;
                        }
                        if (x_tabu || tabu[y] > it) continue;
                        int64_t wdelta = (st.w_conflicts + st.score[y]) - w_before;
                        int cdelta = new_c - c_before;
                        if (wdelta < best_wdelta || (wdelta == best_wdelta && cdelta < best_cdelta)) {
                            best_wdelta = wdelta;
                            best_cdelta = cdelta;
                            best_x = x;
                            best_y = y;
                            best_ties = 1;
                        } else if (wdelta == best_wdelta && cdelta == best_cdelta) {
                            ++best_ties;
                            if ((int)(rng() % best_ties) == 0) {
                                best_x = x;
                                best_y = y;
                            }
                        }
                    }

                    st.flip(x); // restore x
                    if (asp_x != -1) break;
                }

                if (asp_x != -1) {
                    st.flip(asp_x);
                    st.flip(asp_y);
                    continue;
                }

                if (best_x == -1) {
                    // Fallback: ignore tabu
                    int x = rem_cands[rng() % rem_cands.size()];
                    st.flip(x);
                    int y = 1 + (int)(rng() % N);
                    while (st.sel[y] || y == x) y = 1 + (int)(rng() % N);
                    st.flip(y);
                    tabu[x] = it + tabu_base;
                    tabu[y] = it + tabu_base;
                    continue;
                }

                if (best_wdelta < 0) {
                    st.flip(best_x);
                    st.flip(best_y);
                    tabu[best_x] = it + tabu_base + (int)(rng() % 5);
                    tabu[best_y] = it + tabu_base + (int)(rng() % 4);
                    stag = 0;
                } else if (best_wdelta == 0 && (rng() % 100) < 80) {
                    st.flip(best_x);
                    st.flip(best_y);
                    tabu[best_x] = it + tabu_base + (int)(rng() % 6);
                    tabu[best_y] = it + tabu_base + (int)(rng() % 5);
                    ++stag;
                } else {
                    // Local minimum -> PAWS weight bump!
                    st.bump_violated_weights();
                    ++bump_count;
                    if (bump_count % smooth_period == 0) {
                        st.smooth_weights();
                    }
                    ++stag;

                    if (mode == 3 && stag > 25 && (rng() % 4 == 0)) {
                        // 2-swap escape move
                        int x1 = rem_cands[rng() % rem_cands.size()];
                        st.flip(x1);
                        int x2 = 1 + (int)(rng() % N);
                        while (!st.sel[x2] || inst.pinned[x2]) x2 = 1 + (int)(rng() % N);
                        st.flip(x2);
                        // Pick 2 best unselected
                        for (int k = 0; k < 2; ++k) {
                            int by = -1;
                            int64_t bs = (1LL << 60);
                            int ties = 0;
                            for (int y = 1; y <= N; ++y) {
                                if (st.sel[y] || y == x1 || y == x2) continue;
                                if (st.score[y] < bs) { bs = st.score[y]; by = y; ties = 1; }
                                else if (st.score[y] == bs && (int)(rng() % (++ties)) == 0) by = y;
                            }
                            st.flip(by);
                            tabu[by] = it + tabu_base;
                        }
                        tabu[x1] = it + tabu_base + 2;
                        tabu[x2] = it + tabu_base + 2;
                        stag = 0;
                    } else {
                        st.flip(best_x);
                        st.flip(best_y);
                        tabu[best_x] = it + tabu_base + (int)(rng() % 6);
                        tabu[best_y] = it + tabu_base + (int)(rng() % 5);
                    }
                }

                if ((it & 255) == 0 && found.load(memory_order_relaxed)) break;
            }
        }

        total_steps.fetch_add(local_steps, memory_order_relaxed);
        total_restarts.fetch_add(local_restarts, memory_order_relaxed);
        conf1_hits.fetch_add(local_conf1, memory_order_relaxed);
        int cur = global_min_conf.load(memory_order_relaxed);
        while (local_min < cur && !global_min_conf.compare_exchange_weak(cur, local_min)) {}
    };

    vector<thread> threads;
    for (int t = 0; t < nthreads; ++t) threads.emplace_back(worker, t);
    for (auto& th : threads) th.join();

    double elapsed = chrono::duration<double>(chrono::steady_clock::now() - t_start).count();
    cout << "N=" << N << " target=" << target << " found=" << found.load()
         << " elapsed=" << elapsed << "s restarts=" << total_restarts.load()
         << " steps=" << total_steps.load() << " min_conf=" << global_min_conf.load()
         << " conf1_hits=" << conf1_hits.load() << endl;

    if (found.load()) {
        cout << "SOLUTION:";
        for (int x : solution) cout << " " << x;
        cout << endl;
        if (!out_path.empty()) {
            ofstream out(out_path);
            for (size_t i = 0; i < solution.size(); ++i) {
                if (i) out << ' ';
                out << solution[i];
            }
            out << '\n';
        }
    }
    return found.load() ? 0 : 1;
}
