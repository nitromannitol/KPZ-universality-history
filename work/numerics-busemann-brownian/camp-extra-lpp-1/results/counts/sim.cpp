#include <cstdio>
#include <vector>
#include <cstdlib>
#include <random>
#include <cmath>
#include <algorithm>
using namespace std;
int main(int argc,char **argv) {
    int M=argc>1?atoi(argv[1]):4096;
    int K=argc>2?atoi(argv[2]):M;
    double p=argc>3?atof(argv[3]):.75;
    int T=argc>4?atoi(argv[4]):100000;
    unsigned seed=argc>5?atoi(argv[5]):93193493;
    mt19937_64 rng(seed);
    geometric_distribution<int> geom(1-p);
    vector<int> x(M),y(M),g(M);
    for(int i=0;i<K;i++) x[rng()%M]++;
    const int L=8;
    double c[4][4][L+1]={},m[4]={},tt=0,flux=0;
    long long sp[13]={};
    for(int t=-T/4;t<T;t++) {
        int cut=0;
        do {cut=-1; for(int j=0;j<M;j++) { g[j]=geom(rng); if(g[j]==0)cut=j; } } while(cut<0);
        int a=x[cut]>0;
        for(int j=cut+1;j<=cut+M;j++) {
            int i=j%M,z=x[i]>0;
            int d=z+min(g[i],x[i]-z+a);
            y[i]=x[i]+a-d;
            a=d;
            if(t>=0) flux+=d;
        }
        x.swap(y);
        if(t<0 || t%4) continue;
        int s=0;
        for(int j=0;j<M;j++){
            tt++;
            double f[4]={double(x[j]),double(x[j]>0),double(x[j]>3),double(x[j]>8)};
            for(int b=0;b<4;b++)m[b]+=f[b];
            for(int l=0;l<=L;l++){
                int k=x[(j+l)%M];
                double h[4]={double(k),double(k>0),double(k>3),double(k>8)};
                for(int b=0;b<4;b++) for(int d=0;d<4;d++) c[b][d][l]+=f[b]*h[d];
            }
        }
        for(int l=0;l<12 && 2*(1<<l)<=M;l++){
            int w=1<<l;
            for(int i=0;i+w<=M;i+=w){
                int s=0;for(int j=i;j<i+w;j++)s+=x[j];
                sp[l]+=s*s;
            }
        }
    }
    printf("M=%d K=%d p=%g T=%d seed=%u current=%.8g\n",M,K,p,T,seed,flux/(T*double(M)));
    printf("means");for(double z:m)printf(" %.7g",z/tt);puts("");
    for(int b=0;b<4;b++) for(int d=0;d<4;d++){
        printf("%d %d",b,d);for(int j=0;j<=L;j++)printf(" %+.6g",c[b][d][j]/tt-m[b]*m[d]/(tt*tt));puts("");
    }
    printf("block variance");for(int j=0;j<12&&2*(1<<j)<=M;j++)printf(" %.6g",sp[j]/tt-pow(K/double(M),2)*(1<<j));puts("");
}
