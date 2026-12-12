// Two-cut joint probabilities by exact integration of the phase staircase.
// Width L, period P from the selected case. Index increases to the left.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <complex>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <set>
#include <vector>
using namespace std;
constexpr int L=4096, P=256, K=4;
constexpr double twopi=6.28318530717958647692;
uint64_t state;
inline double uniform(){
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return (((z^(z>>31))>>12)+.5)*0x1.0p-52;
}
double x[L],w[L],lefts[P][L],verticals[P][L];
int starts[P];
void fresh(int k){
    double j=0;
    for(int i=0;i<L;i++){
        double y=j-x[i]; w[i]=uniform(); j=w[i]+max(y,0.);
    }
    double j0=j;
    int start=-1;
    for(int i=0;i<L;i++){
        double y=j-x[i];j=w[i]+max(y,0.);x[i]=w[i]+max(-y,0.);
        if(k>=0){lefts[k][i]=x[i];verticals[k][i]=j;if(x[i]>=2)start=i;}
    }
    if(k>=0){assert(start>=0);starts[k]=start;}
    assert(abs(j0-j)<1e-7);
}
struct segment {double at, val;};
struct response {
    double cut;
    vector<segment> list;
    inline void push(double at,double val){
        if(!list.empty()&&list.back().val==val)return;
        list.push_back(segment{at,val});
    }
};
double f[L],g[L],base[L];
void lower_clock(int first,int upper,double y[]){
    for(int k=upper-1;k>=first;k--){
        double z=2;
        for(int j=starts[k];j<starts[k]+L;j++){
            int i=j&(L-1);
            if(lefts[k][i]>=1)z=2;
            if(verticals[k][i]<1)z=min(z,k==upper-1?verticals[k][i]:y[i]);
            assert(z<1);
            y[i]=z;
        }
    }
}
response a[L],b[L],dummy;
inline double candidate(double u){return u-floor(u);}
void paircut(int d){
    // At the first rows z on the high side of the smaller cut we only
    // need their upper clocks (one lower clock is assigned per crossing).
    lower_clock(d,2*d,f);
    lower_clock(0,d,base);lower_clock(0,2*d,g);
    for(int i=0;i<L;i++){
        a[i].cut=1-f[i];
        a[i].list.clear();
        a[i].push(0,candidate(verticals[d-1][i]));
    }
    response* prev=a;response* curr=b;dummy.cut=1.;dummy.list={{0.,0.}};
    for(int k=d-1;k>=0;k--){
        for(int j=starts[k];j<starts[k]+L;j++){
            int i=j&(L-1),i0=(i+L-1)&(L-1);
            auto& v=curr[i];v.list.clear();
            auto& w=prev[i];
            auto& h=(j==starts[k])?dummy:curr[i0];
            int bh=(int)lefts[k][i],bw=(int)verticals[k][i];
            assert(min(bh,bw)==0);
            if(bh>=2){v=w;continue;}
            if(bw>=2){v=h;continue;}
            v.cut=max(bh?0.:h.cut,bw?0.:w.cut);
            int ih=0,iw=0;double u=0;
            while(u<1){
                int activated=(u>=v.cut);
                bool ah=bh+(u>=h.cut)==activated;
                bool aw=bw+(u>=w.cut)==activated;
                assert(ah||aw);
                double val=min(ah?h.list[ih].val:2.,aw?w.list[iw].val:2.);
                v.push(u,val);
                double nh=(ih+1<(int)h.list.size())?h.list[ih+1].at:1.;
                double nw=(iw+1<(int)w.list.size())?w.list[iw+1].at:1.;
                double nu=min(nh,nw);
                if(h.cut>u)nu=min(nu,h.cut);
                if(w.cut>u)nu=min(nu,w.cut);
                if(nu==nh)ih++;
                if(nu==nw)iw++;
                assert(nu>u);
                u=nu;
            }
            assert(v.list.front().val<1.);
        }
        swap(prev,curr);
    }
    if(prev==b)for(int i=0;i<L;i++)swap(a[i],b[i]);
    for(int i=0;i<L;i++){
        assert(a[i].cut==1.-g[i]);
        assert(a[i].list[0].val==base[i]);
    }
}
struct measured {
    double obs=0, raw=0, both=0, prob[5]{}, harm[K][K][2]{};
    int ncase=0;
    void add(const response& v,double y){
        obs++;raw+=(v.list[0].val-.5)*(y-.5);
        if(v.list.size()==1){prob[0]++;return;}
        // The nonconstant functions should be increasing in their circle lift.
        int n=v.list.size(),unique=n-(v.list[0].val==v.list[n-1].val);
        prob[min(unique-1,4)]++; ncase=max(ncase,unique);
        double last=v.list.back().val, winding=0;
        for(auto z:v.list){winding+=candidate(z.val-last);last=z.val;}
        assert(abs(winding-1)<1e-9);
        vector<double> mass(n);
        complex<double> moments[K][K][2]{};
        for(int k=0;k<n;k++){
            double lo=v.list[k].at,hi=k+1<n?v.list[k+1].at:1.;
            double gap=v.list[k].val;
            mass[k]=hi-lo;
            for(int l=0;l<k;l++){
                double q=abs(gap-v.list[l].val);
                both+=mass[k]*mass[l]*q*(1-q);
            }
            complex<double> z=polar(1.,twopi*gap),zlo=polar(1.,-twopi*lo),zhi=polar(1.,-twopi*hi);
            complex<double> tl=zlo,th=zhi;
            for(int j=0;j<K;j++){
                complex<double> pos=(tl-th)/(twopi*(j+1)),mult=z;
                for(int i=0;i<K;i++){
                    moments[i][j][0]+=mult*pos;
                    moments[i][j][1]+=mult*conj(pos);
                    mult*=z;
                }
                tl*=zlo;th*=zhi;
            }
        }
        for(int i=0;i<K;i++)for(int j=0;j<K;j++)for(int s=0;s<2;s++)
            harm[i][j][s]+=norm(moments[i][j][s])*(j+1)/(i+1);
    }
    void write(int d){
        printf("%d %.10g %.10g %d",d,raw/obs,both/obs,ncase);
        for(auto p:prob)printf(" %.10g",p/obs);
        for(int i=0;i<K;i++)for(int j=0;j<K;j++)for(int s=0;s<2;s++)printf(" %.10g",harm[i][j][s]/obs);
        puts("");
    }
};
measured results[P];
int main(int argc,char**argv){
    assert(argc==4);double mu=atof(argv[1]); state=strtoull(argv[2],0,10);int reps=atoi(argv[3]);
    double sx=0;for(auto& y:x)sx+=(y=-log(uniform()));
    for(auto& y:x)y*=mu*L/sx;
    for(int k=0;k<8192;k++)fresh(-1);
    for(int r=0;r<reps;r++){
        for(int k=P-1;k>=0;k--)fresh(k);
        for(int d=1;d*2<=P;d*=2){
            paircut(d);for(int i=0;i<L;i++)results[d].add(a[i],g[i]);
        }
    }
    for(int d=1;d*2<=P;d*=2)results[d].write(d);
}
