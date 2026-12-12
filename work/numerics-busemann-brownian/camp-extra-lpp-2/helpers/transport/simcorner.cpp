#include <array>
#include <random>
#include <cstdio>
#include <algorithm>
#include <cstdlib>
#include <cmath>
static constexpr int K=512, A=20, B=8;
struct Moment{
    long n=0;double s[K]={},sy=0,sx[K]={},syx[K]={};
    void add(double *d,double y){++n;sy+=y;for(int j=0;j<A;++j){s[j]+=d[j];sx[j]+=d[j]*d[0];syx[j]+=d[j]*y;}}
    void print(int t){for(int j=0;j<A;++j)printf("%d %d %ld %.6f %.6f %.6f %.6f\n",t,j,n,sy/n,s[j]/n,sx[j]/n-s[j]*s[0]/(double(n)*n),syx[j]/n-s[j]*sy/(double(n)*n));}
};
static Moment mom[B+1];
int main(int argc,char **argv){
    double mean=argc>1 ? atof(argv[1]):0.78;
    const int N=argc>2 ? atoi(argv[2]):100000;
    std::mt19937_64 gen(43127);
    std::uniform_real_distribution<double> randw(0,1);
    std::array<double,K> a,w,next,jr;
    double history[K][2*A]={};
    a.fill(mean);
    for(int k=-50000;k<N;k++){
        double v=0;int u=((N+50000-k)%A +A)%A;
        for(int i=K-1;i>=0;--i){
            w[i]=randw(gen);
            v=w[i]+std::max(0.,v-a[i]);
        }
        double old=v;
        for(int i=K-1;i>=0;--i){
            next[i]=w[i]+std::max(0.,a[i]-v);
            v=w[i]+std::max(0.,v-a[i]);
            history[i][u]=history[i][u+A]=v;
        }
        if(std::abs(v-old)>1e-10) std::abort();
        a=next;
        if(k<0)continue;
        for(int i=0;i<K;++i){
            int f=std::min(int(a[i]*4),B-1);
            double y=double(a[(i+K-1)%K]<0.5);
            mom[f].add(history[i]+u,y); mom[B].add(history[i]+u,y);
        }
    }
    for(int t=0;t<=B;t++)mom[t].print(t);
}
