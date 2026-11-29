#include <algorithm>
#include <array>
#include <chrono>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
int main(int argc,char **argv){
 int n=stoi(argv[1]), target=stoi(argv[2]), seconds=stoi(argv[3]);
 mt19937 rng(n*131+target+(argc>4?stoi(argv[4]):0));
 vector<array<int,5>> edges;
 vector<vector<int>> incident(n+1);
 for(int d=1;4*d<n;++d)for(int a=1;a+4*d<=n;++a){
  array<int,5> e;
  for(int j=0;j<5;++j){ e[j]=a+j*d; incident[e[j]].push_back(edges.size()); }
  edges.push_back(e);
 }
 vector<int> selected(n+1),hits(edges.size()),loss(n+1),tabu(n+1);
 int conflicts=0;
 auto flip=[&](int x){
  int delta=selected[x]?-1:1;
  for(int i:incident[x]){
   for(int u:edges[i]) if(hits[i]-selected[u]==4)--loss[u];
   conflicts-=hits[i]==5;
   hits[i]+=delta;
   conflicts+=hits[i]==5;
   for(int u:edges[i]) if(hits[i]-selected[u]-(u==x?delta:0)==4)++loss[u];
  }
  selected[x]^=1;
 };
 vector<int> seed;
 ifstream in("witness116.txt");
 for(int x;in>>x;)seed.push_back(x);
 auto start=chrono::steady_clock::now();
 for(int restart=0;chrono::steady_clock::now()-start<chrono::seconds(seconds);++restart){
  fill(selected.begin(),selected.end(),0);fill(hits.begin(),hits.end(),0);fill(loss.begin(),loss.end(),0);fill(tabu.begin(),tabu.end(),0);conflicts=0;
  vector<int> origin;
  vector<string> files={"local118-69.txt","local119-69.txt","local120-70.txt","witness116.txt"};
  ifstream base(files[rng()%files.size()]);for(int x;base>>x;)origin.push_back(x);
  int span=*max_element(origin.begin(),origin.end());
  int shift=(n>=span?1:-1)*int(rng()%(abs(n-span)+1));
  bool refl=rng()%2;
  for(int x:origin){int y=(refl?span+1-x:x)+shift;if(y>=1&&y<=n)flip(y);}
  if(n-(target-67)==115)for(int x=1;x<=n;x++)if((x<=target-67 || x>115)&&!selected[x])flip(x);
  while(count(selected.begin(),selected.end(),1)>target){int x=1+rng()%n;if(selected[x]&&x>target-67&&x<=115)flip(x);}
  while(count(selected.begin(),selected.end(),1)<target){int x=1+rng()%n;if(!selected[x])flip(x);}
  for(int it=1;it<1800;it++){
   if(conflicts==0){
    cout<<n<<" "<<target<<" found at restart "<<restart<<" it "<<it<<endl;
    ofstream out("local"+to_string(n)+"-"+to_string(target)+".txt"); for(int x=1;x<=n;x++)if(selected[x])out<<x<<' ';out<<endl;return 0;
   }
   vector<int> cand;
   int best=-100000;
   for(int x=1;x<=n;++x)if(selected[x] && tabu[x]<=it && !(n-(target-67)==115 && (x<=target-67 || x>115))){
    int score=loss[x];
    if(score>best){best=score;cand.clear();}
    if(score==best)cand.push_back(x);
   }
   if(cand.empty())break;
   int x=cand[rng()%cand.size()];flip(x);tabu[x]=it+3+rng()%7;
   cand.clear();best=-100000;
   for(int y=1;y<=n;++y)if(!selected[y] && tabu[y]<=it){
    int score=-loss[y];
    if(score>best){best=score;cand.clear();}
    if(score==best)cand.push_back(y);
   }
   if(cand.empty())break;
   int y=cand[rng()%cand.size()];flip(y);tabu[y]=it+2+rng()%6;
  }
 }
 cout<<n<<" "<<target<<" timed search ended"<<endl;
}
