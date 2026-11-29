#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <memory>
#include <numeric>
#include <random>
#include <span>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

#include <omp.h>

using Clock = std::chrono::steady_clock;
using Profile = std::array<int, 5>;
using Edge = std::array<int, 8>;
using Mask = std::uint64_t;

struct Graph {
    int n, k;
    std::vector<Edge> edges;
    std::vector<std::vector<int>> incident;

    Graph(int size, int length) : n(size), k(length), incident(n + 1) {
        for (int d = 1; 1 + (k - 1) * d <= n; ++d) {
            for (int a = 1; a + (k - 1) * d <= n; ++a) {
                Edge edge{};
                for (int i = 0; i < k; ++i) {
                    edge[i] = a + i * d;
                    incident[edge[i]].push_back(edges.size());
                }
                edges.push_back(edge);
            }
        }
    }

    auto points(const Edge& edge) const {
        return std::span(edge).first(k);
    }
};

struct State {
    const Graph& graph;
    std::vector<std::uint8_t> on, hits;
    std::vector<std::uint16_t> missing_xor;
    std::vector<int> weight, score;
    Profile counts{};
    int bad = 0;
    int weighted_bad = 0;

    explicit State(const Graph& g)
        : graph(g), on(g.n + 1), hits(g.edges.size()), missing_xor(g.edges.size()),
          weight(g.edges.size(), 1), score(g.n + 1) {
        for (std::size_t j = 0; j < g.edges.size(); ++j) {
            for (int p : g.points(g.edges[j])) missing_xor[j] ^= p;
        }
    }

    void flip(int x) {
        const int delta = on[x] ? -1 : 1;
        for (int j : graph.incident[x]) {
            const int w = weight[j];
            const int before = hits[j];
            if (before == graph.k - 1) score[missing_xor[j]] -= w;
            if (before == graph.k) {
                for (int p : graph.points(graph.edges[j])) score[p] -= w;
                --bad;
                weighted_bad -= w;
            }
            missing_xor[j] ^= x;
            hits[j] += delta;
            if (hits[j] == graph.k - 1) score[missing_xor[j]] += w;
            if (hits[j] == graph.k) {
                for (int p : graph.points(graph.edges[j])) score[p] += w;
                ++bad;
                weighted_bad += w;
            }
        }
        counts[x % 5] += delta;
        on[x] ^= 1;
    }

    void adjust_weights(bool smooth) {
        for (std::size_t j = 0; j < weight.size(); ++j) {
            if (smooth) {
                if (hits[j] == graph.k || weight[j] == 1) continue;
                --weight[j];
                if (hits[j] == graph.k - 1) --score[missing_xor[j]];
            } else if (hits[j] == graph.k) {
                ++weight[j];
                ++weighted_bad;
                for (int p : graph.points(graph.edges[j])) ++score[p];
            }
        }
    }

    std::vector<int> selected() const {
        std::vector<int> result;
        for (int x = 1; x <= graph.n; ++x) if (on[x]) result.push_back(x);
        return result;
    }

    void verify() const {
        Profile reference_counts{};
        for (int x : selected()) ++reference_counts[x % 5];
        int reference_bad = 0;
        for (int a = 1; a <= graph.n; ++a) {
            for (int end = a + graph.k - 1; end <= graph.n; end += graph.k - 1) {
                const int step = (end - a) / (graph.k - 1);
                bool complete = true;
                for (int x = a; x <= end && complete; x += step) complete = on[x];
                reference_bad += complete;
            }
        }
        std::vector<int> reference_score(graph.n + 1);
        int reference_weight = 0;
        for (std::size_t j = 0; j < graph.edges.size(); ++j) {
            int count = 0;
            int absent = 0;
            for (int x : graph.points(graph.edges[j])) {
                count += on[x];
                if (!on[x]) absent ^= x;
            }
            if (count != hits[j] || absent != missing_xor[j])
                throw std::logic_error("invalid incremental edge");
            if (count == graph.k - 1) reference_score[absent] += weight[j];
            if (count == graph.k) {
                reference_weight += weight[j];
                for (int x : graph.points(graph.edges[j])) reference_score[x] += weight[j];
            }
        }
        if (reference_bad != bad || reference_counts != counts ||
            reference_score != score || reference_weight != weighted_bad)
            throw std::logic_error("invalid incremental state");
    }
};

