/* Moment and tail checks of the ziggurat samplers used in busemann_ring.c.
   Usage: rngtest N seed */
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include "rng_zig.h"
int main(int argc, char **argv) {
    long N = atol(argv[1]); seed_rng(strtoull(argv[2], 0, 10)); zigset();
    double m[5] = {0}, e[5] = {0}; long tn3 = 0, tn4 = 0, te8 = 0, te12 = 0, nn0 = 0;
    clock_t c0 = clock();
    for (long i = 0; i < N; i++) {
        double z = rnor(); double p = 1; for (int k = 1; k <= 4; k++) { p *= z; m[k] += p; }
        if (z > 3) tn3++; if (z < -4) tn4++; if (z > 0) nn0++;
    }
    clock_t c1 = clock();
    for (long i = 0; i < N; i++) {
        double z = rexp(); double p = 1; for (int k = 1; k <= 4; k++) { p *= z; e[k] += p; }
        if (z > 8) te8++; if (z > 12) te12++;
    }
    clock_t c2 = clock();
    printf("normal: mean %.6f E2 %.6f E3 %.6f E4 %.6f (0,1,0,3)  P(Z>3) %.4e (1.3499e-03)  P(Z<-4) %.4e (3.1671e-05)  P(Z>0) %.6f\n",
           m[1] / N, m[2] / N, m[3] / N, m[4] / N, (double)tn3 / N, (double)tn4 / N, (double)nn0 / N);
    printf("exp:    mean %.6f E2 %.6f E3 %.6f E4 %.6f (1,2,6,24)  P(E>8) %.4e (3.3546e-04)  P(E>12) %.4e (6.1442e-06)\n",
           e[1] / N, e[2] / N, e[3] / N, e[4] / N, (double)te8 / N, (double)te12 / N);
    printf("ns/sample: normal %.2f exp %.2f\n", 1e9 * (c1 - c0) / CLOCKS_PER_SEC / N, 1e9 * (c2 - c1) / CLOCKS_PER_SEC / N);
    return 0;
}
