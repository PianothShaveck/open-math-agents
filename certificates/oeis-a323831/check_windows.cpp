
#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
struct Potential{
 int root[10];bool front;vector<array<int,9>> entries;vector<int> low;long leaves=0;
 Potential(bool h,string file):front(h),entries(256),low(256){
  ifstream f(file);for(auto& i:root)if(!(f>>i))throw runtime_error("missing root");
  for(int j=0;j<256;j++)low[j]=1-j;
  array<int,9> row;while(f>>row[0]){for(int j=1;j<9;j++)if(!(f>>row[j]))throw runtime_error("short table");int v=1000;for(int c:row){if(c<0||c>=int(low.size()))throw runtime_error("invalid link");v=min(v,low[c]);}entries.push_back(row);low.push_back(v);}
 }
 int query(string s)const{
  if(front){size_t pos=s.find_first_not_of('0');if(pos==string::npos)s.clear();else s.erase(0,pos);}
  if(s.empty()){int v=1000;for(int i=front;i<10;i++)v=min(v,low.at(root[i]));return v;}
  int prev=s[0]-'0';int node=root[prev];
  for(int i=1;i<int(s.size())&&node>=256;i++){int digit=s[i]-'0';if(digit==prev)throw runtime_error("unstable output");node=entries.at(node)[digit-(digit>prev)];prev=digit;}
  return low.at(node);
 }
 bool verifyStableOutputs(string w,int input,int depth)const{
  for(;;){int len=w.size();if(front){auto z=w.find_first_not_of('0');len=z==string::npos?0:len-int(z);}
   if(input>(front?25:6)*(depth-len)-(front?-4:1)+query(w))return false;
   if(w.empty())return true;w.pop_back();
  }
 }
 bool checkPass(const string& s,int input,int d)const{
  string kept;for(int i=0;i<int(s.size());i++)if((i==0||s[i]!=s[i-1])&&(i+1==s.size()||s[i]!=s[i+1]))kept+=s[i];
  if(kept==s)return verifyStableOutputs(kept,input,d);
  if(!checkPass(kept,input,d))return false;
  if(s.size()>=2&&s.back()!=s[s.size()-2]){kept.pop_back();return checkPass(kept,input,d);}return true;
 }
 bool test(const string& word,int label)const{
  for(int c=0;c<=int(front);c++){
   string doubled=word;int carry=c;for(int t=0;t<int(word.size());t++){int j=front?word.size()-1-t:t;
    int z=2*(word[j]-'0')+carry;doubled[j]=char('0'+z%10);carry=z/10;}
   if(front&&carry)doubled.insert(doubled.begin(),'1');
   if(!checkPass(doubled,low.at(label),word.size()))return false;
  }return true;
 }
 void walk(string& w,int id){
  if(id<256&&test(w,id)){leaves++;return;}
  if(w.size()==8)throw runtime_error("unverified cylinder "+w);
  int prev=w.back()-'0';for(int i=0;i<10;i++)if(i!=prev){w.push_back('0'+i);walk(w,id<256?id:entries.at(id)[i-(i>prev)]);w.pop_back();}
 }
 void verify(){for(int i=front;i<10;i++){string s(1,'0'+i);walk(s,root[i]);}cout<<(front?"head":"tail")<<" certificate accepted on "<<leaves<<" disjoint input cylinders"<<endl;}
};
int main(int argc,char**argv){if(argc!=3)throw runtime_error("expected head and tail table paths");Potential h(true,argv[1]);h.verify();Potential t(false,argv[2]);t.verify();return 0;}
