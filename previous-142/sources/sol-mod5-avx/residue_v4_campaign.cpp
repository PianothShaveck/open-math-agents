#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <immintrin.h>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <string_view>
#include <tuple>
#include <vector>

#include <omp.h>

using Mask = uint32_t;
using Profile = std::array<int, 5>;
using ByResidue = std::array<Mask, 5>;
using Counts = std::array<uint8_t, 64>;
constexpr Mask bit(int i) { return Mask{1} << i; }
constexpr int first(int r) { return r == 0 ? 5 : r; }

Mask reverse_mask(Mask mask, int width) {
    mask = ((mask >> 1) & 0x55555555u) | ((mask & 0x55555555u) << 1);
    mask = ((mask >> 2) & 0x33333333u) | ((mask & 0x33333333u) << 2);
    mask = ((mask >> 4) & 0x0F0F0F0Fu) | ((mask & 0x0F0F0F0Fu) << 4);
    mask = __builtin_bswap32(mask);
    return mask >> (32 - width);
}

struct Rule {
    ByResidue inside{};
    int minimum;
};

constexpr Profile parity_profile_lower{7, 9, 9, 7, 8};
constexpr Profile parity_profile_upper{16, 17, 17, 16, 16};

bool exact_parity_profile(const Profile& profile) {
    for (int r = 0; r < 5; ++r)
        if (profile[r] < parity_profile_lower[r] || profile[r] > parity_profile_upper[r])
            return false;
    return true;
}

struct Geometry {
    int n;
    int total;
    bool bounded;
    ByResidue universe{};
    ByResidue required{};
    ByResidue boundary{};
    std::array<int, 5> width{};
    std::array<Rule, Counts{}.size()> rules{};
    std::array<std::array<Mask, Counts{}.size()>, 5> rule_masks{};
    int rule_count = 0;
    int parity_rules = -1;

    Geometry(int length, int target, bool windows, bool force_ends, bool only_certified)
        : n(length), total(target), bounded(windows) {
        for (int r = 0; r < 5; ++r) {
            width[r] = n < first(r) ? 0 : (n - first(r)) / 5 + 1;
            universe[r] = bit(width[r]) - 1;
        }
        if (force_ends) for (int x : {1, 2, n - 1, n})
            required[x % 5] |= site(x);
        if (!bounded) return;

        // w25/refined/check-104-final.log and w32/n{106,107}/final-check.log.
        add_windows(104, 64);
        add_windows(106, 65);
        add_windows(107, 65);
        if (!only_certified) {
            // The legacy windows campaign uses the A003004 table for these
            // caps. Window.lean derives the length-116 cap from r5(115)=67.
            add_windows(108, 65);
            add_windows(112, 66);
            add_windows(115, 67);
            add_windows(116, 68);
        }
        if (n == 117) {
            // Plain LRAT excludes E >= 39 and O >= 40 at target 69.
            // The profile-scoped LRAT exclusions are applied per Search.
            if (total == 69 && force_ends && !only_certified) parity_rules = rule_count;
            add_cap(total == 69 ? 39 : 40, [](int x) { return x % 2 == 1; });
            add_cap(total == 69 ? 38 : 39, [](int x) { return x % 2 == 0; });
        }
        // stride-caps.log. Restrict each residue class to its affine image
        // in an interval of the corresponding ceiling length.
        for (auto [stride, length, cap] : {std::tuple{3, 39, 28}, {4, 30, 21}, {6, 20, 16}})
            if ((n + stride - 1) / stride <= length)
                for (int r = 0; r < stride; ++r)
                    add_cap(cap, [=](int x) { return x % stride == r; });

        for (int r = 0; r < 5; ++r)
            for (int j = 0; j < rule_count; ++j)
                rule_masks[r][j] = rules[j].inside[r];
    }

    static Mask site(int x) { return bit((x - first(x % 5)) / 5); }

    template<class InRegion>
    void add_cap(int cap, const InRegion& in_region, bool window = false) {
        Rule rule{{}, total - cap};
        if (rule.minimum <= 0) return;
        for (int x = 1; x <= n; ++x) {
            if (in_region(x)) continue;
            const int r = x % 5;
            if (required[r] & site(x)) --rule.minimum;
            else rule.inside[r] |= site(x);
        }
        if (rule.minimum <= 0) return;

        // A smaller complement with a larger minimum implies this rule.
        // Endpoints have already been accounted for in both complements.
        const auto implies = [](const Rule& a, const Rule& b) {
            if (a.minimum < b.minimum) return false;
            for (int r = 0; r < 5; ++r)
                if (a.inside[r] & ~b.inside[r]) return false;
            return true;
        };
        if (window) {
            for (int j = 0; j < rule_count; ++j)
                if (implies(rules[j], rule)) return;
            int keep = 0;
            for (int j = 0; j < rule_count; ++j)
                if (!implies(rule, rules[j])) rules[keep++] = rules[j];
            rule_count = keep;
            for (int r = 0; r < 5; ++r) boundary[r] |= rule.inside[r];
        }
        rules.at(rule_count) = rule;
        ++rule_count;

    }

