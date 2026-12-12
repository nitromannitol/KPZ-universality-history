/* D1. Adapted from checks/marks.c to test arbitrary common mark histories.
   gcc -std=c11 -O3 -march=native marks.c -o marks -lm
   ./marks law repetitions seed   (0 Exp, 1 uniform)   */
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <math.h>
#include <assert.h>
enum {N=8192,M=N-1,T=256,L=17*T/2,NC=5,NL=4,ST=8};
static const int clips[]={8,16,32,64,128};
static const int mults[]={0,1,4,16};
static uint64_t seed;
static inline double rnd(void) {
    uint64_t z=(seed+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return ((double)((z^(z>>31))>>12)+0.5)*0x1p-52;
}
static inline double weight(int law) {
    double u=rnd(); return law==0?-log(u):u;
}
typedef struct { double d[2][N]; int pos[N]; } Field;
static Field flow[2];
static unsigned char signold[L][N];
static uint16_t arrival[ST][NL][2][N];
static double a[ST][NL][2][NC],z[ST][2][NC],v[ST][2][NC];
static double sums[2][N*2+1];
static void step(Field *f,int index,int law,int track,int save) {
    const double *x=f->d[index];
    double *y=f->d[1-index];
    if (track) for (int i=0;i<N;i++) f->pos[i]-=(x[f->pos[i]&M]<0);
    if (save>=0) for (int i=0;i<N;i++) signold[save][i]=(x[i]<0);
    double w0=weight(law),w=w0;
    for (int i=0;i<N;i++) {
        int j=(i+1)&M;
        double u=j?weight(law):w0;
        y[i]=(x[i]>0?x[i]:0)+(x[j]<0?x[j]:0)+w-u;
        w=u;
    }
}
static void histories(void) {
    int p[N+1];
    for (int i=0;i<=N;i++) p[i]=i;
    for (int lag=0;lag<=L;lag++) {
        if (lag) for (int i=0;i<=N;i++) p[i]+=signold[L-lag][p[i]&M];
        for (int s=0;s<ST;s++) for(int q=0;q<NL;q++) for(int b=0;b<2;b++){
            if (lag!=(mults[q]+1-b)*(1<<s)) continue;
            int total=0;
            for (int i=0;i<N;i++) {
                int c=p[i+1]-p[i];
                assert(c>=0 && c<=lag+1);
                arrival[s][q][b][i]=c;
                total+=c;
            }
            assert(total==N);
        }
    }
}
static void observe(int time,int s,int b){
    if(s<0 || s>=ST) return;
    assert(time==(1<<s)*(b+1));
    for (int l=0;l<2;l++) {
        double h=0;
        sums[l][0]=0;
        for(int i=0;i<N+clips[NC-1];i++){
            h+=flow[l].d[time&1][i&M];
            sums[l][i+1]=h;
        }
    }
    for(int k=0;k<NC;k++){
        int n=clips[k];
        double zz=0,vv=0;
        int64_t aa[NL]={0};
        for(int i=0;i<N;i++){
            double x=sums[0][i+n]-sums[0][i], y=sums[1][i+n]-sums[1][i];
            zz+=x*y;
            vv+=(x*x+y*y)/2;
            int d=abs(flow[0].pos[i]-flow[1].pos[i]);
            if (d>n) d=n;
            for(int q=0;q<NL;q++) aa[q]+=(int64_t)d*arrival[s][q][b][i];
        }
        z[s][b][k]+=zz;
        v[s][b][k]+=vv;
        for(int q=0;q<NL;q++) a[s][q][b][k]+=aa[q];
    }
}
int main(int argc,char**argv){
    assert(argc==4);
    int law=atoi(argv[1]),reps=atoi(argv[2]);seed=strtoull(argv[3],0,10);
    unsigned long long origseed=seed;
    assert((law==0||law==1)&&reps>0);
    if (law) for (int t=0;t<32768;t++) step(flow,t&1,law,0,-1);
    for (int rep=0;rep<reps;rep++){
        if(!law) for (int i=0;i<N;i++) {
            double p=rnd(),q=rnd();
            flow[0].d[0][i]=2*log(p/q);
        }
        for (int t=0;t<L;t++) step(flow,t&1,law,0,t);
        histories();
        for (int i=0;i<N;i++){
            flow[1].d[0][i]=flow[0].d[0][i];
            flow[0].pos[i]=flow[1].pos[i]=i;
        }
        for (int t=1,s=0;t<=T;t++) {
            for(int l=0;l<2;l++) step(flow+l,(t-1)&1,law,1,-1);
            if(t==(1<<s)){
                observe(t,s,0);
                observe(t,s-1,1);
                s++;
            }
        }
    }
    puts("law,seed,reps,r,n,mult,A1,A2,Z1,Z2,V1,V2");
    for(int s=0;s<ST;s++) for(int k=0;k<NC;k++) for(int q=0;q<NL;q++){
        const double sc=1.0/(N*reps);
        printf("%d,%llu,%d,%d,%d,%d,%.15g,%.15g,%.15g,%.15g,%.15g,%.15g\n",
          law,origseed,reps,1<<s,clips[k],mults[q],a[s][q][0][k]*sc,a[s][q][1][k]*sc,
          z[s][0][k]*sc,z[s][1][k]*sc,v[s][0][k]*sc,v[s][1][k]*sc);
    }
}
