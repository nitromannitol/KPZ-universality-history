// Conditional mean diagnostic for the uniform tandem queue on a ring.
#include <array>
#include <random>
#include <cstdio>
#include <algorithm>
#include <cstdlib>
#include <cmath>
static constexpr int K=512, R=40, B=8;
struct Moment{
    long n=0;
    double sum[9]={};
    void add(double *d){++n;for(int j=0;j<9;++j)sum[j]+=d[j];}
    void print(){printf("%ld",n);for(double d:sum)printf(" %.6f",d/n);}
};
static Moment mom[B+1][R];
int main(int argc,char **argv){
    double mean=argc>1 ? atof(argv[1]):0.78;
    const int N=argc>2 ? atoi(argv[2]):200000;
    std::mt19937_64 gen(43127);
    std::uniform_real_distribution<double> randw(0,1);
    std::array<double,K> a,w,next,d,jr;
    a.fill(mean);
    for(int k=-50000;k<N;k++){
        double v=0;
        for(int i=K-1;i>=0;--i){
            w[i]=randw(gen);
            v=w[i]+std::max(0.,v-a[i]);
        }
        double old=v;
        for(int i=K-1;i>=0;--i){
            d[i]=std::max(0.,a[i]-v);
            next[i]=w[i]+d[i];
            v=w[i]+std::max(0.,v-a[i]);
            jr[i]=v;
        }
        if(std::abs(v-old)>1e-10) std::abort();
        for(int i=0;i<K;++i)w[i]=a[i]; a=next;
        if(k<0)continue;
        for(int i=0;i<K;++i){
            int f=std::min(int(a[(i+1)%K]*4),B-1),b=std::min(int(a[i]*20),R-1);
            double vals[9]={w[(i+K-1)%K],w[(i+K-2)%K],w[(i+K-3)%K],w[(i+K-4)%K],jr[i],w[i],double(d[i]>0),a[(i+1)%K],a[(i+2)%K]};
            mom[f][b].add(vals); mom[B][b].add(vals);
        }
    }
    for(int t=0;t<=B;t++)for(int b=0;b<R;b++){
        printf("%d %.3f ",t,(b+0.5)/20.);
        mom[t][b].print();printf("\n");
    }
}
