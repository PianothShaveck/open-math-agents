from pathlib import Path
p = Path("residue.cpp")
s = p.read_text()
s = s.replace("(universe + 1) / 32", "(size_t(universe) + 32) / 32")
s = s.replace("    bool first_hit;\n", "    bool first_hit;\n    bool matching;\n    int seed_arity;\n    std::vector<Mask> seed_parts;\n    std::vector<Mask> seeds;\n")
s = s.replace("    Possible possible;\n", "    Possible possible;\n    Possible possible_c;\n")
s = s.replace("const Pools& pools, bool avx, bool find)", "const Pools& pools, bool avx, bool find, bool use_matching)")
s = s.replace("first_hit(find),", "first_hit(find), matching(use_matching),")
s = s.replace("possible(g.universe[dc], D.choices),", "possible(g.universe[dc], D.choices),\n          possible_c(g.universe[cc], matching ? C.choices : std::vector<Candidate>{}),")
s = s.replace("""        build(build, 0, C.choices.size());
    }""","""        build(build, 0, C.choices.size());
        if (matching) build_seeds();
    }

    void build_seeds() {
        const Mask forced = g.required[sc];
        if (int count = std::popcount(forced); count > 0) {
            seed_arity = 1;
            if (count == k) {
                seed_arity = 0;
                seeds.push_back(forced);
            } else {
                seed_parts.push_back(g.universe[sc] & ~forced);
            }
        } else {
            seed_arity = k >= 7 ? 3 : (k >= 2 ? 2 : 1);
            const int parts = seed_arity == 1 ? 1 : (k - 1) / (seed_arity - 1);
            seed_parts.resize(parts);
            for (int site = 0; site < g.width[sc]; ++site) seed_parts[site % parts] |= bit(site);
        }
        auto add = [&](auto&& self, Mask sites, Mask selected, int need) -> void {
            if (need == 0) {
                seeds.push_back(selected);
                return;
            }
            while (std::popcount(sites) >= need) {
                Mask site = sites & -sites;
                sites ^= site;
                self(self, sites, selected | site, need - 1);
            }
        };
        for (Mask part : seed_parts) add(add, part, forced, seed_arity);
    }

    Mask canonical_seed(Mask sparse) const {
        const Mask forced = g.required[sc];
        if (seed_arity == 0) return forced;
        for (Mask part : seed_parts) {
            Mask occupied = sparse & part;
            if (std::popcount(occupied) < seed_arity) continue;
            Mask selected = forced;
            for (int i = 0; i < seed_arity; ++i) {
                selected |= occupied & -occupied;
                occupied &= occupied - 1;
            }
            return selected;
        }
        std::abort();
    }""")
