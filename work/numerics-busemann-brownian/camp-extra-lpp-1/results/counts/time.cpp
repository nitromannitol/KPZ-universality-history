/* Lagged queue/departure tests on a finite ring at p=.5 or .75. C++17. */
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <random>
#include <cmath>
#include <vector>
using namespace std;
constexpr int R=24,H=24;
double stats[R][H][3];
int main(int argc,char **argv) {
    if(argc<6){ fprintf(stderr,"Usage: time M K p T seed [batches]\n");return 1;}
    int M=atoi(argv[1]),K=atoi(argv[2]);
    double p=strtod(argv[3],nullptr);
    int T=atoi(argv[4]);
    unsigned seed=atoi(argv[5]);
    int B=argc>6?atoi(argv[6]):20;
    if(M<2*R+1||K<1||(p!=.5&&p!=.75)||T<B||T%B)return 1;
    vector<int> x(M+2*R),g(M);
    vector<vector<int>> hist(R,vector<int>(M));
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
            x[i+R]=n+a-d;hist[(t%R+R)%R][i]=d;
            a=d;
        }
        if(t<0)continue;
        for(int r=0;r<R;r++){
            if(r>4 && t%6)continue;
            for(int j=0;j<M;j++) {
                int d=hist[(t+R-r)%R][j];
                auto &v=stats[r][min(H-1,d)];
                v[0]++; v[1]+=x[j+R]; v[2]+=d;
            }
        }
        if((t+1)%(T/B)==0){
            fwrite(stats,1,sizeof(stats),stdout);
            for(auto &row:stats)for(auto &col:row)for(double &v:col)v=0;
        }
    }
}
