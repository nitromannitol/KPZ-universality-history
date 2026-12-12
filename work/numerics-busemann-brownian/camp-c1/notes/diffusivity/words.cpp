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
    array<long long,1024> hist{};
    for(int it=0;it<samples;it++){
        double t=burn+gap*(it+1);
        while(heap.top().first<=t) {
            auto [s,i]=heap.top();
            heap.pop();
            assert(active(i) && end[i]==s);

            end[i]=0;
            swap(x[idx(i-1)],x[i]);
            insert(i-1,s);
            insert(i+1,s);
        }
        int mask=0;
        for(int j=-9;j<length;j++){
            mask=((mask<<1)|x[idx(j)])&1023;
            if(j>=0)hist[mask]++;
        }
    }
    for(auto v:hist)cout<<v<<' ';
    cout<<'\n';
}
