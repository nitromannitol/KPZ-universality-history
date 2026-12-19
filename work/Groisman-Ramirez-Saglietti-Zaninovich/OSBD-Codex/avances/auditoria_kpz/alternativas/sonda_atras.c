/* Exploración sin certificado de una ventana W detrás de la punta.
   La última fila izquierda sólo recibe marcas unitarias propias. */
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
int main(int argc,char **argv) {
   int W=(argc>1?atoi(argv[1]):256), S=(argc>2?atoi(argv[2]):200000);
   if(W<4||W>65536||S<100) return 2;
   long long *g=calloc(W+1,sizeof(*g)), *s=calloc(W+1,sizeof(*g)), *q=calloc(W+1,sizeof(*g)), *n=calloc(W+1,sizeof(*g));
   if(!g||!q||!s||!n) return 4;
   int b=0,t=-10*W;
   while(t<S){
      int k=splitmix64()%(W+2);
      int j=(b+k)%(W+1),l=(j+W)%(W+1);
      if(k==W+1){
         b=(b+W)%(W+1);
         g[b]=-1;
         t++;
      }else if(k<W){
         long long x=g[j];
         if(t>=0){s[k]+=x;n[k]++;q[k]+=(x<0?-x:0);}
         g[j]=(x<0?x:0)-1;
         if(k>0) g[l]+=1+(x>0?x:0);
      }else g[l]++;
   }
   puts("j m q v");
   for(int k=0;k<W;k++)if(k<12||!(k&(k-1))||!(k%16)){
      double a=1./n[k];
      printf("%d %.6f %.6f %.6f\n",k,s[k]*a,q[k]*a,1+(s[k]+q[k])*a);
   }
   free(g);free(n);free(q);free(s);
}
