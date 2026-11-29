from pathlib import Path

p = Path("residue.cpp")
s = p.read_text()
s = s.replace("""        for (const auto& choice : choices) {
            Mask complement = universe ^ choice.mask;
            for (Mask f = complement;; f = (f - 1) & complement) {
                flags[f >> 5] |= bit(f & 31);
                if (!f) break;
            }
        }""", """        for (const auto& choice : choices) {
            const Mask complement = universe ^ choice.mask;
            flags[complement >> 5] |= bit(complement & 31);
        }
        // A packed Boolean superset transform. The first five dimensions
        // move bits within a word. The other dimensions move whole words.
        for (Mask& word : flags) {
            word |= (word & 0xAAAAAAAAu) >> 1;
            word |= (word & 0xCCCCCCCCu) >> 2;
            word |= (word & 0xF0F0F0F0u) >> 4;
            word |= (word & 0xFF00FF00u) >> 8;
            word |= (word & 0xFFFF0000u) >> 16;
        }
        for (size_t step = 1; step < flags.size(); step *= 2)
            for (size_t group = 0; group < flags.size(); group += 2 * step)
                for (size_t i = group; i < group + step; ++i)
                    flags[i] |= flags[i + step];""")
s = s.replace("    size_t end;\n    Mask common;", "    size_t end;\n    size_t past_tree;\n    Mask common;")
start = s.index("        // Numeric mask order")
stop = s.index("\n    Counts sparse_counts", start)
s = s[:start] + """        // Cluster by bit-prefix so common sites stay high in intermediate
        // domains. A rejected node skips its entire subtree.
        auto build = [&](auto&& self, size_t begin, size_t end) -> void {
            Group node{begin, end, 0, g.universe[cc]};
            Mask any = 0;
            for (size_t j = begin; j < end; ++j) {
                node.common &= C.choices[j].mask;
                any |= C.choices[j].mask;
                for (size_t b = 0; b < node.max_count.size(); ++b)
                    node.max_count[b] = std::max(node.max_count[b], C.choices[j].counts[b]);
            }
            const size_t pos = groups.size();
            groups.push_back(node);
            if (end - begin > 24) {
                // A nearly balanced prefix bit gives bounded depth and
                // increases the common-site mask on the occupied branch.
                Mask best_bit = 0;
                size_t best_score = 0;
                for (Mask choices = any ^ node.common; choices; choices &= choices - 1) {
                    const Mask selected = choices & -choices;
                    size_t occupied = 0;
                    for (size_t i = begin; i < end; ++i)
                        occupied += bool(C.choices[i].mask & selected);
                    const size_t score = std::min(occupied, end - begin - occupied);
                    if (score > best_score) {
                        best_score = score;
                        best_bit = selected;
                    }
                }
                auto center = std::partition(C.choices.begin() + begin, C.choices.begin() + end,
                    [&](const Candidate& c) { return c.mask & best_bit; });
                const size_t mid = center - C.choices.begin();
                self(self, begin, mid);
                self(self, mid, end);
            }
            groups[pos].past_tree = groups.size();
        };
        build(build, 0, C.choices.size());
    }
""" + s[stop:]
start = s.index("    void complete(")
s = s[:start] + """    Mask restrict_sites(const Blocks& blocks, Mask banned, Mask sites) const {
        if (std::popcount(sites) > 8) return sites & available(blocks, banned);
        Mask accepted = 0;
        for (; sites; sites &= sites - 1) {
            const int s = std::countr_zero(sites);
            if (possible.test(banned | blocks[s])) accepted |= bit(s);
        }
        return accepted;
    }

    bool can_choose(const Blocks& blocks, Mask bad, Mask sites, int todo) const {
        if (todo <= 1) return true;
        while (std::popcount(sites) >= todo) {
            const int s = std::countr_zero(sites);
            sites &= sites - 1;
            const Mask next = bad | blocks[s];
            const Mask rest = restrict_sites(blocks, next, sites);
            if (std::popcount(rest) >= todo - 1 &&
                can_choose(blocks, next, rest, todo - 1)) return true;
        }
        return false;
    }

""" + s[start:]
s = s.replace("""                const int need_sites = k - std::popcount(selected);
                if (need_sites == 0)""", """                const int need_sites = k - std::popcount(selected);
                if (need_sites == 0)""")
