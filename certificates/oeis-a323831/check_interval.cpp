#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;using U=uint64_t;using W=unsigned __int128;
array<U,17> pow10;
struct Piece{U code, val;int len;};
struct Solver{
 int depth,limit;
 U original;
 bool safe(const Piece& x,int time,U denom,W offset){
  // Higher part h_t <= (2^time * H + offset)/denom for any original H>=1.
  W A=W(1)<<time;
  W leftSlope=A*pow10[x.len],rightSlope=W(pow10[depth])*denom;
  if(leftSlope<=rightSlope && leftSlope+offset*pow10[x.len]+W(x.val)*denom<rightSlope+W(original)*denom)return true;
  if(time>=limit || x.len==0 || A>=rightSlope)return false;
  U y=0, val=0, bits=x.code;int c=0;
  for(int i=0;i<x.len;++i){int z=2*(bits&15)+c;bits>>=4;c=z/10;int digit=z%10;y|=U(digit)<<(4*i);val+=digit*pow10[i];}
  return passes({y,val,x.len},time+1,denom,2*offset+c*denom);
 }
 bool passes(const Piece& x,int time,U denom,W offset){
  Piece out{};int prev=-1;bool lastSingle=false;
  U bits=x.code;
  for(int j=0;j<x.len;j++){
   int c=bits&15;bits>>=4;int next=j+1==x.len?-1:(bits&15);
   lastSingle=c!=prev&&c!=next;
   if(lastSingle){out.code|=U(c)<<(4*out.len);out.val+=U(c)*pow10[out.len++];}prev=c;
  }
  if(out.len<x.len){
   if(!passes(out,time,denom,offset))return false;
   if(lastSingle){pop(out);if(!passes(out,time,denom*10,offset))return false;}
   return true;
  }
  for(;;){
   if(!safe(out,time,denom,offset))return false;
   if(!out.len)return true;
   pop(out);denom*=10;
  }
 }
 static void pop(Piece& v){--v.len;int digit=v.code>>(4*v.len);v.code&=(U(1)<<(4*v.len))-1;v.val-=digit*pow10[v.len];}
};
U numeric(U code,int d){U n=0;for(int i=d-1;i>=0;i--)n=n*10+((code>>(4*i))&15);return n;}
W ordinary(W x){
 W v=2*x;
 unsigned char a[40],b[40];int n=0;
 do{a[n++]=v%10;v/=10;}while(v);
 for(;;){
  int m=0;for(int i=0;i<n;i++)if((i==0 || a[i]!=a[i-1])&&(i+1==n||a[i]!=a[i+1]))b[m++]=a[i]; 
  if(m==n)break;copy_n(b,m,a);n=m;
 }
 W y=0;for(int i=n-1;i>=0;i--)y=10*y+a[i];return y;
}
int settle(U n){
 if(n<=100)return 0;W v=n;
 for(int t=1;t<=2000;t++){
  if(v>~W(0)/2)throw runtime_error("128bit overflow "+to_string(n));
  v=ordinary(v);if(v<n)return t;if(v==n)throw runtime_error("cycle: "+to_string(n));
 }
 throw runtime_error("unresolved orbit "+to_string(n));
}
int main(int argc,char**argv){
 int D=argc>1?atoi(argv[1]):15,begin=argc>2?atoi(argv[2]):1;
 string dir=string(argc>3?argv[3]:".")+"/suffix-state-";pow10[0]=1;for(int i=1;i<=16;i++)pow10[i]=pow10[i-1]*10;
 vector<U> prior{0};
 if(begin>1){string file=dir+to_string(begin-1)+".bin";ifstream f(file,ios::binary|ios::ate);if(!f) return 2;prior.resize(f.tellg()/8);f.seekg(0);f.read((char*)prior.data(),8*prior.size());}
 for(int d=begin;d<=D;d++){
  vector<U> rest;U direct=0,cleared=0,tested=0;int longest=0;
  Solver s{d,4*d,0};
  for(U old:prior){int last=d==1?-1:(old>>(4*(d-2)))&15;U suffix=numeric(old,d-1);
   for(int digit=0;digit<=9;digit++)if(digit!=last){
    U b=old|(U(digit)<<(4*(d-1))),v=suffix+digit*pow10[d-1];
    if(digit){longest=max(longest,settle(v));++direct;}
    if(d==D && D==15)continue;
    s.original=v;tested++;
    if(s.safe({b,v,d},0,1,0))cleared++;else rest.push_back(b);
   }
  }
  cout<<"d "<<d<<" screened "<<tested<<" eliminated "<<cleared<<" remain "<<rest.size()<<" direct "<<direct<<" max-time "<<longest<<endl;
  if(d<15){string path=dir+to_string(d)+".bin";ofstream f(path,ios::binary);f.write((char*)rest.data(),8*rest.size());}
  prior.swap(rest);
 }
}