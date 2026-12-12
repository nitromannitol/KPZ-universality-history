#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <iomanip>
#include <cmath>
#include <cstdlib>
#include <numeric>
#include <random>
using namespace std;
constexpr int L=4096, W=2048, N=1024, M=16, K=15;
constexpr double t[K]={-1.4,-1.1,-.9,-.7,-.5,-.3,-.15,0,.15,.3,.5,.7,.9,1.1,1.4};
double x[L+1],xp[L],w[L+1],total,positive,negative,cov[M+1],cpm[M+1];
int hist[M+1][K+1][K+1],level[L];
int main(int argc,char **argv) {
    mt19937_64 gen(stoull(argv[1]));
    auto U=[&](){return (gen()>>11)*0x1p-53;};
    if(atoi(argv[2])) {
        for(int i=0;i<L;i++) x[i]=(U()-.5)*1.8;
        const double avg=accumulate(x,x+L,0.)/L;
        for(int i=0;i<L;i++) x[i]-=avg;
    }
    for(int n=0;n<W+N;n++) {
        for(int i=0;i<L;i++) w[i]=U();
        x[L]=x[0];w[L]=w[0];
        for(int i=0;i<L;i++) xp[i]=max(0.,x[i])+min(0.,x[i+1])+w[i]-w[i+1];
        copy(xp,xp+L,x);
        if(n<W) continue;
        for(int i=0;i<L;i++) {
            total+=x[i];positive+=max(0.,x[i]);negative+=max(0.,-x[i]);
            level[i]=int(lower_bound(t,t+K,x[i])-t);
        }
        for(int d=0;d<=M;d++) for(int i=0;i<L;i++) {
            int j=(i+d)&(L-1);
            cov[d]+=x[i]*x[j];
            cpm[d]+=max(0.,x[i])*max(0.,-x[j]);
            hist[d][level[i]][level[j]]++;
        }
    }
    const double z=1./(L*N);
    cout<<setprecision(11);
    cout<<total*z<<' '<<positive*z<<' '<<negative*z<<' '<<positive*z*negative*z<<'\n';
    for(int d=0;d<=M;d++) {
        cout<<d<<' '<<cov[d]*z<<' '<<cpm[d]*z-positive*z*negative*z;
        for(int i=0;i<=K;i++) for(int j=0;j<=K;j++) cout<<' '<<hist[d][i][j];
        cout<<'\n';
    }
}
