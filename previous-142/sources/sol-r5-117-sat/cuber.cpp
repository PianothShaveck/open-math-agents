// Complete binary cubing using two-sided lookahead with watched-literal BCP.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <queue>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

using Clause = std::vector<int>;

struct Probe {
    int main = 0;
    int auxiliary = 0;
    bool conflict = false;
    int pressure = 0;
};

class Propagator {
    std::vector<Clause> clauses;
    std::vector<std::vector<int>> watches;
    std::vector<std::int8_t> assignment;
    std::vector<int> trail;
    std::vector<size_t> position;
    std::vector<std::array<int, 5>> aps;
    std::vector<std::vector<size_t>> incident;
    std::vector<std::uint64_t> visited;
    size_t head = 0;
    int main_count = 0;
    int main_max;
    bool root_conflict = false;

    static size_t watch_key(int lit) {
        return 2 * std::abs(lit) + (lit < 0);
    }

    int value(int lit) const {
        return lit < 0 ? -assignment[-lit] : assignment[lit];
    }

public:
    std::uint64_t probes = 0;
    std::uint64_t total_propagations = 0;

    Propagator(const std::string& path, int main_max, bool ap_scoring)
        : incident(main_max + 1), main_max(main_max) {
        std::ifstream input(path);
        std::string p, cnf;
        int nv, nc;
        if (!(input >> p >> cnf >> nv >> nc) || p != "p" || cnf != "cnf" ||
            nv < main_max || nc < 0) {
            throw std::runtime_error("invalid DIMACS header");
        }
        watches.resize(2 * (nv + 1));
        assignment.resize(nv + 1);
        position.resize(main_max + 1);
        clauses.reserve(nc);
        for (int i = 0; i < nc; ++i) {
            Clause clause;
            int lit;
            while (input >> lit && lit) {
                if (std::abs(lit) > nv) throw std::runtime_error("literal out of range");
                clause.push_back(lit);
            }
            if (!input) throw std::runtime_error("truncated DIMACS");
            if (ap_scoring && clause.size() == 5 && clause[0] < 0 &&
                clause[4] >= -main_max) {
                const int step = clause[0] - clause[1];
                bool progression = step > 0;
                std::array<int, 5> points;
                for (int j = 0; j < 5; ++j) {
                    progression &= clause[j] == clause[0] - j * step;
                    points[j] = -clause[j];
                }
                if (progression &&
                    std::find(aps.begin(), aps.end(), points) == aps.end()) {
                    for (int point : points) incident[point].push_back(aps.size());
                    aps.push_back(points);
                }
            }
            if (clause.empty()) {
                root_conflict = true;
            } else if (clause.size() == 1) {
                if (!assign(clause[0])) root_conflict = true;
            } else {
                watches[watch_key(clause[0])].push_back(i);
                watches[watch_key(clause[1])].push_back(i);
            }
            clauses.push_back(std::move(clause));
        }
        if (input >> p) throw std::runtime_error("trailing DIMACS input");
        visited.resize(aps.size());
        root_conflict = root_conflict || !propagate();
    }

    bool assign(int lit) {
        if (value(lit)) return value(lit) > 0;
        assignment[std::abs(lit)] = lit > 0 ? 1 : -1;
        if (std::abs(lit) <= main_max) position[std::abs(lit)] = trail.size();
        trail.push_back(lit);
        main_count += (std::abs(lit) <= main_max);
        return true;
    }

    bool propagate() {
        while (head < trail.size()) {
            const int false_lit = -trail[head++];
            ++total_propagations;
            auto& watched = watches[watch_key(false_lit)];
            for (size_t i = 0; i < watched.size();) {
                const int clause_id = watched[i];
                auto& clause = clauses[clause_id];
                if (clause[0] == false_lit) std::swap(clause[0], clause[1]);
                if (value(clause[0]) > 0) {
                    ++i;
                    continue;
                }
                auto next = std::find_if(clause.begin() + 2, clause.end(),
                                         [this](int x) { return value(x) >= 0; });
                if (next != clause.end()) {
                    std::swap(clause[1], *next);
                    watched[i] = watched.back();
                    watched.pop_back();
                    watches[watch_key(clause[1])].push_back(clause_id);
                } else {
                    if (!assign(clause[0])) return false;
                    ++i;
                }
            }
        }
        return true;
    }

