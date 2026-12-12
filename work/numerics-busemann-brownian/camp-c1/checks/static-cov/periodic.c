/* Centered antidiagonal ring. This finite simulation gives no bounds on infinite-volume bias.
   Usage: periodic d first_seed count burn measure sample_every [warm_variance]
   The tilt d is fixed. Each batch is a separate seed. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <math.h>
#ifndef N
#define N 4096
#endif
#ifndef LEVELS
#define LEVELS 9
#endif
#define K (1<<(LEVELS-1))
static double x[N+K],y[N+K],var[LEVELS],cubic[LEVELS];
static uint64_t state;
static inline double uni(void) {
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return (((z^(z>>31))>>12)+.5)*0x1.0p-52;
}
static inline void step(double *restrict p,double *restrict q,double d) {
    q[0]=fmax(p[0],p[N-1]-d)+uni();
    for(int i=1;i<N;i++) q[i]=fmax(p[i],p[i-1]-d)+uni();
}
static void collect(double *p) {
    for(int i=0;i<K;i++) p[N+i]=p[i];
    for(int j=0;j<LEVELS;j++) {
        int k=1<<j;
        double a=0,b=0;
        for(int i=0;i<N;i++) {
            double e=p[i+k]-p[i];
            a+=e*e;
            b+=e*e*e;
        }
        var[j]+=a;
        cubic[j]+=b;
    }
}
static double mean(double *p) {
    double s=0; for(int i=0;i<N;i++) s+=p[i];
    return s/N;
}
int main(int argc,char **argv) {
    assert(K<=N/2 && (argc==7||argc==8));
    double d=strtod(argv[1],0);
    int seed=atoi(argv[2]),cnt=atoi(argv[3]),burn=atoi(argv[4]),m=atoi(argv[5]),every=atoi(argv[6]);
    double warm=argc>7 ? strtod(argv[7],0):0;
    assert(m>0 && every>0 && !(m%every) && !(every%2) && !(burn%2) && cnt>0 && warm>=0);
    for(int s=seed;s<seed+cnt;s++) {
        state=UINT64_C(0xba5ebeef198bcc5f)*s;
        double h=0;
        for(int i=0;i<N;i++) {
            x[i]=h;
            if(warm) h+=sqrt(warm)*(-log(uni())-1);
        }
        for(int i=0;i<N;i++) x[i]-=i*h/N;
        for(int j=0;j<LEVELS;j++) var[j]=cubic[j]=0;
        for(int t=0;t<burn;t+=2) { step(x,y,d);step(y,x,d); }
        double h0=mean(x);
        for(int t=0;t<m;t+=every) {
            for(int u=0;u<every;u+=2) { step(x,y,d);step(y,x,d); }
            collect(x);
        }
        double b=(mean(x)-h0)/m;
        printf("%d %.10g %d %d %d %d %.10g %.14g",N,d,s,burn,m,every,warm,b);
        for(int j=0;j<LEVELS;j++)
            printf(" %.14g %.14g",var[j]/((double)(m/every)*N),cubic[j]/((double)(m/every)*N));
        puts("");fflush(stdout);
    }
    return 0;
}
