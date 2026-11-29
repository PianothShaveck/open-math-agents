#include <algorithm>
#include <array>
#include <chrono>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
int main(int argc,char**argv){
 int n=stoi(argv[1]), k=stoi(argv[2]), secs=stoi(argv[3]), run=stoi(argv[4]);
 mt19937 rng(run);
 vector<array<int,5>> edges;
 vector<vector<int>> incident(n+1);
 for(int d=1;4*d<n;d++)for(int a=1;a+4*d<=n;a++){
  array<int,5> e;
  for(int j=0;j<5;j++){e[j]=a+j*d;incident[e[j]].push_back(edges.size());}
  edges.push_back(e);
 }
 vector<int> on(n+1),weight(edges.size(),1),hits(edges.size()),score(n+1),tabu(n+1);
 int bad=0;
 auto flip=[&](int x){
  int delta=on[x]?-1:1;
  for(int j:incident[x]){
   int h=hits[j],w=weight[j];
   if(h>=4)for(int u:edges[j])if(h-on[u]==4)score[u]-=w;
   bad-=h==5;
   h=hits[j]+=delta;
   bad+=h==5;
   if(h>=4)for(int u:edges[j])if(h-on[u]-(u==x?delta:0)==4)score[u]+=w;
  }
  on[x]^=1;
 };
 vector<vector<int>> seeds;
 ifstream file("seeds.txt");
 int countSites;
 while(file>>countSites){vector<int> S(countSites);for(int& v:S)file>>v;seeds.push_back(S);}
 auto start=chrono::steady_clock::now();
 auto forced=[&](int x){return (k-67==n-115 && (x<=n-115 || x>115));};
 for(int restart=0;chrono::steady_clock::now()-start<chrono::seconds(secs);restart++){
  fill(on.begin(),on.end(),0);fill(tabu.begin(),tabu.end(),0);fill(score.begin(),score.end(),0);
  fill(hits.begin(),hits.end(),0);fill(weight.begin(),weight.end(),1);bad=0;
  auto &base=seeds[rng()%seeds.size()];
  int span=base.back();
  int shift=(n>=span?1:-1)*int(rng()%(abs(n-span)+1));
  bool reflect=rng()%2;
  for(int x:base){int y=(reflect?span+1-x:x)+shift;if(y>=1&&y<=n)flip(y);}
  for(int x=1;x<=n;x++)if(forced(x)&&!on[x])flip(x);
  while(count(on.begin(),on.end(),1)>k){int i=1+rng()%n;if(on[i]&&!forced(i))flip(i);}
  while(count(on.begin(),on.end(),1)<k){int i=1+rng()%n;if(!on[i])flip(i);}
  for(int it=1;it<=22000;++it){
   if(!bad){
    ofstream out("breakout-"+to_string(n)+"-"+to_string(k)+"-"+to_string(run)+".txt");
    for(int i=1;i<=n;i++)if(on[i])out<<i<<' ';out<<endl;
    cout<<n<<' '<<k<<" verified in search "<<run<<" restart "<<restart<<" step "<<it<<endl;return 0;
   }
   if(it%45==0)for(int j=0;j<(int)edges.size();++j)if(hits[j]==5){
    ++weight[j];for(int x:edges[j])++score[x];
   }
   int a=0, ma=-100000,ntie=0;
   for(int i=1;i<=n;i++)if(on[i]&&!forced(i)&&tabu[i]<=it){
    int v=score[i];
    if(v>ma){ma=v;a=i;ntie=1;}else if(v==ma && rng()%++ntie==0)a=i;
   }
   if(!a)break;flip(a);tabu[a]=it+2+rng()%6;
   int b=0,mb=100000;ntie=0;
   for(int i=1;i<=n;i++)if(!on[i]&&tabu[i]<=it){
    int v=score[i];
    if(v<mb){mb=v;b=i;ntie=1;}else if(v==mb && rng()%++ntie==0)b=i;
   }
   if(!b)break;flip(b);tabu[b]=it+2+rng()%5;
  }
 }
 cout<<"finished without a witness "<<n<<' '<<k<<' '<<run<<endl;
}
