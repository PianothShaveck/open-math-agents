#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>

using U = uint64_t;
struct RankBits {
    static constexpr unsigned block_shift = 5;
    std::vector<U> bits;
    std::vector<U> tree;
    U step;
    explicit RankBits(U size) :
        bits((size + 63) / 64),
        tree(((bits.size() + (1 << block_shift) - 1) >> block_shift) + 1),
        step(std::bit_floor(tree.size() - 1)) {}
    U build() {
        U total = 0;
        for (U k = 1; k < tree.size(); ++k) {
            unsigned weight = 0;
            for (size_t j = (k-1) << block_shift; j < std::min(bits.size(), size_t(k) << block_shift); ++j)
                weight += std::popcount(bits[j]);
            total += weight;
            tree[k] += weight;
            U parent = k + (k & -k);
            if (parent < tree.size()) tree[parent] += tree[k];
        }
        return total;
    }
    void remove(U index) {
        bits[index >> 6] &= ~(U(1) << (index & 63));
        for (U p = (index >> (6+block_shift)) + 1; p < tree.size(); p += p & -p)
            --tree[p];
    }
    U select(U rank) const {
        U p = 0;
        for (U mask = step; mask; mask >>= 1) {
            U next = p + mask;
            if (next < tree.size() && tree[next] <= rank) {
                p = next;
                rank -= tree[next];
            }
        }
        for (U word = p << block_shift; word < bits.size(); ++word) {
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
    U next_at_or_after(U index) const {
        U word = index >> 6;
        if (word >= bits.size()) return bits.size() * 64;
        U w = bits[word] & (~U(0) << (index & 63));
        while (!w && ++word < bits.size()) w = bits[word];
        return word * 64 + (w ? std::countr_zero(w) : 0);
    }
};

int main(int argc, char **argv) {
    if (argc != 3) return 2;
    U target = std::stoull(argv[1]), max = std::stoull(argv[2]);
    assert(100 <= target && target <= max);
    const auto period = 3u*5*7*11*13*17*23;
    std::vector<uint32_t> v(period);
    std::iota(v.begin(),v.end(),0);
    for (U head: {3,5,7,11,13,17,23}) {
        assert(head == 2*v.front()+3 && v.size()%head == 0);
        size_t write = 0, skip = 0;
        for (size_t read = 0; read < v.size(); ++read) {
            if (read == skip) skip += head;
            else v[write++] = v[read];
        }
        v.resize(write);
    }
    std::vector<U> wheel(period);
    for (U p = 0; p < 64; ++p)
        for (U i : v) {
            U b = p*period+i;
            wheel[b>>6] |= U(1) << (b&63);
        }
    U size = (max-1)/2;
    RankBits active(size);
    for (U i = 0; i < active.bits.size(); ++i)
        active.bits[i] = wheel[i%period];
    if (size%64) active.bits.back() &= (U(1) << (size%64))-1;
    U remaining = active.build();
    std::cerr << "Initial live " << remaining << " through " << max << "\n";
    U head_index = 0;
    U rounds = 0;
    while (remaining) {
        head_index = active.next_at_or_after(head_index);
        U head = 2*head_index+3;
        if (head >= target) { std::cout << head << "\n"; return 0; }
        if (head >= remaining) {
            U pos = active.next_at_or_after((target-2)/2);
            if (pos < size) {
                std::cout << 2*pos+3 << "\n";
                return 0;
            }
            break;
        }
        U rank = ((remaining - 1) / head) * head;
        do {
            active.remove(rank == 0 ? head_index : active.select(rank));
            --remaining;
            rank -= head;
        } while (rank < remaining);
        ++rounds;
        if (std::has_single_bit(rounds))
            std::cerr << "After " << rounds << " rounds at " << head << ": " << remaining << "\n";
    }
    std::cerr << "No result up to limit\n";
    return 1;
}
