#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>

using word=std::uint64_t;
unsigned ds(word x) {
    unsigned s=0;
    for (;x;x/=10) s+=x%10;
    return s;
}

int main() {
    std::array<word,18> pow10{1};
    for (unsigned j=1;j<pow10.size();++j) pow10[j]=10*pow10[j-1];
    unsigned triples=0;
    for (int c=0;c<18;++c) for (int b=0;b<=c;++b) for (int a=0;a<=b;++a) {
        std::array<int,3> exp{c,b,a};
        word y=pow10[a]+pow10[b]+pow10[c], prefix=0;
        std::vector<word> direct, chart;
        for (word d=1;d<=9u*(c+1) && d<=y;++d)
            if (ds(y-d)==d) direct.push_back(y-d);
        for (int i=0;i<3;++i) {
            word w=pow10[exp[i]], rest=y-prefix-w;
            if (rest+1<=i+9u*exp[i]) {
                word goal=i+9u*exp[i]-rest-1;
                for (word v=0;v<=goal && v<w;++v)
                    if(v+ds(v)==goal) chart.push_back(prefix+w-1-v);
            }
            prefix+=w;
        }
        std::sort(direct.begin(),direct.end());
        std::sort(chart.begin(),chart.end());
        if (direct!=chart) return 1;
        ++triples;
    }
    std::cout << triples << " triples verified exactly including repeated positions.\n";
    for (unsigned B : {1000,10000,100000,1000000}) {
        std::vector<bool> seen(B+100,false);
        unsigned images=0;
        for (unsigned v=0;v<B;++v) if(!seen[v+ds(v)]) {
            ++images; seen[v+ds(v)]=true;
        }
        std::cout << "B="<<B<<" distinct="<<images<<" unavailable at least "<<B-images<<"/"<<B<<"\n";
    }
}
