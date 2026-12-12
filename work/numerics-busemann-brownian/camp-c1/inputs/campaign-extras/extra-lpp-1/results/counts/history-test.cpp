/* Truncated station kernel on complete histories. Numerical only. */
#include <algorithm>
#include <vector>
#include <cstdlib>
#include <cmath>
#include <cstdio>
using namespace std;
using Real=long double;
int main(int argc,char** argv){
 if(argc!=5) return 1;
 int T=atoi(argv[1]),N=atoi(argv[2]), V=1;
 Real p=atof(argv[3]),l=atof(argv[4]),m=1-p,r=m/p,c=(1-l)/(1-(1-r)*l);
 for(int i=0;i<T;i++) V*=N;
 vector<Real> dist(V),seed(N),out(N*V),st(N);
 dist[0]=1;seed[0]=c;st[0]=1;
 for(int i=1;i<N;i++)seed[i]=seed[i-1]*l*(i==1?r:1),st[i]=st[i-1]*p;
 for(int k=0;k<400;k++){
   for(int i=0;i<N;i++)for(int u=0;u<V;u++)out[i*V+u]=dist[u]*seed[i];
   for(int t=0,Q=1;t<T;t++,Q*=N){
     for(int a=0;a<V;a+=N*Q)for(int j=a;j<a+Q;j++){
       for(int n=0;n<N;n++){
         const int h=j+n*Q;
         Real pos=0,zero=out[h];
         for(int x=1;x<=n;x++)pos+=out[h+x*(V-Q)];
         out[h+n*(V-Q)]=zero*(n==0?1:m);
         for(int d=1;d<=n;d++)
            out[h+(n-d)*(V-Q)]=(p*zero+pos)*st[d-1]*(d==n?1:m);
       }
       for(int x=1;x<N;x++)for(int d=N-x;d<N;d++)out[j+x*V+d*Q]=0;
     }
   }
   vector<Real> next(V,0);
   Real tot=0,norm=0;
   for(int i=0;i<N;i++)for(int u=0;u<V;u++)next[u]+=out[i*V+u];
   for(int u=0;u<V;u++)tot+=next[u];
   for(int u=0;u<V;u++)next[u]/=tot,norm+=abs(next[u]-dist[u]);
   if(norm<1.e-17L||k==399) {
      fprintf(stderr,"iterations %d loss %.3Le gap %.3Le\n",k+1,1-tot,norm);
      vector<double> y(out.begin(),out.end());
      fwrite(y.data(),sizeof(double),y.size(),stdout);
      break;
   }
   dist.swap(next);
 }
}