    void add_windows(int length, int cap) {
        for (int start = 1; start + length - 1 <= n; ++start)
            add_cap(cap, [=](int x) { return start <= x && x < start + length; }, true);
    }

    Counts counts(int r, Mask mask) const {
        Counts result{};
#if defined(__AVX512VPOPCNTDQ__) && defined(__AVX512BW__)
        const __m512i selected = _mm512_set1_epi32(mask);
        for (size_t j = 0; j < size_t(rule_count); j += 16) {
            const __m512i sites = _mm512_loadu_si512(rule_masks[r].data() + j);
            const __m512i counts = _mm512_popcnt_epi32(_mm512_and_si512(sites, selected));
            _mm_storeu_si128(reinterpret_cast<__m128i*>(result.data() + j),
                             _mm512_cvtepi32_epi8(counts));
        }
#else
        for (int j = 0; j < rule_count; ++j)
            result[j] = std::popcount(mask & rule_masks[r][j]);
#endif
        return result;
    }

    Counts minima(bool tighten_parity) const {
        Counts result{};
        for (int j = 0; j < rule_count; ++j) result[j] = rules[j].minimum;
        if (tighten_parity) {
            ++result[parity_rules];
            ++result[parity_rules + 1];
        }
        return result;
    }

    bool valid(const ByResidue& selected, const Profile& profile, const Counts& need) const {
        for (int r = 0; r < 5; ++r)
            if (std::popcount(selected[r]) != profile[r] ||
                (selected[r] & required[r]) != required[r]) return false;
        for (int a = 1; a <= n; ++a) {
            for (int d = 1; a + 4 * d <= n; ++d) {
                bool all = true;
                for (int j = 0; j < 5; ++j) {
                    int x = a + j*d;
                    all &= (selected[x % 5] & site(x)) != 0;
                }
                if (all) return false;
            }
        }
        for (int j = 0; j < rule_count; ++j) {
            int points = 0;
            for (int r = 0; r < 5; ++r)
                points += std::popcount(selected[r] & rules[j].inside[r]);
            if (points < need[j]) return false;
        }
        return true;
    }
};

bool ap_free(Mask m, int w) {
    for (int d = 1; 4*d < w; ++d) {
        Mask pair = m & (m >> d);
        if (pair & (pair >> (2*d)) & (m >> (4*d))) return false;
    }
    return true;
}

struct Candidate {
    Mask mask;
    Counts counts;
};

using Pools = std::array<std::array<std::vector<Mask>, 25>, 5>;

Mask deposit(Mask subset, Mask optional) {
#ifdef __BMI2__
    return _pdep_u32(subset, optional);
#else
    Mask result = 0;
    for (; optional; optional &= optional - 1, subset >>= 1)
        if (subset & 1) result |= optional & -optional;
    return result;
#endif
}

// Iterate binary masks of a fixed cardinality, in increasing order.
template<class Visit>
bool visit_masks(Mask universe, Mask required, int size, const Visit& visit) {
    const Mask optional = universe & ~required;
    const int width = std::popcount(optional);
    const int count = size - std::popcount(required);
    if (count < 0 || count > width) return false;
    if (count == 0) return visit(required);
    for (Mask subset = bit(count) - 1; subset < bit(width);) {
        if (visit(required | deposit(subset, optional))) return true;
        const Mask higher = subset + (subset & -subset);
        subset = higher | (((higher ^ subset) >> 2) >> std::countr_zero(subset));
    }
    return false;
}

struct Domain {
    std::vector<Candidate> choices;
    Counts max_count{};
    Mask common;

    Domain(const Geometry& g, int r, const std::vector<Mask>& pool)
        : common(g.universe[r]) {
        choices.reserve(pool.size());
        for (Mask mask : pool) {
            Counts counts = g.counts(r, mask);
            choices.push_back({mask, counts});
            common &= mask;
            for (size_t j = 0; j < counts.size(); ++j)
                max_count[j] = std::max(max_count[j], counts[j]);
        }
    }
};

// D needs exact maxima for pruning, but only successful completions need
// individual counts. Keep its much larger pool as masks.
struct DenseDomain {
    const std::vector<Mask>& choices;
    Counts max_count{};
    Mask common;

    DenseDomain(const Geometry& g, int r, const std::vector<Mask>& pool)
        : choices(pool), common(g.universe[r]) {
        for (Mask mask : pool) {
            common &= mask;
            const Counts counts = g.counts(r, mask);
            for (int j = 0; j < g.rule_count; ++j)
                max_count[j] = std::max(max_count[j], counts[j]);
        }
    }
};

// Each bit represents a forbidden mask avoided by at least one D choice.
struct Possible {
    std::vector<Mask> flags;

