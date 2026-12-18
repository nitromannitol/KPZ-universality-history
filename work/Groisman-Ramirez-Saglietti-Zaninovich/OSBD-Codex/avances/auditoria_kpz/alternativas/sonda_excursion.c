/* Exploración de excursiones finitas. No interviene en ninguna demostración.
   Condicional a k subidas y k bajadas, la primera subida ya se dio.
   La palabra de 2k-1 símbolos se toma por el lema cíclico.
   Entre cambios del ancho se pagan todas las marcas interiores.
   El tiempo se promedia dados los órdenes de los sucesos para estimar
   la covarianza. Sistema con pared a tasa uno. */
#include <assert.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static uint64_t state=0x88311520a4f779fcULL;
static uint64_t random_word(void){
    uint64_t z=(state+=0x9e3779b97f4a7c15ULL);
    z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;
    z=(z^(z>>27))*0x94d049bb133111ebULL;
    return z^(z>>31);
}
static int below(int n){
    uint64_t m=n,r,lim=(-m)%m;
    do{r=random_word();}while(r<lim);
    return (int)(r%m);
}
static int draw(int *w,int k){
    int n=2*k-1,i,mu=0,at=0,y=0;
    for(i=0;i<n;i++){
        int l=below(i+1);
        if(l<i)w[i]=w[l];
        w[l]=(i<k-1)?1:-1;
    }
    for(i=0;i<n;i++){
        y+=w[i];
        if(y<mu){mu=y;at=i+1;}
    }
    return at%n;
}
static void series(int k,int n){
    int *w=malloc((2*k-1)*sizeof(int)),*h=malloc((k+1)*sizeof(int));
    if(!w||!h)exit(3);
    double a=0,b=0,c=0,d=0;
    for(int l=0;l<n;l++){
        int i=0,j=1,start=draw(w,k);
        double t=0;
        h[0]=0; h[1]=1;
        for(int x=0;x<2*k-1;x++){
            int wid=j-i,q;
            assert(wid>0);
            do{
                t+=1./(wid+2);
                q=below(wid+2);
                if(q>=2){
                    int v=i+q-1;
                    h[v]=1+(h[v]>h[v-1]?h[v]:h[v-1]);
                }
            }while(q>=2);
            if(w[(start+x)%(2*k-1)]==1){
                h[j+1]=1+h[j];j++;
            }else{
                i++;h[i]=1+(h[i]>h[i-1]?h[i]:h[i-1]);
            }
        }
        assert(i==k&&j==k);
        double z=h[k]-2.55*k;
        a+=z;b+=z*z;c+=(t-k+.5)*z;d+=(t-k+.5);
    }
    a/=n;b/=n;c/=n;d/=n;
    printf("%d %d %.7f %.7f %.7f %.7f %.7f\n",
       k,n,2.55+a/k,sqrt((b-a*a)/(n-1))/k,(b-a*a)/k,
       4*(c-a*d)/(2*k-1),d);
    fflush(stdout);
    free(w);free(h);
}
int main(int argc,char **argv){
    int m=argc>1?atoi(argv[1]):10, base=argc>2?atoi(argv[2]):200000;
    if(m<0||m>16||base<100||base>200000000)return 2;
    puts("k n EF/k error var/k cov_t_div_var_t error_t");
    for(int i=0;i<=m;i++){
        int k=1<<i,n=(int)(base/pow(k,.9));
        series(k,n>160?n:160);
    }
}