struct Config {
    int n, target, seconds, lanes;
    unsigned seed;
    std::string output;
    int k = 5;
    std::string seed_file;
    Profile profile{};
};

struct Stats {
    std::uint64_t steps = 0;
    std::uint64_t restarts = 0;
    std::uint64_t multi2 = 0;
    std::uint64_t multi3 = 0;
    std::uint64_t repairs = 0;
    std::uint64_t exhausted = 0;
    std::uint64_t cutoff = 0;
    std::uint64_t repaired = 0;
    std::uint64_t repair_nodes = 0;
};

struct Repair {
    struct Clause {
        Mask mobile;
        int multiplicity;
    };

    std::vector<Clause> clauses;
    std::array<Mask, 5> residues{};
    Profile fixed{}, floors{};
    int nodes = 0;
    int budget = 2100;
    bool capped = false;
    Mask answer = 0;

    bool solve(Mask live, int deletions, int allowance, int retained = -1) {
        if (++nodes > budget) {
            capped = true;
            return false;
        }
        if (deletions < 0) return false;
        for (int r = 0; r < 5; ++r)
            if (fixed[r] + std::popcount(live & residues[r]) < floors[r]) return false;

        Mask disjoint = 0;
        int chosen = -1, independent = 0, arity = 64, violated = 0;
        std::array<int, 64> pressure{};
        for (int j = 0; j < std::ssize(clauses); ++j) {
            if (j == retained) continue;
            const Clause& clause = clauses[j];
            const Mask edge = clause.mobile;
            if ((live & edge) != edge) continue;
            violated += clause.multiplicity;
            const int width = std::popcount(edge);
            if (width < arity) {
                arity = width;
                chosen = j;
            }
            if (edge && !(disjoint & edge)) {
                disjoint |= edge;
                ++independent;
            }
            for (Mask rest = edge; rest; rest &= rest - 1)
                pressure[std::countr_zero(rest)] += clause.multiplicity;
        }
        if (violated <= allowance) {
            answer = live;
            return true;
        }
        if (independent > deletions + allowance || deletions == 0) return false;

        const Clause& edge = clauses[chosen];
        std::array<int, 64> choices{};
        int count = 0;
        for (Mask rest = edge.mobile; rest; rest &= rest - 1)
            choices[count++] = std::countr_zero(rest);
        std::sort(choices.begin(), choices.begin() + count, [&](int a, int b) {
            return pressure[a] > pressure[b];
        });
        for (int i = 0; i < count; ++i) {
            if (solve(live ^ (Mask{1} << choices[i]), deletions - 1, allowance, retained))
                return true;
            if (capped) return false;
        }
        // Allow the selected AP to survive. The search supports allowance 0 or 1.
        return edge.multiplicity <= allowance &&
            solve(live, deletions, allowance - edge.multiplicity, chosen);
    }
};

std::vector<int> read_points(const std::string& filename) {
    std::ifstream input(filename);
    std::vector<int> result;
    for (int x; input >> x;) result.push_back(x);
    if (result.empty()) throw std::runtime_error("missing seed: " + filename);
    return result;
}

std::vector<std::vector<int>> read_seeds(const Config& config) {
    std::vector<std::vector<int>> seeds;
    if (!config.seed_file.empty()) {
        std::ifstream input(config.seed_file);
        for (std::string line; std::getline(input, line);) {
            std::istringstream row(line);
            std::vector<int> seed;
            for (int x; row >> x;) seed.push_back(x);
            if (seed.empty() || seed.front() < 1 || seed.back() > 260 ||
                !std::is_sorted(seed.begin(), seed.end()) ||
                std::adjacent_find(seed.begin(), seed.end()) != seed.end())
                throw std::runtime_error("invalid seed row: " + line);
            seeds.push_back(std::move(seed));
        }
        if (seeds.empty()) throw std::runtime_error("empty seed file: " + config.seed_file);
        return seeds;
    }
    if (config.k != 5) throw std::runtime_error("non-5-AP searches require a seed file");
    for (const std::string file : {"witness116.txt", "sym117-68.txt", "local118-69.txt",
                                  "local119-69.txt", "local120-70.txt", "lower123.txt"}) {
        seeds.push_back(read_points("../" + file));
    }
    std::ifstream source("../seeds.txt");
    for (int count; source >> count;) {
        std::vector<int> seed(count);
        for (int& x : seed)
            if (!(source >> x)) throw std::runtime_error("incomplete seed");
        seeds.push_back(std::move(seed));
    }
    for (int excluded = 0; excluded < 5; ++excluded) {
        std::vector<int> seed;
        for (int x = 0; x < 125; ++x)
            if (x % 5 != excluded && x / 5 % 5 != excluded && x / 25 != excluded)
                seed.push_back(x + 1);
        seeds.push_back(std::move(seed));
    }
    for (const std::string filename : {"ascending.txt", "descending.txt", "frontier-bounds.txt"}) {
        std::ifstream in(filename);
        for (std::string line; std::getline(in, line);) {
            std::istringstream row(line);
            int width, count;
            if (!(row >> width >> count)) continue;
            std::vector<int> candidate(count);
            for (int& x : candidate)
                if (!(row >> x)) throw std::runtime_error("truncated frontier seed");
            if (!candidate.empty() && candidate.back() <= width)
                seeds.push_back(std::move(candidate));
        }
    }
    return seeds;
}