    Possible(Mask universe, const std::vector<Mask>& choices, bool enabled = true)
        : flags(enabled ? (size_t(universe) + 32) / 32 : 0) {
        if (!enabled) return;
        for (Mask choice : choices) {
            const Mask complement = universe ^ choice;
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
                    flags[i] |= flags[i + step];
    }

    bool test(Mask banned) const {
        return flags[banned >> 5] & bit(banned & 31);
    }
};

using Blocks = std::array<Mask, 32>;
using Single = std::array<Blocks, 24>;

struct Edge {
    Mask a;
    Mask b;
    int c;
    Mask d;
    int s;
};

std::vector<Edge> rainbow(const Geometry& g, const Profile& order) {
    std::vector<Edge> result;
    for (int d = 1; 4*d < g.n; ++d) {
        if (d % 5 == 0) continue;
        for (int a = 1; a + 4*d <= g.n; ++a) {
            ByResidue sites{};
            for (int j = 0; j < 5; ++j) {
                const int x = a + j*d;
                sites[x % 5] = Geometry::site(x);
            }
            result.push_back({sites[order[0]], sites[order[1]],
                std::countr_zero(sites[order[2]]), sites[order[3]],
                std::countr_zero(sites[order[4]])});
        }
    }
    return result;
}

struct Stats {
    uint64_t pairs = 0;
    uint64_t pairs_pass = 0;
    uint64_t triples = 0;
    uint64_t triples_pass = 0;
    uint64_t hits = 0;
    Stats& operator+=(const Stats& rhs) {
        pairs += rhs.pairs;
        pairs_pass += rhs.pairs_pass;
        triples += rhs.triples;
        triples_pass += rhs.triples_pass;
        hits += rhs.hits;
        return *this;
    }
};

struct Group {
    size_t begin;
    size_t end;
    size_t past_tree;
    size_t parent;
    Mask common;
    Counts max_count{};
};

struct PrefixState {
    Mask sites;
    Mask banned;
};

struct Bundles {
    std::array<std::array<Blocks, 64>, 4> part;

    void fill(const Single& single) {
        for (int j = 0; j < 4; ++j) {
            part[j][0].fill(0);
            for (Mask v = 1; v < 64; ++v) {
                const auto& previous = part[j][v & (v - 1)];
                const auto& add = single[6*j + std::countr_zero(v)];
                for (int s = 0; s < 32; ++s)
                    part[j][v][s] = previous[s] | add[s];
            }
        }
    }

    void get(Mask c, Blocks& blocks) const {
        const auto& x = part[0][c & 63];
        const auto& y = part[1][(c >> 6) & 63];
        const auto& z = part[2][(c >> 12) & 63];
        const auto& w = part[3][c >> 18];
        for (int s = 0; s < 32; ++s) blocks[s] = x[s] | y[s] | z[s] | w[s];
    }
};

bool fits(const Counts& need, const Counts& a, const Counts& b,
          const Counts& c, const Counts& d) {
#ifdef __AVX512BW__
    const __m512i ab = _mm512_add_epi8(_mm512_loadu_si512(a.data()), _mm512_loadu_si512(b.data()));
    const __m512i cd = _mm512_add_epi8(_mm512_loadu_si512(c.data()), _mm512_loadu_si512(d.data()));
    return !_mm512_cmplt_epu8_mask(_mm512_add_epi8(ab, cd), _mm512_loadu_si512(need.data()));
#else
    for (size_t j = 0; j < need.size(); ++j)
        if (a[j] + b[j] + c[j] + d[j] < need[j]) return false;
    return true;
#endif
}

Counts reduce(const Counts& need, const Counts& a, const Counts& b) {
    Counts result;
#ifdef __AVX512BW__
    const __m512i active = _mm512_add_epi8(_mm512_loadu_si512(a.data()), _mm512_loadu_si512(b.data()));
    _mm512_storeu_si512(result.data(), _mm512_subs_epu8(_mm512_loadu_si512(need.data()), active));
#else
    for (size_t j = 0; j < need.size(); ++j)
        result[j] = std::max(0, need[j] - a[j] - b[j]);
#endif
    return result;
}

bool covers(const Counts& need, const Counts& upper) {
#ifdef __AVX512BW__
    return !_mm512_cmplt_epu8_mask(_mm512_loadu_si512(upper.data()),
                                   _mm512_loadu_si512(need.data()));
#else
    for (size_t j = 0; j < need.size(); ++j)
        if (upper[j] < need[j]) return false;
    return true;
#endif
}

struct Search {
    const Geometry& g;
    bool tighten_parity;
    Counts minima;
    Profile size;
    Profile order;
    int sc;
    int dc;
    int cc;
    int k;
    bool use_avx;
    bool first_hit;
    bool matching;
    int dense_holes;
    bool reflect_pairs;
    int seed_arity;
    std::vector<Mask> seed_parts;
    std::vector<Mask> seeds;
    std::vector<Edge> edges;
    Domain A, B, C;
    DenseDomain D;
    Possible possible;
    Possible possible_c;
    Counts max_sparse;
    std::vector<Group> groups;
    Stats combined{};
    bool has_witness = false;
    double seconds = 0;
    double setup_seconds = 0;

