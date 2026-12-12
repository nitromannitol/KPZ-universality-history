/* N8, finite level point-to-line rewards for uniform vertex weights, terminal omitted.
   gcc -O3 -std=c11 n8_shape.c -o n8_shape -lm
   nice -n 12 ./n8_shape 96 194071 >n8_shape.tsv
   columns seed,n,leftmost_parabolic_argmax_fraction,half_value,central_value,
   101 normalized maxima of L minus (0,.01,...,1)*horizontal displacement */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <assert.h>
enum {N=8192};
static uint64_t state;
static inline double uniform_draw(void){
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return ((z^(z>>31))>>12)*0x1.0p-52+0x1.0p-53;
}
static double a[N+2],v[N+2];
int main(int argc,char**argv){
    assert(argc==3);
    int count=atoi(argv[1]),start=atoi(argv[2]);
    for(int s=start;s<start+count;s++){
        state=(uint64_t)s;
        a[0]=0;
        for(int n=1;n<=N;n++){
            for(int i=0;i<n;i++)v[i]=a[i]+uniform_draw();
            a[0]=v[0];a[n]=v[n-1];
            for(int i=1;i<n;i++)a[i]=v[i]>v[i-1]?v[i]:v[i-1];
            if(n<512||(n&(n-1)))continue;
            double best=-1;int arg=-1;
            for(int i=0;i<=n/2;i++){
                double d=(double)i/n-.5;double y=a[i]/n+d*d;
                if(y>best){best=y;arg=i;}
            }
            printf("%d %d %.12g %.12g %.12g",s,n,(double)arg/n,best,a[n/2]/n);
            for(int j=0;j<=100;j++){
                double h=0;
                for(int i=0;i<=n;i++){double x=a[i]-.01*j*i;if(x>h)h=x;}
                printf(" %.12g",h/n);
            }
            printf("\n");fflush(stdout);
        }
    }
    return 0;
}