    void rollback(size_t checkpoint) {
        while (trail.size() > checkpoint) {
            const int v = std::abs(trail.back());
            assignment[v] = 0;
            trail.pop_back();
            main_count -= (v <= main_max);
        }
        head = checkpoint;
    }

    Probe probe(int lit) {
        const size_t checkpoint = trail.size();
        const int initial_main = main_count;
        const bool conflict = !assign(lit) || !propagate();
        const int main = main_count - initial_main;
        const int aux = static_cast<int>(trail.size() - checkpoint) - main;
        ++probes;
        int pressure = 0;
        if (!conflict && !aps.empty()) {
            const int weight[] = {0, 0, 22, 6, 1, 0};
            for (size_t i = checkpoint; i < trail.size(); ++i) {
                int point = trail[i];
                if (point <= 0 || point > main_max) continue;
                for (size_t id : incident[point]) {
                    if (visited[id] == probes) continue;
                    visited[id] = probes;
                    int before = 0, after = 0;
                    bool satisfied = false;
                    for (int member : aps[id]) {
                        int val = value(member);
                        satisfied |= val < 0;
                        before += !val || position[member] >= checkpoint;
                        after += !val;
                    }
                    if (!satisfied) pressure += weight[after] - weight[before];
                }
            }
        }
        rollback(checkpoint);
        return {main, aux, conflict, pressure};
    }

    size_t size() const { return trail.size(); }
    int assigned_main() const { return main_count; }
    int variables() const { return static_cast<int>(assignment.size()) - 1; }
    bool conflicting_root() const { return root_conflict; }
    bool free(int v) const { return !assignment[v]; }
};

struct Leaf {
    std::vector<int> units;
    int main_assigned;
    int auxiliary_assigned;
    bool conflict;
    int id;

    // Split the widest frontier first, with depth as a tie breaker.
    bool operator<(const Leaf& other) const {
        return std::make_pair(main_assigned, units.size()) >
               std::make_pair(other.main_assigned, other.units.size());
    }
};

static double side_score(const Probe& probe, bool ap_scoring) {
    if (probe.conflict) return 10000.0;
    // Primary assignments predict the remaining search space. Auxiliary
    // assignments are useful signals, but their density varies by encoding.
    if (!ap_scoring) return 1.0 + 4.0 * probe.main + 0.10 * probe.auxiliary;
    return 2.0 + 4.0 * probe.main + 0.20 * std::sqrt(probe.auxiliary)
           + 0.25 * probe.pressure;
}

static std::vector<int> candidate_variables(int main, int variables, const char* hint_path) {
    std::vector<int> result;
    for (int v = 1; v <= main; ++v) result.push_back(v);
    if (hint_path != nullptr) {
        std::ifstream hints(hint_path);
        std::vector<bool> seen(variables + 1);
        if (!hints) throw std::runtime_error("cannot open hint file");
        int v;
        while (hints >> v) {
            if (v <= 0 || v > variables) throw std::runtime_error("invalid hint variable");
            if (v > main && !seen[v]) {
                result.push_back(v);
                seen[v] = true;
            }
        }
        if (!hints.eof()) throw std::runtime_error("invalid hint input");
    }
    return result;
}