struct Lane {
    const Graph& g;
    const Config& config;
    const std::vector<std::vector<int>>& seeds;
    std::mt19937 rng;
    int lane;
    Stats stats;
    Profile floors{};
    std::vector<bool> pinned;
    std::vector<int> tabu;
    Clock::time_point deadline;
    int& shared_best;

    Lane(const Graph& graph, const Config& settings, const std::vector<std::vector<int>>& bank,
         int index, Clock::time_point stop, int& best)
        : g(graph), config(settings), seeds(bank), rng(config.seed + 100003U * index),
          lane(index), pinned(g.n + 1), tabu(g.n + 1), deadline(stop), shared_best(best) {
        // Every actual 69-set contains these endpoints if r_5(115) = 67.
        // The final lane omits the condition to broaden the near-miss search.
        if (g.k == 5 && g.n == 117 && config.target == 69 &&
            (index != config.lanes - 1 || config.profile != Profile{}))
            for (int x : {1, 2, 116, 117}) pinned[x] = true;
    }

    bool constrained() const { return g.k == 5 && g.n == 117 && config.target == 69; }

    State start(int restart) {
        std::fill(tabu.begin(), tabu.end(), 0);
        floors = constrained() ? Profile{7, 9, 9, 7, 7} : Profile{};
        constexpr std::array<Profile, 4> balanced{{
            {14, 14, 14, 14, 13}, {15, 14, 14, 14, 12},
            {14, 15, 15, 14, 11}, {13, 15, 15, 13, 13}
        }};
        if (constrained() && (restart + lane) % 5 < 2)
            floors = balanced[(restart + lane) % balanced.size()];
        if (config.profile != Profile{}) floors = config.profile;

        std::vector<int> base;
        if ((restart + lane) % 7 != 6) {
            if (!config.seed_file.empty()) {
                const auto width = restart % 5 ? std::min<std::size_t>(seeds.size(), 16) : seeds.size();
                base = seeds[restart == 0 ? lane % width : rng() % width];
            } else if (restart == 0 && !constrained()) {
                int closest = 10000;
                for (const auto& seed : seeds) {
                    const int distance = std::abs(seed.back() - g.n)
                        + 4 * std::abs(static_cast<int>(seed.size()) - config.target);
                    if (distance < closest) {
                        base = seed;
                        closest = distance;
                    }
                }
            } else if ((restart + lane) % 4 < 2) {
                base = seeds[2 + rng() % 3];
            } else {
                base = seeds[rng() % seeds.size()];
            }
        }
        State state(g);
        for (int x = 1; x <= g.n; ++x) if (pinned[x]) state.flip(x);
        if (!base.empty()) {
            int span = base.back();
            if (span > g.n && (restart + lane) % 3 == 1) {
                int removals = std::min(span - g.n, 3);
                while (removals-- > 0) {
                    const int removed = 2 + rng() % (span - 2);
                    base.erase(std::remove(base.begin(), base.end(), removed), base.end());
                    for (int& x : base) if (x > removed) --x;
                    --span;
                }
            }
            const bool reflect = restart != 0 && rng() % 2 != 0;
            int shift = 0;
            if (span != g.n && (restart != 0 || constrained())) {
                shift = rng() % (std::abs(span - g.n) + 1);
                if (span > g.n) shift = -shift;
            }
            for (int x : base) {
                const int y = (reflect ? span + 1 - x : x) + shift;
                if (y >= 1 && y <= g.n && !state.on[y]) state.flip(y);
            }
        }

        auto eligible_points = [&] (bool removal, int residue) {
            std::vector<int> eligible;
            for (int x = 1; x <= g.n; ++x) {
                if (state.on[x] != removal || (residue >= 0 && x % 5 != residue)) continue;
                if (removal && (pinned[x] || state.counts[x % 5] <= floors[x % 5])) continue;
                eligible.push_back(x);
            }
            return eligible;
        };
        for (int r = 0; r < 5; ++r) {
            while (state.counts[r] < floors[r]) {
                const auto adds = eligible_points(false, r);
                const int x = *std::min_element(adds.begin(), adds.end(), [&](int a, int b) {
                    return state.score[a] < state.score[b];
                });
                state.flip(x);
            }
        }
        int size = std::accumulate(state.counts.begin(), state.counts.end(), 0);
        while (size > config.target) {
            auto drops = eligible_points(true, -1);
            if (drops.empty()) throw std::logic_error("no initial removal");
            std::shuffle(drops.begin(), drops.end(), rng);
            const int x = *std::max_element(drops.begin(), drops.end(), [&](int a, int b) {
                return state.score[a] < state.score[b];
            });
            state.flip(x);
            --size;
        }
        while (size < config.target) {
            auto adds = eligible_points(false, -1);
            std::shuffle(adds.begin(), adds.end(), rng);
            const int x = *std::min_element(adds.begin(), adds.end(), [&](int a, int b) {
                return state.score[a] < state.score[b];
            });
            state.flip(x);
            ++size;
        }
        return state;
    }

