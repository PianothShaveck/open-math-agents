#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <set>
using Matrix = std::array<int,9>;

// Each matrix is quaternion conjugation, with scale p.
std::set<Matrix> rotations(int p) {
    std::set<Matrix> out;
    int radius=0;
    while ((radius+1)*(radius+1)<=p) ++radius;
    for (int a=0;a<=radius;++a) for(int b=-radius;b<=radius;++b)
    for(int c=-radius;c<=radius;++c) for(int d=-radius;d<=radius;++d) {
        if(a*a+b*b+c*c+d*d!=p) continue;
        out.insert({p-2*(c*c+d*d),2*(b*c-a*d),2*(b*d+a*c),
                    2*(b*c+a*d),p-2*(b*b+d*d),2*(c*d-a*b),
                    2*(b*d-a*c),2*(c*d+a*b),p-2*(b*b+c*c)});
    }
    out.insert({p,0,0,0,p,0,0,0,p});
    return out;
}

int main(int argc,char** argv) {
    if(argc!=3) return 1;
    int p=std::atoi(argv[1]), k=std::atoi(argv[2]);
    if(p<3 || p>200 || p%2==0 || k<1 || k>500) return 1;
    auto matrices=rotations(p);
    int minimum=3*p*k;
    for(int a=0;a<=k;++a) for(int b=0;b<=k;++b) {
        if(std::max(a,b)!=k) continue;
        for(int c=0;c<=b;++c) {
            int best=-3*p*k;
            for(const auto& m : matrices) {
                auto coord=[&](int j){return std::abs(m[j]*a+m[j+1]*b+m[j+2]*c);};
                best=std::max(best,coord(0)-std::abs(coord(3)-coord(6)));
            }
            minimum=std::min(minimum,best);
        }
    }
    // Round k*(A,B,C)/max(A,B) to nearest integer coordinates.
    // Each output row changes by <= sqrt(3)*p/2; margin by < 3*p.
    std::cout<<p<<" "<<k<<" "<<matrices.size()<<" "<<minimum<<" "<<minimum-3*p<<"\n";
}
