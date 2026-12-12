/* C1. gcc -O3 -std=c11 ties.c -lm -o ties
 * ./ties 0.8 7 32
 * output: drift seed repeats r disjoint_integer disjoint_continuous
 *         multiple_endpoints mean_span mean_positive_gap
 * The last diagnostics test ordering and telescoping of spans.
 * Uniform sampler copied from ../../checks/marks.c.
 */
#include <assert.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
enum {N=4096,M=N-1,T=2048,B=16384};
static uint64_t seed;
static inline double uniform(void){
    uint64_t z=(seed+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return ((double)((z^(z>>31))>>12)+0.5)*0x1p-52;
}
static double d[2][N];
typedef struct {int lo,hi,path;} entry;
static entry records[2][N];
static unsigned long long stats[T+1][5];
static void step(int p, int track) {
    double *x=d[p],*y=d[p^1],z=uniform(),w=z;
    entry *a=records[p],*b=records[p^1];
    for(int i=0;i<N;i++){
        int j=(i+1)&M;
        double u=j?uniform():z;
        if(track) {
            int s=(i+1)&N;
            b[i].lo=(w-x[i]<1)?a[i].lo:(a[j].lo+s);
            b[i].hi=(w+x[i]<1)?(a[j].hi+s):a[i].hi;
            b[i].path=(x[i]>0)?a[i].path:(a[j].path+s);
        }
        y[i]=(x[i]>0?x[i]:0)+(x[j]<0?x[j]:0)+w-u;
        w=u;
    }
}
static void observe(int time) {
    entry *a=records[time&1];
    unsigned long long *counts=stats[time];
    int net=0;
    for(int i=0;i<N;i++){
        int j=(i+1)&M,s=(i+1)&N;
        assert(a[i].lo<=a[i].path && a[i].path<=a[i].hi);
        assert(a[i].lo<=a[j].lo+s && a[i].hi<=a[j].hi+s);
        int du=a[j].lo+s-a[i].hi;
        counts[0]+=(du>0);
        counts[1]+=(a[i].path<a[j].path+s);
        counts[2]+=(a[i].lo<a[i].hi);
        counts[3]+=a[i].hi-a[i].lo;
        counts[4]+=(du>0)?du:0;
        net+=du+(a[i].hi-a[i].lo);
    }
    assert(net==N);
}
int main(int argc,char**argv){
    assert(argc==4);
    double bias=atof(argv[1]);seed=strtoull(argv[2],0,10);
    unsigned long long start=seed;int reps=atoi(argv[3]);
    double mean=0;
    for(int i=0;i<N;i++){d[0][i]=uniform()-.5;mean+=d[0][i];}
    for(int i=0;i<N;i++) d[0][i]+=bias-mean/N;
    for(int t=0;t<B;t++) step(t&1,0);
    for(int r=0;r<reps;r++){
        for(int i=0;i<N;i++) records[0][i]=(entry){i,i,i};
        for(int t=1;t<=T;t++){
            step((t-1)&1,1);if((t&(t-1))==0)observe(t);
        }
    }
    for(int t=1;t<=T;t*=2){
        printf("%.8g\t%llu\t%d\t%d",bias,start,reps,t);
        for(int j=0;j<5;j++)printf("\t%.12g",(double)stats[t][j]/(N*reps));
        puts("");
    }
}
