// Diagnóstico finito a tiempos de la cadena de marcas de un anillo.
// Compilar con clang++ -O3 -std=c++17. Escribe enteros binarios por stdout.
#include <algorithm>
#include <random>
#include <array>
#include <cstdio>
#include <cstdlib>
using namespace std;
int main(int argc,char** argv){
    if(argc!=5) return 1;
    constexpr int n=8192;
    int initial=atoi(argv[1]), delay=atoi(argv[2]), runs=atoi(argv[3]);
    mt19937_64 gen(strtoul(argv[4],nullptr,10));
    array<int,n> a,flux,previous;
    a.fill(initial); flux.fill(0); previous.fill(0);
    for(int t=-delay;t<runs;++t){
        flux.fill(0);
        for(int j=0;j<n;++j){
            int i=gen()&(n-1);
            int u=1+max(a[i],0);
            a[i]-=u; a[(i+1)&(n-1)]+=u; flux[i]+=u;
        }
        if(t>=0){
            fwrite(a.data(),sizeof(int),n,stdout);
            fwrite(flux.data(),sizeof(int),n,stdout);
        }
    }
}