    void record(const State& state) {
        #pragma omp critical(record)
        {
            int previous;
            #pragma omp atomic read
            previous = shared_best;
            if (state.bad < previous) {
                state.verify();
                const auto sites = state.selected();
                if (std::ssize(sites) != config.target)
                    throw std::logic_error("wrong witness cardinality");
                for (int r = 0; r < 5; ++r)
                    if (state.counts[r] < floors[r])
                        throw std::logic_error("wrong witness profile");
                for (int x = 1; x <= g.n; ++x)
                    if (pinned[x] && !state.on[x])
                        throw std::logic_error("missing forced endpoint");
                #pragma omp atomic write
                shared_best = state.bad;
                std::cout << "best n=" << g.n << " target=" << config.target
                          << " lane=" << lane << " restart=" << stats.restarts
                          << " step=" << stats.steps << " conflicts=" << state.bad << " counts=";
                for (int count : state.counts) std::cout << ' ' << count;
                std::cout << std::endl;
                std::ofstream out(config.output, std::ios::app);
                out << g.n << ' ' << config.target << ' ' << state.bad;
                for (int x : sites) out << ' ' << x;
                out << '\n';
            }
        }
    }

    int best_add(const State& state, int remaining, const std::vector<int>& drops,
                 int iteration, bool randomized) {
        int deficit = 0;
        for (int r = 0; r < 5; ++r)
            deficit += std::max(0, floors[r] - state.counts[r]);
        int best = 0, metric = 100000000;
        const int shift = rng() % g.n;
        for (int i = 0; i < g.n; ++i) {
            const int x = 1 + (shift + i) % g.n;
            if (state.on[x] || (iteration >= 0 && tabu[x] > iteration)) continue;
            if (std::find(drops.begin(), drops.end(), x) != drops.end()) continue;
            if (deficit == remaining && state.counts[x % 5] >= floors[x % 5]) continue;
            const int value = 4 * state.score[x] + (randomized ? rng() % 8 : 0);
            if (value < metric) {
                metric = value;
                best = x;
            }
        }
        return best;
    }

    std::vector<int> best_drops(const State& state, int iteration, std::size_t count) {
        std::vector<int> result;
        const int shift = rng() % g.n;
        for (int i = 0; i < g.n; ++i) {
            const int x = 1 + (shift + i) % g.n;
            if (!state.on[x] || pinned[x] || tabu[x] > iteration) continue;
            auto where = std::find_if(result.begin(), result.end(), [&](int y) {
                return state.score[x] > state.score[y];
            });
            if (where == result.end() && result.size() == count) continue;
            result.insert(where, x);
            if (result.size() > count) result.pop_back();
        }
        return result;
    }

