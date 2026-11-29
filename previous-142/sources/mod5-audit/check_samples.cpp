#define main fiber_search_main
#include "fast_fiber.cpp"
#undef main
#include <random>
#include <sstream>
#include <fstream>
#include <set>

int main(int argc,char**argv){
    int sparse=std::atoi(argv[1]);
    std::ifstream file(argv[2]);
    std::vector<int> known;
    for(int x;file>>x;)known.push_back(x);
    Profile sizes{};
    std::array<Mask,5> masks{};
    for(int x:known){int r=x%5;++sizes[r];masks[r]|=bit((x-first(r))/5);}
    Pools pools;
    for(int r=0;r<5;++r)if(r!=sparse){
        auto& choices=pools[r];
        const Mask known_mask=masks[r];
        if((known_mask&required(r))!=required(r)) return 2;
        choices.push_back(known_mask);
        for(int i=0;i<width(r);++i)if(known_mask&bit(i))
            for(int j=0;j<width(r);++j)if(!(known_mask&bit(j))){
                Mask other=(known_mask^bit(i))|bit(j);
                if((other&required(r))==required(r)&&progression_free(other,width(r))) choices.push_back(other);
            }
        std::mt19937 rng(2917+r);
        std::shuffle(choices.begin()+1,choices.end(),rng);
        if(choices.size()>size_t(4+r))choices.resize(4+r);
    }
    std::cout<<"tested optimized implementation:"<<std::endl;
    check(sizes,sparse,pools);
    Permutation r{};
    int z=0;for(int i=0;i<5;++i)if(i!=sparse)r[z++]=i;
    std::stable_sort(r.begin(),r.end(),[&](int i,int j){return pools[i].size()<pools[j].size();});
    std::vector<Mask> seeds;
    if(required(sparse))seeds.push_back(required(sparse));
    else for(int i=0;i<width(sparse);++i)for(int j=i+1;j<width(sparse);++j)
        if(i%(sizes[sparse]-1)==j%(sizes[sparse]-1))seeds.push_back(bit(i)|bit(j));
    int trusted=0;
    for(Mask seed:seeds)for(Mask A:pools[r[0]])for(Mask B:pools[r[1]])for(Mask C:pools[r[2]]){
        bool found=false;
        for(Mask D:pools[r[3]]){
            std::array<Mask,5> chosen{};
            chosen[r[0]]=A;chosen[r[1]]=B;chosen[r[2]]=C;chosen[r[3]]=D;
            // Independent coordinate-by-coordinate relation; no precomputed edge or availability tables.
            std::array<bool,118> in{};
            for(int x=1;x<=117;++x)in[x]=chosen[x%5] & bit((x-first(x%5))/5);
            Mask avail=bit(width(sparse))-1;
            for(int a=1;a<=117;++a)for(int d=1;a+4*d<=117;++d)if(d%5){
                int count=0,missing=-1;
                for(int i=0;i<5;++i){int x=a+i*d;if(in[x])++count;if(x%5==sparse)missing=x;}
                if(count==4)avail&=~bit((missing-first(sparse))/5);
            }
            if((avail&seed)!=seed)continue;
            for(Mask s=avail;s;s=(s-1)&avail)if(std::popcount(s)==sizes[sparse]&&(s&seed)==seed){
                bool ok=true;
                for(int d=1;4*d<width(sparse);++d)for(int a=0;a+4*d<width(sparse);++a){
                    bool all=true;for(int i=0;i<5;++i)all&=bool(s&bit(a+i*d));
                    if(all)ok=false;
                }
                if(ok){found=true;break;}
            }
            if(found)break;
        }
        if(found)++trusted;
    }
    std::cout<<"independent count "<<trusted<<std::endl;
    return argc==3?0:2;
}
