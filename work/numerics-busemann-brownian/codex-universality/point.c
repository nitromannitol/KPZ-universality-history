/* Independent point-to-point samples. The two triangles meet at a single
 * antidiagonal. Its weight enters once. Every maximizing midpoint is counted. */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "rng_zig.h"

static void triangle(double *last, int n) {
    last[0] = draw();
    for (int t = 1; t < n - 1; ++t) {
        last[t] = last[t - 1] + draw();
        for (int j = t - 1; j > 0; --j)
            last[j] = fmax(last[j - 1], last[j]) + draw();
        last[0] += draw();
    }
}

static double before_midpoint(const double *last, int n, int j) {
    if (j == 0) return last[0];
    if (j == n - 1) return last[n - 2];
    return fmax(last[j - 1], last[j]);
}

int main(int argc, char **argv) {
    if (argc != 7) return 1;
    const char *name = argv[1];
    int n = atoi(argv[2]), count = atoi(argv[3]);
    eps = atof(argv[4]);
    if (n < 2 || count < 1) return 1;
    if (!strcmp(name, "geom")) model = M_GEOM;
    else if (!strcmp(name, "unif")) model = M_UNIF;
    else if (!strncmp(name, "bern", 4)) { model = M_BERN; bern_p = atof(name + 4); }
    else return 1;
    seed_rng(strtoull(argv[5], NULL, 10)); zigset();
    FILE *out = fopen(argv[6], "wb");
    double *front = calloc(n, sizeof(double)), *back = calloc(n, sizeof(double));
    if (!out || !front || !back) return 1;
    for (int sample = 0; sample < count; ++sample) {
        triangle(front, n);
        triangle(back, n);
        double passage = -INFINITY;
        int left = 0, right = 0;
        for (int j = 0; j < n; ++j) {
            double value = before_midpoint(front, n, j) + before_midpoint(back, n, n - 1 - j) + draw();
            if (value > passage) { passage = value; left = j; right = j; }
            else if (value == passage) right = j;
        }
        double record[3] = {passage, 2 * left - (n - 1), 2 * right - (n - 1)};
        if (fwrite(record, sizeof(double), 3, out) != 3) return 1;
    }
    free(front); free(back);
    return fclose(out) != 0;
}