    bool local_move(State& state, int iteration, int width, int trials) {
        auto drops = best_drops(state, iteration, width == 1 ? 2 : 10);
        if (std::ssize(drops) < width) return false;
        const int original = state.weighted_bad;
        std::vector<int> best;
        int best_score = 100000000;
        for (int trial = 0; trial < trials; ++trial) {
            std::vector<int> removed;
            if (width == 1) {
                removed.push_back(drops[trial % drops.size()]);
            } else {
                removed.push_back(trial < 3 ? drops[trial % drops.size()] : drops[rng() % drops.size()]);
                while (std::ssize(removed) < width) {
                    const int x = drops[rng() % drops.size()];
                    if (std::find(removed.begin(), removed.end(), x) == removed.end())
                        removed.push_back(x);
                }
            }
            for (int x : removed) state.flip(x);
            std::vector<int> added;
            for (int slot = width; slot > 0; --slot) {
                int x = best_add(state, slot, removed, iteration, width > 1);
                if (x == 0) x = best_add(state, slot, removed, -1, width > 1);
                if (x == 0) break;
                state.flip(x);
                added.push_back(x);
            }
            if (std::ssize(added) == width && state.weighted_bad < best_score) {
                best_score = state.weighted_bad;
                best = removed;
                best.insert(best.end(), added.begin(), added.end());
            }
            for (int x : added) state.flip(x);
            for (int x : removed) state.flip(x);
        }
        if (best.empty() || (width > 1 && best_score > original && rng() % 5 != 0)) return false;
        for (int x : best) {
            state.flip(x);
            tabu[x] = iteration + 3 + rng() % 7;
        }
        return true;
    }

    bool repair(State& state, int allowance) {
        ++stats.repairs;
        auto chosen = state.selected();
        chosen.erase(std::remove_if(chosen.begin(), chosen.end(), [&](int x) {
            return pinned[x];
        }), chosen.end());
        if (chosen.empty()) return false;
        const int width = std::min<int>(chosen.size(), 15 + rng() % 11);
        std::vector<int> priority(g.n + 1);
        const int pivot = chosen[rng() % chosen.size()];
        for (int x : chosen) {
            int conflict_incidence = 0;
            for (int j : g.incident[x]) conflict_incidence += state.hits[j] == g.k;
            priority[x] = static_cast<int>(rng() % 60) + 22 * conflict_incidence;
            if (stats.repairs % 4 == 0) priority[x] -= 3 * std::abs(x - pivot);
        }
        std::sort(chosen.begin(), chosen.end(), [&](int a, int b) {
            return priority[a] > priority[b];
        });
        chosen.resize(width);
        auto fixed_on = state.on;
        for (int x : chosen) fixed_on[x] = false;

        std::vector<int> off;
        for (int x = 1; x <= g.n; ++x) {
            if (state.on[x]) continue;
            int conflicts = 0;
            for (int j : g.incident[x]) {
                int count = 0;
                for (int p : g.points(g.edges[j])) count += fixed_on[p];
                conflicts += count == g.k - 1;
            }
            if (conflicts <= allowance) off.push_back(x);
        }
        std::shuffle(off.begin(), off.end(), rng);
        off.resize(std::min<std::size_t>(off.size(), 23 + rng() % 12));
        chosen.insert(chosen.end(), off.begin(), off.end());
        if (std::ssize(chosen) >= 64) throw std::logic_error("repair mask exceeds 63 sites");

        Repair problem;
        problem.floors = floors;
        std::vector<Mask> bit(g.n + 1);
        for (int x = 1; x <= g.n; ++x)
            if (fixed_on[x]) ++problem.fixed[x % 5];
        for (int i = 0; i < std::ssize(chosen); ++i) {
            bit[chosen[i]] = Mask{1} << i;
            problem.residues[chosen[i] % 5] |= bit[chosen[i]];
        }
        std::unordered_map<Mask, int> multiplicity;
        for (const Edge& edge : g.edges) {
            Mask clause = 0;
            bool possible = true;
            for (int x : g.points(edge)) {
                if (!fixed_on[x] && !bit[x]) {
                    possible = false;
                    break;
                }
                clause |= bit[x];
            }
            if (possible) ++multiplicity[clause];
        }
        for (const auto& [clause, count] : multiplicity)
            problem.clauses.push_back({clause, count});
        std::sort(problem.clauses.begin(), problem.clauses.end(),
                  [](const Repair::Clause& a, const Repair::Clause& b) {
            const auto aw = std::popcount(a.mobile);
            const auto bw = std::popcount(b.mobile);
            return aw == bw ? a.mobile < b.mobile : aw < bw;
        });

        const int fixed = std::accumulate(problem.fixed.begin(), problem.fixed.end(), 0);
        const int excess = fixed + std::ssize(chosen) - config.target;
        const Mask live = (Mask{1} << chosen.size()) - 1;
        const bool solved = problem.solve(live, excess, allowance);
        stats.repair_nodes += problem.nodes;
        if (!solved) {
            if (problem.capped) ++stats.cutoff;
            else ++stats.exhausted;
            return false;
        }
        ++stats.repaired;

        auto result = fixed_on;
        for (int i = 0; i < std::ssize(chosen); ++i)
            if (problem.answer & (Mask{1} << i)) result[chosen[i]] = true;
        for (int x = 1; x <= g.n; ++x)
            if (state.on[x] != result[x]) state.flip(x);
        int size = std::accumulate(state.counts.begin(), state.counts.end(), 0);
        for (int x : chosen) {
            if (size == config.target) break;
            if (state.on[x] && state.counts[x % 5] > floors[x % 5]) {
                state.flip(x);
                --size;
            }
        }
        state.verify();
        if (size != config.target || state.bad > allowance)
            throw std::logic_error("repair returned an invalid assignment");
        return true;
    }

