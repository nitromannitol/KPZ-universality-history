/* N2. Independent continuations from a common signed antidiagonal profile.
   gcc -std=c11 -O3 marks.c -o marks -lm
   ./marks 0 96 666 >sample.tsv  (law 0 Exp, 1 uniform)
   Columns: law,seed,reps,time,clip,A,Aw,H */
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <math.h>
#include <assert.h>
enum {N=8192,M=N-1,T=512,NC=4};
static const int clip[]={8,32,128,1024};
static uint64_t seed;
static inline double uniform(void){
    uint64_t z=(seed+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return ((double)((z^(z>>31))>>12)+0.5)*0x1p-52;
}
static inline double weight(int law){
    double x=uniform(); return law==0? -log(x):x;
}
typedef struct {double d[2][N];int pos[N],dest[2][N];} System;
static System pair[2];
static int arrival[N];
static int64_t stats[3][T+1][NC];
static void layer(System *a,int in,int law,int track) {
    const double *x=a->d[in];
    double *y=a->d[1-in];
    if(track){
        for(int i=0;i<N;i++){
            a->pos[i]-=(x[a->pos[i]&M]<0);
            int j=i+(x[i]<0);
            a->dest[1-in][i]=a->dest[in][j&M]+(j&N);
        }
    }
    double w0=weight(law),w=w0;
    for(int i=0;i<N;i++){
        int j=(i+1)&M;
        double u=j?weight(law):w0;
        y[i]=(x[i]>0?x[i]:0)+(x[j]<0?x[j]:0)+w-u;
        w=u;
    }
}
static void measure(int time){
    int64_t hist[T+1]={0},chist[T+1]={0},same=0,diff[NC]={0};
    const int *x=pair[0].dest[time&1],*y=pair[1].dest[time&1];
    for(int i=0;i<N;i++){
        int z=abs(pair[0].pos[i]-pair[1].pos[i]);assert(z<=time);
        hist[z]++;chist[z]+=arrival[i];
        same+=(x[i]==y[i]);
        for(int k=0;k<NC-1;k++){
            int j=i+clip[k];
            diff[k]+=(x[i]==y[j&M]+(j&N))+(y[i]==x[j&M]+(j&N));
        }
    }
    for(int k=0;k<NC;k++){
        int64_t a=0,b=0;
        for(int z=1;z<=time;z++){
            int v=z>clip[k]?clip[k]:z;
            a+=v*hist[z];b+=v*chist[z];
        }
        stats[0][time][k]+=a;
        stats[1][time][k]+=b;
        stats[2][time][k]+=2*same-diff[k];
    }
}
int main(int argc,char **argv) {
    assert(argc==4);
    int law=atoi(argv[1]),reps=atoi(argv[2]);seed=strtoull(argv[3],0,10);
    unsigned long long origseed=seed;
    assert((law==0||law==1)&&reps>0);
    if(law==1){
        for(int i=0;i<N;i++)pair[0].d[0][i]=uniform()-0.5;
        for(int t=0;t<32768;t++)layer(pair,t&1,law,0);
    }
    for(int r=0;r<reps;r++){
        if(!law)for(int i=0;i<N;i++){
            double a=uniform(),b=uniform();
            pair[0].d[0][i]=2*log(a/b);
        }
        const double *old=pair[0].d[0];
        for(int i=0;i<N;i++)arrival[i]=1+(old[(i+1)&M]<0)-(old[i]<0);
        layer(pair,0,law,0);
        for(int i=0;i<N;i++){
            pair[0].d[0][i]=pair[1].d[0][i]=pair[0].d[1][i];
            for(int a=0;a<2;a++)pair[a].dest[0][i]=pair[a].pos[i]=i;
        }
        measure(0);
        for(int t=1;t<=T;t++){
            for(int a=0;a<2;a++)layer(pair+a,(t-1)&1,law,1);
            measure(t);
        }
    }
    for(int t=0;t<=T;t++)for(int k=0;k<NC;k++){
        printf("%d\t%llu\t%d\t%d\t%d",law,origseed,reps,t,clip[k]);
        for(int j=0;j<3;j++)printf("\t%.12g",(double)stats[j][t][k]/(N*reps));
        puts("");
    }
}

