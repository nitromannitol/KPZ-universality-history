#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iomanip>
#include <iostream>
#include <queue>
#include <random>
#include <tuple>
#include <utility>
#include <vector>

constexpr int length=1024, samples=4096;
constexpr double burn=8192, gap=2.375;
using Pair=std::pair<double,int>;
using namespace std;
int main(int argc, char** argv) {
    assert(argc==4);
    int law=stoi(argv[1]), count=stoi(argv[2]);
    mt19937_64 gen(stoull(argv[3]));
    auto U=[&](){return uniform_real_distribution<double>(0,1)(gen);};
    const double density=double(count)/length;
    array<int,length> x{};
    array<double,length> start{},end{};
    for(int i=0;i<length;i++) x[i]= ((i+1)*count/length-i*count/length);
    if(law==0) shuffle(x.begin(),x.end(),gen);
    auto idx=[](int i){ return i&(length-1); };
    auto active=[&](int i){return (1-x[idx(i-1)])*x[idx(i)];};
    priority_queue<Pair,vector<Pair>,greater<Pair>> heap;
    auto insert=[&](int i,double t) {
        i=idx(i);
        if(active(i)){
            assert(end[i]==0);
            start[i]=t;
            const double delay=law ? U() : -0.5*log1p(-U());
            end[i]=t+delay;
            heap.emplace(end[i],i);
        }
    };
    for(int i=0;i<length;i++) insert(i,0);
    vector<int> lengths={1,2,3,4,5,6,7,8,12,16,24,32,48,64,96,128};
    vector<array<double,8>> total(lengths.size());
    long long jumps=0;
    double act=0,age=0;
    for(int it=0;it<samples;it++){
        double t=burn+gap*(it+1);
        while(heap.top().first<=t) {
            auto [s,i]=heap.top();
            heap.pop();
            assert(active(i) && end[i]==s);
            if(s>=burn) jumps++;
            end[i]=0;
            swap(x[idx(i-1)],x[i]);
            insert(i-1,s);
            insert(i+1,s);
        }
        array<int,length> c,d;
        array<double,length> a;
        array<int,length*2+1> countprefix{};
        for(int i=0;i<length;i++){
            c[i]=active(i);
            d[i]=abs(x[i]-x[idx(i-1)]);
            a[i]=c[i] ? t-start[i] : 0;
            act+=c[i]; age+=a[i];
        }
        for(int i=0;i<2*length;i++)countprefix[i+1]=countprefix[i]+x[idx(i)];
        for(size_t k=0;k<lengths.size();k++){
            int n=lengths[k];
            auto &b=total[k];
            for(int i=0;i<length;i++) {
                int j=idx(i+n);
                double s=countprefix[i+n]-countprefix[i]-density*n;
                double shifted=s+a[j]-a[i];
                b[0]+=s*s; b[1]+=s*s*s*s;
                b[2]+=(x[i]-density)*(x[j]-density);
                b[3]+=a[i]*c[j]+a[j]*c[i];
                b[4]+=s*(d[j]-d[i])*0.5;
                b[5]+=shifted*shifted;
                b[6]+=s*(countprefix[i+2*n]-countprefix[i+n]-density*n);
                b[7]+=(a[i]-c[i]/3.)*(a[j]-c[j]/3.);
            }
        }
    }
    const double q=length*samples;
    cout<<setprecision(12);
    for(size_t k=0;k<lengths.size();k++){
        cout<<lengths[k]<<' '<<jumps/(q*gap)<<' '<<act/q<<' '<<age/q;
        for(double y:total[k])cout<<' '<<y/q;
        cout<<'\n';
    }
}