    Search(const Geometry& geometry, Profile profile, Profile perm,
           const Pools& pools, bool avx, bool find, bool use_matching, bool symmetry)
        : g(geometry),
          tighten_parity(g.parity_rules >= 0 && exact_parity_profile(profile)),
          minima(g.minima(tighten_parity)), size(profile), order(perm), sc(order[4]), dc(order[3]),
          cc(order[2]), k(size[sc]), use_avx(avx), first_hit(find), matching(use_matching),
          dense_holes(g.width[dc] - size[dc]),
          reflect_pairs(symmetry && g.n == 117 && size[0] == size[3] && size[1] == size[2] &&
                        order[0] + order[1] == 3),
          edges(rainbow(g, order)),
          A(g, order[0], pools[order[0]][size[order[0]]]),
          B(g, order[1], pools[order[1]][size[order[1]]]),
          C(g, cc, pools[cc][size[cc]]), D(g, dc, pools[dc][size[dc]]),
          possible(g.universe[dc], D.choices),
          possible_c(g.universe[cc], pools[cc][size[cc]], matching),
          max_sparse(sparse_counts(g.universe[sc])) {
        // Cluster by bit-prefix so common sites stay high in intermediate
        // domains. A rejected node skips its entire subtree.
        auto build = [&](auto&& self, size_t begin, size_t end, size_t parent) -> void {
            Group node{begin, end, 0, parent, g.universe[cc]};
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
                    // For large pools favor balanced splits with a
                    // larger occupied branch, whose common mask gains a site.
                    const size_t sides = C.choices.size() >= 1024 ? 2 : 1;
                    const size_t score = std::min(occupied, sides * (end - begin - occupied));
                    if (score > best_score ||
                        (score == best_score && (g.boundary[cc] & selected) &&
                         !(g.boundary[cc] & best_bit))) {
                        best_score = score;
                        best_bit = selected;
                    }
                }
                auto center = std::partition(C.choices.begin() + begin, C.choices.begin() + end,
                    [&](const Candidate& c) { return c.mask & best_bit; });
                const size_t mid = center - C.choices.begin();
                self(self, begin, mid, pos);
                self(self, mid, end, pos);
            }
            groups[pos].past_tree = groups.size();
        };
        build(build, 0, C.choices.size(), 0);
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
    }

    Counts sparse_counts(Mask available) const {
        Counts result = g.counts(sc, available);
        const int optional_count = k - std::popcount(g.required[sc]);
#ifdef __AVX512BW__
        _mm512_storeu_si512(result.data(), _mm512_min_epu8(
            _mm512_loadu_si512(result.data()), _mm512_set1_epi8(optional_count)));
#else
        for (auto& v : result) v = std::min<int>(v, optional_count);
#endif
        return result;
    }

    Blocks sparse_blocks(const Single& single, Mask chosen) const {
        Blocks result{};
        for (Mask c = chosen; c; c &= c - 1) {
            const auto& next = single[std::countr_zero(c)];
            for (int s = 0; s < 32; ++s) result[s] |= next[s];
        }
        return result;
    }

    Mask forbidden(const Blocks& blocks, Mask sites) const {
        Mask result = 0;
        for (; sites; sites &= sites - 1) result |= blocks[std::countr_zero(sites)];
        return result;
    }

#ifdef __AVX512F__
    Mask available_unmasked(const Blocks& blocks, Mask banned) const {
        const __m512i ban = _mm512_set1_epi32(banned);
        const __m512i low = _mm512_set1_epi32(31);
        const __m512i one = _mm512_set1_epi32(1);
        Mask result = 0;
        for (int base : {0, 16}) {
            const __m512i masks = _mm512_or_si512(_mm512_loadu_si512(blocks.data() + base), ban);
            const __m512i words = _mm512_i32gather_epi32(_mm512_srli_epi32(masks, 5),
                                                       possible.flags.data(), 4);
            const __m512i bits = _mm512_sllv_epi32(one, _mm512_and_si512(masks, low));
            result |= Mask(_mm512_test_epi32_mask(words, bits)) << base;
        }
        return result & g.universe[sc];
    }

    Mask available_avx(const Blocks& blocks, Mask banned, Mask sites) const {
        const __m512i ban = _mm512_set1_epi32(banned);
        const __m512i low = _mm512_set1_epi32(31);
        const __m512i one = _mm512_set1_epi32(1);
        const __m512i common = _mm512_set1_epi32(D.common);
#ifdef __AVX512VPOPCNTDQ__
        const __m512i holes = _mm512_set1_epi32(dense_holes);
#endif
        Mask result = 0;
        for (int base : {0, 16}) {
            __mmask16 lanes = sites >> base;
            if (!lanes) continue;
            const __m512i masks = _mm512_or_si512(_mm512_loadu_si512(blocks.data() + base), ban);
            // A dense candidate must contain its common sites and has only
            // dense_holes empty positions. Avoid gathering impossible lanes.
            lanes &= ~_mm512_test_epi32_mask(masks, common);
#ifdef __AVX512VPOPCNTDQ__
            lanes &= _mm512_cmple_epu32_mask(_mm512_popcnt_epi32(masks), holes);
#endif
            if (!lanes) continue;
            const __m512i words = _mm512_mask_i32gather_epi32(
                _mm512_setzero_si512(), lanes, _mm512_srli_epi32(masks, 5),
                possible.flags.data(), 4);
            const __m512i bits = _mm512_sllv_epi32(one, _mm512_and_si512(masks, low));
            result |= Mask(_mm512_test_epi32_mask(words, bits)) << base;
        }
        return result;
    }
