/* Numerical checks on the finite Markov chain. Use g++ -O3 -std=c++17. */
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;

constexpr int C=32,Q=9;
struct observations {
    double singleton[6][C+1][2]={},pairs[4][C+1][C+1][2]={};
    double quad[Q+1][Q+1][Q+1][Q+1][2]={};
};
int main(int argc,char **argv) {
    if(argc<6){ fprintf(stderr,"Usage: threshold M K p T seed [batches]\n");return 1;}
    int M=atoi(argv[1]),K=atoi(argv[2]);
    double p=strtod(argv[3],nullptr);
    int T=atoi(argv[4]);
    unsigned seed=atoi(argv[5]);
    int B=argc>6?atoi(argv[6]):20;
    if(M<7||K<1||p<=0||p>=1||T<B||T%B)return 1;
    vector<int> x(M+6,0),g(M);
    mt19937_64 rng(seed);
    geometric_distribution<int> geom(1-p);
    auto sample=[&]()->int{
        if (p==.5 || p==.75) {
            uint64_t coin;
            int r=0;
            while(true){
                coin=rng();if(p==.75)coin &=rng();
                if(coin) return r+__builtin_ctzll(coin);
                r+=64;
            }
        }
        return geom(rng);
    };
    for(int k=0;k<K;k++)x[int(rng()%M)+3]++;
    observations obs;
    for(int t=-T/8;t<T;t++) {
        int cut=-1;
        for(int j=0;j<M;j++){
            g[j]=sample();
            if(g[j]==0)cut=j;
        }
        int h=0;
        if(cut<0){ // first sweep determines the unique cyclic flow
            h=g[M-1];
            for(int i=0;i<M;i++)h=min(g[i],h+x[i+3]-(x[i+3]>0)+(x[(i+M-1)%M+3]>0));
            cut=M-1;
        }
        int a=h+(x[cut+3]>0);
        for(int j=cut+1;j<=cut+M;j++){
            int i=j>=M?j-M:j;
            int n=x[i+3],z=n>0;
            int d=z+min(g[i],n-z+a);
            x[i+3]=n+a-d;
            a=d;
        }
        if(t<0)continue;
        for(int i=0;i<3;i++){x[i]=x[M+i];x[M+3+i]=x[i+3];}
        for(int j=3;j<M+3;j++) {
            double z=x[j];
            int a[6];
            for(int r=0;r<6;r++){
                int v=a[r]=min(C,x[j-3+r+(r>=3)]);
                obs.singleton[r][v][0]++;
                obs.singleton[r][v][1]+=z;
            }
            auto add=[&](double* v){v[0]++;v[1]+=z;};
            add(obs.pairs[0][a[2]][a[3]]);add(obs.pairs[1][a[1]][a[2]]);
            add(obs.pairs[2][a[3]][a[4]]);add(obs.pairs[3][a[1]][a[4]]);
            add(obs.quad[min(Q,a[1])][min(Q,a[2])][min(Q,a[3])][min(Q,a[4])]);
        }
        if((t+1)%(T/B)==0){
            fwrite(&obs,1,sizeof(obs),stdout);obs=observations{};
        }
    }
}
