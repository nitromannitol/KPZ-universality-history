/* Compute all selected downward half-plane clocks by reachability on a ring.
   Input mean seed trajectory count, with array index increasing to the left. */
#include <stdio.h>
#include <assert.h>
#include <stdint.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
enum { L=8192, DEPTH=512, WARM=8192 };
static uint64_t state;
static inline double uniform(void) {
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return (((z^(z>>31))>>12)+.5)*0x1.0p-52;
}
static double x[L], w[L];
static unsigned char horizontal[DEPTH][L], upward[DEPTH][L];
static float exit_gap[DEPTH][L];
static int start[DEPTH];
static const int widths[]={1,2,3,4,5,6,7,8,9,10,12,14,16,17,20,24,28,32,33,40,48,56,64,65,80,96,112,128,129,160,192,224,256,257,320,384,448,512};
enum { K=sizeof(widths)/sizeof(widths[0]) };
static float effective[K][L];
static void queue(int k){
    double j=0;
    for(int i=0;i<L;i++){
        double z=j-x[i];
        w[i]=uniform();
        j=w[i]+(z>0?z:0);
    }
    double fixed=j;
    int first=-1;
    for(int i=0;i<L;i++){
        double z=j-x[i];
        j=w[i]+(z>0?z:0);
        x[i]=w[i]+(z>0?0:-z);
        if(k>=0){
            horizontal[k][i]=x[i]<1.;
            upward[k][i]=j<1.;
            exit_gap[k][i]=j;
            if(x[i]>=1.)first=i;
        }
    }
    assert(fabs(j-fixed)<1e-7);
    if(k>=0){assert(first>=0);start[k]=first;}
}
static inline void layer(int row,float *c,int direct){
    const unsigned char *h=horizontal[row],*v=upward[row];
    const float *input=direct?exit_gap[row]:c;
    float z=2;
    for(int t=start[row];t<start[row]+L;t++){
        int i=t&(L-1);
        float m=v[i]?input[i]:2;
        z=(h[i]&&z<m)?z:m;
        c[i]=z;
    }
}
static void clocks(void){
    for(int q=0;q<K;q++){
        int d=widths[q];
        for(int k=d-1;k>=0;k--)layer(k,effective[q],k==d-1);
    }
}
static double pairwise[K][K],av[K],av2[K],left[K];
static void add_statistics(void){
    for(int p=0;p<K;p++){
        for(int i=0;i<L;i++){
            double z=effective[p][i]-.5;
            assert(fabs(z)<=.500001);
            av[p]+=z;
            av2[p]+=z*z;
            left[p]+=z*(x[i]-.5);
        }
        for(int q=p;q<K;q++){
            double a=0;
            for(int i=0;i<L;i++)a+=(effective[p][i]-.5)*(effective[q][i]-.5);
            pairwise[p][q]+=a;
        }
    }
}
int main(int argc,char**argv){
    assert(argc==4);
    double mu=atof(argv[1]), S=0;
    state=strtoull(argv[2],0,10);
    int reps=atoi(argv[3]);
    for(int i=0;i<L;i++)S+=(x[i]=-log(uniform()));
    for(int i=0;i<L;i++)x[i]*=L*mu/S;
    for(int i=0;i<WARM;i++)queue(-1);
    for(int r=0;r<reps;r++){
        for(int i=DEPTH-1;i>=0;i--)queue(i);
        clocks(); add_statistics();
    }
    double norm=L*reps;
    for(int p=0;p<K;p++)for(int q=p;q<K;q++)
        printf("%.3f %d %d %.9g %.9g %.9g %.9g\n",mu,widths[p],widths[q],av[p]/norm,av[q]/norm,pairwise[p][q]/norm,left[p]/norm);
}
