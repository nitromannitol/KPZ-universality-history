/* Build with cc -O3 phases.c -lm -o phases. Feed checks/ring.c warm samples.
   Array storage increases to the left. The vertical fractions q[j] are iid
   across all sites even on the torus in this test by definition of this law. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <assert.h>
enum { n=8192, modes=4, cap=1024, P=1024 };
static double X[modes][n], Q[modes][n], input[2*n], sum[n+2*cap+1];
static uint64_t state;
static inline uint64_t mix(void) {
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return z^(z>>31);
}
static inline double rnd(void) { return ((mix()>>12)+.5)*0x1.0p-52; }
static inline double fract(double z) { return z-floor(z); }
static void iterate(int mode) {
    double *q=Q[mode], *x=X[mode];
    int m[n], l=0, flux=0;
    double y[n], prev=q[n-1];
    for(int i=0;i<n;i++) {
        y[i]=x[i]+q[i]-prev;
        m[i]=(int)floor(y[i]);
        prev=q[i];
        flux+=m[i];
        l=l>m[i]? l-m[i] : 0;
    }
    assert(flux>0);
    int l0=l;
    for(int i=0;i<n;i++) {
        int nl=l>m[i]?l-m[i]:0;
        x[i]=y[i]+nl-l;
        assert(x[i]>=-1e-8);
        l=nl;
    }
    assert(l==l0);
}
static void observe(int trial,int mode,int p) {
    sum[0]=0;
    for(int i=0;i<n+2*cap;i++){
        int j=i%n;
        double z=X[0][j]-X[mode][j];
        if(mode<3)assert(fabs(z-round(z))<1e-8);
        sum[i+1]=sum[i]+z;
    }
    assert(fabs(sum[n])<1e-6);
    for(int b=1;b<=cap;b*=4){
        double v=0,h=0;
        for(int i=0;i<n;i++){
            double u=sum[i+b]-sum[i], w=sum[i+2*b]-sum[i+b];
            v+=u*u; h+=u*w;
        }
        printf("%d %d %d %d %.10g %.10g\n",trial,mode,p,b,v/(2*n),h/(2*n));
    }
}
int main(int argc,char **argv){
    assert(argc==2);state=strtoull(argv[1],NULL,10);
    int trial=0;
    while(fread(input,sizeof(double),2*n,stdin)==2*n){
        for(int k=0;k<modes;k++)for(int i=0;i<n;i++)X[k][i]=input[2*i];
        for(int p=1;p<=P;p++){
            double d=rnd();
            for(int i=0;i<n;i++){
                double q=Q[0][i]=rnd();
                Q[1][i]=fract(q+d); Q[2][i]=fract(q+.5); Q[3][i]=rnd();
            }
            for(int k=0;k<modes;k++)iterate(k);
            if(!(p&(p-1)))for(int k=1;k<modes;k++)observe(trial,k,p);
        }
        trial++;
    }
    return 0;
}
