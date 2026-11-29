// Reuse the AP incidence graph and the audited incremental weights and scores.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main wave3_construct_main
#include "construct.cpp"
#undef main
#pragma GCC diagnostic pop

#include <atomic>
#include <filesystem>
#include <limits>

namespace {

struct Move {
    int drop = 0;
    int add = 0;
    int delta = 0;
    int priority = 0;
};

class Wave4Lane {
public:
    Wave4Lane(const Graph& graph, int size, const std::vector<std::vector<int>>& bank,
              unsigned seed, int index, Clock::time_point stop, std::atomic<int>& best,
              const std::filesystem::path& output)
        : g(graph), target(size), seeds(bank), rng(seed + 100003U * index), lane(index),
          deadline(stop), shared_best(best), destination(output), tabu(g.n + 1),
          correction(g.n + 1) {}

    void run() {
        int local_best = std::numeric_limits<int>::max();
        std::vector<int> elite;
        std::uint64_t steps = 0;
        int restarts = 0;
        for (; shared_best.load() != 0 && Clock::now() < deadline; ++restarts) {
            State state(g);
            initialize(state, restarts, elite);
            std::fill(tabu.begin(), tabu.end(), 0);
            int plateau = 0;
            int restart_best = std::numeric_limits<int>::max();
            for (int iteration = 1; iteration <= 4000; ++iteration) {
                if (state.bad < local_best) {
                    local_best = state.bad;
                    elite = state.selected();
                    report(state);
                }
                if (state.bad == 0) break;
                if (iteration % 32 == 1 &&
                    (shared_best.load() == 0 || Clock::now() >= deadline)) break;
                if (state.bad < restart_best) {
                    restart_best = state.bad;
                    plateau = 0;
                } else {
                    ++plateau;
                }
                if (plateau >= 1100) break;

                Move move = choose(state, iteration);
                if (move.delta >= 0 && plateau >= 5 && iteration % 5 == 0) {
                    state.adjust_weights(rng() % 7 == 0);
                    move = choose(state, iteration);
                }
                if (!move.drop) break;
                state.flip(move.drop);
                state.flip(move.add);
                tabu[move.drop] = iteration + 4 + static_cast<int>(rng() % 8);
                tabu[move.add] = iteration + 4 + static_cast<int>(rng() % 8);
                ++steps;
            }
            if (state.bad < local_best) {
                local_best = state.bad;
                elite = state.selected();
                report(state);
            }
        }
        #pragma omp critical(wave4_output)
        std::cout << "lane=" << lane << " best=" << local_best << " restarts=" << restarts
                  << " swaps=" << steps << '\n';
    }

private:
    const Graph& g;
    const int target;
    const std::vector<std::vector<int>>& seeds;
    std::mt19937 rng;
    int lane;
    Clock::time_point deadline;
    std::atomic<int>& shared_best;
    const std::filesystem::path& destination;
    std::vector<int> tabu, correction;

    void initialize(State& state, int restart, const std::vector<int>& elite) {
        int size = 0;
        const bool use_elite = !elite.empty() && restart % 4 < 2;
        const bool use_seed = !seeds.empty() && restart % 9 != 8;
        if (use_elite || use_seed) {
            const auto& base = use_elite ? elite : seeds[restart == 0
                ? std::size_t(lane) % seeds.size() : rng() % seeds.size()];
            const int span = base.back() - base.front() + 1;
            const int gap = g.n - span;
            const int shift = restart == 0 || use_elite ? 0 : std::min(0, gap)
                + static_cast<int>(rng() % (std::abs(gap) + 1));
            const bool reflect = restart > 0 && !use_elite && rng() % 2 == 0;
            for (int x : base) {
                const int normalized = reflect ? base.back() - x + 1 : x - base.front() + 1;
                const int y = use_elite ? x : normalized + shift;
                if (y >= 1 && y <= g.n) {
                    state.flip(y);
                    ++size;
                }
            }
        }
        if (restart > 0) {
            const int perturb = std::min(size, 1 + static_cast<int>(rng() % (use_elite ? 8 : 5)));
            for (int i = 0; i < perturb; ++i) {
                auto selected = state.selected();
                state.flip(selected[rng() % selected.size()]);
                --size;
            }
        }
        while (size != target) {
            const bool drop = size > target;
            int best = 0;
            int cost = std::numeric_limits<int>::max();
            const int origin = rng() % g.n;
            for (int i = 0; i < g.n; ++i) {
                const int x = 1 + (origin + i) % g.n;
                if (bool(state.on[x]) != drop) continue;
                const int trial = (drop ? -1 : 1) * state.score[x];
                if (trial < cost) {
                    cost = trial;
                    best = x;
                }
            }
            state.flip(best);
            size += drop ? -1 : 1;
        }
    }

