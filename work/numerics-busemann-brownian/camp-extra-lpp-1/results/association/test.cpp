// Finite periodic integer queue with common phases, numerical only.
#include <algorithm>
#include <array>
#include <vector>
#include <cstdint>
#include <cmath>
#include <cstdio>
#include <cstdlib>
using namespace std;
uint64_t st=54318;
double random_uniform(){ st^= st<<13; st^=st>>7; st^=st<<17; return (st>>11)*0x1p-53;}
int main(int argc,char**argv) {
 constexpr int L=2048, D=12, H=7;
 constexpr int lag[D]={0,1,2,3,4,6,8,12,16,24,32,64};
 int steps=argc>1?atoi(argv[1]):350000;
 int n[H][L],e[L],eta[L];
 for(int i=0;i<L;i++)for(int h=0;h<H;h++) n[h][i]=((i+1)*(256+96*h)/L - i*(256+96*h)/L);
 double E[L],Q[L]; for(auto& v:E)v=.5;
 double c[H-1][H-1][D]={}, z[D]={},w[D]={}, count=0, prefix[D]={};
 for(int t=0;t<steps;t++){
  for(auto& v:Q)v=random_uniform();
  int minsum=0;
  for(int i=0;i<L;i++){
   double y=E[i]+Q[i]-Q[(i+1)%L]; int m=int(floor(y)); E[i]=y-m; eta[i]=m;
   minsum+=m;
  }
  for(int h=0;h<H;h++){
   int carry=0;
   for(int i=L-1;i>=0;i--) carry=max(0,carry-eta[i]-n[h][i]);
   int c0=carry;
   for(int i=L-1;i>=0;i--) {
    int d=n[h][i]+eta[i]-carry; n[h][i]=max(0,d); carry=max(0,-d);
   }
   if(carry!=c0){fprintf(stderr,"nonstable drift t%d\n",t);return 1;}
  }
  if(t<60000 || t%4) continue;
  count+=L;
  for(int i=0;i<L;i++){
   for(int d=0;d<D;d++){
    int j=(i+lag[d])%L;
    z[d]+=(E[i]+n[3][i]-.765625)*(E[j]+n[3][j]-.765625);
    w[d]+=(n[3][i]-.265625)*(n[3][j]-.265625);
    prefix[d]+=(E[i]+n[5][i]-.859375)*(E[j]+n[1][j]-.671875);
   }
   for(int h=0;h<H-1;h++){
    int x=n[h+1][i]-n[h][i];
    if(x<0){fprintf(stderr,"ordering t%d\n",t);return 1;}
    if(!x)continue;
    for(int k=0;k<H-1;k++) for(int d=0;d<D;d++){
       int j=(i+lag[d])%L;
       c[h][k][d]+=x*(n[k+1][j]-n[k][j]);
    }
   }
  }
 }
 printf("numerical only L=%d count=%.0f\nlag  I         N         outward\n",L,count);
 for(int d=0;d<D;d++)printf("%3d  % .7f  % .7f  % .7f\n",lag[d],z[d]/count,w[d]/count,prefix[d]/count);
 for(int h=0;h<H-1;h++)for(int k=0;k<H-1;k++) {
   printf("%d,%d",h,k);
   for(int d=0;d<D;d++)printf(" %.3f",c[h][k][d]/count/pow(96.0/L,2));
   puts("");
 }
}
