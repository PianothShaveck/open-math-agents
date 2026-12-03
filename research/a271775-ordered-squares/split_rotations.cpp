// Test all projective residue vectors for which -M is a nonzero square at
// each chosen prime. Integer mesh samples give exact obstruction witnesses.
// A positive margin on a sufficiently fine mesh also gives a uniform bound.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
#include <map>
#include <numeric>
using V = std::array<int,3>;
using R = std::array<V,3>;
int dot(const V& a,const V& b) {return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
R canonical(R h) {
    for (auto& row:h) for (int x:row) if(x) {
        if (x<0) for(int& t:row)t=-t;
        break;
    }
    return h;
}
R mul(const R& l,const R& r) {
    R h{};
    for(int i=0;i<3;i++) for(int j=0;j<3;j++)
        for(int k=0;k<3;k++) h[i][j]+=l[i][k]*r[k][j];
    return canonical(h);
}
std::vector<R> rotations(int p) {
    std::set<R> out;
    out.insert(R{{V{p,0,0},V{0,p,0},V{0,0,p}}});
    for(int a=0;a*a<=p;a++) for(int b=-p;b<=p;b++) for(int c=-p;c<=p;c++){
        int f=p-a*a-b*b-c*c;
        if(f<0)continue;
        int e=std::sqrt(f);
        if(e*e!=f)continue;
        for(int d:{e,-e}) out.insert(canonical(R{{
            V{p-2*(c*c+d*d),2*(b*c-a*d),2*(b*d+a*c)},
            V{2*(b*c+a*d),p-2*(b*b+d*d),2*(c*d-a*b)},
            V{2*(b*d-a*c),2*(c*d+a*b),p-2*(b*b+c*c)}}}));
    }
    return {out.begin(),out.end()};
}
int margin(const R& r,V v) {
    return std::abs(dot(r[0],v))-std::abs(std::abs(dot(r[1],v))-std::abs(dot(r[2],v)));
}
using Bits=std::vector<unsigned long long>;
struct Search {
    std::vector<R> mats{R{{V{1,0,0},V{0,1,0},V{0,0,1}}}};
    std::vector<std::vector<std::pair<Bits,V>>> levels;
    std::vector<V> path,points,badResidues;
    V witness{};
    int worst=1000000000;
    long long leaves=0;
    bool walk(int level,Bits available) {
        if(level<int(levels.size())) {
            for(const auto& [filter,v]:levels[level]) {
                Bits ok=available;
                for(size_t i=0;i<ok.size();i++)ok[i]&=filter[i];
                path.push_back(v);
                bool result=walk(level+1,std::move(ok));
                path.pop_back();
                if(!result)return false;
            }
            return true;
        }
        ++leaves;
        std::vector<int> chosen;
        for(size_t i=0;i<available.size();++i)
            for(auto word=available[i];word;word&=word-1)
                chosen.push_back(64*i+__builtin_ctzll(word));
        for(auto pt:points) {
            int best=-1000000000;
            for(int j:chosen)best=std::max(best,margin(mats[j],pt));
            if(best<worst){worst=best;witness=pt;badResidues=path;}
            if(best<=0)return false;
        }
        return true;
    }
};
int main(int argc,char** argv){
    if(argc<3)return 2;
    int k=std::atoi(argv[1]),q=1;
    std::vector<int> primes;
    Search s;
    for(int i=2;i<argc;i++){
        int p=std::atoi(argv[i]);
        if(p<3||p>61||std::gcd(q,p)!=1||q>100000/p)return 2;
        q*=p;primes.push_back(p);
        auto rot=rotations(p);std::set<R> out;
        for(auto l:rot)for(auto r:s.mats)out.insert(mul(l,r));
        s.mats.assign(out.begin(),out.end());
    }
    size_t words=(s.mats.size()+63)/64;
    for(int p:primes){
        std::vector<char> sq(p);
        for(int x=1;x<p;x++)sq[x*x%p]=1;
        std::map<Bits,V> sets;
        for(int a=0;a<=1;a++)for(int b=0;b<(a?p:2);b++)
        for(int c=0;c<p;c++){
            if(!a&&!b&&c!=1)continue;
            V v={a,b,c};
            if(!sq[(p-dot(v,v)%p)%p])continue;
            Bits mask(words);
            for(size_t j=0;j<s.mats.size();j++){
                bool ok=true;
                for(auto row:s.mats[j])if(dot(row,v)%p!=0){ok=false;break;}
                if(ok)mask[j/64]|=1ull<<(j%64);
            }
            sets.emplace(mask,v);
        }
        s.levels.emplace_back(sets.begin(),sets.end());
    }
    for(int a=0;a<=k;a++)for(int b=0;b<=k;b++)if(std::max(a,b)==k)
        for(int c=0;c<=b;c++)s.points.push_back({a,b,c});
    bool ok=s.walk(0,Bits(words,~0ull));
    std::cout<<"q="<<q<<" matrices="<<s.mats.size()<<" visited="<<s.leaves
             <<" complete="<<ok<<" minimum="<<s.worst<<"/"<<q*k<<" at";
    for(int x:s.witness)std::cout<<" "<<x;
    std::cout<<" residues";
    for(auto v:s.badResidues)std::cout<<" ("<<v[0]<<","<<v[1]<<","<<v[2]<<")";
    std::cout<<std::endl;
}
