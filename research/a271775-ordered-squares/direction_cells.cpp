// Subdivide the two faces max(a,b)=1, c<=b. On each triangle require
// a *single* signed linear pair of inequalities for each modular state.
// A single matrix can then be used on the whole closed triangle.
#define main sampled_driver
#include "split_rotations.cpp"
#undef main
#include <fstream>
using Tri=std::array<V,3>;
bool works(const R& r,const Tri& tri,int k){
    for(int s:{-1,1})for(int t:{-1,1}){
        bool ok=true;
        for(auto v:tri) if(5*(s*dot(r[0],v)-std::abs(dot(r[1],v)+t*dot(r[2],v)))<231*k){
            ok=false;break;
        }
        if(ok)return true;
    }
    return false;
}
struct Data{
    std::vector<R> mats;
    std::vector<std::vector<int>> states;
    std::vector<std::vector<int>> filters[3];
    std::vector<V> reps[3];
    int total=0,maxdepth=0,swaps=0;
    std::ofstream out{"direction-cells.tsv"};
    void build(){
        mats={R{{V{1,0,0},V{0,1,0},V{0,0,1}}}};
        for(int p:{3,7,11}){
            std::set<R> tmp;
            for(auto l:rotations(p))for(auto r:mats)tmp.insert(mul(l,r));
            mats.assign(tmp.begin(),tmp.end());
        }
        std::ofstream ms{"direction-matrices.tsv"};
        for(auto m:mats){for(auto row:m)for(int x:row)ms<<x<<" ";ms<<"\n";}
        int i=0;
        for(int p:{3,7,11}){
            std::vector<bool> sq(p);
            for(int j=1;j<p;j++)sq[j*j%p]=1;
            std::ofstream f{"direction-mod"+std::to_string(p)+".tsv"};
            for(int a=0;a<=1;a++)for(int b=0;b<(a?p:2);b++)for(int c=0;c<p;c++){
                if(!a&&!b&&c!=1)continue;
                V v{a,b,c};
                if(!sq[(p-dot(v,v)%p)%p])continue;
                std::vector<int> flag(mats.size());
                for(size_t j=0;j<mats.size();j++)
                    flag[j]=dot(mats[j][0],v)%p==0&&dot(mats[j][1],v)%p==0&&dot(mats[j][2],v)%p==0;
                reps[i].push_back(v);filters[i].push_back(flag);
                f<<a<<" "<<b<<" "<<c<<"\n";
            }
            ++i;
        }
        for(auto& x:filters[0])for(auto& y:filters[1])for(auto& z:filters[2]){
            std::vector<int> js;
            for(size_t j=0;j<mats.size();j++)if(x[j]&&y[j]&&z[j])js.push_back(j);
            states.push_back(js);
        }
    }
    bool cell(const Tri& tri,int depth,int face,int code){
        int k=1<<depth;
        std::vector<bool> flags(mats.size());
        for(size_t j=0;j<mats.size();j++)flags[j]=works(mats[j],tri,k);
        bool pass=true;
        for(auto& state:states){
            bool good=false;
            for(int j:state)if(flags[j]){good=true;break;}
            if(!good){pass=false;break;}
        }
        if(pass){
            out<<face<<" "<<depth<<" "<<code;
            for(auto v:tri)for(int x:v)out<<" "<<x;
            out<<"\n";++total;maxdepth=std::max(depth,maxdepth);return true;
        }
        if(depth>=7){std::cerr<<"uncovered at depth 7, face "<<face<<"\n";return false;}
        V mid[3],vertex[3];
        for(int j=0;j<3;j++)for(int i=0;i<3;i++){
            mid[j][i]=tri[(j+1)%3][i]+tri[(j+2)%3][i];vertex[j][i]=2*tri[j][i];
        }
        for(int j=0;j<3;j++)
            if(!cell({vertex[j],mid[(j+2)%3],mid[(j+1)%3]},depth+1,face,code*4+j))return false;
        return cell({mid[0],mid[1],mid[2]},depth+1,face,code*4+3);
    }
};
int main(){
    Data d;d.build();
    std::array<Tri,3> faces{{Tri{V{1,0,0},V{1,1,0},V{1,1,1}},
                            Tri{V{0,1,0},V{1,1,0},V{1,1,1}},
                            Tri{V{0,1,0},V{0,1,1},V{1,1,1}}}};
    for(int i=0;i<3;i++)if(!d.cell(faces[i],0,i,0))return 1;
    std::cout<<"certified closed triangles "<<d.total<<" max depth "<<d.maxdepth
             <<" modular states "<<d.states.size()<<" matrices "<<d.mats.size()<<"\n";
}
