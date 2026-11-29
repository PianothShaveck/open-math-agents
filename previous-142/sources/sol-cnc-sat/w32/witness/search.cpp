#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <random>
#include <string>
#include <vector>

struct Progression {
    std::array<int, 5> points;
    int population = 0;
    int weight = 1;
};

class Search {
public:
    Search(int n, int target, int seed)
        : n(n), target(target), rng(seed), selected(n + 1), forced(n + 1),
          incidence(n + 1), score(n + 1), unavailable(n + 1) {
        for (int a = 1; a <= n; ++a) {
            for (int d = 1; a + 4 * d <= n; ++d) {
                std::array<int, 5> ap{a, a + d, a + 2 * d, a + 3 * d, a + 4 * d};
                for (int x : ap) incidence[x].push_back(aps.size());
                aps.push_back({ap});
            }
        }
        if (n == 105 && target == 65) forced[1] = forced[n] = true;
        if (n == 106 && target == 66) forced[1] = forced[2] = forced[n - 1] = forced[n] = true;
    }

    bool run(const std::vector<std::vector<int>>& bases, long long budget) {
        int best = std::numeric_limits<int>::max();
        for (long long offset = 0; offset < budget;) {
            const auto& base = bases[rng() % bases.size()];
            reset(base, offset ? rng() % 15 : 0);
            const int limit = 20000 + rng() % 40000;
            for (int i = 1; i <= limit && offset < budget; ++i, ++offset) {
                conflicts.clear();
                for (int j = 0; j < static_cast<int>(aps.size()); ++j) {
                    if (aps[j].population == 5) conflicts.push_back(j);
                }
                if (static_cast<int>(conflicts.size()) < best) {
                    best = conflicts.size();
                    std::cerr << "step=" << offset << " conflicts=" << best << "\n";
                }
                if (conflicts.empty()) {
                    for (int j = 1; j <= n; ++j) if (selected[j]) std::cout << j << ' ';
                    std::cout << '\n';
                    return true;
                }
                step(i);
            }
        }
        return false;
    }

private:
    int n, target;
    std::mt19937 rng;
    std::vector<bool> selected, forced;
    std::vector<std::vector<int>> incidence;
    std::vector<int> score, unavailable, conflicts;
    std::vector<Progression> aps;

    void reset(const std::vector<int>& base, int shakes) {
        std::fill(selected.begin(), selected.end(), false);
        std::fill(unavailable.begin(), unavailable.end(), 0);
        int span = *std::max_element(base.begin(), base.end());
        int shift = rng() % (n - span + 1);
        bool reflect = rng() % 2;
        for (int x : base) selected[reflect ? n + 1 - x - shift : x + shift] = true;
        for (int x = 1; x <= n; ++x) if (forced[x]) selected[x] = true;
        int amount = std::count(selected.begin(), selected.end(), true);
        while (amount != target) {
            int x = 1 + rng() % n;
            if (amount < target && !selected[x]) {
                selected[x] = true;
                ++amount;
            } else if (amount > target && selected[x] && !forced[x]) {
                selected[x] = false;
                --amount;
            }
        }
        while (shakes--) {
            int x, y;
            do { x = 1 + rng() % n; } while (!selected[x] || forced[x]);
            do { y = 1 + rng() % n; } while (selected[y]);
            selected[x] = false;
            selected[y] = true;
        }

        for (auto& ap : aps) {
            ap.weight = 1;
            ap.population = std::count_if(ap.points.begin(), ap.points.end(),
                [&](int x) { return selected[x]; });
        }
        recalculate();
    }

    void recalculate() {
        std::fill(score.begin(), score.end(), 0);
        for (const auto& ap : aps) {
            if (ap.population < 4) continue;
            for (int x : ap.points) {
                if (ap.population == 5 || !selected[x]) score[x] += ap.weight;
            }
        }
    }

    void flip(int x) {
        for (int id : incidence[x]) {
            const auto& ap = aps[id];
            if (ap.population < 4) continue;
            for (int y : ap.points) {
                if (ap.population == 5 || !selected[y]) score[y] -= ap.weight;
            }
        }
        selected[x] = !selected[x];
        for (int id : incidence[x]) {
            auto& ap = aps[id];
            ap.population += selected[x] ? 1 : -1;
            if (ap.population < 4) continue;
            for (int y : ap.points) {
                if (ap.population == 5 || !selected[y]) score[y] += ap.weight;
            }
        }
    }

    void step(int iteration) {
        const auto& conflict = aps[conflicts[rng() % conflicts.size()]];
        int remove = 0, add = 0, ties = 0;
        int delta = std::numeric_limits<int>::max();
        for (int x : conflict.points) {
            if (forced[x]) continue;
            std::array<int, 128> discount{};
            for (int id : incidence[x]) {
                const auto& ap = aps[id];
                if (ap.population == 4) {
                    for (int y : ap.points) {
                        if (!selected[y]) discount[y] += ap.weight;
                    }
                }
            }
            for (int y = 1; y <= n; ++y) {
                if (selected[y] || unavailable[y] > iteration) continue;
                const int change = score[y] - discount[y] - score[x];
                if (change < delta) {
                    delta = change;
                    remove = x;
                    add = y;
                    ties = 1;
                } else if (change == delta && rng() % ++ties == 0) {
                    remove = x;
                    add = y;
                }
            }
        }

        if (delta >= 0) {
            for (int id : conflicts) {
                auto& ap = aps[id];
                ++ap.weight;
                for (int x : ap.points) ++score[x];
            }
            if (rng() % 80 == 0) {
                for (auto& ap : aps) ap.weight = std::max(1, ap.weight / 2);
                recalculate();
            }
        }
        if (rng() % 100 < 3) {
            do { remove = conflict.points[rng() % 5]; } while (forced[remove]);
            do { add = 1 + rng() % n; } while (selected[add]);
        }
        if (remove) {
            flip(remove);
            flip(add);
            unavailable[remove] = iteration + 2 + rng() % 5;
        }
    }
};

int main(int argc, char** argv) {
    if (argc < 6) return 2;
    int n = std::stoi(argv[1]), target = std::stoi(argv[2]), seed = std::stoi(argv[3]);
    if (n >= 128 || n < 5 || target < 5 || target >= n) return 2;
    long long budget = std::stoll(argv[4]);
    std::vector<std::vector<int>> bases;
    for (int i = 5; i < argc; ++i) {
        std::ifstream in(argv[i]);
        std::vector<int> points;
        int x;
        while (in >> x) points.push_back(x);
        if (points.empty() || *std::max_element(points.begin(), points.end()) > n) return 2;
        bases.push_back(std::move(points));
    }
    return Search(n, target, seed).run(bases, budget) ? 0 : 1;
}
