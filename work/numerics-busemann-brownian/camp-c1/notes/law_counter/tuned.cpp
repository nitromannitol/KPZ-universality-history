#include <algorithm>
#include <array>
#include <cmath>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>

using Word = std::array<int,4>;
int L = 3;
int cutoff = 20;
int total(Word x) {return std::accumulate(x.begin(),x.end(),0);}
Word canonical(Word x){
    Word a=x;
    for(int d : {1,-1})for(int j=0;j<L;++j){
        Word y{};
        for(int i=0;i<L;++i)y[i]=x[(j+d*i+L)%L];
        a=std::min(a,y);
    }
    return a;
}
Word envelope(Word x){
    Word a{};
    for(int i=0;i<L;++i)a[i]=std::min(x[i],x[(i+1)%L]);
    return canonical(a);
}
long double transition(Word m, Word y){
    int shift=0;
    for(int i=0;i<L;++i)shift=std::max(shift,m[i]-y[i]);
    int exponent=total(y)-total(m)+L*shift;
    int ties=0;
    for(int i=0;i<L;++i)if(m[i]-y[i]==shift)++ties;
    long double constant=1;
    for(int i=0;i<L;++i)constant/=3.L;
    return std::ldexp(constant,-exponent)*((1<<ties)+1.L/((1<<L)-1));
}
void print(Word a){
    for(int i=0;i<L;++i)std::cout<<a[i]<<(i+1<L?",":"");
}
int main(int argc,char**argv){
    if(argc!=3)return 1;
    L=std::atoi(argv[1]);cutoff=std::atoi(argv[2]);
    if(L!=3&&L!=4)return 1;
    std::cout<<std::setprecision(15)<<"width "<<L<<" cutoff "<<cutoff<<"\n";
    std::vector<std::pair<Word,int>> images;
    std::vector<Word> states;
    std::map<Word,int> indices;
    int count=1;for(int i=0;i<L;++i)count*=cutoff+1;
    for(int code=0;code<count;++code){
        Word a{};
        int k=code;
        for(int i=0;i<L;++i)a[i]=k%(cutoff+1),k/=cutoff+1;
        if(*std::min_element(a.begin(),a.begin()+L)!=0)continue;
        Word m=envelope(a);
        if(!indices.count(m)){indices[m]=states.size();states.push_back(m);}
        images.emplace_back(a,indices[m]);
    }
    const int n=states.size();
    std::cout<<"states "<<n<<" images "<<images.size()<<"\n";
    std::vector<std::vector<long double>> P(n,std::vector<long double>(n));
    for(int i=0;i<n;++i)for(auto &[y,j]:images)P[i][j]+=transition(states[i],y);
    std::vector<long double> p(n),b(n);
    p[0]=1;
    for(int iter=0;iter<1000;++iter){
        std::fill(b.begin(),b.end(),0.L);
        for(int i=0;i<n;++i)for(int j=0;j<n;++j)b[j]+=p[i]*P[i][j];
        long double mass=std::accumulate(b.begin(),b.end(),0.L),diff=0;
        for(int i=0;i<n;++i){b[i]/=mass;diff+=std::abs(b[i]-p[i]);}
        p.swap(b);
        if(diff<1e-17L){std::cout<<"iterations "<<iter<<" norm "<<mass<<" change "<<diff<<"\n";break;}
    }
    auto pi=[&](Word y){
        long double v=0;
        for(int i=0;i<n;++i){
            long double t=0;
            for(int d:{1,-1})for(int j=0;j<L;++j){
                Word x{};
                for(int k=0;k<L;++k)x[k]=states[i][(j+d*k+L)%L];
                t+=transition(x,y);
            }
            v+=p[i]*t/(2*L);
        }
        return v;
    };
    for(int k=0;k<=std::min(cutoff-1,12);++k){
        Word m{};m[L-1]=k;
        std::cout<<"k "<<k<<" envelope.p*4^k "<<std::ldexp(p[indices[m]],2*k);
        for(auto z:{Word{0,0,0,0},Word{0,1,0,0},Word{0,2,0,0},Word{0,1,2,0}}){
            if(L==3&&z[2]!=0)continue;
            z[L-1]=k;
            auto r=pi(z);
            z[L-1]++;
            std::cout<<" ratio "<<pi(z)/r;
        }
        std::cout<<"\n";
    }
}
