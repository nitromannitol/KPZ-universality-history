// Build with g++ -std=c++17 -O3 -Wall ringrank.cpp -o ringrank
// Run with ./ringrank >d7.out
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <map>
#include <utility>
#include <vector>
using namespace std;

constexpr int PRIME=1000003;
int mod(long long x) { x%=PRIME; return x<0?x+PRIME:x; }
int mul(int x,int y) { return int(1LL*x*y%PRIME); }
int inv(int x) {
    assert(x>0 && x<PRIME);
    int z=1;
    for(int n=PRIME-2;n;n>>=1,x=mul(x,x)) if(n&1) z=mul(x,z);
    assert(z!=0); return z;
}
using Matrix = vector<vector<int>>;
int eliminate(Matrix &a,int cols) {
    int h=a.size(),w=a.at(0).size(), r=0;
    for(int j=0;j<cols && r<h;++j) {
        int k=r; while(k<h&&!a[k][j]) ++k;
        if(k==h) continue;
        swap(a[k],a[r]);
        int v=inv(a[r][j]);
        for(int l=j;l<w;++l)a[r][l]=mul(a[r][l],v);
        for(int i=r+1;i<h;++i) {
            int b=a[i][j]; if(!b)continue;
            for(int l=j;l<w;++l) a[i][l]=(a[i][l]+PRIME-mul(a[r][l],b))%PRIME;
        }
        ++r;
    }
    return r;
}

struct Ring {
    int n,mask,half;
    int next(int x)const { return ((x>>1)|((x&1)<<(n-1)))&mask; }
    int prev(int x)const { return ((x<<1)|(x>>(n-1)))&mask; }
    int active(int x)const {return x&~next(x);}
    int valley(int x)const {return next(x)&~x;}
    int code(int x,int y)const {return x|(y<<n);}
    int canon(int x,int y)const {
        int best=code(x,y);
        for(int i=1;i<n;++i){x=prev(x);y=prev(y);best=min(best,code(x,y));}
        return best;
    }
    // ph=false marks the previous successful jumps, ph=true marks active phase one.
    bool ph;
    vector<pair<int,int>> reps,states;
    map<int,int> index,orbit; vector<int> mult;
    Ring(int len,bool phase):n(len),mask((1<<n)-1),half((1<<(n/2))-1),ph(phase) {
        for(int x=0;x<=mask;++x) if(__builtin_popcount(x)==n/2){
            int f=ph?active(x):valley(x);
            for(int y=f;;y=(y-1)&f){
                int c=canon(x,y);
                if(!orbit.count(c)){orbit[c]=reps.size();reps.push_back({x,y});mult.push_back(0);}
                index[code(x,y)]=orbit[c];mult[orbit[c]]++;
                states.push_back({x,y});
                if(!y)break;
            }
        }
    }
    int id(int x,int y)const {return index.at(code(x,y));}
    void run(const char* label,int a,int b,int c,int d,int denom) {
        int z=inv(denom);
        int p[2][3]={{mul(a,z),mul(b,z),mul(denom-a-b,z)},{mul(c,z),mul(d,z),mul(denom-c-d,z)}};
        int h=reps.size();
        Matrix m(h,vector<int>(h+1));
        for(int i=0;i<h;++i) {
            auto [x,y]=reps[i];
            int u=active(x), s=0;
            int bits=ph?y:(u&~(prev(y)|next(y)));
            auto rec=[&](auto&& self,int r,int jumps,int ones,int prob)->void{
                if(!prob)return;
                if(!r){
                    int xx=x^jumps^prev(jumps), yy=ph?ones:jumps;
                    int j=id(xx,yy); m[j][i]=(m[j][i]+prob)%PRIME;
                    s=(s+prob)%PRIME;return;
                }
                int bit=r&-r, k=(bits&bit)?1:0;
                self(self,r^bit,jumps,ones,mul(prob,p[k][0]));
                self(self,r^bit,jumps,ones|bit,mul(prob,p[k][1]));
                self(self,r^bit,jumps|bit,ones,mul(prob,p[k][2]));
            };
            rec(rec,u,0,0,1);assert(s==1);
            m[i][i]=mod(m[i][i]-1);
        }
        Matrix orig=m;
        fill(m.back().begin(),m.back().end(),1);
        int rk=eliminate(m,h);
        printf("%-15s n %2d model %d orbits %4d rank %4d",label,n,ph,h,rk);
        if(rk!=h){puts(" singular");return;}
        vector<int> pi(h);
        for(int i=h-1;i>=0;--i) {
            long long a=m[i][h];for(int j=i+1;j<h;++j)a-=mul(pi[j],m[i][j]);
            pi[i]=mod(a);
        }
        for(int i=0;i<h;++i){
            long long s=0;
            for(int j=0;j<h;++j)s+=mul(orig[i][j],pi[j]);
            assert(mod(s)==0);
        }
        for(int i=0;i<h;++i)pi[i]=mul(pi[i],inv(mult[i]));
        map<int,int> word, tile;
        for(auto [x,y]:states){
            int u=x&half, v=y&half;
            if(__builtin_popcount(u)!=n/4)continue;
            if(!word.count(u))word[u]=word.size();
            if(v&(1<<(n/2-1)))continue;
            // Current active tiles cannot cross cuts when each half starts with a particle.
            if(ph&&!(u&1))continue;
            int b=code(u,v);if(!tile.count(b))tile[b]=tile.size();
        }
        Matrix occ(word.size(),vector<int>(word.size())), mark(tile.size(),vector<int>(tile.size()));
        for(auto [x,y]:states){
            int u=x&half,v=x>>(n/2);
            if(__builtin_popcount(u)!=n/4)continue;
            int i=word.at(u), j=word.at(v), t=pi[id(x,y)];
            occ[i][j]=(occ[i][j]+t)%PRIME;
            if(y&((1<<(n/2-1))|(1<<(n-1))))continue;
            if(ph&&(!(u&1)||!(v&1)))continue;
            i=tile.at(code(u,y&half));j=tile.at(code(v,y>>(n/2)));
            mark[i][j]=(mark[i][j]+t)%PRIME;
        }
        printf(" occ %d/%zu tile %d/%zu\n",eliminate(occ,occ.size()),occ.size(),eliminate(mark,mark.size()),mark.size());
        fflush(stdout);
    }
};
int main() {
    for(int n:{4,8,12}) {
        Ring marked(n,false), active(n,true);
        // A marked-01 rule uses the two row sums as failure probabilities at fresh and old.
        marked.run("geometric",1,0,1,0,2);
        marked.run("W=1,2",1,0,0,0,2);
        marked.run("r=1/3,p=2/3",2,0,1,0,3);
        marked.run("r=2/3,p=1/3",1,0,2,0,3);
        marked.run("r=1/4,p=1/2",3,0,2,0,4);
        marked.run("r=3/4,p=1/2",1,0,2,0,4);
        active.run("two geom",1,1,0,1,2);
        active.run("phase A",1,1,0,1,3);
        active.run("phase B",1,1,0,3,4);
        active.run("phase C",1,2,1,1,4);
    }
}
