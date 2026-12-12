#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <iomanip>
#include <random>
#include <vector>
int main(int argc, char **argv){
  if (argc<5) return 1;
  double p=atof(argv[1]),q=1.-p,r=atof(argv[2]);
  int n=atoi(argv[3]),m=atoi(argv[4]);
  std::mt19937_64 rng(763153);
  std::geometric_distribution<int> service(p), gaps(1-r), work(1-r/q);
  std::bernoulli_distribution positive(r*(1-q)/(q*(1-r)));
  std::vector<int> X(n),F(n);
  for(int &x:X)x=gaps(rng);
  for(int i=1;i<=m;++i) {
    int H=positive(rng)?1+work(rng):0, D=0;
    long long total=0, count=0;
    for(int j=0;j<n;++j){
      int G=service(rng), x=X[j]+H;
      X[j]=std::min(G,x);H=x-X[j];int R=G-X[j];
      int v=F[j]+H,h=D+R;D=std::min(v,h);F[j]=std::min(v+1,h);
      if(j>=n/2){
        total+=F[j];
        count+=(F[j]==0);
      }
    }
    if ((i&(i-1))==0) std::cout<<std::setprecision(8)<<p<<" "<<r<<" "<<i<<" "<<(count*2./n)<<" "<<(total*2./n/i)<<"\n";
  }
}