    void run() {
        int local_best = 1000000;
        for (int restart = 0; Clock::now() < deadline; ++restart) {
            int overall;
            #pragma omp atomic read
            overall = shared_best;
            if (!overall) break;
            ++stats.restarts;
            State state = start(restart);
            int restart_best = 1000000, plateau = 0;
            for (int iteration = 1; iteration <= 7200; ++iteration) {
                if (state.bad < local_best) {
                    local_best = state.bad;
                    record(state);
                }
                if (state.bad < restart_best) {
                    restart_best = state.bad;
                    plateau = 0;
                } else {
                    ++plateau;
                }
                if (state.bad == 0) break;
                if (iteration % 64 == 1) {
                    #pragma omp atomic read
                    overall = shared_best;
                    if (overall == 0 || Clock::now() >= deadline) break;
                }
                ++stats.steps;
                if (plateau > 150 && iteration % 641 == 0 && state.bad <= restart_best + 12) {
                    const int allowance = overall > 1 && (stats.repairs % 2 == 0) ? 1 : 0;
                    if (repair(state, allowance)) continue;
                }
                if (plateau > 30 && iteration % 19 == 0) {
                    const int width = iteration % 2 == 0 ? 2 : 3;
                    if (width == 2) ++stats.multi2;
                    else ++stats.multi3;
                    if (local_move(state, iteration, width, 7)) continue;
                }
                if (plateau > 4 && iteration % 5 == 0)
                    state.adjust_weights(rng() % 7 == 0);
                if (!local_move(state, iteration, 1, 2)) break;
            }
            // The final iteration can produce the witness after the time check.
            if (state.bad < local_best) {
                local_best = state.bad;
                record(state);
            }
        }
        #pragma omp critical(record)
        std::cout << "lane=" << lane << " local_best=" << local_best
                  << " steps=" << stats.steps << " restarts=" << stats.restarts
                  << " two_swap=" << stats.multi2 << " three_swap=" << stats.multi3
                  << " LNS=" << stats.repairs << " exhausted=" << stats.exhausted
                  << " cutoff=" << stats.cutoff << " repaired=" << stats.repaired
                  << " nodes=" << stats.repair_nodes << std::endl;
    }
};

