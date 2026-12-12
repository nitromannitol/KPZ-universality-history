/* D2 singleton count and changes of width in stationary layer simulations.
   gcc -std=c11 -O3 -march=native -Wall triples.c -o triples -lm
   ./triples model reps seed   (0 Exp, 1/2/3 Uniform slopes 0/0.5/1.25) */
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <math.h>
#include <assert.h>
enum {N=8192,M=N-1,T=512,S=10};
static const double slope[]={0,0,0.5,1.25};
static uint64_t seed;
static inline double rnd(void) {
    uint64_t z=(seed+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return ((double)((z^(z>>31))>>12)+0.5)*0x1p-52;
}
static inline double wt(int law) { double u=rnd(); return law==0?-log(u):u; }
static double d[2][N];
static int pp[2][N];
static uint64_t cnt[S][8];
static void step(int t,int law,int track) {
    int s=t&1;
    const double *x=d[s];
    double *y=d[1-s];
    const int *p=pp[s];
    int *q=pp[1-s];
    double w0=wt(law),w=w0;
    for(int i=0;i<N;i++){
        int j=(i+1)&M;
        double u=j?wt(law):w0;
        y[i]=(x[i]>0?x[i]:0)+(x[j]<0?x[j]:0)+w-u;
        w=u;
        if(track) q[i]=x[i]<0?p[j]+(j?0:N):p[i];
    }
}
static void observe(int t,int b) {
    int s=t&1;
    const int *p=pp[s];
    const double *x=d[s],*old=d[1-s];
    uint64_t *c=cnt[b];
    c[0]+=N;
    for(int i=0;i<N;i++) {
        int l=(i-1)&M,j=(i+1)&M;
        if(p[l]-(i?0:N)>=p[i]) continue;
        c[1]++;
        if(p[i]>=p[j]+(j?0:N)) continue;
        c[2]++;
        int a=(x[l]<0),b0=(x[i]<0),q=(old[i]<0);
        if(a!=b0) {
            if(a) c[3]++; else c[4]++;
        } else if(a!=q) c[5]++; else c[6]++;
        double m=(old[i]>0?old[i]:0)+(old[j]<0?old[j]:0);
        double ml=(old[l]>0?old[l]:0)+(old[i]<0?old[i]:0);
        if(m>1||ml< -1) c[7]++;
    }
}
int main(int argc,char **argv) {
    assert(argc==4);
    int law=atoi(argv[1]),reps=atoi(argv[2]);seed=strtoull(argv[3],0,10);
    unsigned long long origseed=seed;
    assert(law>=0&&law<=3&&reps>0);
    for(int i=0;i<N;i++) d[0][i]=slope[law];
    if(law)for(int t=0;t<32768;t++) step(t,law,0);
    for(int k=0;k<reps;k++) {
        for(int i=0;i<N;i++){
            if(!law){ double u=rnd(),v=rnd();d[0][i]=2*log(u/v); }
            pp[0][i]=i;
        }
        for(int t=1,b=0;t<=T;t++){
            step(t-1,law,1);
            if(t>=(2<<b)) b++;
            observe(t,b);
        }
    }
    puts("law,seed,reps,t,mass,survive,single,birth,death,turn,straight,biggap");
    for(int b=0;b<S;b++){
        printf("%d,%llu,%d,%d",law,origseed,reps,1<<b);
        assert(cnt[b][2]==cnt[b][3]+cnt[b][4]+cnt[b][5]+cnt[b][6]);
        for (int k=0;k<8;k++)printf(",%llu",(unsigned long long)cnt[b][k]);
        puts("");
    }
}
