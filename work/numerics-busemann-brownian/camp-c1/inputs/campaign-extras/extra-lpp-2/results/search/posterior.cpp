// Conditional means on finite histories in the antidiagonal iteration for Bernoulli jumps.
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;
int main(int argc,char** argv){
 if(argc<3)return 1;
 const double p=atof(argv[1]);
 const int T=atoi(argv[2]),N=2048,A=4, B=8, K=32;
 mt19937_64 rng(443);
 unsigned long long cut=(long double)(~0ULL)*p;
 vector<int>D(N),V(N);
 vector<vector<int>>H(K+1,vector<int>(N));
 long long c[A*A+1][B]={}, s[A*A+1][B][4]={}; double sum=0;
 for(int t=0;t<T;t++){
   vector<int>&Z=H[t%(K+1)];
   for(int i=0;i<N;i++){
     int w=(rng()<cut);
     Z[i]=w+max(0,D[i]);V[i]=w+max(0,-D[i]);
   }
   for(int i=0;i<N;i++)D[i]=Z[i]-V[(i+1)%N];
   if(t<T/4||t<K||t%2==1)continue;
   for(int i=0;i<N;i++){
     int h[8];
     for(int j=0;j<8;j++)h[j]=H[(t-j)%(K+1)][(i+j)%N];
     int u=min(h[4],B-1),v=A*min(h[5],A-1)+min(h[6],A-1);
     sum+=h[4];
     c[v][u]++;c[A*A][u]++;
     for(int a=0;a<4;a++) {s[v][u][a]+=h[3-a]; s[A*A][u][a]+=h[3-a];}
   }
 }
 auto show=[&](int i){
    printf("history %d %d\n",i/A,i%A);
    for(int j=0;j<B;j++){
      printf("%d %ld",j,(long)c[i][j]);
      for(int k=0;k<4;k++)printf(" %.5f",double(s[i][j][k])/max(1LL,c[i][j]));
      puts("");
    }
 };
 show(A*A);
 for(int i=0;i<A*A;i++) show(i);
}