void temper(const Config& config) {
    const Graph g(config.n, config.k);
    const auto bank = read_seeds(config);
    const auto deadline = Clock::now() + std::chrono::seconds(config.seconds);
    std::mt19937 rng(config.seed);
    std::uniform_real_distribution<double> unit(0, 1);
    std::uniform_int_distribution<int> point(1, g.n);
    std::vector<bool> pinned(g.n + 1);
    if (g.k == 5 && g.n == 117 && config.target == 69)
        for (int x : {1, 2, 116, 117}) pinned[x] = true;
    const std::array<double, 12> temperatures{.22, .28, .35, .44, .55, .7,
                                             .89, 1.13, 1.44, 1.83, 2.32, 2.95};
    std::array<std::unique_ptr<State>, temperatures.size()> replica;
    std::ofstream output(config.output, std::ios::app);
    int best = 1000000;
    std::uint64_t exchange_count = 0;
    std::vector<std::vector<int>> saved;
    unsigned long round = 0;
    auto initialize = [&](std::size_t i, unsigned long n) {
        auto state = std::make_unique<State>(g);
        for (int x : bank[n % bank.size()]) {
            const int y = n % 2 ? x : g.n + 1 - x;
            if (y >= 1 && y <= g.n) state->flip(y);
        }
        for (int x = 1; x <= g.n; ++x)
            if (pinned[x] && !state->on[x]) state->flip(x);
        int size = std::accumulate(state->counts.begin(), state->counts.end(), 0);
        for (; size != config.target; size += (size < config.target ? 1 : -1)) {
            const bool remove = size > config.target;
            int chosen = 0, cost = 1000000;
            for (int x = 1; x <= g.n; ++x) {
                if (pinned[x] || state->on[x] != remove) continue;
                const int trial = (remove ? -1 : 1) * state->score[x] * 4 + static_cast<int>(rng() % 9);
                if (trial < cost) {
                    chosen = x;
                    cost = trial;
                }
            }
            if (!chosen) throw std::logic_error("cannot initialize tempering replica");
            state->flip(chosen);
        }
        replica[i] = std::move(state);
    };
    auto record = [&](const State& state) {
        if (state.bad >= best && (state.bad > 2 || saved.size() >= 120)) return;
        const auto sites = state.selected();
        if (std::find(saved.begin(), saved.end(), sites) != saved.end()) return;
        state.verify();
        if (std::ssize(sites) != config.target) throw std::logic_error("wrong tempering cardinality");
        saved.push_back(sites);
        output << g.n << ' ' << config.target << ' ' << state.bad;
        for (int x : sites) output << ' ' << x;
        output << std::endl;
        if (state.bad < best) {
            best = state.bad;
            std::cout << "tempering N=" << g.n << " target=" << config.target
                      << " round=" << round << " violations=" << best << std::endl;
        }
    };
    for (std::size_t i = 0; i < replica.size(); ++i) initialize(i, i);
    while (best > 0 && Clock::now() < deadline) {
        ++round;
        for (std::size_t i = 0; i < replica.size(); ++i) {
            State& state = *replica[i];
            if (round == 1) record(state);
            for (int step = 0; step < 64 && best > 0; ++step) {
                const bool two = rng() % 7 == 0;
                const bool stay_in_fibre = rng() % 3 == 0;
                std::array<int, 4> sites{};
                const int width = two ? 4 : 2;
                bool legal = true;
                for (int j = 0; j < width; j += 2) {
                    const int x = point(rng), y = point(rng);
                    if (state.on[x] == state.on[y] || pinned[x] || pinned[y] ||
                        (stay_in_fibre && x % 5 != y % 5) ||
                        (j > 0 && (x == sites[0] || x == sites[1] || y == sites[0] || y == sites[1]))) {
                        legal = false;
                        break;
                    }
                    sites[j] = x;
                    sites[j + 1] = y;
                }
                if (!legal) continue;
                const int old = state.bad;
                for (int j = 0; j < width; ++j) state.flip(sites[j]);
                const int delta = state.bad - old;
                if (delta > 0 && unit(rng) >= std::exp(-delta / temperatures[i])) {
                    for (int j = width - 1; j >= 0; --j) state.flip(sites[j]);
                } else if (state.bad < best || (state.bad <= 2 && round % 30 == 0)) {
                    record(state);
                }
            }
        }
        for (std::size_t i = round % 2; i + 1 < replica.size(); i += 2) {
            const double factor = (1 / temperatures[i] - 1 / temperatures[i + 1]) *
                                  (replica[i]->bad - replica[i + 1]->bad);
            if (factor >= 0 || unit(rng) < std::exp(factor)) {
                std::swap(replica[i], replica[i + 1]);
                ++exchange_count;
            }
        }
        if (round % 2500 == 0) {
            for (std::size_t i = 4; i < replica.size(); ++i) initialize(i, rng());
        }
    }
    std::cout << "tempering complete N=" << g.n << " rounds=" << round
              << " exchanges=" << exchange_count << " best=" << best
              << " seeds_saved=" << saved.size() << std::endl;
}

