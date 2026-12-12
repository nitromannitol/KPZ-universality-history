#include <iostream>
#include <iomanip>
#include <vector>
#include <random>
#include <algorithm>
int main(){
 std::mt19937 rng(214);
 constexpr int N=6000;
 std::vector<double> totals(N+2,0.);
 constexpr int A=5;
 for(int a=0;a<A;a++){
 std::vector<double> t(N+2,0.);
 for(int n=1;n<=N;n++) for(int i=n+1;i>=1;i--)
  t[i]=std::max(t[i],t[i-1])+rng()*(1.0/4294967296.0);
 for (int i=1;i<=N+1;i++) totals[i]+=t[i]/N;
 }
 for(int i=0;i<=N/2;i+=N/100){
  double p=(double)i/N;
  std::cout<<p<<" "<<totals[i+1]/A<<" "<<totals[i+1]/A+(p-.5)*(p-.5)<<"\n";
 }
}