#endif

    Mask available(const Blocks& blocks, Mask banned, Mask sites) const {
#ifdef __AVX512F__
        if (use_avx) {
            // The masked gather also skips sites already rejected by a parent.
            if ((D.common && k >= 7) || std::popcount(sites) < 16)
                return available_avx(blocks, banned, sites);
            return available_unmasked(blocks, banned) & sites;
        }
#endif
        Mask result = 0;
        for (; sites; sites &= sites - 1) {
            const int s = std::countr_zero(sites);
            if (possible.test(banned | blocks[s])) result |= bit(s);
        }
        return result;
    }

    Mask feasible_sparse(const Blocks& blocks, Mask& banned, Mask sites) const {
        banned |= forbidden(blocks, g.required[sc]);
        if (!possible.test(banned)) return 0;
        return available(blocks, banned, sites);
    }

    void record(Mask a, Mask b, Mask c, Mask d, Mask s, Stats& stats) {
        ByResidue selected{};
        for (int i = 0; i < 5; ++i) selected[order[i]] = std::array{a,b,c,d,s}[i];
        if (!g.valid(selected, size, minima)) std::abort();
        // Strict pairs represent two distinct reflected solutions. Tied
        // pairs are searched in full, so each completion counts once.
        stats.hits += 1 + (reflect_pairs && reverse_mask(a, g.width[order[0]]) != b);
        #pragma omp critical
        {
            if (!has_witness) {
                has_witness = true;
                std::cout << "witness";
                for (int x = 1; x <= g.n; ++x)
                    if (selected[x % 5] & Geometry::site(x)) std::cout << ' ' << x;
                std::cout << std::endl;
            }
        }
    }

    Mask restrict_sites(const Blocks& blocks, Mask banned, Mask sites) const {
        if (std::popcount(sites) > 8) return available(blocks, banned, sites);
        Mask accepted = 0;
        for (; sites; sites &= sites - 1) {
            const int s = std::countr_zero(sites);
            if (possible.test(banned | blocks[s])) accepted |= bit(s);
        }
        return accepted;
    }

    // If a dense site would rule out more sparse sites than may be
    // omitted, every full completion must omit that dense site.
    Mask over_capacity(const Blocks& blocks, Mask sites, int omissions) const {
        Mask once = 0, twice = 0, three_times = 0;
        for (; sites; sites &= sites - 1) {
            const Mask blocked = blocks[std::countr_zero(sites)];
            three_times |= twice & blocked;
            twice |= once & blocked;
            once |= blocked;
        }
        return omissions == 1 ? twice : three_times;
    }

    bool tighten_sparse(const Blocks& blocks, PrefixState& prefix) const {
        const int slack = std::popcount(prefix.sites) - k;
        if (slack < 0) return false;
        if (slack > 2) return true;
        if (slack == 0) {
            prefix.banned |= forbidden(blocks, prefix.sites);
            return possible.test(prefix.banned);
        }
        const Mask banned = prefix.banned | over_capacity(blocks, prefix.sites, slack);
        if (banned == prefix.banned) return true;
        if (!possible.test(banned)) return false;
        prefix.banned = banned;
        prefix.sites = restrict_sites(blocks, banned, prefix.sites);
        return std::popcount(prefix.sites) >= k;
    }

    bool can_choose(const Blocks& blocks, Mask bad, Mask sites, int todo) const {
        if (todo <= 1) return true;
        while (std::popcount(sites) >= todo) {
            const int slack = std::popcount(sites) - todo;
            if (slack == 0) return possible.test(bad | forbidden(blocks, sites));
            if (slack == 1 && todo >= 3) {
                Mask all = 0, duplicate = 0;
                for (Mask left = sites; left; left &= left - 1) {
                    const Mask cover = blocks[std::countr_zero(left)];
                    duplicate |= all & cover;
                    all |= cover;
                }
                if (possible.test(bad | all)) return true;
                for (Mask left = sites; left; left &= left - 1) {
                    const Mask unique = blocks[std::countr_zero(left)] & ~duplicate & ~bad;
                    if (unique && possible.test(bad | (all & ~unique))) return true;
                }
                return false;
            }
            const int s = std::countr_zero(sites);
            sites &= sites - 1;
            const Mask next = bad | blocks[s];
            if (next == bad) {
                // This site fits with every remaining choice. A completion
                // omitting it could exchange one of its sites for this one.
                --todo;
                if (todo == 1) return true;
                continue;
            }
            if (todo == 2) {
                for (Mask other = sites; other; other &= other - 1)
                    if (possible.test(next | blocks[std::countr_zero(other)]))
                        return true;
                continue;
            }
            const Mask rest = restrict_sites(blocks, next, sites);
            if (std::popcount(rest) >= todo - 1 &&
                can_choose(blocks, next, rest, todo - 1)) return true;
        }
        return false;
    }

    void complete(const Candidate& a, const Candidate& b, const Candidate& c,
                  const Blocks& blocks, Mask avail, Mask banned, const Counts& need,
                  Stats& stats) {
        const Counts sparse_upper = sparse_counts(avail);
        const Counts empty{};
        if (g.bounded && !fits(need, D.max_count, sparse_upper, empty, empty)) return;
        const Mask required = g.required[sc];

        auto check_seed = [&](Mask seed, Mask future) {
            Mask blocked = banned | forbidden(blocks, seed & ~required);
            if (!possible.test(blocked)) return;
            auto visit = [&](auto&& self, Mask remaining, Mask selected, Mask bad) -> void {
                if (first_hit && stats.hits != 0) return;
                const int need_sites = k - std::popcount(selected);
                if (need_sites == 0) {
                    if (!ap_free(selected, g.width[sc])) return;
                    const Counts s_counts = g.counts(sc, selected);
                    for (Mask d : D.choices) {
                        if (d & bad) continue;
                        if (g.bounded && !fits(need, s_counts, g.counts(dc, d), empty, empty))
                            continue;
                        record(a.mask, b.mask, c.mask, d, selected, stats);
                        if (first_hit) break;
                    }
                    return;
                }
                remaining = restrict_sites(blocks, bad, remaining);
                if (std::popcount(remaining) < need_sites) return;
                if (g.bounded &&
                    !fits(need, D.max_count, sparse_counts(remaining | selected), empty, empty))
                    return;
                while (std::popcount(remaining) >= need_sites) {
                    const int s = std::countr_zero(remaining);
                    remaining &= remaining - 1;
                    const Mask next = bad | blocks[s];
                    self(self, remaining, selected | bit(s), next);
                }
            };
            visit(visit, future, seed, blocked);
        };

        // A disjoint cover by the first three occupied optional sites.
        // If a window needs sparse sites, choose these first from its boundary.
        Mask optional = avail & ~required;
        int optional_needed = k - std::popcount(required);
        Mask priority = 0;
        int minimum_priority = 0;
        for (int j = 0; j < g.rule_count; ++j) {
            const Mask region = optional & g.rules[j].inside[sc];
            const int lower = need[j] - D.max_count[j] -
                              std::popcount(required & g.rules[j].inside[sc]);
            if (lower > minimum_priority ||
                (lower > 0 && lower == minimum_priority &&
                 std::popcount(region) < std::popcount(priority))) {
                priority = region;
                minimum_priority = lower;
            }
        }
        if (minimum_priority > 0) {
            Mask rest = optional & ~priority;
            for (Mask left = priority; std::popcount(left) >= minimum_priority;) {
                Mask site = left & -left;
                left ^= site;
                check_seed(required | site, left | rest);
            }
        } else if (optional_needed >= 3) {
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
            }
        } else {
            check_seed(required, optional);
        }
    }

    // Every edge must lose a C or D endpoint. Required vertices cannot pay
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
                for (Mask d : D.choices) {
                    if ((d & bad) || (g.bounded && !fits(need, counts, g.counts(dc, d), empty, empty)))
                        continue;
                    record(a.mask, b.mask, c.mask, d, selected, stats);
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

    void run() {
        const double start = omp_get_wtime();
        const Counts& need = minima;
        const Counts empty{};
        #pragma omp parallel if(!first_hit)
        {
        Stats local;
        Bundles bundles;
        std::vector<PrefixState> prefix(groups.size());
        #pragma omp for schedule(dynamic, 1)
        for (size_t i = 0; i < A.choices.size(); ++i) {
            if (first_hit && local.hits) continue;
            const Candidate& a = A.choices[i];
            std::vector<Edge> active;
            for (const auto& e : edges) if (e.a & a.mask) active.push_back(e);
            const Mask mirror_a = reflect_pairs ? reverse_mask(a.mask, g.width[order[0]]) : 0;
            for (const Candidate& b : B.choices) {
                if (first_hit && local.hits) break;
                if (b.mask < mirror_a) continue;
                ++local.pairs;
                Counts need_after_ab{};
                if (g.bounded) {
                    need_after_ab = reduce(need, a.counts, b.counts);
                    if (!fits(need_after_ab, C.max_count, D.max_count, max_sparse, empty))
                        continue;
                }

                Single single{};
                for (const auto& e : active)
                    if (e.b & b.mask) single[e.c][e.s] |= e.d;

                if (matching) {
                    matching_pair(a, b, single, need_after_ab, bundles, local);
                    continue;
                }

                const Blocks ab_blocks = sparse_blocks(single, C.common);
                PrefixState ab{g.universe[sc], 0};
                ab.sites = feasible_sparse(ab_blocks, ab.banned, ab.sites);
                if (!tighten_sparse(ab_blocks, ab)) continue;
                const Counts ab_sparse_upper = g.bounded ? sparse_counts(ab.sites) : empty;
                const Counts need_from_c = reduce(need_after_ab, D.max_count, ab_sparse_upper);
                if (g.bounded && !covers(need_from_c, C.max_count)) continue;
                const Mask required = g.required[sc];
                const int extra = k - std::popcount(required);
                if (C.choices.size() > 32 &&
                    !can_choose(ab_blocks, ab.banned, ab.sites & ~required, extra)) continue;
                ++local.pairs_pass;

                const bool built = C.choices.size() >= 64;
                if (built) bundles.fill(single);
                for (size_t tree = 0; tree < groups.size();) {
                    if (first_hit && local.hits) break;
                    const Group& group = groups[tree];
                    if (g.bounded && !covers(need_from_c, group.max_count)) {
                        tree = group.past_tree;
                        continue;
                    }
                    PrefixState state = tree == 0 ? ab : prefix[group.parent];
                    if (group.common != groups[group.parent].common && group.end - group.begin >= 8) {
                        Blocks partial;
                        if (built) bundles.get(group.common, partial);
                        else partial = sparse_blocks(single, group.common);
                        state.sites = feasible_sparse(partial, state.banned, state.sites);
                        if (!tighten_sparse(partial, state) ||
                            (g.bounded && state.sites != ab.sites &&
                             !fits(need_after_ab, group.max_count, D.max_count,
                                   sparse_counts(state.sites), empty)) ||
                            !can_choose(partial, state.banned, state.sites & ~required, extra)) {
                            tree = group.past_tree;
                            continue;
                        }
                    }
                    prefix[tree] = state;
                    const bool leaf = group.past_tree == tree + 1;
                    ++tree;
                    if (!leaf) continue;
                    for (size_t j = group.begin; j < group.end; ++j) {
                        if (first_hit && local.hits) break;
                        ++local.triples;
                        const Candidate& c = C.choices[j];
                        if (g.bounded && !covers(need_from_c, c.counts)) continue;
                        Blocks blocks;
                        if (built) bundles.get(c.mask, blocks);
                        else blocks = sparse_blocks(single, c.mask);
                        PrefixState available = state;
                        available.sites = feasible_sparse(blocks, available.banned, available.sites);
                        if (!tighten_sparse(blocks, available)) continue;
                        ++local.triples_pass;
                        if (!can_choose(blocks, available.banned, available.sites & ~required, extra))
                            continue;
                        const Counts need_after_abc = reduce(need_after_ab, c.counts, empty);
                        complete(a, b, c, blocks, available.sites, available.banned, need_after_abc, local);
                    }
                }
            }
        }
        #pragma omp critical
        { combined += local; }
        }
        seconds = omp_get_wtime() - start;
    }

    void report() const {
        std::cout << "profile";
        for (int v : size) std::cout << ' ' << v;
        std::cout << " | order";
        for (int v : order) std::cout << ' ' << v;
        std::cout << " | pools " << A.choices.size() << ' ' << B.choices.size()
                  << ' ' << C.choices.size() << ' ' << D.choices.size()
                  << " | paired reflection " << reflect_pairs
                  << " | exact parity " << tighten_parity
                  << " | pairs " << combined.pairs
                  << " | pairs pass " << combined.pairs_pass
                  << " | triples " << combined.triples
                  << " | triples pass " << combined.triples_pass
                  << " | hits " << combined.hits
                  << " | setup " << setup_seconds
                  << " | seconds " << seconds << std::endl;
    }
};

