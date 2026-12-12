/* S2, stationary columns of a finite tandem with fixed input and leftward time increasing.
   Uses cyclic queue update and SplitMix64 as in split.c. */
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
enum {L=1<<19,H=128};
static uint64_t state;
static inline double rnd(void) {
  uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
  z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
  z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
  return ((z^(z>>31))>>12)*0x1.0p-52;
}
static double gap[L], noise[L], z[8][L], c[L+257];
static void step(int k,double a){
  double tot=0,j=0;
  for (int i=0;i<L;i++) {
    double w=noise[i]=rnd(), r=j-gap[i];
    tot+=w;
    j=w+(r>0?r:0);
  }
  assert(tot<L*a);
  double b=j;
  for (int i=0;i<L;i++){
    double r=j-gap[i],w=noise[i];
    gap[i]=w+(r>0?0:-r);
    z[k%8][i]=j=w+(r>0?r:0);
  }
  assert(fabs(j-b)<1e-8);
}
static void measure(double a,unsigned long long seed,int h){
  for (int i=0;i<L+256;i++)
    c[i+1]=c[i]+gap[i%L]-a;
  assert(fabs(c[L])<1e-4);
  for(int k=0;k<8;k++){
    double cov=0,p=0,q=0,r=0;
    if(k>=h)break;
    for(int i=0;i<L;i++){
      double y=z[(h-k)%8][i],x=gap[i]-a;
      cov+=x*y;
      p+=x*(y>.2);
      q+=x*(y>.8);
      r+=x*(y>1.5);
    }
    printf("y %.2f %llu %d %d %.10g %.10g %.10g %.10g\n",a,seed,h,k,cov/L,p/L,q/L,r/L);
  }
  for(int n=1;n<=128;n=n<9?n+1:(n<16?16:n*2)){
    double cov=0,q=0,adj=0,v=0;
    for(int i=0;i<L;i++){
      double x=gap[i]-a,y=c[i+n]-c[i];
      cov+=x*(gap[(i+n)%L]-a);
      q+=x*(c[i+1+n]-c[i+1]);
      adj+=y*(c[i+2*n]-c[i+n]);
      v+=y*y;
    }
    printf("x %.2f %llu %d %d %.10g %.10g %.10g %.10g\n",a,seed,h,n,cov/L,q/L,adj/L,v/(L*n));
  }
}
int main(int argc,char**argv){
  assert(argc==3);
  double a=strtod(argv[1],0);
  unsigned long long seed=state=strtoull(argv[2],0,10);
  for(int i=0;i<L;i++)gap[i]=a;
  for(int k=1;k<=H;k++){
    step(k,a);
    if(!(k&(k-1)))measure(a,seed,k);
  }
}
