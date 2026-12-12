/* Find positive centered moments on upward-closed binary words.
   The first sample selects and the second validates. Even particle density only. */
#include <algorithm>
#include <vector>
#include <queue>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cmath>
using namespace std;
using ll=long long;
constexpr int R=18;
constexpr ll INF=1LL<<55;
struct Dinic {
 struct arc{int to,idx; ll c;};
 vector<vector<arc>> g;
 vector<int> lvl,idx;
 Dinic(int n):g(n),lvl(n),idx(n){}
 void add(int i,int j,ll c){
  g[i].push_back({j,int(g[j].size()),c});
  g[j].push_back({i,int(g[i].size()-1),0});}
 bool bfs(int s,int t){
  fill(lvl.begin(),lvl.end(),-1);queue<int> q;q.push(s);lvl[s]=0;
  while(!q.empty()){int j=q.front();q.pop();for(const auto&e:g[j])if(e.c&&lvl[e.to]<0){lvl[e.to]=1+lvl[j];q.push(e.to);}}
  return lvl[t]>=0;
 }
 ll push(int v,int t,ll m){
  if(v==t)return m;
  for(int& i=idx[v];i<int(g[v].size());i++){
   auto&e=g[v][i];if(!e.c||lvl[e.to]!=lvl[v]+1)continue;
   ll u=push(e.to,t,min(e.c,m));if(u){e.c-=u;g[e.to][e.idx].c+=u;return u;}}
  return 0;
 }
 void solve(int s,int t){
  while(bfs(s,t)){fill(idx.begin(),idx.end(),0);while(push(s,t,INF)){}}
 }
};
vector<ll> input(const char* name){
 FILE *f=fopen(name,"rb");vector<ll> out(1<<R);if(!f||fread(out.data(),8,out.size(),f)!=out.size())abort();fclose(f);return out;
}
void test(const vector<ll>&train,const vector<ll>&valid,int start,int l,int off,int alen){
 int n=1<<l;
 vector<ll>a(n),b(n),c(n);
 for(int i=0;i<1<<R;i++){
  int x=((i>>start)&(n-1)); int s=2*__builtin_popcount((i>>off)&((1<<alen)-1))-alen;
  a[x]+=s*train[i];b[x]+=s*valid[i];c[x]+=valid[i];
 }
 Dinic flow(n+2);
 for(int i=0;i<n;i++){
  if(a[i]>0)flow.add(n,i,a[i]);else if(a[i]<0)flow.add(i,n+1,-a[i]);
  int end=start>off?n>>1:1;
  if(!(i&end))flow.add(i,i|end,INF);
  for(int j=1;j<(n>>1);j<<=1){
   int s=start>off?2*j:j,t=start>off?j:2*j;
   if((i&s)&&!(i&t))flow.add(i,(i^s)|t,INF);
  }
 }
 flow.solve(n,n+1);
 ll A=0,B=0,C=0,T=0;
 for(int i=0;i<n;i++){
  T+=c[i];if(flow.lvl[i]!=-1){A+=a[i];B+=b[i];C+=c[i];}
 }
 if(A)printf("length %d start %d tested %d..%d train %lld valid %lld mass %lld  excess %.7g\n",l,start,off,off+alen-1,A,B,C,B*0.5/T);
}
int main(int argc,char**argv){
 if(argc<3)return 1; auto a=input(argv[1]),b=input(argv[2]);
 for(int n=1;n<=17;n++)for(int l=1;l+n<=18;l++){
   test(a,b,l,n,0,l);test(a,b,0,n,n,l);
 }
}
