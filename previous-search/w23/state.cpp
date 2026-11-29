#include <gmpxx.h>
#include <iostream>
int main(){unsigned a,k; while(std::cin>>a>>k){
 mpz_class base=mpz_class(1)<<a, f;mpz_fac_ui(f.get_mpz_t(),k); f>>=mpz_scan1(f.get_mpz_t(),0);
 mpz_class c[32]={1}; for(unsigned j=0;j<k;j++)for(int i=j+1;i>=0;i--) c[i]=(i?c[i-1]:mpz_class(0))-j*c[i];
 for(unsigned i=0;i<k;i++)if(c[i]<0){c[i]+=base;c[i+1]--;}
 mpz_class r=0,v,y;unsigned p=0;
 for(int i=k;i>=0;i--){v=(r<<a)+c[i];mpz_fdiv_qr(y.get_mpz_t(),r.get_mpz_t(),v.get_mpz_t(),f.get_mpz_t());p^=mpz_popcount(y.get_mpz_t())%2;std::cout<<r<<" "<<p<<" ";}
 std::cout<<std::endl;}}
