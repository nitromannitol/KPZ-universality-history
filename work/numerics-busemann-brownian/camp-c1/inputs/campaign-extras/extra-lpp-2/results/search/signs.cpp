// Exploratory simulation on a ring.  No error bars or infinite-volume inference.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;
int main(int argc, char** argv) {
  if(argc<4) return 1;
  const double p=atof(argv[1]), q=atof(argv[2]);
  const int T=atoi(argv[3]), N=2048;
  mt19937_64 rng(9);
  uniform_real_distribution<double> unif;
  vector<int> H(N), V(N), D(N);
  const int k=10;
  vector<vector<int>> recent(256,vector<int>(N)),recentV=recent;
  const int shifts[]={0,1,2,3,4,8,16,32,64,128};
  double means[4]={}, prod[4][k]={};
  const int m=6;
  long long hist[3][m][m]={}, R=0;
  for(int t=0;t<T;t++){
    for(int j=0;j<N;j++) {
      double u=unif(rng);
      int w=0;
      if (u<p) {
        w=1;
        while (q>0 && unif(rng)<q) w++;
      }
      H[j]=w+max(D[j],0);
      V[j]=w+max(-D[j],0);
    }
    for(int j=0;j<N;j++) D[j]=H[j]-V[(j+1)%N];
    // D_j corresponds to the pair of vertices j,j+1 on the new level.
    recent[t%256]=H; recentV[t%256]=V;
    if(t>=max(T/4,256) && t%2==0) {
      R+=N;
      for(int j=0;j<N;j++){
        means[0]+=H[j]; means[1]+=V[j]; means[2]+=D[j];
        for(int l=0;l<k;l++) {
          int i=(j+shifts[l])%N;
          prod[0][l]+=H[j]*recent[(t-shifts[l])%256][i]; prod[1][l]+=V[j]*recent[(t-shifts[l])%256][i];
          prod[2][l]+=D[j]*D[i]; prod[3][l]+=H[j]*recentV[(t-shifts[l])%256][i];
        }
        hist[0][min(H[j],m-1)][min(recent[(t-1)%256][(j+1)%N],m-1)]++;
        hist[1][min(H[j],m-1)][min(V[j],m-1)]++;
        hist[2][clamp(D[j]+3,0,m-1)][clamp(D[(j+1)%N]+3,0,m-1)]++;
      }
    }
  }
  for(auto& x: means) x/=R;
  printf("p=%.6g q=%.6g meanH %.6g meanV %.6g\n",p,q,means[0],means[1]);
  for(int t=0;t<4;t++) {
    printf("cov %d",t);
    for(int l=0;l<k;l++) printf(" %.5g",prod[t][l]/R-(t==3?means[0]*means[1]:means[t]*means[t]));
    puts("");
  }
  for(int t=0;t<3;t++){
    printf("threshold %d (in units of 1/1000)\n",t);
    for(int i=1;i<m;i++) {
      for(int j=1;j<m;j++) {
        double x=0,y=0,z=0;
        for(int a=0;a<m;a++) for(int b=0;b<m;b++) {
          if(a>=i) x+=hist[t][a][b];
          if(b>=j) y+=hist[t][a][b];
          if(a>=i&&b>=j) z+=hist[t][a][b];
        }
        printf("%9.4f ",1000*(z/R-(x/R)*(y/R)));
      }
      puts("");
    }
  }
}
