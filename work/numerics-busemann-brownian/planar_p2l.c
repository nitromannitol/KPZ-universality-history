/*
 * planar_p2l.c : independent planar check of the ring method.
 *
 * Point-to-line LPP on the triangle {x >= 0, y >= 0, x + y <= T} of Z^2:
 *   G(x,y) = w(x,y)                              if x + y = T,
 *   G(x,y) = w(x,y) + max(G(x+1,y), G(x,y+1))    if x + y < T.
 * The triangle contains every up-right path from the measured points, so there is no
 * artificial boundary. For a weight law symmetric under (x,y) -> (y,x) the flat target line
 * selects the diagonal direction, and G(x) - G(y) approximates the diagonal Busemann
 * function B(x,y) when |x - y| is small compared with (distance to the line)^(2/3).
 *
 * Measured: horizontal increments X_j = G(j,y) - G(j+1,y) on rows y = 0, 4, 8, ... with
 * j >= 0 and distance to the line T - y - j - 1 - K >= Dmin.  Per sample the program sums
 *   n, sum X_j, sum X_j X_{j+k} (k = 0..K), and for window sizes m in a list the sums of
 *   W, W^2 with W = X_j + ... + X_{j+m-1}.
 *
 * Usage: planar_p2l model eps T Dmin nsamp seed outfile
 * Output: per sample one record of doubles: [n, sumX, sumXX[0..K], (cnt, sumW, sumW2) per window size]
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "rng_zig.h"

#define K 32
static const int msz[] = { 1, 2, 4, 8, 16, 32, 64 };
#define NM 7

int main(int argc, char **argv) {
    if (argc != 8) { fprintf(stderr, "usage: %s model eps T Dmin nsamp seed outfile\n", argv[0]); return 1; }
    const char *mname = argv[1];
    if (!strcmp(mname, "exp")) model = M_EXP;
    else if (!strcmp(mname, "gauss")) model = M_GAUSS;
    else if (!strcmp(mname, "pexp")) model = M_PEXP;
    else if (!strcmp(mname, "unif")) model = M_UNIF;
    else if (!strcmp(mname, "pexpu")) model = M_PEXPU;
    else if (!strncmp(mname, "bern", 4)) { model = M_BERN; bern_p = atof(mname + 4); }
    else if (!strncmp(mname, "weib", 4)) { model = M_WEIB; par_a = 1.0 / atof(mname + 4); }
    else if (!strcmp(mname, "lognorm")) model = M_LOGN;
    else if (!strncmp(mname, "pareto", 6)) { model = M_PARETO; par_a = -1.0 / atof(mname + 6); }
    else if (!strncmp(mname, "gamma", 5)) { model = M_GAMMA; par_a = atof(mname + 5); }
    else if (!strncmp(mname, "hyp", 3)) { model = M_HYP; par_a = atof(mname + 3); }
    else { fprintf(stderr, "unknown model\n"); return 1; }
    eps = atof(argv[2]);
    int T = atoi(argv[3]), Dmin = atoi(argv[4]); long ns = atol(argv[5]);
    seed_rng(strtoull(argv[6], 0, 10)); zigset();
    FILE *out = fopen(argv[7], "wb");
    double *G = malloc(sizeof(double) * (T + 2));
    int rec = 2 + (K + 1) + 3 * NM;
    double *r = malloc(sizeof(double) * rec), *X = malloc(sizeof(double) * (T + 2));
    for (long s = 0; s < ns; s++) {
        memset(r, 0, sizeof(double) * rec);
        for (int y = T; y >= 0; y--) {
            int xm = T - y;                      /* row y holds x = 0..xm */
            G[xm] = draw();
            for (int x = xm - 1; x >= 0; x--) {
                double a = G[x + 1], b = G[x];
                G[x] = draw() + (a > b ? a : b);
            }
            if (y % 4 != 0) continue;
            int jmax = T - y - 1 - K - Dmin;     /* last j with distance >= Dmin (and room for lags) */
            if (jmax < 64) continue;
            for (int j = 0; j <= jmax + K; j++) X[j] = G[j] - G[j + 1];
            for (int j = 0; j <= jmax; j++) {
                double xj = X[j];
                r[0] += 1; r[1] += xj;
                for (int k = 0; k <= K; k++) r[2 + k] += xj * X[j + k];
            }
            for (int q = 0; q < NM; q++) {
                int m = msz[q]; double W = 0;
                for (int j = 0; j < m; j++) W += X[j];
                for (int j = 0; j + m - 1 <= jmax; j++) {
                    double *rr = r + 2 + (K + 1) + 3 * q;
                    rr[0] += 1; rr[1] += W; rr[2] += W * W;
                    W += X[j + m] - X[j];
                }
            }
        }
        fwrite(r, sizeof(double), rec, out); fflush(out);
    }
    fclose(out);
    return 0;
}
