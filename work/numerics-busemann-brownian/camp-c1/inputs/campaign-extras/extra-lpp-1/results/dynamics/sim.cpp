#include <cstdio>
#include <vector>
#include <random>
#include <algorithm>
#include <cmath>
using namespace std;

int main(int argc, char **argv){
  int n=atoi(argv[1]), steps=atoi(argv[2]);
  double rho=atof(argv[3]);
  mt19937_64 rng(732183);
  auto unif=[&](){return (rng()>>11)*0x1p-53;};
  vector<double> z(n,rho), w(n),r(n),g(n),p(n),D(n),A(n);
  constexpr int X=6, L=32;
  vector<vector<double>> pairs(X*X,vector<double>(L));
  vector<double*> vars{z.data(),g.data(),p.data(),D.data(),A.data(),r.data()};
  vector<double> means(X);
  for(int s=-steps/2;s<steps;s++){
    for(int i=0;i<n;i++)w[i]=unif();
    for(int i=0;i<n;i++){
      D[i]=z[i]+w[(i+1)%n]-w[i]; A[i]=max(D[i],0.);
      r[i]=A[i]+w[i];
      g[i]=0.5*abs(z[i])+pow(max(1-abs(z[i]),0.),3)/6.;
      p[i]=(z[i]>=0?1.:-1.)*(1-pow(max(1-abs(z[i]),0.),2))/2.;
    }
    if(s>=0 && s%5==0){
      for(int j=0;j<X;j++) for(int i=0;i<n;i++) means[j]+=vars[j][i];
      for(int j=0;j<X;j++) for(int k=j;k<X;k++) for(int l=0;l<L;l++){
        double val=0.;
        for(int i=0;i<n-l;i++) val+=vars[j][i]*vars[k][i+l];
        for(int i=n-l;i<n;i++) val+=vars[j][i]*vars[k][i+l-n];
        pairs[j*X+k][l]+=val;
      }
    }
    for(int i=0;i<n;i++) z[i]+=r[(i+1)%n]-r[i];
  }
  double norm=5./n/steps;
  for(double &m:means)m*=norm;
  const char *names="zgpDAr";
  for(int j=0;j<X;j++) printf("%c:%.6g ",names[j],means[j]);puts("");
  for(int j=0;j<X;j++) for(int k=j;k<X;k++){
    printf("%c%c",names[j],names[k]);
    for(int l=0;l<L;l++) printf(" %+.4g",pairs[j*X+k][l]*norm-means[j]*means[k]); puts("");
  }
}
