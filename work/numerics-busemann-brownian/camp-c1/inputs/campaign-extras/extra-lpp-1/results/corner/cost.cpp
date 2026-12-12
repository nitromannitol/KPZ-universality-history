// Numerical diagnostic for finite periodic queues only. No asymptotic conclusions.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
struct Mark { int site; double mass; };
struct Measures {
    vector<Mark> list, next;
    vector<vector<Mark>> per;
    vector<int> first;
    double full;
    int n;
    Measures(int n,double q,mt19937_64& eng): per(n),first(n),full(n*q),n(n) {
        vector<int> order(n); iota(order.begin(),order.end(),0);
        shuffle(order.begin(),order.end(),eng);
        for(int i:order) list.push_back({i,q});
    }
    void add(int i,double m) {
        if (m<1.e-12) return;
        if (!next.empty()&&next.back().site==i) next.back().mass+=m;
        else next.push_back({i,m});
    }
    void step(vector<double>& cap, bool positive) {
        next.clear();
        for(auto [i,m]:list) {
            while(m>1.e-12) {
                int k=i;
                if(positive){
                    double amount=m;
                    while(cap[k]>1.e-12) {
                        amount=min(amount,cap[k]);
                        if(--k<0)k=n-1;
                        assert(k!=i);
                    }
                    add(k,amount);m-=amount;
                    for(int j=i;j!=k;j=j?j-1:n-1)cap[j]-=amount;
                } else {
                    while(cap[k]<=1.e-12) {
                        if(--k<0)k=n-1;
                        assert(k!=i);
                    }
                    double amount=min(m,cap[k]);
                    add(k,amount);m-=amount;cap[k]-=amount;
                }
            }
        }
        list.swap(next);
    }
    void prepare() {
        for(auto& vec:per)vec.clear();
        fill(first.begin(),first.end(),int(list.size()));
        double total=0;
        for(int k=0;k<int(list.size());k++) {
            auto [i,m]=list[k];first[i]=min(first[i],k);
            total+=m;
            per[i].push_back({k,m+(per[i].empty()?0.:per[i].back().mass)});
        }
        if(abs(total-full)>1.e-5){fprintf(stderr,"mass drift %.17g\n",total-full);exit(3);}
    }
    double before(int i,int rank) const {
        auto &v=per[i];if(v.empty()||v[0].site>=rank)return 0;
        auto it=lower_bound(v.begin(),v.end(),rank,[](const Mark& a,int b){return a.site<b;});
        return (it-1)->mass;
    }
};
int main(int argc,char**argv) {
    if(argc<8){fprintf(stderr,"usage law ring mean radius burn steps seed\n");return 1;}
    string law=argv[1];int n=atoi(argv[2]);double mu=atof(argv[3]),q=atof(argv[4]);
    int burn=atoi(argv[5]),steps=atoi(argv[6]);
    mt19937_64 eng(strtoull(argv[7],nullptr,10));
    vector<double> W(n),A(n,mu),D(n),R(n);
    uniform_real_distribution<double> U(0.,1.);
    exponential_distribution<double> E(1.);
    Measures pos(n,q,eng),neg(n,q,eng);
    int J=min(512,n/4);
    vector<double> sumU(J),sumV(J),sumP(J),sumBoth(J),sumSquare(J);
    vector<int> rankP(n),rankN(n);
    double tests=0,nmarks=0;
    for(int step=0;step<burn+steps;step++) {
        double avg=0;
        for(double& w:W){w=law=="exp"?E(eng):U(eng);avg+=w;}
        if(avg>=n*(mu-q)){fprintf(stderr,"unstable service row\n");return 2;}
        double H=0;
        for(int i=n-1;i>=0;i--)H=W[i]+max(0.,H-A[i]);
        for(int i=n-1;i>=0;i--) {
            R[i]=max(0.,H-A[i]);D[i]=max(0.,A[i]-H);
            H=W[i]+R[i];A[i]=W[i]+D[i];
        }
        pos.step(R,true);neg.step(D,false);
        if(step<burn || (step-burn)%10)continue;
        pos.prepare();neg.prepare();tests+=n;
        nmarks+=pos.list.size()+neg.list.size();
        rankP=pos.first;rankN=neg.first;
        for(int j=2;j<J;j++) {
            // first mark in (left,right), represented relative to right
            for(int i=0;i<n;i++) {
                int left=(i-j+n)%n, im=i?i-1:n-1;
                rankP[i]=min(rankP[i],pos.first[(left+1)%n]);
                rankN[i]=min(rankN[i],neg.first[(left+1)%n]);
                // i itself should be excluded from the middle
                if(j==2){rankP[i]=pos.first[im];rankN[i]=neg.first[im];}
                double u=neg.before(i,rankN[i]),v=pos.before(left,rankP[i]);
                sumU[j]+=u;sumV[j]+=v;sumP[j]+=u*v;
                sumBoth[j]+=(u*v>1.e-16);sumSquare[j]+=u*u*v*v;
            }
        }
    }
    printf("# finite ring %s n=%d mu=%g q=%g observations=%.0f average_marks_per_site=%.5g\n",law.c_str(),n,mu,q,tests,nmarks/tests);
    printf("# first_j last_j mean_u mean_v probability_both joint_product j2_product dyadic_sum\n");
    for(int j=2;j<J;j*=2) {
        double su=0,sv=0,sp=0,sb=0,weighted=0;
        for(int k=j;k<min(2*j,J);k++) {su+=sumU[k];sv+=sumV[k];sp+=sumP[k];sb+=sumBoth[k];weighted+=k*k*sumP[k];}
        double den=tests*(min(2*j,J)-j);
        printf("%4d %4d %.6g %.6g %.6g %.6g %.6g %.6g\n",j,min(2*j,J)-1,su/den,sv/den,sb/den,sp/den,weighted/den,sp/tests);
    }
}
