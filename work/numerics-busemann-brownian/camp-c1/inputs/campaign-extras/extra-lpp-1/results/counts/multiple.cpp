/* Finite ring from (SR1) to evaluate the corrections in (SJ4). */
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <random>
#include <cmath>
#include <vector>
using namespace std;
constexpr int B[8]={1,2,3,4,8,16,32,64},H=280;
int main(int argc,char **argv) {
    if(argc!=7){ fprintf(stderr,"Usage: product M b p T reps seed\n");return 1;}
    int M=atoi(argv[1]);
    double b=atof(argv[2]),p=atof(argv[3]);
    int T=atoi(argv[4]),reps=atoi(argv[5]);
    unsigned seed=atoi(argv[6]);
    if(M<512||b<=0||(p!=.5&&p!=.75)||T<1||reps<1)return 1;
    vector<int> x(M+64),g(M);
    mt19937_64 rng(seed);
    auto sample=[&]()->int{
        uint64_t coin;
        int r=0;
        while(true){
            coin=rng();if(p==.75)coin &=rng();
            if(coin) return r+__builtin_ctzll(coin);
            r+=64;
        }
    };
    double r=(1-p)/p,l=0,u=1;
    for(int j=0;j<70;j++){
        double d=(l+u)/2.;
        if(r*d/(1-d)/(1-(1-r)*d)<b)l=d;else u=d;
    }
    geometric_distribution<int> var(1-l);
    bernoulli_distribution occupied(b*(1-l));
    vector<int> first(M),tot(M),last(M);
    vector<uint64_t> stats((T+1)*8*H);
    for(int it=0;it<reps;it++){
        for(int j=0;j<M;j++)x[j]=occupied(rng)?1+var(rng):0;
        for(int t=0;t<=T;t++) {
            if(t>0) for(int i=0;i<M;i++){
                int v=x[i],d=first[i],a=last[i],k=tot[i]-d;
                auto q=&stats[8*t*H];
                q[0]+=v;q[1]+=d;q[2]+=v*d;q[3]+=(v==0&&a==0);q[4]+=(a==0);
                q[H+min(H-1,k)]++;q[2*H+min(H-1,k+v)]++;
                q[3*H+min(H-1,a)]++;q[4*H+min(H-1,a+v)]++;
                q[5*H+min(H-1,tot[i]-a)]++;q[6*H+min(H-1,tot[i]-a+v)]++;
            }
            if(t==T)break;
            int cut=-1;
            for(int j=0;j<M;j++){
                g[j]=sample();
                if(g[j]==0)cut=j;
            }
            int h=0;
            if(cut<0){
                h=g[M-1];
                for(int i=0;i<M;i++)h=min(g[i],h+x[i]-(x[i]>0)+(x[(i+M-1)%M]>0));
                cut=M-1;
            }
            int a=h+(x[cut]>0);
            for(int j=cut+1;j<=cut+M;j++){
                int i=j>=M?j-M:j;
                int n=x[i],z=n>0;
                int d=z+min(g[i],n-z+a);
                x[i]=n+a-d;
                if(t==0) first[i]=d,tot[i]=0;
                tot[i]+=d;last[i]=d;
                a=d;
            }
        }
    }
    fwrite(stats.data(),sizeof(uint64_t),stats.size(),stdout);
}
