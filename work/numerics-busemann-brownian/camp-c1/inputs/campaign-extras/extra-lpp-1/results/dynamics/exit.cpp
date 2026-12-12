#include <cstdio>
#include <cmath>
#include <vector>
#include <random>
using namespace std;
int main(){
  mt19937_64 rnd(17); uniform_real_distribution<> U(0,1);
  const int H=4,R=300000;
  for(int iter=0;iter<2;iter++){
    double z[H+1]={0}; int K[H+1][H+1]={0};
    z[1]=-.673; z[2]=-.272; z[3]=z[4]=.724;
    for(int r=0;r<R;r++){
      double h[H+1]; int j[H+1];
      for(int i=0;i<=H;i++){h[i]=z[i]+U(rnd); j[i]=i;}
      K[0][0]++;
      for(int b=1;b<=H;b++){
        for(int i=0;i<=H-b;i++){if(h[i+1]>h[i]){h[i]=h[i+1];j[i]=j[i+1];} h[i]+=U(rnd);}
        K[b][j[0]]++;
      }
    }
    for(int b=2;b<=H;b++) for(int i=1;i<b;i++) {
      double l=K[b][i-1]+.5, u=K[b][i]+.5, k=K[b-1][i-1]+.5, v=K[b-1][i]+.5;
      double stat=log(l*v/u/k)/sqrt(1/l+1/u+1/k+1/v);
      if(stat>6){
        for(int p=0;p<=H;p++) printf(" %+6.3f",z[p]); printf("\n");
        for(int t=1;t<=H;t++){for(int p=0;p<=t;p++) printf(" %6d",K[t][p]); printf("\n");}
        printf("stat %.2f at b=%d i=%d\n",stat,b,i); return 0;
      }
    }
  }
}