    Move choose(const State& state, int iteration) {
        // Shortlist low-cost insertions, with one unrestricted insertion for diversification.
        constexpr int shortlist = 8;
        std::array<std::pair<int, int>, shortlist> adds;
        adds.fill({std::numeric_limits<int>::max(), 0});
        int sample = 0;
        int seen = 0;
        const int origin = rng() % g.n;
        for (int i = 0; i < g.n; ++i) {
            const int x = 1 + (origin + i) % g.n;
            if (state.on[x]) continue;
            if (rng() % ++seen == 0) sample = x;
            const auto entry = std::pair(state.score[x] + (tabu[x] > iteration ? 6 : 0), x);
            if (entry >= adds.back()) continue;
            auto pos = std::upper_bound(adds.begin(), adds.end(), entry);
            std::move_backward(pos, adds.end() - 1, adds.end());
            *pos = entry;
        }
        Move best;
        best.priority = std::numeric_limits<int>::max();
        if (sample && rng() % 3 == 0) adds.back().second = sample;
        for (const auto& entry : adds) {
            const int add = entry.second;
            if (!add) continue;
            std::fill(correction.begin(), correction.end(), 0);
            for (int j : g.incident[add]) {
                if (state.hits[j] != g.k - 1) continue;
                for (int p : g.points(g.edges[j])) correction[p] += state.weight[j];
            }
            for (int i = 0; i < g.n; ++i) {
                const int drop = 1 + (origin + i) % g.n;
                if (!state.on[drop]) continue;
                // APs broken by the removal cannot contribute to its paired insertion.
                const int delta = state.score[add] - state.score[drop] - correction[drop];
                int priority = delta;
                if (delta >= 0) priority += 4 * ((tabu[drop] > iteration) + (tabu[add] > iteration));
                if (priority < best.priority) best = {drop, add, delta, priority};
            }
        }
        return best;
    }

    void report(const State& state) {
        #pragma omp critical(wave4_output)
        {
            if (state.bad < shared_best.load()) {
                shared_best.store(state.bad);
                if (state.bad == 0) {
                    state.verify();
                    const auto sites = state.selected();
                    if (std::ssize(sites) != target) throw std::logic_error("wrong solution size");
                    const auto temporary = destination.string() + ".tmp";
                    std::ofstream out(temporary);
                    for (std::size_t i = 0; i < sites.size(); ++i)
                        out << (i ? " " : "") << sites[i];
                    out << '\n';
                    out.close();
                    if (!out) throw std::runtime_error("could not write witness");
                    std::filesystem::rename(temporary, destination);
                    std::cout << "witness k=" << g.k << " n=" << g.n << " size=" << target
                              << " lane=" << lane << '\n';
                }
            }
        }
    }
};

std::vector<std::vector<int>> load_bank(const std::string& path) {
    if (path == "-") return {};
    std::ifstream in(path);
    if (!in) throw std::runtime_error("cannot read seed bank");
    std::vector<std::vector<int>> seeds;
    for (std::string row; std::getline(in, row);) {
        std::istringstream line(row);
        std::vector<int> seed;
        for (int x; line >> x;) seed.push_back(x);
        if (seed.empty() || !line.eof() || seed.front() < 1 || seed.back() > 280 ||
            !std::is_sorted(seed.begin(), seed.end()) ||
            std::adjacent_find(seed.begin(), seed.end()) != seed.end())
            throw std::runtime_error("malformed seed row");
        seeds.push_back(std::move(seed));
    }
    return seeds;
}

} // namespace

int main(int argc, char* argv[]) try {
    if (argc != 9) {
        std::cerr << "usage: construct_wave4 K N SIZE SECONDS LANES SEED OUTPUT SEED_FILE\n"
                     "use - for an unseeded search\n";
        return 2;
    }
    const int k = std::stoi(argv[1]), n = std::stoi(argv[2]), target = std::stoi(argv[3]);
    const int seconds = std::stoi(argv[4]), lanes = std::stoi(argv[5]);
    const unsigned seed = std::stoul(argv[6]);
    if (k < 3 || k > 8 || n < k || n > 280 || target < 1 || target > n ||
        seconds < 1 || lanes < 1 || lanes > 6) return 2;
    const std::filesystem::path output(argv[7]);
    const auto bank = load_bank(argv[8]);
    const Graph graph(n, k);
    const auto deadline = Clock::now() + std::chrono::seconds(seconds);
    std::atomic<int> best{std::numeric_limits<int>::max()};
    omp_set_dynamic(0);
    #pragma omp parallel num_threads(lanes)
    {
        const int index = omp_get_thread_num();
        Wave4Lane lane(graph, target, bank, seed, index, deadline, best, output);
        lane.run();
    }
    std::cout << "complete k=" << k << " n=" << n << " target=" << target << " best=" << best << '\n';
} catch (const std::exception& error) {
    std::cerr << error.what() << '\n';
    return 2;
}
