// Falsification probe for single-coordinate decoupling. Not a theorem.
#include <bits/stdc++.h>
using namespace std;
constexpr int MAXN = 13;
int N,b,c,d;
struct Cut{
 int f[MAXN+1]; // S holds p< f[t]
};
struct Field{
 double w[MAXN+1][MAXN+1];
 double vals(Cut C,bool right,int zt,int zp,int zu){
   double a[MAXN+2]={},x[20]={};
   for(int t=N;t>=0;t--){
     for(int p=0;p<=t;p++){
       if(right!=(p>=C.f[t])){a[p]=-1.e8;continue;}
       double h=(t==zt&&p==zp)?zu:w[t][p];
       a[p]=h+(t==N?0.:max(a[p],a[p+1]));
     }
     x[t]=a[t];
   }
   return right ? (x[c]-x[d]) : (x[b]-x[0]);
 }
};
vector<Cut> cuts;
void get(Cut c0, int t){
 if(t>N){cuts.push_back(c0);return;}
 int mn=(t<=b?t+1:max(b+1,c0.f[t-1])),mx=(t<=b?t+1:min(t<(c)?(t+1):t,c0.f[t-1]+1));
 for(int j=mn;j<=mx;j++){c0.f[t]=j;get(c0,t+1);}
}
int main(int argc,char**argv){
 N=atoi(argv[1]);b=1;c=atoi(argv[2]);d=c+1;int num=atoi(argv[3]),mode=atoi(argv[4]);
 mt19937_64 g(145);uniform_real_distribution<double> U(0.,1.);Field X,Y;
 get(Cut{},0);cerr<<"cuts "<<cuts.size()<<"\n";
 int bad=0,piv=0;
 for(int trial=0;trial<num;trial++){
   int zt=b+1+g()%(N-b-1),zp=b+1+g()%(zt-b);if(zp==zt&&zt>=c)zp--;
   if(zp<=b)continue;
   for(int t=0;t<=N;t++)for(int p=0;p<=t;p++){X.w[t][p]=U(g);
   Y.w[t][p]=(mode==1||(mode==2&&t<zt)||(mode==3&&t>zt))?X.w[t][p]:U(g);}
   double s=2.*U(g),h=-2.*U(g);bool ok[2][2]={{}};
   Cut K[2][2];
   for(Cut C : cuts){
     bool right=zp>=C.f[zt];
     for(int u=0;u<=1;u++)if(X.vals(C,1,zt,zp,u)>s&&Y.vals(C,0,zt,zp,u)>h){
       ok[right][u]=1;K[right][u]=C;
     }
   }
   if(ok[1][0]==ok[1][1]||ok[0][0]==ok[0][1])continue;
   piv++;
   if(ok[1][0]==ok[0][0])continue;
   bad++;
   if(bad==1){
     cerr<<setprecision(16)<<"trial "<<trial<<" mark "<<zt<<" "<<zp<<" s "<<s<<" h "<<h<<"\n";
     for(Field W : {X,Y}){for(int t=0;t<=N;t++){for(int p=0;p<=t;p++)cerr<<W.w[t][p]<<" ";cerr<<"\n";}cerr<<"\n";}
     for(int i=0;i<2;i++)for(int u=0;u<2;u++)if(ok[i][u]){
      cerr<<"right "<<i<<" u "<<u<<" ";
      for(int t=0;t<=N;t++)cerr<<K[i][u].f[t]<<" ";
      cerr<<"\n";
     }
   }
 }
 cout<<"N "<<N<<" c "<<c<<" mode "<<mode<<" bad "<<bad<<" pivotal "<<piv<<"\n";
}
