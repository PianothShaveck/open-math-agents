#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>

using U = uint64_t;
#include <fstream>
#include <filesystem>
#include <chrono>
#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#endif
#include <unordered_map>

struct KnownHeads {
    U base, total;
    std::vector<U> bits;
    std::vector<uint32_t> before_word;
    std::vector<uint32_t> hot;

    explicit KnownHeads(const char *file) {
        std::ifstream in(file, std::ios::binary);
        in.read(reinterpret_cast<char*>(&base), sizeof(base));
        in.read(reinterpret_cast<char*>(&total), sizeof(total));
        if (!in || base<100 || total>UINT32_MAX)
            throw std::runtime_error("Invalid rank index header");
        const U nwords=((base-1)/2+63)/64;
        bits.resize(nwords);
        in.read(reinterpret_cast<char*>(bits.data()), sizeof(U)*nwords);
        if (!in) throw std::runtime_error("Truncated rank index");
        before_word.resize(nwords+1);
        before_word[0]=1; // count the head 2 separately from odd heads
        hot.push_back(2);
        for (U i=0;i<nwords;++i) {
            U word=bits[i];
            before_word[i+1]=before_word[i]+std::popcount(word);
            while (word && hot.size()<4000000) {
                hot.push_back(2*(64*i+std::countr_zero(word))+3);
                word &= word-1;
            }
        }
        assert(before_word.back()==total);
    }

    U size() const { return total; }

    U less_equal(U x) const {
        if (x<=1) return 0;
        if (x>=base) return total;
        U cutoff=(x-1)/2;
        U word=cutoff>>6, rest=cutoff&63;
        return before_word[word]+std::popcount(bits[word]&((U(1)<<rest)-1));
    }

    U operator[](U rank) const {
        if (rank<hot.size()) return hot[rank];
        auto w=std::upper_bound(before_word.begin(),before_word.end(),rank)-before_word.begin()-1;
        U x=bits[w];
        U j=rank-before_word[w];
        while (j--) x&=x-1;
        return 2*(64*w+std::countr_zero(x))+3;
    }
};

