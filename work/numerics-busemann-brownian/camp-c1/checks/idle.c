/* N7, read checks/ring.c binary output. Storage indices increase to the left.
   Usage: ./ring 1 L mu burn every count seed | ./idle L mu count */
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
enum { levels=7, tests=13, cap=128 };
static double hist[cap+1], sums[tests][3], v128;
static double prefix[3][1048576+cap+1];
int main(int argc,char **argv) {
    assert(argc==4);
    int n=atoi(argv[1]), count=atoi(argv[3]);
    double mu=strtod(argv[2],NULL), means[3]={mu,mu-.5,mu-.5};
    assert(n<=1048576 && n>=cap);
    double *z=malloc(n*2*sizeof(double));
    assert(z);
    for(int r=0;r<count;r++) {
        assert(fread(z,2*sizeof(double),n,stdin)==(size_t)n);
        for(int j=0;j<n+cap;j++) {
            int i=j%n;
            double I=z[2*i], W=fmin(I,z[2*i+1]), D=I-W;
            prefix[0][j+1]=prefix[0][j]+I-means[0];
            prefix[1][j+1]=prefix[1][j]+D-means[1];
            prefix[2][j+1]=prefix[2][j]+floor(I)-means[2];
            if(j<n) {
                int k=0;
                while(k<cap) {
                    int p=(j+k+1)%n;
                    if(z[2*p]>z[2*p+1]) break;
                    k++;
                }
                hist[k]+=W*(1-W);
            }
        }
        for(int j=0;j<n;j++) {
            double a=prefix[0][j+cap]-prefix[0][j];
            v128+=a*a;
        }
        for(int k=0;k<tests;k++) {
            int right=(k<levels)?1<<k:1<<(k-levels+1);
            int left=(k<levels)?right:1;
            for(int p=0;p<3;p++) {
                double *x=prefix[p], v=0;
                for(int j=0;j<n;j++)
                    v+=(x[j+right]-x[j])*(x[j+right+left]-x[j+right]);
                sums[k][p]+=v;
            }
        }
    }
    assert(getchar()==EOF);
    free(z);
    double a=(double)n*count;
    for(int k=cap-1;k>=0;k--) hist[k]+=hist[k+1];
    for(int k=0;k<tests;k++) {
        int right=(k<levels)?1<<k:1<<(k-levels+1);
        int left=(k<levels)?right:1;
        double d=0,t=0;
        for(int j=0;j<right;j++) {
            d+=.5*(hist[j]-hist[j+left]);
            t+=.5*(hist[j+1]-hist[j+left+1]);
        }
        printf("%d %d %.11g %.11g %.11g %.11g %.11g %.11g %.11g\n",left,right,
               sums[k][0]/a,sums[k][1]/a,sums[k][2]/a,d/a,t/a,
               v128/a/cap*right*left/n,hist[right]/a);
    }
}

