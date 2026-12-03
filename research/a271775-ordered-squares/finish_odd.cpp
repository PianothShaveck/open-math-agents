// Exhaust the finite complement of two independently specified constructions.
// The display reports the exact partition. The small-band search is a
// witness finder only: success always requires the four defining checks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using I=std::int64_t;
I fourth(I d){return d*d*d*d;}
int isqrt(I v){
    I x=std::sqrt(static_cast<double>(v));
    while((x+1)*(x+1)<=v)++x;
    while(x*x>v)--x;
    return static_cast<int>(x);
}
bool split(int m,int p){
    for(int s=1;s<p;s++)if((m+s*s)%p==0)return true;
    return false;
}
const int cap=2000000;
std::vector<std::pair<int,int>> pairTable(cap+1,{-1,-1});
bool direct(I n){
    for(int d=0;d<=8;d++){
        I gap=d*d;
        if(gap*gap>n)break;
        int y=(isqrt(2*n-gap*gap)-gap)/2;
        for(;y>=0;y--){
            I x=y+gap,remainder=n-x*x-I(y)*y;
            if(remainder>cap)break;
            if(remainder<0)continue;
            auto [z,w]=pairTable[remainder];
            if(z>=0 && z<=y && z<=w && n==x*x+I(y)*y+I(z)*z+I(w)*w && x-y==d*d)
                return true;
        }
    }
    return false;
}
int main(){
    for(int w=0;I(w)*w<=cap;w++)for(int z=0;z<=w&&I(w)*w+I(z)*z<=cap;z++){
        auto& e=pairTable[w*w+z*z];
        if(e.first<0||z<e.first)e={z,w};
    }
    std::array<int,231> d231{};
    std::array<int,81> d81{};
    int max231=0,max81=0;
    for(int r=0;r<231;r++){
        d231[r]=-1;
        if(r%3==2)continue;
        for(int d=0;d<=57;d++){
            int m=(2*r-fourth(d)%231+231)%231;
            if(split(m,3)&&split(m,7)&&split(m,11)){
                d231[r]=d;max231=std::max(max231,d);break;
            }
        }
        if(d231[r]<0)return 2;
    }
    for(int r=2;r<81;r+=3){
        int d=0;
        while(d<=40&&(fourth(d)-2*r)%81!=0)++d;
        if(d>40)return 3;
        d81[r]=d;max81=std::max(max81,d);
    }
    std::cout<<"largest d for 231 and 81: "<<max231<<" "<<max81<<"\n";
    I total=0,maxDirect=0,maxCut=0;
    // Both constructions ensure a margin >= sqrt(2n-d^4)/(5 sqrt(3)).
    // For r mod 231 or mod 81 this covers every n >= 38*d^4.
    for(int mode=0;mode<2;mode++){
        int modulus=mode?81:231;
        for(int r=0;r<modulus;r++){
            if((r%3==2)!=(mode!=0))continue;
            int d=mode?d81[r]:d231[r];
            I cut=38*fourth(d);maxCut=std::max(maxCut,cut);
            for(I n=(r%2?r:r+modulus);n<cut;n+=2*modulus){
                if(!direct(n)){std::cerr<<"unresolved n="<<n<<std::endl;return 1;}
                ++total;maxDirect=std::max(n,maxDirect);
            }
        }
    }
    std::cout<<"largest construction threshold "<<maxCut<<"\n";
    std::cout<<"verified direct ordered witnesses "<<total<<" max n "<<maxDirect<<"\n";
    std::cout<<"all odd positive n covered\n";
}