void self_test() {
    std::mt19937 rng(20261128);
    for (int k : {4, 5, 6, 7, 8}) {
        const Graph graph(117, k);
        State state(graph);
        for (int i = 0; i < 2600; ++i) {
            state.flip(1 + rng() % graph.n);
            state.adjust_weights(i % 5 == 0);
            state.verify();
        }
    }
    Repair test;
    test.clauses.push_back({0b11111, 1});
    if (test.solve(0b11111, 0, 0)) throw std::logic_error("negative repair control");
    if (!test.solve(0b11111, 1, 0) || std::popcount(test.answer) != 4)
        throw std::logic_error("positive repair control");
    if (!test.solve(0b11111, 0, 1)) throw std::logic_error("one-AP repair control");
    test.clauses = {{0b00011, 1}, {0b01100, 1}};
    if (test.solve(0b01111, 0, 1)) throw std::logic_error("two-AP repair control");
    if (!test.solve(0b01111, 1, 1)) throw std::logic_error("relaxed branch control");
    test.clauses = {{0b00011, 2}};
    if (test.solve(0b00011, 0, 1)) throw std::logic_error("multiplicity control");
    test.clauses = {{0, 1}, {0b00011, 1}};
    if (!test.solve(0b00011, 1, 1)) throw std::logic_error("all-fixed one-AP control");
    test.clauses = {{0, 2}, {0b00011, 1}};
    if (test.solve(0b00011, 1, 1)) throw std::logic_error("all-fixed two-AP control");
    std::cout << "incremental and exact-repair controls passed" << std::endl;
}

int main(int argc, char* argv[]) {
    if (argc == 8 && std::string(argv[1]) == "--temper") {
        const Config config{std::stoi(argv[2]), std::stoi(argv[3]), std::stoi(argv[4]), 1,
                            static_cast<unsigned>(std::stoul(argv[5])), argv[6], 5, argv[7], {}};
        if (config.n < config.k || config.n > 260 || config.target < 4 ||
            config.target > config.n || config.seconds < 1) return 2;
        temper(config);
        return 0;
    }
    if (argc == 2 && std::string(argv[1]) == "--self-test") {
        self_test();
        return 0;
    }
    if (argc != 7 && argc != 9 && argc != 14) {
        std::cerr << "usage: construct N SIZE SECONDS LANES SEED OUTPUT [K SEED_FILE [R0 R1 R2 R3 R4]]\n";
        return 2;
    }
    Config config{std::stoi(argv[1]), std::stoi(argv[2]), std::stoi(argv[3]),
                        std::stoi(argv[4]), static_cast<unsigned>(std::stoul(argv[5])), argv[6], 5, {}, {}};
    if (argc >= 9) {
        config.k = std::stoi(argv[7]);
        config.seed_file = argv[8];
    }
    if (argc == 14) {
        for (int r = 0; r < 5; ++r) {
            config.profile[r] = std::stoi(argv[9 + r]);
            if (config.profile[r] < 0 || config.profile[r] > (config.n + (5 - r) % 5) / 5)
                return 2;
        }
        if (std::accumulate(config.profile.begin(), config.profile.end(), 0) != config.target)
            return 2;
    }
    if (config.k < 4 || config.k > 8 || config.n < config.k || config.n > 260 || config.target < 1 || config.target > config.n ||
        config.seconds < 1 || config.lanes < 1 || config.lanes > 4) return 2;
    const Graph graph(config.n, config.k);
    const auto seeds = read_seeds(config);
    int best = 1000000;
    omp_set_dynamic(0);
    const auto deadline = Clock::now() + std::chrono::seconds(config.seconds);
    #pragma omp parallel num_threads(config.lanes)
    {
        Lane lane(graph, config, seeds, omp_get_thread_num(), deadline, best);
        lane.run();
    }
    std::cout << "complete n=" << config.n << " target=" << config.target
              << " best=" << best << std::endl;
}
