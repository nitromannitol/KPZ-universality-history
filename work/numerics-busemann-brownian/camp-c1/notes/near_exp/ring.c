#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
#include <assert.h>
#define MAXLEN 30
typedef uint32_t word;
static int n,m;
static word mask;
static word left_by(word w,int k) {return mask&((w<<k)|(w>>(n-k)));}
static int ones(word w) {return __builtin_popcount(w);}
typedef struct {word w; int mult,k,T; int edge[MAXLEN/2];} orbit;
static int *index_of;
static orbit *O;
static int N;
static double total;
static void build(void){
    mask=(1u<<n)-1;
    index_of=calloc(1u<<n,sizeof(int));
    int bound=100;
    O=calloc(bound,sizeof(orbit));
    for(word w=0;w<=mask;w++) if(!index_of[w]&&ones(w)==m) {
        int i=++N;
        if(i>=bound) O=realloc(O, (bound*=2)*sizeof(orbit));
        orbit *a=O+i; *a=(orbit){.w=w};
        for(word v=w;;v=left_by(v,1)){
            ++a->mult;
            index_of[v]=i;
            if(left_by(v,1)==w) break;
        }
        total+=a->mult;
    }
    for(int i=1;i<=N;i++){
        orbit *a=O+i;
        word w=a->w;
        for(int k=0;k<n;k++){
            if((w&3)==2) {
                int j=index_of[w^3];
                assert(j);
                a->edge[a->k++]=j;
            }
            if((w&15)==13) ++a->T;
            if((w&15)==11) --a->T;
            w=left_by(w,n-1);
        }
    }
    free(index_of);
}
int main(int argc,char**argv){
    if(argc<3)return 1;
    n=atoi(argv[1]); m=atoi(argv[2]);
    assert(8<=n&&n<=MAXLEN&&m>=3&&m<=n-3);
    build();
    double *x=calloc(N+1,sizeof(double)),*y=calloc(N+1,sizeof(double));
    const double alpha=0.93/(m<n-m?m:n-m);
    double maxdelta;
    int t;
    for(t=0;t<120000;t++){
        maxdelta=0;
        for(int i=1;i<=N;i++){
            orbit *a=O+i;
            double r=(double)a->T-a->k*x[i];
            for(int b=0;b<a->k;b++)r+=x[a->edge[b]];
            y[i]=x[i]+alpha*r;
            if(fabs(r)>maxdelta)maxdelta=fabs(r);
        }
        double *tmp=x;x=y;y=tmp;
        if(maxdelta<5e-13)break;
    }
    double C[MAXLEN]={0},mu=0,U2=0,E=0,T2=0;
    for(int i=1;i<=N;i++)mu+=O[i].mult*x[i]/total;
    for(int i=1;i<=N;i++){
        const orbit *a=O+i;
        double w=a->mult/(total*n),x0=x[i]-mu;
        for(int k=1;k<n;k++) C[k]+=w*ones(a->w&left_by(a->w,k))*x0;
        U2+=w*x0*x0;
        E+=w*a->T*x0;
        T2+=w*a->T*a->T;
    }
    printf("n=%d m=%d orbits=%d steps=%d residual=%.2g U2=%.10g E=%.10g T2=%.10g\n",n,m,N,t,maxdelta,U2,E,T2);
    printf(" k           Ck              diff          k^3 diff\n");
    for(int k=1;k<=n/2;k++)printf("%2d % .10e % .10e % .10e\n",k,C[k],C[k]-C[k+1],pow(k,3)*(C[k]-C[k+1]));
    return 0;
}
