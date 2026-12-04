#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>

using U = uint64_t;
struct RankBits {
    static constexpr unsigned block_shift = 3;
    std::vector<U> bits;
    std::vector<uint32_t> tree;
    uint32_t step;
    explicit RankBits(uint32_t size) :
        bits((size + 63) / 64, ~U(0)),
        tree(((bits.size() + (1 << block_shift) - 1) >> block_shift) + 1),
        step(std::bit_floor(static_cast<uint32_t>(tree.size() - 1))) {
        if (size % 64) bits.back() = (U(1) << (size % 64)) - 1;
        for (uint32_t k = 1; k < tree.size(); ++k) {
            unsigned weight = 0;
            for (size_t j = (k-1) << block_shift; j < std::min(bits.size(), size_t(k) << block_shift); ++j)
                weight += std::popcount(bits[j]);
            tree[k] += weight;
            uint32_t parent = k + (k & -k);
            if (parent < tree.size()) tree[parent] += tree[k];
        }
    }
    void remove(uint32_t index) {
        bits[index >> 6] &= ~(U(1) << (index & 63));
        for (uint32_t p = (index >> (6+block_shift)) + 1; p < tree.size(); p += p & -p)
            --tree[p];
    }
    uint32_t select(uint32_t rank) const {
        uint32_t p = 0;
        for (uint32_t mask = step; mask; mask >>= 1) {
            uint32_t next = p + mask;
            if (next < tree.size() && tree[next] <= rank) {
                p = next;
                rank -= tree[next];
            }
        }
        for (uint32_t word = p << block_shift; word < bits.size(); ++word) {
            U word_bits = bits[word];
            unsigned count = std::popcount(word_bits);
            if (rank < count) {
                while (rank--) word_bits &= word_bits - 1;
                return 64 * word + std::countr_zero(word_bits);
            }
            rank -= count;
        }
        std::abort();
    }
};


std::vector<uint32_t> prefix(U max) {
    std::vector<uint32_t> v;
    std::vector<uint32_t> heads{2,3};
    v.reserve((max - 1) / 3 + 1);
    for (U j = 5; j <= max; j += 6) {
        v.push_back(j);
        if (j + 2 <= max) v.push_back(j + 2);
    }
    while (heads.size() < 28 && !v.empty() && v.front() < v.size()) {
        auto head = v.front();
        heads.push_back(head);
        size_t write = 0, skip = 0;
        for (size_t read = 0; read < v.size(); ++read) {
            if (read == skip) skip += head;
            else v[write++] = v[read];
        }
        v.resize(write);
    }
    RankBits active(v.size());
    uint32_t remaining = v.size();
    uint32_t head_index = 0;
    while (remaining) {
        while (!(active.bits[head_index >> 6] >> (head_index & 63) & 1))
            ++head_index;
        U head = v[head_index];
        if (head >= remaining) {
            for (auto i = head_index; i < v.size(); ++i)
                if (active.bits[i >> 6] >> (i & 63) & 1)
                    heads.push_back(v[i]);
            break;
        }
        heads.push_back(head);
        U rank = ((remaining - 1) / head) * head;
        do {
            active.remove(rank == 0 ? head_index : active.select(rank));
            --remaining;
            rank -= head;
        } while (rank < remaining);
    }
    return heads;
}

#include <unordered_map>
struct Count {
    U base;
    std::vector<uint32_t> heads;
    std::unordered_map<U,U> memo;
    explicit Count(U base) : base(base), heads(prefix(base)) {}
    U count(U x) {
        if (x <= base) return std::upper_bound(heads.begin(),heads.end(),x)-heads.begin();
        if (auto it=memo.find(x); it != memo.end()) return it->second;
        U j=0, r=x-1;
        while (j<heads.size() && heads[j]<r) {
            U q=(r-1)/heads[j];
            if (q>=128) { r-=q+1; ++j; continue; }
            U lo=0, hi=std::min<U>((r-1-q*heads[j])/(q+1)+1,heads.size()-j);
            while (lo+1<hi) {
                U d=(lo+hi)/2;
                if (heads[j+d]<=(r-1-(q+1)*d)/q) lo=d;
                else hi=d;
            }
            j+=hi;
            r-=(q+1)*hi;
        }
        U max_q = (r - 1) / (base + 1);
        while (j>=heads.size() && r>base+1 && max_q>0) {
            auto diff = [&](U q, U delta) -> int64_t {
                const U z = (r - 1 - (q + 1)*delta) / q;
                const U c = z>base ? count(z) : heads.size();
                return static_cast<int64_t>(c) - static_cast<int64_t>(j+delta);
            };
            U q = max_q;
            int64_t flo = diff(q, 0);
            if (flo <= 0) {
                U lo=0, hi=q;
                while (lo+1<hi) {
                    U candidate=(lo+hi)/2;
                    if (diff(candidate,0)>0) lo=candidate;
                    else hi=candidate;
                }
                q=lo;
                if (q==0) break;
                flo=diff(q,0);
            }
            U lo=0;
            U hi=(r-1-q*(base+1))/(q+1)+1;
            hi=std::min<U>(hi, flo);
            int64_t fhi=diff(q,hi);
            while (lo+1<hi) {
                U width=hi-lo;
                U d=lo+static_cast<U>((static_cast<__uint128_t>(width)*flo)/(flo-fhi));
                d=std::clamp(d,lo+1,hi-1);
                int64_t f=diff(q,d);
                if (f>0) {lo=d;flo=f;}
                else {hi=d;fhi=f;}
            }
            j+=hi;
            r-=(q+1)*hi;
            max_q=q-1;
        }
        U ans=j+r;
        memo[x]=ans;
        return ans;
    }
    U next(U x) {
        U want=count(x)+1, lo=x, hi=x+64;
        while (count(hi)<want) hi=x+2*(hi-x);
        while (lo+1<hi) {
            U m=(lo+hi)/2;
            if (count(m)<want) lo=m;
            else hi=m;
        }
        assert(count(hi-1)+1==count(hi));
        return hi;
    }
};

int main(int argc, char **argv) {
    if (argc < 3) return 2;
    U base=std::stoull(argv[1]);
    Count sieve(base);
    std::cerr << "Ludics in [2," << base << "]: " << sieve.heads.size() << "\n";
    for (int i=2;i<argc;++i) {
        U x=std::stoull(argv[i]);
        std::cout << x << " " << sieve.count(x) << " " << sieve.next(x) << " (" << sieve.memo.size() << " cached)\n" << std::flush;
    }
}
