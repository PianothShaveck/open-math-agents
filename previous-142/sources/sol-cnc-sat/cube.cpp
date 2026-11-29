#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>

using Cube = std::vector<int>;

class Lookahead {
public:
    explicit Lookahead(std::istream &input) {
        std::string keyword, kind;
        unsigned clause_count;
        input >> keyword >> kind >> nvars >> clause_count;
        if (keyword != "p" || kind != "cnf" || nvars < 1) {
            throw std::runtime_error("invalid DIMACS header");
        }
        occurs.resize(2*nvars);
        assignment.resize(nvars+1);
        for (unsigned i = 0; i < clause_count; ++i) {
            Cube clause;
            int x;
            while (input >> x && x) {
                clause.push_back(x);
                occurs.at(index(x)).push_back(i);
            }
            if (!input) throw std::runtime_error("incomplete clause");
            clauses.push_back(std::move(clause));
        }
    }

    void split(int depth, int nprimary, Cube &units) {
        if (depth == 0 || !propagate(units, 0).first) {
            for (int x : units) std::cout << x << ' ';
            std::cout << "0\n";
            return;
        }
        std::vector<int> candidates;
        for (int x = 1; x <= nprimary; ++x) {
            if (!assignment.at(x)) candidates.push_back(x);
        }
        long long best = -1;
        int chosen = 0;
        for (int x : candidates) {
            auto [ok1, forced1] = propagate(units, x);
            auto [ok2, forced2] = propagate(units, -x);
            const long long score = !ok1 || !ok2 ? 1LL<<60
                : (1LL+forced1)*(1LL+forced2);
            if (score > best) {
                best = score;
                chosen = x;
            }
            if (!ok1 || !ok2) break;
        }
        if (!chosen) throw std::runtime_error("no free primary variable for cube");
        units.push_back(chosen);
        split(depth-1, nprimary, units);
        units.back() = -chosen;
        split(depth-1, nprimary, units);
        units.pop_back();
    }

private:
    int nvars;
    std::vector<Cube> clauses, occurs;
    std::vector<signed char> assignment;

    static unsigned index(int x) { return 2*(std::abs(x)-1) + (x < 0); }

    std::pair<bool,int> propagate(const Cube &units, int probe) {
        Cube queue;
        std::fill(assignment.begin(), assignment.end(), 0);
        auto enqueue = [&](int x) {
            const int var = std::abs(x);
            const signed char sign = x > 0 ? 1 : -1;
            if (assignment[var]) return assignment[var] == sign;
            assignment[var] = sign;
            queue.push_back(x);
            return true;
        };
        for (const auto &cl : clauses) {
            if (cl.empty() || (cl.size() == 1 && !enqueue(cl.front()))) return {false,0};
        }
        for (int x : units) if (!enqueue(x)) return {false,0};
        if (probe && !enqueue(probe)) return {false,0};
        for (unsigned i = 0; i < queue.size(); ++i) {
            for (int id : occurs[index(-queue[i])]) {
                int unit = 0;
                bool many = false;
                for (int x : clauses[id]) {
                    auto val = assignment[std::abs(x)];
                    if (val == (x > 0 ? 1 : -1)) {
                        many = true;
                        break;
                    }
                    if (val == 0) {
                        if (unit) {
                            many = true;
                            break;
                        }
                        unit = x;
                    }
                }
                if (!many && (!unit || !enqueue(unit))) return {false,0};
            }
        }
        return {true, queue.size()};
    }
};

int main(int argc, char **argv) {
    try {
        if (argc != 4) throw std::runtime_error("usage: cube formula.cnf primary-count depth");
        std::ifstream input(argv[1]);
        Lookahead lookahead(input);
        Cube units;
        lookahead.split(std::stoi(argv[3]), std::stoi(argv[2]), units);
    } catch (const std::exception &error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
}
