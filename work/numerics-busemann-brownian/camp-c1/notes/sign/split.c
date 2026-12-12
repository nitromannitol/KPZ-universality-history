/* Paired periodic Lindley queue. The recursion and SplitMix64 uniform draw
   follow checks/ring.c. Array positions increase to the left.
   Usage: ./split mean seed
   Output line columns are documented in read_split.py. */
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
enum {L=8192, burn=32768, pairs=64, tbits=10, nbits=8, Nmax=128};
static double a[2][L], sumj[2][L], noise[L], prefix[2][L+2*Nmax+1], diff[L];
static uint64_t state;
static inline double rnd(void) {
  uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
  z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
  z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
  z^=z>>31;
  return ((z>>12)+0.5)*0x1.0p-52;
}
static void step(int b, double mu) {
  double J=0,tot=0;
  for(int i=0;i<L;i++) {
    double u=noise[i]=rnd();
    tot+=u;
    double z=J-a[b][i];
    J=u+(z>0?z:0);
  }
  assert(tot<mu*L);
  double first=J;
  for(int i=0;i<L;i++) {
    double z=J-a[b][i];
    a[b][i]=noise[i]+(z<0?-z:0);
    J=noise[i]+(z>0?z:0);
    sumj[b][i]+=J;
  }
  assert(fabs(first-J)<1e-7);
}
typedef struct {
  double c,p,v,r,k0,k1,k2;
} obs;
static obs records[tbits][nbits];
static void collect(int q,double mu) {
  for(int b=0;b<2;b++) {
    for(int i=0;i<L+2*Nmax;i++)
      prefix[b][i+1]=prefix[b][i]+(a[b][i%L]-mu);
    assert(fabs(prefix[b][L])<1e-6);
  }
  for(int i=0;i<L;i++) diff[i]=sumj[0][i]-sumj[1][i];
  for(int h=0;h<nbits;h++) {
    obs *rec=&records[q][h];
    int n=1<<h;
    double c=0,p=0,v=0,r=0,k0=0,k1=0,k2=0;
    for(int i=0;i<L;i++) {
      double u=prefix[0][i+n]-prefix[0][i];
      double x=prefix[0][i+2*n]-prefix[0][i+n];
      double y=prefix[1][i+n]-prefix[1][i];
      double z=prefix[1][i+2*n]-prefix[1][i+n];
      c+=u*x+y*z;
      p+=u*z+y*x;
      v+=u*u+y*y;
      r+=2*u*y;
      k0+=diff[i]*diff[i];
      k1+=diff[i]*diff[(i+n)%L];
      k2+=diff[i]*diff[(i+2*n)%L];
    }
    assert(fabs(c-p+k0-2*k1+k2)<1e-6);
    assert(fabs(v-r-2*(k0-k1))<1e-6);
    rec->c+=c;rec->p+=p;rec->v+=v;rec->r+=r;
    rec->k0+=k0;rec->k1+=k1;rec->k2+=k2;
  }
}
int main(int argc,char **argv) {
  assert(argc==3);
  double mu=strtod(argv[1],0);
  state=strtoull(argv[2],0,10);
  double mass=0;
  for(int i=0;i<L;i++) mass+=(a[0][i]=-log(rnd()));
  for(int i=0;i<L;i++) a[0][i]*=L*mu/mass;
  for(int row=0;row<burn;row++) step(0,mu);
  for(int j=0;j<pairs;j++) {
    memcpy(a[1],a[0],sizeof a[0]);
    memset(sumj,0,sizeof sumj);
    for(int q=0,rows=0;q<tbits;q++) {
      while (rows<(1<<q)) {
        step(0,mu);
        step(1,mu);
        rows++;
      }
      collect(q,mu);
    }
  }
  for(int q=0;q<tbits;q++)for(int h=0;h<nbits;h++){
    obs *r=&records[q][h];
    double norm=2.*L*pairs;
    double beta=records[q][nbits-1].v/norm/Nmax*(1<<(2*h))/L;
    printf("%s %s %d %d %.13g %.13g %.13g %.13g %.13g %.13g %.13g %.13g\n",
      argv[1],argv[2],1<<q,1<<h,r->c/norm,r->p/norm,r->v/norm,r->r/norm,
      r->k0/norm,r->k1/norm,r->k2/norm,beta);
  }
}
