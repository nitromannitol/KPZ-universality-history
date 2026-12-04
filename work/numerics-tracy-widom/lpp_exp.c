/* Exponential directed LPP: L(n,n) = max over up-right paths from (1,1) to (n,n)
   of the sum of i.i.d. Exp(1) vertex weights, both endpoints included.
   Usage: lpp_exp n nsamples seed outfile   (writes nsamples doubles, binary) */
#include <stdio.h>
#include <stdlib.h>
#include "rng.h"
int main(int argc, char **argv) {
    if (argc != 5) { fprintf(stderr, "usage: %s n nsamples seed outfile\n", argv[0]); return 1; }
    int n = atoi(argv[1]); long ns = atol(argv[2]); seed_rng(strtoull(argv[3], 0, 10));
    double *L = malloc(n * sizeof(double)), *out = malloc(ns * sizeof(double));
    for (long s = 0; s < ns; s++) {
        for (int j = 0; j < n; j++) L[j] = 0.0;
        for (int i = 0; i < n; i++) {
            double left = 0.0;
            for (int j = 0; j < n; j++) {
                double up = L[j];
                left = (up > left ? up : left) + exp_rv();
                L[j] = left;
            }
        }
        out[s] = L[n - 1];
    }
    FILE *f = fopen(argv[4], "wb"); fwrite(out, sizeof(double), ns, f); fclose(f);
    return 0;
}
