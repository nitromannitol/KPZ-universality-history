/* Binary word histograms on a finite ring at p=.5 or .75. C++17. */
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <random>
#include <cmath>
#include <vector>
using namespace std;
constexpr int R=18;
uint64_t stats[1<<R];
int main(int argc,char **argv) {
    if(argc<6){ fprintf(stderr,"Usage: binary M K p T seed [batches]\n");return 1;}
    int M=atoi(argv[1]),K=atoi(argv[2]);
    double p=strtod(argv[3],nullptr);
    int T=atoi(argv[4]);
    unsigned seed=atoi(argv[5]);
    int B=argc>6?atoi(argv[6]):20;
    if(M<2*R+1||K<1||(p!=.5&&p!=.75)||T<B||T%B)return 1;
    vector<int> x(M+2*R),g(M),y(M+K);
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
    for(int k=0;k<K;k++)x[int(rng()%M)+R]++;
    for(int t=-T/12;t<T;t++) {
        int cut=-1;
        for(int j=0;j<M;j++){
            g[j]=sample();
            if(g[j]==0)cut=j;
        }
        int h=0;
        if(cut<0){
            h=g[M-1];
            for(int i=0;i<M;i++)h=min(g[i],h+x[i+R]-(x[i+R]>0)+(x[(i+M-1)%M+R]>0));
            cut=M-1;
        }
        int a=h+(x[cut+R]>0);
        for(int j=cut+1;j<=cut+M;j++){
            int i=j>=M?j-M:j;
            int n=x[i+R],z=n>0;
            int d=z+min(g[i],n-z+a);
            x[i+R]=n+a-d;
            a=d;
        }
        if(t<0)continue;
        size_t N=M+K;
        int pos=0;
        for(int i=0;i<M;i++){
            for(int j=0;j<x[i+R];j++)y[pos++]=1;
            y[pos++]=0;
        }
        if(pos!=int(N))abort();
        unsigned w=0;
        for(int i=0;i<R;i++)w|=y[i]<<i;
        for(int i=0;i<N;i++) {
            stats[w]++;
            w = (w>>1)|(y[(i+R>=N)?(i+R-N):(i+R)]<<(R-1));
        }
    }
    fwrite(stats,1,sizeof(stats),stdout);
}
