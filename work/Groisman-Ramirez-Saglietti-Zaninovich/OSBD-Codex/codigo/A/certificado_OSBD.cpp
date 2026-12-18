#include <cstdio>
#include <algorithm>
#include <cassert>
#include <vector>
using namespace std;
using llong = long long;
using Big = __int128;
constexpr int J=100,N=260,P=13,M=P*P,W=M*M;
constexpr llong A=100000000000000LL, INV=10000000;
int v(int i){return i?i-4:-10000;}
int T(int x){return max(0,min(x+4,P-1));}
int pair_i(int a,int b){return T(a)*P+T(b);}
int D[5][M],C[5][M];
void cert(int Q,int H){
 for(int r=0;r<M;r++){
  int x=v(r/P), y=v(r%P);
  D[0][r]=pair_i(x-1,y-1); C[0][r]=pair_i(max(0,x-1),y-1);
  D[1][r]=pair_i(1+max(0,x),y); D[2][r]=pair_i(x,1+max(x,y));
  C[1][r]=C[2][r]=D[3][r]=D[4][r]=r;
  C[3][r]=pair_i(x+1,max(y,x+1));C[4][r]=pair_i(x,y+1);
 }
 int s=Q+4*J+H;
 vector<llong> h(M,A), out(M),g(W),cnt(W),tmp(W);
 for(int it=0;it<=14;it++){
  std::fill(g.begin(),g.end(),0);
  for(int d=0;d<M;d++) if(v(d/P)<0) for(int c=0;c<P;c++)g[d*M+(c*P)]=h[T(v(d%P)-1)*P+c];
  std::fill(cnt.begin(),cnt.end(),0);
  for(int j=0;j<N;j++){
   for(int i=0;i<W;i++)tmp[i]=Q*g[i];
   for(int p=0;p<5;p++) for(int d=0;d<M;d++) for(int c=0;c<M;c++){
    llong &slot=tmp[d*M+C[p][c]];
    slot+=(p==0?Q:J)*cnt[D[p][d]*M+c];
    assert(slot>=0);
   }
   for(int i=0;i<W;i++)cnt[i]=(tmp[i]+s-1)/s;
   assert(*max_element(cnt.begin(),cnt.end())<1000000000000000LL);
  }
  llong total=0; for(llong a:h)total+=a;
  std::fill(out.begin(),out.end(),(total+INV-1)/INV);
  for(int d=0;d<P;d++)for(int c=0;c<M;c++) if(v(c/P)<=1)
   out[d*P+T(v(c%P)-1)]+=cnt[d*P*M+c];
  llong maxr=0; for(int i=0;i<M;i++)maxr=max(maxr,llong((Big(out[i])*10000000+h[i]-1)/h[i]));
  printf("%d %d %d %lld\n",Q,H,it,maxr);
  llong mx=*max_element(out.begin(),out.end());
  for(int i=0;i<M;i++)h[i]=1+Big(A)*out[i]/mx;
 }
}
int main(){cert(160,41);cert(154,55);}
