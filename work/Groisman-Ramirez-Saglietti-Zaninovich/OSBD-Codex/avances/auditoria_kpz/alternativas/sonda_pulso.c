/* Diagnóstico finito del déficit en la última fila. No entra en la prueba.
   Se usan los mismos anillos en dos alturas del proceso superior, una
   con una ventaja de edad inicial T. Las elecciones de tiempo en la tabla
   son cantidades de anillos, no duraciones físicas exactas.
   d[i] acumula el déficit en el recorrido que retrocede en cada marca,
   y at[i] es la fila inicial de ese recorrido. */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

static uint64_t seed = 0x421252514002000dULL;
static uint64_t splitmix64(void) {
    uint64_t z=(seed+=0x9e3779b97f4a7c15ULL);
    z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;
    z=(z^(z>>27))*0x94d049bb133111ebULL;
    return z^(z>>31);
}
#define INF (1LL<<60)
static void step(long long *g, int i,int j) {
    long long x=g[i], y=g[j];
    g[i]=(x<0?x:0)-1;
    g[j]=(x==INF||y==INF)?INF:y+1+(x>0?x:0);
}
static inline long long deuda(long long x) { return x<0?-x:0;}
int main(int argc,char **argv){
   int k=argc>1?atoi(argv[1]):16,m=argc>2?atoi(argv[2]):11;
   if(k<2||k>24||m<1||m>24) return 2;
   int n=1<<k,T=1<<m,mask=n-1;
   long long *a=calloc(n,sizeof(*a)),*b=calloc(n,sizeof(*b));
   long long *d=calloc(n,sizeof(*d)),*orig=calloc(n,sizeof(*orig));
   int *at=calloc(n,sizeof(*at));
   if(!a||!b||!d||!at||!orig) return 3;
   for(int i=0;i<n;i++)a[i]=b[i]=INF;
   for(int t=0;t<T;t++)for(int l=0;l<n;l++){
       int i=splitmix64()&mask; step(b,i,(i+1)&mask);
   }
   for(int i=0;i<n;i++){at[i]=i;orig[i]=b[i];}
   puts("edad q_alto q_bajo media_fin_alta frac_inf media_D D_0 D_hasta10 D_hasta100 sobrev_fin P_surv_inf");
   for(int t=0,T1=1;T1<=T;T1*=2){
      for(;t<T1;t++)for(int l=0;l<n;l++){
         int i=splitmix64()&mask,j=(i+1)&mask,h=(i-1)&mask;
         if(a[i]<b[i])return 4;
         d[i]=d[h]+deuda(b[i])-deuda(a[i]);
         at[i]=at[h];step(a,i,j);step(b,i,j);
      }
      long long sa=0,sb=0,sd=0,p=0,inf=0,z=0,z10=0,z100=0,s=0,u=0;
      for(int i=0;i<n;i++){
         sa+=deuda(a[i]);sb+=deuda(b[i]);sd+=d[i];
         if(d[i]==0)z++;
         if(d[i]<=10)z10++;
         if(d[i]<=100)z100++;
         if(a[i]==INF)inf++;else p+=a[i];
         long long y=orig[at[i]];
         if(y>=INF)u++;else if(y>=d[i]||!d[i])s++;
      }
      double v=1./n;
      printf("%d %.6f %.6f %.6f %.6f %.6f %.6f %.6f %.6f %.6f %.6f\n",
         T1,sa*v,sb*v,p*v,inf*v,sd*v,z*v,z10*v,z100*v,s*v,u*v);
      fflush(stdout);
   }
   return 0;
}
