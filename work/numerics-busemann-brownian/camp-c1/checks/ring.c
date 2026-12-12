/* A periodic single-server queue. Outputs pairs (horizontal gap, vertical sojourn).
   Usage: ring law N mean burn every samples seed
   law 0 exp, 1 uniform, 2 Bernoulli(.05), 3 Bernoulli(.05) + .1 U,
       4 Bernoulli(.05) min(exp,10), 5 U^8, 6 Bernoulli(.5)
   The total horizontal mass is fixed. No inference to planar stationarity is built in. */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <math.h>
#include <assert.h>
static uint64_t state;
static inline uint64_t mix(void) {
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return z^(z>>31);
}
static inline double rnd(void) {return ((mix()>>12)+0.5)*0x1.0p-52;}
static double service(int law) {
    double u=rnd();
    switch(law) {
        case 0: return -log(u);
        case 1: return u;
        case 2: return u<.05;
        case 3: return (u<.05)+.1*rnd();
        case 4: return u<.05? fmin(-log(rnd()),10.):0.;
        case 5: u*=u;u*=u;return u*u;
        case 6: return u<.5;
        default: abort();
    }
}
int main(int argc, char **argv) {
    assert(argc==8);
    int law=atoi(argv[1]),n=atoi(argv[2]),burn=atoi(argv[4]),every=atoi(argv[5]),samples=atoi(argv[6]);
    double mu=strtod(argv[3],0);
    state=strtoull(argv[7],0,10);
    if(law==2 || law==6) mu=round(n*mu)/n;
    double *a=malloc(n*sizeof(double)),*w=malloc(n*sizeof(double)),*out=malloc(2*n*sizeof(double));
    assert(n>2 && a && w && out);
    double sum=0;
    for(int i=0;i<n;i++) {sum+=(a[i]=-log(rnd()));}
    for(int i=0;i<n;i++) {
        if(law==2||law==6) a[i]=round((i+1)*mu)-round(i*mu);
        else a[i]*=mu*n/sum;
    }
    for(int row=0;row<burn+every*samples;row++) {
        double j=0,sw=0;
        for(int i=0;i<n;i++) {
            sw+=(w[i]=service(law));
            double q=j-a[i];
            j=w[i]+(q>0?q:0);
        }
        if(sw>=mu*n){fprintf(stderr,"unstable row\n");return 2;}
        /* The composition is max(J+sum(w-a),C), so its value at 0 is a fixed point. */
        double j0=j;
        for(int i=0;i<n;i++) {
            double q=j-a[i];
            a[i]=w[i]+(q<0?-q:0);
            j=w[i]+(q>0?q:0);
            out[2*i]=a[i]; out[2*i+1]=j;
        }
        assert(fabs(j0-j)<1e-7);
        if(row>=burn && (row-burn)%every==0) {
            sum=0;
            for(int i=0;i<n;i++) sum+=a[i];
            assert(fabs(sum-mu*n)<1e-6);
            if(fwrite(out,sizeof(double),2*n,stdout)!=(size_t)(2*n))return 3;
        }
    }
    free(a);free(w);free(out);
    return 0;
}

