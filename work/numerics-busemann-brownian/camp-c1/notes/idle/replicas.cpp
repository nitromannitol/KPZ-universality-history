// P4. A conditional sample of the signed graph of (IRP4) for two finite rectangles.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
uint64_t state;
inline double uniform(){
    uint64_t z=(state+=UINT64_C(0x9e3779b97f4a7c15));
    z=(z^(z>>30))*UINT64_C(0xbf58476d1ce4e5b9);
    z=(z^(z>>27))*UINT64_C(0x94d049bb133111eb);
    return (((z^(z>>31))>>12)+.5)*0x1.0p-52;
}
struct site{
    double a,b;
    int parent;
    inline int sign()const{return a>b?1:a<b?-1:0;}
    inline double hi()const{return max(a,b);}
    inline double lo()const{return min(a,b);}
};
struct grid{
    int n,w,h,t,pin;
    vector<site> q;
    grid(int N):n(N),w(5*n+1),h(4*n+1),t(w*h-1),pin(n),q(t+1){}
    int root(int a){
        while(q[a].parent!=a){q[a].parent=q[q[a].parent].parent;a=q[a].parent;}
        return a;
    }
    void edge(int a,int b,int s){
        assert(q[a].sign()*q[b].sign()==s);
        q[root(a)].parent=root(b);
    }
    bool run(){
        q[t].a=q[t].b=0.;
        for(int j=h-1;j>=0;j--)for(int i=w-1;i>=0;i--){
            int z=j*w+i;if(z==t)continue;
            int c=i+1==w?z+w:z+1, e=j+1==h?z+1:z+w;
            q[z].a=uniform()+max(q[c].a,q[e].a);
            q[z].b=uniform()+max(q[c].b,q[e].b);
        }
        double p=q[pin].a,r=q[pin].b;
        for(int z=0;z<=t;z++){
            q[z].a-=p;q[z].b-=r;q[z].parent=z;
            assert((q[z].sign()==0)==(z==pin));
        }
        bool anti=false;
        for(int j=0;j<h;j++)for(int i=0;i<w;i++){
            int z=j*w+i;if(z==t)continue;
            int c=i+1==w?z+w:z+1,e=j+1==h?z+1:z+w;
            double dl=q[z].lo()-1,du=q[z].hi()-1;
            bool C=q[c].hi()>q[z].lo(), E=q[e].hi()>q[z].lo();
            if(C)edge(z,c,+1);
            if(E)edge(z,e,+1);
            double low=max(q[c].lo(),q[e].lo());
            bool s=q[c].hi()>=du,r=q[e].hi()>=du;
            if(low<dl){assert(c!=e);edge(c,e,-1);if(z==pin)anti=true;}
            if(low>=du)continue;
            assert(s||r);
            if(c==e||!(s&&r)){edge(z,s?c:e,+1);continue;}
            if(C||E||low<dl)continue;
            // Soft term: if child signs agree choose either. If they differ
            // choose the matching child's edge and an optional negative bond.
            if(q[c].sign()==q[e].sign())edge(z,uniform()<.5?c:e,+1);
            else{
                edge(z,q[z].sign()==q[c].sign()?c:e,+1);
                if(uniform()<.5)edge(c,e,-1);
            }
        }
        assert(root(pin)==pin);
        return anti;
    }
};
int main(int argc,char**argv){
    assert(argc==2);state=strtoull(argv[1],0,10);
    for(int n:{2,4,8,16,32,64}){
        grid g(n);int reps=min(8192,32768/n);double a[22]{};
        for(int iter=0;iter<reps;iter++){
            int opp=g.run();
            auto& q=g.q;
            double d=(q[0].a-q[0].b)*(q[2*n].a-q[2*n].b);
            a[0]+=opp;a[1]+=d;
            bool conn=g.root(0)==g.root(2*n);
            a[2]+=d*conn;a[3]+=abs(d);
            if(!conn)continue;
            bool touch=g.root(0)==g.root(n+1)||g.root(0)==g.root(n+g.w);
            int j=(opp*2+touch)*2+(d<0);
            a[4+j]+=1;
            a[12+j]+=abs(d);
        }
        printf("%d %d",n,reps);for(int j=0;j<20;j++)printf(" %.9g",a[j]/reps);
        puts("");fflush(stdout);
    }
}
