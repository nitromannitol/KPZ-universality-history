#include <algorithm>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
int main(){
 constexpr int n=2048, h=2048, runs=32, width=2*n;
 mt19937_64 rng(707007);
 auto unif=[&](){return (rng()>>11)*0x1p-53;};
 vector<float> d((h+1)*width);
 vector<double> layer(width),tmp(width);
 auto step=[&](int t){
  for(int j=0;j<width;++j){
   double a=layer[(j+1)%width], b=layer[j], x=max(a,b)+unif();
   if(t>=0)d[t*width+j]=x-a;
   tmp[j]=x;
  }
  layer.swap(tmp);
 };
 for(int k=0;k<3*h;++k)step(-1);
 for(int k=0;k<runs;++k){
  auto top=layer;
  for(int t=h-1;t>=0;--t)step(t);
  vector<double> mean(5),err(5),maxerr(5);
  for(int start=0;start<width;start+=16){
   for(int choice=0;choice<5;++choice){
    int i=start;
    for(int t=0;t<h;++t){
     if(d[t*width+(i%width)]<=1)i++;
     else if(choice==0){}
    }
    double s=(i-start)*1./h, score=layer[start]-top[i%width];
    mean[choice]+=s; err[choice]+=i-start-score;
    maxerr[choice]=max(maxerr[choice],abs(i-start-score));
    break;
   }
  }
  printf("run %d east fraction %.6f, average excess east %.4f, max abs %.4f\n",k,mean[0]*16/width,err[0]*16/width,maxerr[0]);
 }
}
