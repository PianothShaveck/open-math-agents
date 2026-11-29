#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;using Big=unsigned __int128;
array<U,17> power10{};
struct Word{array<unsigned char,16> dig{};int size=0; // MS digit first, pad retained
 U value()const{U v=0;for(int j=0;j<size;j++)v=10*v+dig[j];return v;}
 Word suffix(int i)const{Word w;w.size=size-i;copy_n(dig.begin()+i,w.size,w.dig.begin());return w;}
};
struct Upper{Big atOne;U divider;int step;};
struct Proof{
 U multiplier,atOneStart;int cap;
 bool smaller(const Word& w,const Upper& b)const{
  Big scale=power10[w.size];
  return (scale<<b.step)<=Big(multiplier)*b.divider
     && b.atOne*scale+Big(w.value())*b.divider<Big(atOneStart)*b.divider;
 }
 bool timestep(Word w,Upper b)const{
  if(smaller(w,b))return true;
  if(b.step==cap||w.size==0)return false;
  int c=0;for(int j=w.size;j-->0;){int z=w.dig[j]*2+c;w.dig[j]=z%10;c=z/10;}
  b.atOne=2*b.atOne+c*b.divider;b.step++;
  return strip(w,b);
 }
 bool strip(Word w,Upper b)const{
  if(smaller(w,b))return true;
  Word v;bool firstSolo=false;
  for(int j=0;j<w.size;){int k=j+1;while(k<w.size&&w.dig[k]==w.dig[j])++k;
   if(k==j+1){v.dig[v.size++]=w.dig[j];if(j==0)firstSolo=true;}j=k;}
  if(v.size<w.size){
   if(!strip(v,b))return false;
   if(firstSolo){b.divider*=10;return strip(v.suffix(1),b);}
   return true;
  }
  for(int j=0;j<=v.size;j++){
   Word z=v.suffix(j);if(!timestep(z,b))return false;
   if(j<v.size)b.divider*=10;
  }return true;
 }
};
int direct(U n){
 if(n<=100)return 0;Big v=n;
 for(int t=1;t<2000;t++){
  if(v>~Big(0)/2)throw runtime_error("overflow");
  Big z=2*v;array<unsigned char,40> a{},out{};int size=0;
  do{a[size++]=z%10;z/=10;}while(z);
  for(;;){int m=0;for(int i=0;i<size;){int j=i+1;while(j<size&&a[j]==a[i])j++;
    if(j==i+1)out[m++]=a[i];i=j;}
   if(m==size)break;size=m;a.swap(out);}
  v=0;for(int i=size;i-->0;)v=10*v+a[i];if(v<n)return t;
 }throw runtime_error("direct failed "+to_string(n));
}
string auditDirectory;
vector<U> readStates(int d){
 if(!d)return {0};ifstream f(auditDirectory+"/suffix-state-"+to_string(d)+".bin",ios::binary|ios::ate);
 if(!f)throw runtime_error("missing frontier");
 auto bytes=f.tellg();if(bytes%8)throw runtime_error("partial state");
 vector<U> out(bytes/8);f.seekg(0);if(!f.read((char*)out.data(),bytes))throw runtime_error("read");return out;
}
int main(int argc,char**argv){
 auditDirectory=argc>1?argv[1]:".";
 power10[0]=1;for(int i=1;i<=16;i++)power10[i]=power10[i-1]*10;
 for(int d=1;d<=15;d++){
  auto prev=readStates(d-1);auto next=d==15?vector<U>{}:readStates(d);size_t row=0;
  U universal=0,concrete=0;int longest=0;
  for(U p:prev)for(int lead=0;lead<=9;lead++){
   if(d>1&&int(p>>(4*(d-2)))==lead)continue;
   U b=p|(U(lead)<<(4*(d-1)));Word w;w.size=d;
   for(int j=0;j<d;j++)w.dig[d-1-j]=(b>>(4*j))&15;
   U v=w.value();if(lead){longest=max(longest,direct(v));concrete++;}
   if(d==15)continue;
   if(row<next.size()&&next[row]==b){row++;continue;}
   Proof proof{power10[d],power10[d]+v,4*d};
   if(!proof.timestep(w,{1,1,0}))throw runtime_error("bad certificate at "+to_string(d)+","+to_string(v));
   universal++;
  }
  if(row!=next.size())throw runtime_error("frontier was not covered");
  cout<<d<<" verified universal "<<universal<<" direct "<<concrete<<" max "<<longest<<endl;
 }
}