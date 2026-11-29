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
#include <set>
#include <string>
#include <thread>
#include <vector>

using namespace std;

// Searches for 5-AP-free set of size `target` in [1, N] using:
// - Optional minimum mod-5 class size constraint (to force exploration OUTSIDE 4-heavy-mod-5 basin!)
// - Variable-size (ejection chain + 1-out-2-in exact check whenever conflicts == 1)
// - Also logs distinct conflicts==1 profiles and distinct 68-sets for analysis.

struct Instance {
    int N, target;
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
    for (int d = 1; 4 * d < N; ++d)
        for (int a = 1; a + 4 * d <= N; ++a)
            if (has[a] && has[a+d] && has[a+2*d] && has[a+3*d] && has[a+4*d])
                return false;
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
    int N = 117, target = 69, seconds = 20, nthreads = 12;
    if (argc > 1) seconds = stoi(argv[1]);
    Instance inst = build_instance(N, target, true);

    atomic<bool> found{false};
    mutex mtx;
    vector<int> solution;
    // Record best min_conf per minimum-mod5-class bucket: [0..14]
    array<int, 15> best_conf_by_min_mod5;
    best_conf_by_min_mod5.fill(999);
    set<array<int, 5>> conf1_mod5_profiles;
    vector<vector<int>> saved_68_sets;

    auto t0 = chrono::steady_clock::now();

    auto worker = [&](int tid) {
        mt19937_64 rng(123456789ULL + tid * 999983ULL);
        State st(inst);
        vector<int> tabu(N + 1, 0), rem;
        // Enforce a min_mod5 floor on half the threads to explore balanced mod-5 basins!
        int floor_mod5 = (tid < 4) ? 0 : (tid < 8 ? 6 : 10);

        while (!found.load(memory_order_relaxed)) {
            if (chrono::steady_clock::now() - t0 >= chrono::seconds(seconds)) break;
            st.clear();
            fill(tabu.begin(), tabu.end(), 0);
            for (int x = 1; x <= N; ++x) if (inst.pinned[x]) st.flip(x);

            // Init respecting floor_mod5
            if (floor_mod5 > 0) {
                for (int r = 0; r < 5; ++r) {
                    vector<int> cls;
                    for (int x = 1; x <= N; ++x) if (x % 5 == r && !st.sel[x]) cls.push_back(x);
                    shuffle(cls.begin(), cls.end(), rng);
                    for (int x : cls) {
                        if (st.mod5[r] >= floor_mod5) break;
                        st.flip(x);
                    }
                }
            }
            while (st.cur_size < target) {
                int x = 1 + (int)(rng() % N);
                if (!st.sel[x]) st.flip(x);
            }

            int bump_cnt = 0;
            for (int it = 1; it <= 20000; ++it) {
                int mn = *min_element(st.mod5.begin(), st.mod5.end());
                if (mn < 15 && st.conflicts < best_conf_by_min_mod5[mn]) {
                    lock_guard<mutex> lk(mtx);
                    if (st.conflicts < best_conf_by_min_mod5[mn]) best_conf_by_min_mod5[mn] = st.conflicts;
                }
                if (st.conflicts == 1) {
                    auto p = st.mod5;
                    sort(p.begin(), p.end());
                    lock_guard<mutex> lk(mtx);
                    conf1_mod5_profiles.insert(p);
                    if (saved_68_sets.size() < 20) {
                        // remove one non-pinned vertex from the unique violated edge to get a valid 68-set
                        int ve = st.viol[0];
                        for (int u : inst.edges[ve]) {
                            if (!inst.pinned[u]) {
                                vector<int> s68;
                                for (int x = 1; x <= N; ++x) if (st.sel[x] && x != u) s68.push_back(x);
                                bool dup = false;
                                for (auto& old : saved_68_sets) {
                                    int inter = 0, i = 0, j = 0;
                                    while (i < (int)old.size() && j < (int)s68.size()) {
                                        if (old[i] == s68[j]) { ++inter; ++i; ++j; }
                                        else if (old[i] < s68[j]) ++i; else ++j;
                                    }
                                    if (inter >= 55) { dup = true; break; }
                                }
                                if (!dup) saved_68_sets.push_back(s68);
                                break;
                            }
                        }
                    }
                }
                if (st.conflicts == 0) {
                    vector<int> sol;
                    for (int x = 1; x <= N; ++x) if (st.sel[x]) sol.push_back(x);
                    if ((int)sol.size() == target && verify_set(sol, N)) {
                        lock_guard<mutex> lk(mtx);
                        if (!found.exchange(true)) solution = sol;
                    }
                    break;
                }

                rem.clear();
                for (int x = 1; x <= N; ++x) {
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
                    for (int y = 1; y <= N; ++y) {
                        if (st.sel[y] || y == x) continue;
                        if (floor_mod5 > 0 && st.mod5[rx] < floor_mod5 && (y % 5) != rx) continue;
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
                    st.flip(x);
                    int y = 1 + (int)(rng() % N);
                    while (st.sel[y] || y == x) y = 1 + (int)(rng() % N);
                    st.flip(y);
                } else {
                    if (bwd >= 0 && (bwd > 0 || (rng() % 5 == 0))) {
                        st.bump();
                        if (++bump_cnt % 250 == 0) st.smooth();
                    }
                    st.flip(bx); st.flip(by);
                    tabu[bx] = it + 3 + (int)(rng() % 6);
                    tabu[by] = it + 3 + (int)(rng() % 5);
                }
            }
        }
    };

    vector<thread> ths;
    for (int t = 0; t < nthreads; ++t) ths.emplace_back(worker, t);
    for (auto& th : ths) th.join();

    cout << "found=" << found.load() << endl;
    cout << "best_conf by min(mod5_class):";
    for (int m = 0; m < 15; ++m) cout << " " << m << ":" << best_conf_by_min_mod5[m];
    cout << endl;
    cout << "sorted mod5 profiles hitting conflicts==1 (" << conf1_mod5_profiles.size() << "):" << endl;
    for (auto& p : conf1_mod5_profiles) {
        cout << "  [" << p[0] << "," << p[1] << "," << p[2] << "," << p[3] << "," << p[4] << "]" << endl;
    }
    cout << "distinct 68-sets saved: " << saved_68_sets.size() << endl;
    ofstream out("/home/miste/lefttosolve/open-math-agents/.oma/142/gemini/diverse_68sets.txt");
    for (auto& s : saved_68_sets) {
        for (size_t i = 0; i < s.size(); ++i) { if (i) out << ' '; out << s[i]; }
        out << '\n';
    }
    if (found.load()) {
        cout << "SOLUTION:";
        for (int x : solution) cout << " " << x;
        cout << endl;
    }
    return 0;
}