s = s.replace("""                if (std::popcount(remaining) < need_sites) return;
                if (g.bounded &&""", """                remaining = restrict_sites(blocks, bad, remaining);
                if (std::popcount(remaining) < need_sites) return;
                if (g.bounded &&""")
s = s.replace("""                    if (possible.test(next)) self(self, remaining, selected | bit(s), next);""",
              """                    self(self, remaining, selected | bit(s), next);""")
start = s.index("        } else if (optional_needed >= 3) {")
stop = s.index("\n        } else {", start)
s = s[:start] + """        } else if (optional_needed >= 3) {
            for (Mask one = optional; std::popcount(one) >= optional_needed;) {
                Mask i = one & -one;
                one ^= i;
                const Mask bad_i = banned | blocks[std::countr_zero(i)];
                for (Mask two = restrict_sites(blocks, bad_i, one);
                     std::popcount(two) >= optional_needed - 1;) {
                    Mask j = two & -two;
                    two ^= j;
                    const Mask bad_ij = bad_i | blocks[std::countr_zero(j)];
                    for (Mask three = restrict_sites(blocks, bad_ij, two);
                         std::popcount(three) >= optional_needed - 2;) {
                        Mask l = three & -three;
                        three ^= l;
                        check_seed(required | i | j | l, three);
                    }
                }
            }""" + s[stop:]
s = s.replace("""                const Counts ab_sparse_upper = sparse_counts(ab_sparse);
                if (g.bounded && !fits(need_after_ab, C.max_count, D.max_count,
                                       ab_sparse_upper, empty)) continue;
                ++local.pairs_pass;""", """                const Counts ab_sparse_upper = g.bounded ? sparse_counts(ab_sparse) : empty;
                if (g.bounded && !fits(need_after_ab, C.max_count, D.max_count,
                                       ab_sparse_upper, empty)) continue;
                const Mask required = g.required[sc];
                const int extra = k - std::popcount(required);
                if (extra >= 1 && !(ab_sparse & ~required)) continue;
                if (C.choices.size() > 32 &&
                    !can_choose(ab_blocks, ab_banned, ab_sparse & ~required, extra)) continue;
                ++local.pairs_pass;""")
start = s.index("                for (const Group& group : groups) {")
stop = s.index("                    if (!built &&", start)
s = s[:start] + """                for (size_t tree = 0; tree < groups.size();) {
                    if (first_hit && local.hits) break;
                    const Group& group = groups[tree];
                    if (g.bounded && !fits(need_after_ab, group.max_count, D.max_count,
                                           ab_sparse_upper, empty)) {
                        tree = group.past_tree;
                        continue;
                    }
                    Mask group_sparse = ab_sparse;
                    if (group.common != C.common && group.end - group.begin >= 8) {
                        const Blocks partial = sparse_blocks(single, group.common);
                        Mask banned;
                        group_sparse = feasible_sparse(partial, banned);
                        if (std::popcount(group_sparse) < k ||
                            (g.bounded && !fits(need_after_ab, group.max_count, D.max_count,
                                               sparse_counts(group_sparse), empty)) ||
                            !can_choose(partial, banned, group_sparse & ~required, extra)) {
                            tree = group.past_tree;
                            continue;
                        }
                    }
                    const bool leaf = group.past_tree == tree + 1;
                    ++tree;
                    if (!leaf) continue;
""" + s[stop:]
s = s.replace("""                        ++local.triples_pass;
                        const Counts need_after_abc""", """                        ++local.triples_pass;
                        if (!can_choose(blocks, banned, avail & ~required, extra)) continue;
                        const Counts need_after_abc""")
p.write_text(s)
