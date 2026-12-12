#include <algorithm>
#include <vector>
#include <array>
#include <random>
#include <cstdio>
#include <cstdlib>
#include <cmath>
int main(int argc,char**argv){
 const int n=2048; int rep=atoi(argv[1]), D=atoi(argv[2]);double mu=atof(argv[3]);
 std::mt19937_64 rng(7530+D);
 using Vec=std::array<double,n>;
 Vec H{},W{},Wp{},U{},V{},R{},Rp{},Wq{};
 auto fresh=[&](Vec&w){for(auto &u:w)u=(rng()>>11)*0x1p-53;};
 auto step=[&](Vec&a,const Vec&w){
  double y=-1e60;
  for(int i=n-1;i>=0;--i)y=w[i]+std::max(y,a[i]);
  y-=mu*n;
  for(int i=n-1;i>=0;--i)a[i]=y=w[i]+std::max(y,a[i]);
 };
 for(int i=0;i<n;++i)H[i]=-mu*i;
 for(int t=0;t<4096;++t){fresh(W);step(H,W);}
 constexpr int maxh=180; constexpr int ms[]={0,1,2,4,8,16,32,64};
 double sm[maxh+1][8]{}, sq[maxh+1][8]{};
 for(int it=0;it<rep;++it){
   fresh(W);fresh(Wp);
   for(int i=0;i<n;++i){Wq[i]=W[(i+D)%n];R[i]=H[(i+D)%n]-(i+D>=n?mu*n:0.);}
   U=V=H; Rp=R;
   step(U,W);step(V,Wp); step(R,W);step(Rp,Wq);
   for(int h=0;h<=maxh;++h){
    if(h==0||h==1||h==2||h==3||h==4||h==8||h==16||h==32||h==64||h==128||h==180){
     for(int j=0;j<8;++j){
      int m=ms[j]; double a=0;
      for(int i=0;i<n;++i)a+=(U[i]-V[i])*(R[(i+m)%n]-Rp[(i+m)%n]);
      a/=n;sm[h][j]+=a;sq[h][j]+=a*a;
     }
    }
    fresh(W);step(U,W);step(V,W);step(R,W);step(Rp,W);
   }
   H=U;double v=H[0];for(double&z:H)z-=v;
 }
 for(int h=0;h<=maxh;++h){
  if(sq[h][0]==0)continue; printf("h=%3d",h);
  for(int j=0;j<8;++j){double a=sm[h][j]/rep,e=sqrt((sq[h][j]/rep-a*a)/rep);printf(" %+.4g(%.1g)",a,e);} puts("");
 }
}