int main(int argc, char** argv) {
    try {
        if (argc < 5 || argc > 7) {
            throw std::runtime_error(
                "usage: cuber root.cnf main-variables leaves cubes.units [hints|-] [classic|ap|hybrid]");
        }
        const int main_max = std::stoi(argv[2]);
        const int leaf_limit = std::stoi(argv[3]);
        if (main_max < 1 || leaf_limit < 1) throw std::runtime_error("invalid dimensions");
        const std::string mode = argc == 7 ? argv[6] : "classic";
        const bool ap_scoring = mode != "classic";
        if (ap_scoring && mode != "ap" && mode != "hybrid")
            throw std::runtime_error("invalid scoring mode");
        Propagator solver(argv[1], main_max, ap_scoring);
        const size_t checkpoint = solver.size();
        const auto candidates = candidate_variables(main_max, solver.variables(),
            argc >= 6 && std::string(argv[5]) != "-" ? argv[5] : nullptr);

        std::priority_queue<Leaf> frontier;
        std::vector<Leaf> finished;
        frontier.push({{}, solver.assigned_main(),
                       static_cast<int>(checkpoint) - solver.assigned_main(),
                       solver.conflicting_root(), 0});
        int leaf_count = 1;
        int next_id = 1;
        while (leaf_count < leaf_limit && !frontier.empty()) {
            Leaf node = frontier.top();
            frontier.pop();
            if (node.conflict) {
                finished.push_back(std::move(node));
                continue;
            }
            for (int lit : node.units)
                if (!solver.assign(lit)) throw std::runtime_error("live cube contradicts root");
            if (!solver.propagate()) throw std::runtime_error("live cube contradicts BCP");
            int pivot = 0;
            double best = -1.0;
            Probe best_yes, best_no;
            for (int v : candidates) {
                if (!solver.free(v)) continue;
                const Probe yes = solver.probe(v), no = solver.probe(-v);
                double score = side_score(yes, ap_scoring) * side_score(no, ap_scoring);
                if (mode == "hybrid") {
                    if (v > main_max) {
                        score *= 1.6;
                    } else {
                        double center = 1.0 - 2.0 * std::abs(v - (main_max + 1) / 2) / main_max;
                        score *= (1.0 + 0.25 * center) * (v % 5 == 4 ? 1.20 : 1.0);
                    }
                }
                if (score > best) {
                    pivot = v;
                    best = score;
                    best_yes = yes;
                    best_no = no;
                }
            }
            solver.rollback(checkpoint);
            if (!pivot) {
                finished.push_back(std::move(node));
                continue;
            }
            std::cout << "split " << node.id << " pivot " << pivot
                      << " depth " << node.units.size() << " main "
                      << best_yes.main << "/" << best_no.main << " aux "
                      << best_yes.auxiliary << "/" << best_no.auxiliary << " conflict "
                      << best_yes.conflict << "/" << best_no.conflict
                      << " pressure " << best_yes.pressure << "/" << best_no.pressure << "\n";
            for (int pol : {1, -1}) {
                const auto branch = pol > 0 ? best_yes : best_no;
                Leaf child = node;
                child.id = next_id++;
                child.units.push_back(pol * pivot);
                child.main_assigned += branch.main;
                child.auxiliary_assigned += branch.auxiliary;
                child.conflict = branch.conflict;
                frontier.push(std::move(child));
            }
            ++leaf_count;
        }
        while (!frontier.empty()) {
            finished.push_back(frontier.top());
            frontier.pop();
        }
        std::sort(finished.begin(), finished.end(),
                  [](const Leaf& a, const Leaf& b) { return a.units < b.units; });
        std::ofstream output(argv[4]);
        if (!output) throw std::runtime_error("cannot open cube output");
        std::map<size_t, int> depths;
        int min_assigned = main_max, max_assigned = 0, conflicts = 0;
        int index = 0;
        for (const auto& leaf : finished) {
            std::cout << "leaf " << index++ << " depth " << leaf.units.size()
                      << " main " << leaf.main_assigned << " auxiliary "
                      << leaf.auxiliary_assigned << " conflict " << leaf.conflict << "\n";
            for (int lit : leaf.units) output << lit << " ";
            output << "0\n";
            ++depths[leaf.units.size()];
            conflicts += leaf.conflict;
            if (!leaf.conflict) {
                min_assigned = std::min(min_assigned, leaf.main_assigned);
                max_assigned = std::max(max_assigned, leaf.main_assigned);
            }
        }
        output.close();
        if (!output) throw std::runtime_error("cube output failed");
        std::cout << "mode=" << mode << " leaves=" << leaf_count << " BCP_conflicts=" << conflicts
                  << " live_main_range=" << min_assigned << ".." << max_assigned
                  << " probes=" << solver.probes << " propagated=" << solver.total_propagations
                  << " candidate_variables=" << candidates.size();
        for (const auto& [depth, count] : depths) std::cout << " depth" << depth << "=" << count;
        std::cout << "\n";
    } catch (const std::exception& error) {
        std::cerr << error.what() << "\n";
        return 1;
    }
}
