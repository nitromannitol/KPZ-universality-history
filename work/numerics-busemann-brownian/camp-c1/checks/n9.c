/* From checks/: gcc -O3 -march=native -fopenmp n9.c -lm -o n9
   OMP_NUM_THREADS=3 nice -n 10 ./n9 | sort -n -k1,1 -k2,2 -k3,3 -k4,4 >n9.tsv
   python3 read_n9.py > n9.out
   Index i increases to the left. No extrapolation to the infinite plane. */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <math.h>
#include <assert.h>
#include <omp.h>
static _Thread_local uint64_t state;
#include "n9.rand.h"
#define M 11
static void run(int id,int seed){
  const double mean[]={.8,1.25,1.445,1.65,2.,1.445,1.445};
  int n=id<5?8192:16384,flat=id==6,law=id!=4,samp=256,every=53,burn=32768;
  int lengths[M][2]={{1,1},{2,2},{4,4},{8,8},{16,16},{32,32},{64,64},{128,128},{1,32},{1,128},{8,128}};
  double mu=mean[id],*a=malloc(n*sizeof(double)),*w=malloc(n*sizeof(double)),*p=malloc((2*n+1)*sizeof(double));
  state=UINT64_C(0x9701be03d5d0ad55)^(UINT64_C(0xabf29643dbaa11f1)*(id*100+seed));
  double sum=0,vert=0,reset=0,u[M]={0},v[M]={0},c[M]={0};
  for(int i=0;i<n;i++)sum+=(a[i]=flat?1:-log(rnd()));
  for(int i=0;i<n;i++)a[i]*=mu*n/sum;
  for(int row=0;row<burn+every*samp;row++){
    double j=0,sw=0;
    for(int i=0;i<n;i++){
      sw+=(w[i]=law?rnd():-log(rnd()));
      double q=j-a[i]; j=w[i]+(q>0?q:0);
    }
    assert(sw<mu*n);
    double j0=j,s=0;
    for(int i=0;i<n;i++){
      double q=j-a[i];
      a[i]=w[i]+(q<0?-q:0);
      s+=(j=w[i]+(q>0?q:0));
    }
    assert(fabs(j0-j)<1.e-7);
    if(row<burn || (row-burn)%every!=0)continue;
    vert+=s;
    p[0]=0.;
    double r=0.;
    for(int i=0;i<2*n;i++){
      double h=a[i&(n-1)];
      p[i+1]=p[i]+(h-mu);
      r=(r<0?r:0)+(h-1);
      if(law && mu>1 && i>=n)reset+=(r>0);
    }
    assert(fabs(p[n])<1.e-6);
    for(int k=0;k<M;k++){
      int x=lengths[k][0],y=lengths[k][1];
      double v0=0.,u0=0.,c0=0.;
      for(int i=0;i<n;i++){
        double b=p[i+x]-p[i];
        v0+=b*b;u0+=b*(p[i+x+y]-p[i+x]);
        c0+=b*(p[i+n/2+y]-p[i+n/2]);
      }
      v[k]+=v0;u[k]+=u0;c[k]+=c0;
    }
  }
  double l=1./((double)n*samp);
  for(int k=0;k<M;k++){
    printf("%d\t%d\t%d\t%d\t%.10g\t%.10g\t%.10g\t%.10g\t%.10g\n",id,seed,lengths[k][0],lengths[k][1],l*vert,l*reset,l*v[k],l*u[k],l*c[k]);
  }
  free(a);free(w);free(p);
}
int main(void){
#pragma omp parallel for schedule(dynamic)
  for(int j=0;j<56;j++)run(j%7,j/7);
}