struct Count {
    KnownHeads heads;
    U base;
    std::unordered_map<U,U> memo;
    explicit Count(const char *index) : heads(index), base(heads.base) {}
    U count(U x) {
        if (x <= base) return heads.less_equal(x);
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
        if (memo.size()%1000000==0)
            std::cerr << "Cached " << memo.size() << " at argument " << x << "\n";
        return ans;
    }
    // Process a whole window after x. r counts the current live prefix <= x.
    // The rank of its first element in the live window is r (zero based).
    U next(U x, U radius=256, const std::string& checkpoint={}) {
        std::vector<U> window;
        for (U d=1;d<=radius;++d) window.push_back(x+d);
        U j=0,r=x-1;
        auto filter=[&](U k) {
            U pos=0,rank=r;
            for (U y:window) {
                if (rank % k != 0) window[pos++]=y;
                ++rank;
            }
            window.resize(pos);
        };
        U high_q=0;
        bool resumed=false;
        if (!checkpoint.empty()) {
            std::ifstream saved(checkpoint);
            U last_x,last_base,last_radius,size;
            if (saved >> last_x >> last_base >> last_radius >> j >> r >> high_q >> size) {
                if (last_x!=x || last_base!=base || last_radius!=radius || size>radius)
                    throw std::runtime_error("Checkpoint belongs to another request");
                window.resize(size);
                for (auto& v:window)
                    if (!(saved >> v)) throw std::runtime_error("Truncated checkpoint");
                resumed=true;
                std::cerr << "Resumed at quotient " << high_q << "\n";
            }
        }
        auto last_save=std::chrono::steady_clock::now();
        auto save=[&] {
            auto now=std::chrono::steady_clock::now();
            if (checkpoint.empty() || now-last_save<std::chrono::seconds(15)) return;
            std::ofstream out(checkpoint+".part");
            out << x << ' ' << base << ' ' << radius << ' ' << j << ' ' << r << ' '
                << high_q << ' ' << window.size() << "\n";
            for (U v:window) out << v << "\n";
            out.close();
            if (!out) throw std::runtime_error("Checkpoint write failed");
#ifdef _WIN32
            if (!MoveFileExA((checkpoint+".part").c_str(),checkpoint.c_str(),MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH))
                throw std::runtime_error("Checkpoint rename failed");
#else
            std::filesystem::rename(checkpoint+".part",checkpoint);
#endif
            last_save=now;
        };
        while (!window.empty() && r>0 && j<heads.size() && heads[j]<r+window.size()) {
            U k=heads[j];
            if (k>=r) {
                filter(k); --r; ++j; continue;
            }
            U q=(r-1)/k;
            if (q>=128) {
                if ((q+1)*k-r<window.size()) filter(k);
                r-=q+1; ++j; continue;
            }
            U lo=0, hi=std::min<U>((r-1-q*k)/(q+1)+1,heads.size()-j);
            while (lo+1<hi) {
                U d=(lo+hi)/2;
                if (heads[j+d]<=(r-1-(q+1)*d)/q) lo=d;
                else hi=d;
            }
            for (U d=0;d<hi && !window.empty();++d) {
                k=heads[j+d];
                if ((q+1)*k-(r-(q+1)*d)>=window.size()) break;
                U saved_r=r;
                r-=(q+1)*d;
                filter(k);
                r=saved_r;
            }
            j+=hi;
            r-=(q+1)*hi;
        }
        if (!resumed) high_q=(r==0?0:(r-1)/(base+1));
        while (!window.empty() && j>=heads.size() && r>0) {
            auto cnt=[&](U z) { return z>base ? count(z) : static_cast<U>(heads.size()); };
            auto diff = [&](U q, U delta) -> int64_t {
                const U z=(r-1-(q+1)*delta)/q;
                return static_cast<int64_t>(cnt(z))-static_cast<int64_t>(j+delta);
            };
            U q=high_q;
            int64_t flo=q>0 ? diff(q,0) : 0;
            if (flo<=0) {
                U lo=0,hi=q;
                while (lo+1<hi) {
                    U candidate=(lo+hi)/2;
                    if (diff(candidate,0)>0) lo=candidate;
                    else hi=candidate;
                }
                q=lo;
                if (q>0) flo=diff(q,0);
            }
            if (q==0) {
                U hi=r+window.size()-1;
                if (cnt(hi)<=j) break;
                assert(cnt(r-1)<=j);
                U lo=r-1;
                while (lo+1<hi) {
                    U k=(lo+hi)/2;
                    if (cnt(k)>j) hi=k;
                    else lo=k;
                }
                filter(hi); --r; ++j;
                continue;
            }
            U lo=0, hi=(r-1-q*(base+1))/(q+1)+1;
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
            for (U d=0;d<hi && !window.empty();++d) {
                U rd=r-(q+1)*d;
                U bound=(rd+window.size()-1)/(q+1);
                if (cnt(bound)<=j+d) break;
                U low=(rd-1)/(q+1);
                assert(cnt(low)<=j+d);
                while (low+1<bound) {
                    U k=(low+bound)/2;
                    if (cnt(k)>j+d) bound=k;
                    else low=k;
                }
                U saved_r=r;
                r=rd;
                filter(bound);
                r=saved_r;
            }
            j+=hi;
            r-=(q+1)*hi;
            high_q=q-1;
            save();
            if (x>1000000000000000ULL && high_q%100000==0)
                std::cerr << "Window quotient reached " << high_q << " at " << x << "\n";
        }
        if (window.empty()) return next(x,2*radius);
        return window.front();
    }
};

int main(int argc, char **argv) {
    if (argc < 3) return 2;
    Count sieve(argv[1]);
    U base=sieve.base;
    std::cerr << "Ludics in [2," << base << "]: " << sieve.heads.size() << "\n";
    if (argc==5 && std::string(argv[2])=="--resume") {
        U x=std::stoull(argv[3]);
        std::cout << x << ' ' << sieve.next(x,512,argv[4]) << "\n";
        return 0;
    }
    for (int i=2;i<argc;++i) {
        U x=std::stoull(argv[i]);
        std::cout << x << " " << sieve.next(x) << " (" << sieve.memo.size() << " cached)\n" << std::flush;
    }
}