idx = s.index("    void run()")
s = s[:idx] + """    // Every edge must lose a C or D endpoint. Required vertices cannot pay
    // for an edge, and each edge in a matching needs a different hole.
    bool possible_matching(const Blocks& adjacency, Mask& forced_c, Mask& forced_d) const {
        forced_c = 0;
        forced_d = forbidden(adjacency, C.common);
        if (!possible.test(forced_d)) return false;
        for (int c = 0; c < g.width[cc]; ++c)
            if (adjacency[c] & D.common) forced_c |= bit(c);
        if (!possible_c.test(forced_c)) return false;
        const int room = g.width[cc] + g.width[dc] - size[cc] - size[dc] -
                         std::popcount(forced_c) - std::popcount(forced_d);
        for (bool reverse : {false, true}) {
            int cost = 0;
            Mask usable = g.universe[dc] & ~forced_d;
            for (int i = 0; i < g.width[cc]; ++i) {
                int c = reverse ? g.width[cc] - i - 1 : i;
                if (forced_c & bit(c)) continue;
                Mask available = adjacency[c] & usable;
                if (!available) continue;
                usable ^= available & -available;
                if (++cost > room) return false;
            }
        }
        return true;
    }

    void complete_matching(const Candidate& a, const Candidate& b, const Candidate& c,
                           const Blocks& blocks, Mask seed, const Counts& need, Stats& stats) {
        const Counts empty{};
        const Mask banned = forbidden(blocks, seed);
        auto visit = [&](auto&& self, Mask sites, Mask selected, Mask bad) -> void {
            if (first_hit && stats.hits) return;
            int remain = k - std::popcount(selected);
            if (remain == 0) {
                if (!ap_free(selected, g.width[sc]) || canonical_seed(selected) != seed) return;
                const Counts counts = g.counts(sc, selected);
                for (const auto& d : D.choices) {
                    if ((d.mask & bad) || (g.bounded && !fits(need, counts, d.counts, empty, empty)))
                        continue;
                    record(a.mask, b.mask, c.mask, d.mask, selected, stats);
                    if (first_hit) break;
                }
                return;
            }
            sites = restrict_sites(blocks, bad, sites);
            if (std::popcount(sites) < remain ||
                (g.bounded && !fits(need, D.max_count, sparse_counts(sites | selected),
                                    empty, empty))) return;
            while (std::popcount(sites) >= remain) {
                int index = std::countr_zero(sites);
                sites &= sites - 1;
                self(self, sites, selected | bit(index), bad | blocks[index]);
            }
        };
        visit(visit, g.universe[sc] & ~seed, seed, banned);
    }

    void matching_pair(const Candidate& a, const Candidate& b, const Single& single,
                       const Counts& need, Bundles& bundles, Stats& stats) {
        const Counts empty{};
        Single by_site{};
        for (int c = 0; c < g.width[cc]; ++c)
            for (int s = 0; s < g.width[sc]; ++s)
                by_site[s][c] = single[c][s];
        bool built = false;
        bool pass = false;
        for (Mask seed : seeds) {
            if (first_hit && stats.hits) break;
            Blocks adj = sparse_blocks(by_site, seed);
            Mask forced_c, forced_d;
            if (!possible_matching(adj, forced_c, forced_d)) continue;
            pass = true;
            Mask table[4][64]{};
            for (int j = 0; j < 4; ++j)
                for (Mask v = 1; v < 64; ++v)
                    table[j][v] = table[j][v & (v - 1)] | adj[6*j + std::countr_zero(v)];
            const auto ban = [&](Mask c) {
                return table[0][c & 63] | table[1][(c >> 6) & 63] |
                       table[2][(c >> 12) & 63] | table[3][c >> 18];
            };
            for (size_t node = 0; node < groups.size();) {
                if (first_hit && stats.hits) break;
                const Group& group = groups[node];
                if ((group.common & forced_c) ||
                    (g.bounded && !fits(need, group.max_count, D.max_count, max_sparse, empty)) ||
                    !possible.test(ban(group.common))) {
                    node = group.past_tree;
                    continue;
                }
                const bool leaf = group.past_tree == node + 1;
                ++node;
                if (!leaf) continue;
                for (size_t i = group.begin; i < group.end; ++i) {
                    if (first_hit && stats.hits) break;
                    const auto& c = C.choices[i];
                    ++stats.triples;
                    if ((c.mask & forced_c) ||
                        (g.bounded && !fits(need, c.counts, D.max_count, max_sparse, empty)) ||
                        !possible.test(ban(c.mask))) continue;
                    if (!built && C.choices.size() >= 64) {
                        bundles.fill(single);
                        built = true;
                    }
                    Blocks blocks;
                    if (built) bundles.get(c.mask, blocks);
                    else blocks = sparse_blocks(single, c.mask);
                    Mask available = restrict_sites(blocks, ban(c.mask), g.universe[sc] & ~seed);
                    if (std::popcount(available | seed) < k) continue;
                    ++stats.triples_pass;
                    complete_matching(a, b, c, blocks, seed, reduce(need, c.counts, empty), stats);
                }
            }
        }
        stats.pairs_pass += pass;
    }

""" + s[idx:]
s = s.replace("""                const Blocks ab_blocks""", """                if (matching) {
                    matching_pair(a, b, single, need_after_ab, bundles, local);
                    continue;
                }

                const Blocks ab_blocks""")
s = s.replace("[--no-ends] [--no-reflect] [--profile", "[--matching] [--no-ends] [--no-reflect] [--profile")
s = s.replace("if (n < 100 ||", "if (n < 5 ||")
s = s.replace("bool avx = true, find = false,", "bool avx = true, find = false, matching = false,")
s = s.replace('else if (opt == "--find") find = true;', 'else if (opt == "--find") find = true;\n        else if (opt == "--matching") matching = true;')
s = s.replace('<< " first hit " << find', '<< " matching " << matching << " first hit " << find')
s = s.replace("pools, avx, find);", "pools, avx, find, matching);")
p.write_text(s)
