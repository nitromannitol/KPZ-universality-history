/* Numerical comparison of affine profiles on a ring, one shared sequence
 * of locations. Time measured in arrivals per site. For the last tilt,
 * take the leading and constant coefficients of the height increment. */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <math.h>
#define N 65536
#define D 7
#define BIG 1000000000LL
static int64_t h[N][D], d[D]={0,1,2,3,5,10,BIG};
int main(int argc,char **argv){
  int lateral=argc>1?atoi(argv[1]):0;
  srand48(789);
  for(int s=1;s<=4096;s++){
    for(int n=0;n<N;n++){
      int i=(lrand48() >> 7)&(N-1);
      int l=(i+N-1)&(N-1),r=(i+1)&(N-1);
      for(int k=0;k<D;k++){
        int64_t x=h[i][k]+1, y=h[l][k]-d[k]+lateral,z=h[r][k]+d[k]+lateral;
        if(x<y)x=y;
        if(x<z)x=z;
        h[i][k]=x;
      }
    }
    if(s&(s-1))continue;
    for(int k=0;k<D;k++){
      double m=0,c=0,b=0,q=0,z=0;
      for(int i=0;i<N;i++){
        int j=(i+N-1)&(N-1);
        int64_t y=h[i][k]-h[j][k]+d[k];
        double a=remainder((double)h[i][k],BIG);
        m+=a;
        if(y>=BIG/2){b++;continue;}
        z+=1;
        c+=y;
        q+=y*y;
      }
      printf("%5d %2lld   f_t - d %.6f   finite mean %.5f  sd %.5f   jumps %.0f\n",s,d[k]%BIG,m/(N*s)-d[k]%BIG,c/z,sqrt(q/z-c*c/(z*z)),b);
    }
    fflush(stdout);
  }
}
