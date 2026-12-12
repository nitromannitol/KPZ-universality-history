#include <array>
#include <cstdio>
#include <random>
#include <algorithm>
#include <cstdlib>
#include <memory>
#include <vector>
#include <cmath>
using namespace std;
constexpr int X=11,L=12;
int main(int argc, char**argv) {
 const int n=atoi(argv[1]), steps=atoi(argv[2]);
 double del=atof(argv[3]);
 mt19937_64 rng(7782931);
 auto unif=[&](){return (rng()>>11)*0x1p-53;};
 array<vector<double>,X> z,j;
 vector<double> w(n),r(n);
 for(int k=0;k<X;k++){z[k].resize(n,(k-X/2)*del);j[k].resize(n);}
 double JL[X]={}, corr[X][L]={},corr2[X][L]={};
 int count=0;
 for(int t=-steps/4;t<steps;t++){
    for(int i=0;i<n;i++)w[i]=unif();
    if(t>=0&&t%5==0) {
      ++count;
      for(int k=0;k<X;k++){
        for(int i=0;i<n;i++) {double a=z[k][i];j[k][i]=.5+max(0.,a)+pow(max(0.,1-abs(a)),3)/6.;JL[k]+=j[k][i];}
      }
      auto cov=[&](vector<double>&a,vector<double>&b,int l){
        double s=0;
        for(int i=0;i<n-l;i++) s+=a[i]*b[i+l];
        for(int i=n-l;i<n;i++)s+=a[i]*b[i+l-n];
        return s;
      };
      for(int k=0;k<X;k++)for(int l=0;l<L;l++){
        corr[k][l]+=cov(j[k],z[X/2],l);
        corr2[k][l]+=cov(j[k],j[X/2],l);
      }
    }
    for(int k=0;k<X;k++){
      for(int i=0;i<n;i++)r[i]=max(w[i],z[k][i]+w[(i+1)%n]);
      for(int i=0;i<n;i++)z[k][i]+=r[(i+1)%n]-r[i];
    }
 }
 double wgt=1./n/count;
 for(int k=0;k<X;k++){
   printf("%+.3g r=%.5g: ",del*(k-X/2),JL[k]*wgt);
   for(int l=0;l<L;l++) printf("%+.5f ",corr[k][l]*wgt);
   puts("");
 }
 for(int k=0;k<X;k++){
   printf("%+.3g r=%.5g: ",del*(k-X/2),JL[k]*wgt);
   for(int l=0;l<L;l++) printf("%+.5f ",(corr2[k][l]-JL[k]*JL[X/2]*wgt)*wgt);
   puts("");
 }
}
