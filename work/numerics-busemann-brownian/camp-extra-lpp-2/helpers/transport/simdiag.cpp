#include <array>
#include <random>
#include <cstdio>
#include <algorithm>
#include <cstdlib>
#include <cmath>
static constexpr int K=512,R=80,B=8;
struct Moment{
    long n=0;
    double sum[9]={};
    void add(double *d){++n;for(int j=0;j<9;++j)sum[j]+=d[j];}
    void print(){printf("%ld",n);for(double d:sum)printf(" %.6f",d/n);}
};
static Moment mom[B+1][R];
int main(int argc,char **argv){
    double mean=argc>1 ? atof(argv[1]):0.;
    const int N=argc>2 ? atoi(argv[2]):200000;
    std::mt19937_64 gen(43127);
    std::uniform_real_distribution<double> randw(0,1);
    std::array<double,K> a,w,next;
    a.fill(mean);
    for(int k=-50000;k<N;k++){
        for(int i=K-1;i>=0;--i)w[i]=randw(gen);
        for(int i=0;i<K;i++){
            int j=(i+1)%K;
            next[i]=std::max(0.,a[i])+std::min(0.,a[j])+w[i]-w[j];
        }
        a=next;
        if(k<0)continue;
        for(int i=0;i<K;++i){
            int f=std::clamp(int((a[(i+1)%K]+1)*4),0,B-1),b=std::clamp(int((a[i]+2)*20),0,R-1);
            double vals[9]={a[(i+K-1)%K],a[(i+K-2)%K],a[(i+K-3)%K],a[(i+K-4)%K],w[i],w[(i+1)%K],std::abs(a[(i+K-1)%K]),a[(i+1)%K],a[(i+2)%K]};
            mom[f][b].add(vals); mom[B][b].add(vals);
        }
    }
    for(int t=0;t<=B;t++)for(int b=0;b<R;b++){
        printf("%d %.3f ",t,(b+0.5)/20.-2.);
        mom[t][b].print();printf("\n");
    }
}
