#include <array>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
#include <algorithm>
int main(){
 std::mt19937_64 random(34005);
 std::uniform_real_distribution<double> uni;
 for(int h : {6,10,20,50,100,200}){
  for(int rr : {1,h/6}){
  int n=std::min(500000,100000000/(h*h));
  std::vector<std::vector<double>> g(3,std::vector<double>(h+2*rr+1));
  long long counts[8]={}; double vals[5]={};
  for(int r=0;r<n;r++){
   for(int j=0;j<3;j++){std::fill(g[j].begin(),g[j].end(),-999);g[j][j*rr]=0;}
   for(int i=0;i<h;i++){
    for(int k=0;k<=i+2*rr;k++){
     double x=uni(random); for(auto &v:g)v[k]+=x;
    }
    for(auto &v:g) for(int k=i+2*rr;k>=0;k--) v[k+1]=std::max(v[k],v[k+1]);
   }
   double z[2][2]; int targets[3]={2*rr, rr+h/2, h};
   for(int i=0;i<2;i++) for(int j=0;j<2;j++){
    int l=targets[j],b=targets[j+1];
    z[i][j]=g[i][l]-g[i+1][l]+g[i+1][b]-g[i][b];
   }
   auto [a,b]=z[0]; auto [c,d]=z[1];
   vals[0]+=a*d;vals[1]+=b*c;
   if(b>1e-8&&c>1e-8){
    counts[0]++;counts[1]+=(a<1e-8&&d<1e-8);counts[2]+=(a<1e-8);
    counts[3]+=(d<1e-8);counts[4]+=(a*d<b*c-1e-8);
    vals[2]+=a*c;vals[3]+=b*d;vals[4]+=b*c;
    if(h==6&&d<1e-8&&counts[3]==1) printf("example %f %f / %f %f\n",a,b,c,d);
   }
  }
  printf("h=%d x=%d n=%d b,c>0=%lld a,d=0=%lld a=0=%lld d=0=%lld ad<bc=%lld Ead=%f Ebc=%f\n",h,rr,n,counts[0],counts[1],counts[2],counts[3],counts[4],vals[0]/n,vals[1]/n);fflush(stdout);
 }
 }
}
