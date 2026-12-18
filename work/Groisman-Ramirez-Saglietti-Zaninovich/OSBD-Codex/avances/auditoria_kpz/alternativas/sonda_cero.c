/* Diagnóstico numérico, sin uso en las pruebas. Gradientes con masa igual
   a infinito y gradientes planos en el mismo anillo. Un anillo de Poisson
   global se reemplaza por su esqueleto de sitios iid. Para n potencia
   de dos. Si una masa es infinita, se transfiere íntegra y queda -1.
   El promedio restringido a masas finitas NO estima la media sin
   controlar integrabilidad uniforme. */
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
int main(int argc,char **argv) {
    int k=(argc>1?atoi(argv[1]):17), h=(argc>2?atoi(argv[2]):12);
    if (k<2 || k>23 || h<1 || h>25) return 2;
    int n=1<<k;
    long long *a=calloc(n,sizeof(*a)), *b=calloc(n,sizeof(*b));
    if (!a||!b) return 3;
    for (int i=0;i<n;i++) a[i]=INF;
    puts("edad frac_inf neg_sup pos_fin pos_hasta_100 neg_plano max_fin");
    for (long long t=0, target=1;target<=(1LL<<h);target*=2) {
        for(;t<target;t++)for(int l=0;l<n;l++){
            int i=splitmix64()&(n-1), j=(i+1)&(n-1);
            step(a,i,j);step(b,i,j);
        }
        long long na=0,pa=0,ca=0,nb=0,ma=0;
        int c=0;
        for(int i=0;i<n;i++){
            long long x=a[i],y=b[i];
            if(x==INF) c++;
            else if(x<0) na-=x;
            else {pa+=x;ma=ma>x?ma:x;}
            if(x>0) ca+=x>100?100:x;
            if(y<0) nb-=y;
            if(x<y) return 4;
        }
        printf("%lld %.7f %.6f %.6f %.6f %.6f %lld\n",target,c/(double)n,
            na/(double)n,pa/(double)n,ca/(double)n,nb/(double)n,ma);
        fflush(stdout);
    }
    free(a);free(b);
    return 0;
}

