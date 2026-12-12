#include <algorithm>
#include <array>
#include <cmath>
#include <iostream>
#include <random>
#include <vector>
int main(){
 std::mt19937_64 mt(1123);
 auto exp=[&](){return -log(1-std::generate_canonical<double,53>(mt));};
 constexpr int H=27,L=116,D=20,N=44000;
 using vec=std::array<double,L+D+1>;
 std::array<std::array<double,D+1>,H+1> sm{},sq{};
 std::array<vec,H> w{};
 for(int it=0;it<N;++it){
  vec a{}; for(int i=1;i<(int)a.size();++i)a[i]=a[i-1]-2*exp();
  for(auto &q:w)for(auto &x:q)x=exp();
  for(int d=0;d<=D;d++){
   vec b{};for(int i=0;i<=L;i++)b[i]=a[i+d];
   std::array<double,H+1> y{}; y[0]=b[0];
   for(int h=1;h<=H;++h){for(int i=L;i>=0;--i)b[i]=w[h-1][i]+(i==L?b[i]:std::max(b[i],b[i+1]));y[h]=b[0];}
   static std::array<double,H+1> y0;if(d==0)y0=y;
   for(int h=0;h<=H;++h){double x=(y0[h]-y[h]-2*d);sm[h][d]+= x/N;sq[h][d]+=x*x/N;}
  }
 }
 for(int h=0;h<=H;h++){std::cout<<h;for(int d:{1,2,5,10,20})std::cout<<" "<<sq[h][d]/(4*d);std::cout<<"\n";}
}