Profile order_for(const Pools& pools, const Profile& profile, int sparse) {
    Profile order;
    int j = 0;
    for (int r = 0; r < 5; ++r) if (r != sparse) order[j++] = r;
    std::stable_sort(order.begin(), order.begin() + 4, [&](int a, int b) {
        return pools[a][profile[a]].size() < pools[b][profile[b]].size();
    });
    order[4] = sparse;
    return order;
}

Profile reflected(Profile profile) {
    return {profile[3], profile[2], profile[1], profile[0], profile[4]};
}

int main(int argc, char** argv) try {
    if (argc < 6) throw std::runtime_error(
        "usage: residue N total sparse size plain|windows [--scalar] [--find] "
        "[--matching] [--no-ends] [--no-reflect] [--zero-oeis] [--profile c0 c1 c2 c3 c4]");
    int n = std::stoi(argv[1]), total = std::stoi(argv[2]);
    int sparse = std::stoi(argv[3]), sparse_size = std::stoi(argv[4]);
    const std::string_view mode = argv[5];
    if (n < 5 || n > 117 || total < 1 || total > n || sparse < 0 || sparse >= 5 ||
        sparse_size < 1 || sparse_size > 24 || (mode != "plain" && mode != "windows"))
        throw std::runtime_error("invalid problem parameters");
    bool avx = true, find = false, matching = false, ends = true, symmetry = true, single_profile = false;
    bool certified_only = false;
    Profile chosen{};
    for (int i = 6; i < argc; ++i) {
        const std::string_view opt = argv[i];
        if (opt == "--scalar") avx = false;
        else if (opt == "--find") find = true;
        else if (opt == "--matching") matching = true;
        else if (opt == "--no-ends") ends = false;
        else if (opt == "--no-reflect") symmetry = false;
        else if (opt == "--zero-oeis") certified_only = true;
        else if (opt == "--profile" && i + 5 < argc) {
            single_profile = true;
            for (int& z : chosen) z = std::stoi(argv[++i]);
        } else throw std::runtime_error("invalid argument");
    }
    if (single_profile && (chosen[sparse] != sparse_size ||
        std::accumulate(chosen.begin(), chosen.end(), 0) != total ||
        std::ranges::any_of(chosen, [](int z) { return z < 0 || z > 24; })))
        throw std::runtime_error("invalid profile");
    if (n == 117 && symmetry && !single_profile) {
        // Reflecting a campaign on 2 or 3 gives the equivalent 1 or 0 campaign.
        if (sparse == 2) sparse = 1;
        if (sparse == 3) sparse = 0;
    }
    omp_set_dynamic(0);
    omp_set_num_threads(std::min({10, omp_get_max_threads(), omp_get_thread_limit()}));
    // Forcing the four endpoints at 117 uses the table-dependent 115 cap.
    if (certified_only) ends = false;
    const Geometry g(n, total, mode == "windows", ends, certified_only);
    std::cout << "config N " << n << " total " << total << " sparse " << sparse
              << " size " << sparse_size << " mode " << mode << " rules " << g.rule_count
              << " forced ends " << ends << " reflect " << symmetry
              << " AVX " <<
#ifdef __AVX512F__
                 avx
#else
                 false
#endif
              << " matching " << matching << " zero OEIS " << certified_only
              << " first hit " << find << " threads " << (find ? 1 : omp_get_max_threads())
              << std::endl;

    Pools pools;
    Profile cap{};
    #pragma omp parallel for if(!find)
    for (int r = 0; r < 5; ++r) {
        if (single_profile) {
            // The checked length-23 and length-24 fibre caps are 16 and 17.
            // Descend from the relevant cap to find the exact forced domain
            // maximum, then generate only the requested occupancy.
            const int upper = std::min(g.width[r], g.width[r] == 24 ? 17 : 16);
            const auto free = [&](Mask mask) { return ap_free(mask, g.width[r]); };
            for (int k = upper; k >= std::popcount(g.required[r]); --k) {
                if (visit_masks(g.universe[r], g.required[r], k, free)) {
                    cap[r] = k;
                    break;
                }
            }
            if (r != sparse)
                visit_masks(g.universe[r], g.required[r], chosen[r], [&](Mask mask) {
                    if (free(mask)) pools[r][chosen[r]].push_back(mask);
                    return false;
                });
            continue;
        }
        for (Mask m = 0; m <= g.universe[r]; ++m) {
            if ((m & g.required[r]) != g.required[r] || !ap_free(m, g.width[r])) continue;
            const int k = std::popcount(m);
            cap[r] = std::max(cap[r], k);
            if (r != sparse) pools[r][k].push_back(m);
        }
    }
    std::cout << "caps";
    for (int z : cap) std::cout << ' ' << z;
    std::cout << std::endl;
    std::vector<Profile> profiles;
    Profile current{};
    uint64_t reflected_profiles = 0;
    auto visit = [&](auto&& self, int r, int left) -> void {
        if (r == 5) {
            if (left) return;
            if (!single_profile && symmetry && n == 117 &&
                reflected(current)[sparse] == sparse_size && reflected(current) < current) {
                ++reflected_profiles;
                return;
            }
            profiles.push_back(current);
            return;
        }
        const int lower = r == sparse ? sparse_size : std::popcount(g.required[r]);
        const int upper = r == sparse ? sparse_size : std::min(cap[r], left);
        for (int k = lower; k <= upper; ++k) {
            if (k > cap[r] || (r != sparse && pools[r][k].empty())) continue;
            current[r] = k;
            self(self, r + 1, left - k);
        }
    };
    if (single_profile) {
        for (int r = 0; r < 5; ++r)
            if (chosen[r] < std::popcount(g.required[r]) || chosen[r] > cap[r] ||
                (r != sparse && pools[r][chosen[r]].empty()))
                throw std::runtime_error("profile exceeds an exact domain");
        profiles.push_back(chosen);
    } else visit(visit, 0, total);
    std::stable_sort(profiles.begin(), profiles.end(), [&](const Profile& a, const Profile& b) {
        const auto cost = [&](const Profile& p) {
            auto order = order_for(pools, p, sparse);
            return uint64_t(pools[order[0]][p[order[0]]].size()) *
                   pools[order[1]][p[order[1]]].size() *
                   pools[order[2]][p[order[2]]].size();
        };
        return cost(a) < cost(b);
    });
    std::cout << "profiles planned " << profiles.size() << " | omitted by reflection "
              << reflected_profiles << std::endl;

    size_t completed = 0;
    uint64_t hits = 0;
    for (const auto& profile : profiles) {
        const double start = omp_get_wtime();
        Search search(g, profile, order_for(pools, profile, sparse), pools, avx, find, matching, symmetry);
        search.setup_seconds = omp_get_wtime() - start;
        search.run();
        search.report();
        hits += search.combined.hits;
        ++completed;
        if (find && hits) break;
    }
    std::cout << "summary profiles " << completed << '/' << profiles.size()
              << " | hits " << hits << std::endl;
    return 0;
} catch (const std::exception& ex) {
    std::cerr << ex.what() << '\n';
    return 2;
}
