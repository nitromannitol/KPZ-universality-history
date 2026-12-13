// Empirical slope mass versus a centered spatial sum on its right.
// Finite periodic chains issued from a line. No stationary claim.
#include <vector>
#include <random>
#include <cmath>
#include <algorithm>
#include <iostream>
#include <iomanip>
using namespace std;
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):8192, t=argc>2?atoi(argv[2]):6000;
 int start=argc>3?atoi(argv[3]):0,stop=argc>4?atoi(argv[4]):4;
 const vector<int> lens={1,4,16,64,256,1024};
 vector<double> d={-3,-1,-.5,-.25,-.12,-.06,-.03,0};
 int m=d.size(),l=lens.size(),s=m*l;
 for(int law=start;law<stop;++law){
  mt19937_64 g(89596+law*7);
  uniform_real_distribution<double> u;
  vector<vector<double>> a(m,vector<double>(n)),b=a;
  vector<double> w(n),p(n+1),y(n),ans(4*s);
  for(int j=0;j<m;++j) fill(a[j].begin(),a[j].end(),d[j]);
  for(int q=0;q<t*2;q++){
    for(double& z:w) {
     if(law==0) z=u(g)*sqrt(12);
     if(law==1) z=-log(u(g));
     if(law==2) z=(pow(u(g),-1/5.1)-1)*3.2;
     if(law==3) z=(u(g)<.003?15.:0)+u(g)*1.7;
     if(law==4) z=(u(g)<.5?2.:0);
    }
    for(int j=0;j<m;++j) {
     double old=a[j][n-1];
     for(int i=0;i<n;++i){
      b[j][i]=max(a[j][i],0.)+min(old,0.)+w[i+1==n?0:i+1]-w[i];old=a[j][i];
     }
    }
    a.swap(b);
    if(q>=t && q%12==0){
     for(int i=0;i<n;++i)p[i+1]=p[i]+a[m-1][i];
     for(int h=0;h<l;h++)
      for(int i=0;i<n;++i){
       int x=i+1+lens[h];
       double z=(x>n?p[x-n]+p[n]:p[x])-p[i+1];
       int k=h*m;
       ans[k+3*s]+=z*z/lens[h];
       ans[k+2*s]+=a[m-1][i]*z;
       for(int j=1;j<m;++j){
        double d1=d[j]-d[j-1],o=a[j-1][i],v=a[j][i],c=(max(v,0.)-max(o,0.))/d1;
        ans[k+j]+=c*z;
        ans[s+k+j]+=(v-o)*z/d1;
       }
      }
    }
  }
  cout<<"Law "<<law<<"  n "<<n<<"  burn "<<t<<endl;
  double fac=12./t/n;
  cout<<"len   V/n   JZ   S/Z conditional   M/Z conditional"<<endl;
  for(int h=0;h<l;h++){
   int k=h*m;
   cout<<setw(5)<<lens[h]<<fixed<<setprecision(4)<<' '<<ans[3*s+k]*fac<<' '<<ans[2*s+k]*fac;
   for(int x:{0,s}) {cout<<"   ";for(int j=1;j<m;j++)cout<<setw(9)<<ans[x+k+j]*fac;}
   cout<<endl;
  }
 }
}