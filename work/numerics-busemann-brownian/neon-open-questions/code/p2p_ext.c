/*
 * p2p_ext.c
 *
 * Point-to-point LPP modes for Q1 and Q2 falsification tests:
 *   1) square:   p2p_ext square model par1 par2 n nsamp seed outprefix
 *                Computes T_n (inclusive), leftmost/rightmost geodesic midpoint and wandering,
 *                and tie span on [0, n-1]^2. Saves outprefix.bin (6 doubles/sample) and .json.
 *   2) shape:    p2p_ext shape model par1 par2 N nsamp seed outprefix
 *                Solves the triangle x + y <= N (both endpoints included), recording the
 *                passage time on the anti-diagonal x + y = N at 41 slopes s in [0.20, 0.80]
 *                (including exact 0.50 and symmetric pairs 0.50 +- h) for paired curvature SEs.
 *                Saves outprefix.json.
 *   3) twoleg:   p2p_ext twoleg model par1 par2 n nsamp seed gdiag outprefix
 *                Exact forward DP F(x,y) and backward DP R(x,y) on [0, n-1]^2.
 *                Measures L_v^(2leg) = F(i-1,j) + R(i+1,j) and G_v = F(i,j) + R(i,j) - 2 w_{i,j}
 *                for all middle-third sites v = (i,j) with |i-j| <= ceil(1.5 n^(2/3)),
 *                binned by u = (i-j)/n^(2/3) and aggregated over |i-j| <= n^(2/3).
 *                Verifies F(n-1,n-1) == R(0,0) and L_v^(2leg) <= G_v on every sample.
 *                Saves outprefix.json with per-sample means and standard errors.
 *
 * Models (par1, par2):
 *   exp (0, 0), unif (0, 0), bern (p, eps), secb (k, eps), powtop (k, 0),
 *   bimod_rare (0, 0), bimod_sym (0, 0), pois (lam, 0), ptail (alpha, 0), pareto (alpha, 0)
 *
 * Compile: cc -O3 -march=native code/p2p_ext.c -lm -o code/p2p_ext
 */
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum {
    PM_EXP, PM_UNIF, PM_BERN, PM_SECB, PM_POWTOP,
    PM_BIMOD_RARE, PM_BIMOD_SYM, PM_POIS, PM_PTAIL, PM_PARETO
};
static int pmodel;
static double ppar1, ppar2, ppois_L;
static uint64_t pbase;
static const double P_CRIT = 0.70548522;

static inline uint64_t mix64(uint64_t z) {
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}
static inline double nextu(uint64_t *s) {
    *s += 0x9e3779b97f4a7c15ULL;
    return ((double)(mix64(*s) >> 11) + 0.5) * 0x1.0p-53;
}
static inline double site_weight(long smp, int x, int y) {
    uint64_t s = mix64(pbase ^ mix64((uint64_t)smp * 0x9e3779b97f4a7c15ULL + (((uint64_t)(uint32_t)x << 32) | (uint32_t)y)));
    double u = nextu(&s);
    switch (pmodel) {
    case PM_EXP: return -log(u);
    case PM_UNIF: return u;
    case PM_BERN: {
        double v = nextu(&s);
        return (u < ppar1 ? 1.0 : 0.0) + ppar2 * v;
    }
    case PM_SECB: {
        if (u < P_CRIT) return 1.0 - ppar2 * nextu(&s);
        double w = (u - P_CRIT) / (1.0 - P_CRIT);
        return 1.0 - pow(w, ppar1);
    }
    case PM_POWTOP: return 1.0 - pow(u, ppar1);
    case PM_BIMOD_RARE: {
        double v = nextu(&s);
        return u + (v < 0.02 ? 10.0 : 0.0);
    }
    case PM_BIMOD_SYM: {
        double v = nextu(&s);
        return 0.2 * u + (v < 0.5 ? 0.8 : 0.0);
    }
    case PM_POIS: {
        double p = u;
        int k = 1;
        while (p > ppois_L) { k++; p *= nextu(&s); }
        return (double)(k - 1);
    }
    case PM_PTAIL:
        return u < 0.98 ? -log1p(-u) : log(50.0) * pow(0.02 / (1.0 - u), 1.0 / ppar1);
    case PM_PARETO:
        return pow(u, -1.0 / ppar1);
    }
    return 0.0;
}

static int parse_model(const char *mn, double a, double b) {
    ppar1 = a; ppar2 = b;
    if (!strcmp(mn, "exp")) pmodel = PM_EXP;
    else if (!strcmp(mn, "unif")) pmodel = PM_UNIF;
    else if (!strcmp(mn, "bern")) pmodel = PM_BERN;
    else if (!strcmp(mn, "secb")) pmodel = PM_SECB;
    else if (!strcmp(mn, "powtop")) pmodel = PM_POWTOP;
    else if (!strcmp(mn, "bimod_rare")) pmodel = PM_BIMOD_RARE;
    else if (!strcmp(mn, "bimod_sym")) pmodel = PM_BIMOD_SYM;
    else if (!strcmp(mn, "pois")) { pmodel = PM_POIS; ppois_L = exp(-ppar1); }
    else if (!strcmp(mn, "ptail")) pmodel = PM_PTAIL;
    else if (!strcmp(mn, "pareto")) pmodel = PM_PARETO;
    else return 0;
    return 1;
}

/* ---------------- Mode 1: square ---------------- */
static int run_square(const char *mn, int n, long nsamp, uint64_t seed, const char *pre) {
    double *prev = malloc(sizeof(double) * n);
    double *cur = malloc(sizeof(double) * n);
    size_t ncells = (size_t)n * n;
    /* 2 bits per site: bit 0 = left wins or ties, bit 1 = left strictly wins */
    uint8_t *dir = calloc((ncells + 3) / 4, 1);
    char fn[1024];
    snprintf(fn, sizeof fn, "%s.bin", pre);
    FILE *out = fopen(fn, "wb");
    if (!out) { perror(fn); return 1; }
    double maxerr = 0.0;
    for (long smp = 0; smp < nsamp; smp++) {
        memset(dir, 0, (ncells + 3) / 4);
        for (int y = 0; y < n; y++) {
            double left = -INFINITY;
            for (int x = 0; x < n; x++) {
                double w = site_weight(smp, x, y);
                double up = (y == 0) ? -INFINITY : prev[x];
                double best;
                uint8_t code = 0;
                if (x == 0 && y == 0) {
                    best = 0.0;
                } else if (left > up + 1e-12) {
                    best = left; code = 3; /* strictly left */
                } else if (up > left + 1e-12) {
                    best = up; code = 0;   /* strictly up (from y-1) */
                } else {
                    best = (left > up) ? left : up; code = 1; /* tie */
                }
                double g = w + best;
                cur[x] = g;
                size_t idx = (size_t)y * n + x;
                dir[idx >> 2] |= (uint8_t)(code << ((idx & 3) * 2));
                left = g;
            }
            double *tmp = prev; prev = cur; cur = tmp;
        }
        double T = prev[n - 1];
        /* Trace rightmost (when stepping back, prefer y-- over x-- on ties so x stays larger!)
           and leftmost (when stepping back, prefer x-- over y-- on ties so x stays smaller!) */
        double sumR = 0.0, sumL = 0.0;
        int WR = 0, WL = 0, MR = 0, ML = 0;
        /* Rightmost optimal path (maximizes x at every level): going backwards, take y-- if up is optimal */
        {
            int x = n - 1, y = n - 1;
            for (;;) {
                sumR += site_weight(smp, x, y);
                int d = abs(x - y); if (d > WR) WR = d;
                if (x + y == n - 1) MR = x - y;
                if (x == 0 && y == 0) break;
                if (x == 0) y--;
                else if (y == 0) x--;
                else {
                    size_t idx = (size_t)y * n + x;
                    uint8_t code = (dir[idx >> 2] >> ((idx & 3) * 2)) & 3;
                    if (code == 3) x--; else y--; /* on tie (code==1), take y-- to keep x large */
                }
            }
        }
        /* Leftmost optimal path (minimizes x at every level): going backwards, take x-- if left is optimal */
        {
            int x = n - 1, y = n - 1;
            for (;;) {
                sumL += site_weight(smp, x, y);
                int d = abs(x - y); if (d > WL) WL = d;
                if (x + y == n - 1) ML = x - y;
                if (x == 0 && y == 0) break;
                if (x == 0) y--;
                else if (y == 0) x--;
                else {
                    size_t idx = (size_t)y * n + x;
                    uint8_t code = (dir[idx >> 2] >> ((idx & 3) * 2)) & 3;
                    if (code >= 1) x--; else y--; /* on tie (code==1), take x-- to keep x small */
                }
            }
        }
        double err = fmax(fabs(sumR - T), fabs(sumL - T)) / (fabs(T) + 1.0);
        if (err > maxerr) maxerr = err;
        double rec[6] = { T, (double)WR, (double)WL, (double)MR, (double)ML, (double)(MR - ML) };
        fwrite(rec, sizeof(double), 6, out);
    }
    fclose(out);
    snprintf(fn, sizeof fn, "%s.json", pre);
    FILE *js = fopen(fn, "w");
    fprintf(js, "{\"mode\": \"square\", \"model\": \"%s\", \"par1\": %.17g, \"par2\": %.17g, "
                "\"n\": %d, \"nsamp\": %ld, \"seed\": %llu, \"max_trace_relerr\": %.3e}\n",
            mn, ppar1, ppar2, n, nsamp, (unsigned long long)seed, maxerr);
    fclose(js);
    free(prev); free(cur); free(dir);
    if (maxerr > 1e-9) { fprintf(stderr, "square trace err %.3e\n", maxerr); return 2; }
    return 0;
}

/* ---------------- Mode 2: shape ---------------- */
static int run_shape(const char *mn, int N, long nsamp, uint64_t seed, const char *pre) {
    /* N must be even so N/2 is exact diagonal; paths from (0,0) to (k, N-k) have N+1 vertices */
    const int NS = 41;
    int ks[41];
    for (int i = 0; i < NS; i++) {
        double s = 0.20 + 0.015 * i; /* i=20 -> s=0.50 exact */
        ks[i] = (int)llround(s * N);
    }
    ks[20] = N / 2;
    /* Specific symmetric offsets h around 0.50 for paired second difference */
    const int NH = 6;
    double hs[6] = { 0.02, 0.04, 0.06, 0.08, 0.10, 0.12 };
    int ds[6];
    for (int j = 0; j < NH; j++) ds[j] = (int)llround(hs[j] * N);

    double *prev = malloc(sizeof(double) * (N + 1));
    double *cur = malloc(sizeof(double) * (N + 1));
    double *diag = malloc(sizeof(double) * (N + 1));
    double *s1 = calloc(NS, sizeof(double)), *s2 = calloc(NS, sizeof(double));
    double *c1 = calloc(NH, sizeof(double)), *c2 = calloc(NH, sizeof(double));

    for (long smp = 0; smp < nsamp; smp++) {
        for (int y = 0; y <= N; y++) {
            int xm = N - y;
            double left = -INFINITY;
            for (int x = 0; x <= xm; x++) {
                double w = site_weight(smp, x, y);
                double up = (y == 0) ? -INFINITY : prev[x];
                double best = (x == 0 && y == 0) ? 0.0 : (left > up ? left : up);
                double g = w + best;
                cur[x] = g;
                left = g;
            }
            diag[xm] = cur[xm];
            double *tmp = prev; prev = cur; cur = tmp;
        }
        double inv = 1.0 / (double)(N + 1);
        for (int i = 0; i < NS; i++) {
            double v = diag[ks[i]] * inv;
            s1[i] += v; s2[i] += v * v;
        }
        int k0 = N / 2;
        for (int j = 0; j < NH; j++) {
            int d = ds[j];
            /* -Delta_h^2 g(0.5) = (2 g(0.5) - g(0.5+h) - g(0.5-h)) / h^2 */
            double h = (double)d / (double)N;
            double curv = (2.0 * diag[k0] - diag[k0 + d] - diag[k0 - d]) * inv / (h * h);
            c1[j] += curv; c2[j] += curv * curv;
        }
    }
    char fn[1024];
    snprintf(fn, sizeof fn, "%s.json", pre);
    FILE *js = fopen(fn, "w");
    fprintf(js, "{\n  \"mode\": \"shape\", \"model\": \"%s\", \"par1\": %.17g, \"par2\": %.17g, "
                "\"N\": %d, \"nsamp\": %ld, \"seed\": %llu,\n",
            mn, ppar1, ppar2, N, nsamp, (unsigned long long)seed);
    fprintf(js, "  \"s\": [");
    for (int i = 0; i < NS; i++) fprintf(js, "%.6f%s", (double)ks[i] / N, i + 1 < NS ? ", " : "");
    fprintf(js, "],\n  \"g_mean\": [");
    for (int i = 0; i < NS; i++) fprintf(js, "%.10f%s", s1[i] / nsamp, i + 1 < NS ? ", " : "");
    fprintf(js, "],\n  \"g_se\": [");
    for (int i = 0; i < NS; i++) {
        double m = s1[i] / nsamp;
        double v = fmax(0.0, s2[i] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1);
        fprintf(js, "%.3e%s", sqrt(v), i + 1 < NS ? ", " : "");
    }
    fprintf(js, "],\n  \"curv_h\": [");
    for (int j = 0; j < NH; j++) fprintf(js, "%.6f%s", (double)ds[j] / N, j + 1 < NH ? ", " : "");
    fprintf(js, "],\n  \"curv_mean\": [");
    for (int j = 0; j < NH; j++) fprintf(js, "%.10f%s", c1[j] / nsamp, j + 1 < NH ? ", " : "");
    fprintf(js, "],\n  \"curv_se\": [");
    for (int j = 0; j < NH; j++) {
        double m = c1[j] / nsamp;
        double v = fmax(0.0, c2[j] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1);
        fprintf(js, "%.3e%s", sqrt(v), j + 1 < NH ? ", " : "");
    }
    fprintf(js, "]\n}\n");
    fclose(js);
    free(prev); free(cur); free(diag); free(s1); free(s2); free(c1); free(c2);
    return 0;
}

/* ---------------- Mode 3: twoleg ---------------- */
static int run_twoleg(const char *mn, int n, long nsamp, uint64_t seed, double gdiag, const char *pre) {
    int ymin = n / 3, ymax = (2 * n) / 3;
    int ny = ymax - ymin + 1;
    double n13 = pow((double)n, 1.0 / 3.0);
    double n23 = pow((double)n, 2.0 / 3.0);
    int B = (int)ceil(1.5 * n23);
    int Bpad = B + 2;
    int bw = 2 * Bpad + 1;

    const int NBINS = 30; /* u in [-1.5, 1.5], bin width 0.1 */
    const int NK = 10;
    const double Ks[10] = { 0.0, 1.0, 2.0, 4.0, 6.0, 8.0, 10.0, 12.0, 16.0, 20.0 };

    double *W = malloc(sizeof(double) * (size_t)n * n);
    double *prev = malloc(sizeof(double) * n);
    double *cur = malloc(sizeof(double) * n);
    double *Fband = malloc(sizeof(double) * (size_t)ny * bw);
    double *Rband = malloc(sizeof(double) * (size_t)ny * bw);
    if (!W || !prev || !cur || !Fband || !Rband) { fprintf(stderr, "oom\n"); return 1; }

    /* Accumulators over samples (sum and sum of squares of per-sample fractions / means) */
    double T_s1 = 0, T_s2 = 0;
    double tube_p2_s1[10] = {0}, tube_p2_s2[10] = {0};
    double tube_pg_s1[10] = {0}, tube_pg_s2[10] = {0};
    double tube_d2_s1 = 0, tube_d2_s2 = 0, tube_dg_s1 = 0, tube_dg_s2 = 0;

    double bin_d2_s1[30] = {0}, bin_d2_s2[30] = {0};
    double bin_dg_s1[30] = {0}, bin_dg_s2[30] = {0};
    double bin_p2_s1[30][10], bin_p2_s2[30][10];
    double bin_pg_s1[30][10], bin_pg_s2[30][10];
    memset(bin_p2_s1, 0, sizeof bin_p2_s1); memset(bin_p2_s2, 0, sizeof bin_p2_s2);
    memset(bin_pg_s1, 0, sizeof bin_pg_s1); memset(bin_pg_s2, 0, sizeof bin_pg_s2);

    double max_fr_err = 0.0, max_order_viol = 0.0;
    long tube_sites = 0;
    long bin_sites[30] = {0};

    double target_base = (double)n * gdiag;

    for (long smp = 0; smp < nsamp; smp++) {
        for (int y = 0; y < n; y++) {
            double *wy = W + (size_t)y * n;
            for (int x = 0; x < n; x++) wy[x] = site_weight(smp, x, y);
        }
        /* Forward DP */
        for (int y = 0; y < n; y++) {
            const double *wy = W + (size_t)y * n;
            double left = -INFINITY;
            for (int x = 0; x < n; x++) {
                double up = (y == 0) ? -INFINITY : prev[x];
                double best = (x == 0 && y == 0) ? 0.0 : (left > up ? left : up);
                double g = wy[x] + best;
                cur[x] = g;
                left = g;
            }
            if (y >= ymin && y <= ymax) {
                double *fb = Fband + (size_t)(y - ymin) * bw;
                for (int d = -Bpad; d <= Bpad; d++) {
                    int x = y + d;
                    fb[d + Bpad] = (x >= 0 && x < n) ? cur[x] : -INFINITY;
                }
            }
            double *tmp = prev; prev = cur; cur = tmp;
        }
        double Tf = prev[n - 1];

        /* Backward DP */
        for (int y = n - 1; y >= 0; y--) {
            const double *wy = W + (size_t)y * n;
            double right = -INFINITY;
            for (int x = n - 1; x >= 0; x--) {
                double down = (y == n - 1) ? -INFINITY : prev[x];
                double best = (x == n - 1 && y == n - 1) ? 0.0 : (right > down ? right : down);
                double g = wy[x] + best;
                cur[x] = g;
                right = g;
            }
            if (y >= ymin && y <= ymax) {
                double *rb = Rband + (size_t)(y - ymin) * bw;
                for (int d = -Bpad; d <= Bpad; d++) {
                    int x = y + d;
                    rb[d + Bpad] = (x >= 0 && x < n) ? cur[x] : -INFINITY;
                }
            }
            double *tmp = prev; prev = cur; cur = tmp;
        }
        double Tr = prev[0];
        double fr_err = fabs(Tf - Tr) / (fabs(Tf) + 1.0);
        if (fr_err > max_fr_err) max_fr_err = fr_err;
        T_s1 += Tf; T_s2 += Tf * Tf;

        /* Per-sample statistics over middle third */
        long tcnt = 0;
        double td2 = 0, tdg = 0;
        double tp2[10] = {0}, tpg[10] = {0};
        long bcnt[30] = {0};
        double bd2[30] = {0}, bdg[30] = {0};
        double bp2[30][10], bpg[30][10];
        memset(bp2, 0, sizeof bp2); memset(bpg, 0, sizeof bpg);

        for (int y = ymin; y <= ymax; y++) {
            const double *fb = Fband + (size_t)(y - ymin) * bw;
            const double *rb = Rband + (size_t)(y - ymin) * bw;
            const double *wy = W + (size_t)y * n;
            for (int d = -B; d <= B; d++) {
                int x = y + d;
                if (x < ymin || x > ymax) continue;
                double wv = wy[x];
                double Gv = fb[d + Bpad] + rb[d + Bpad] - 2.0 * wv;
                double L2 = fb[d - 1 + Bpad] + rb[d + 1 + Bpad];
                if (L2 - Gv > max_order_viol) max_order_viol = L2 - Gv;
                double def2 = (target_base - L2) / n13;
                double defg = (target_base - Gv) / n13;

                double u = (double)d / n23;
                int b = (int)floor((u + 1.5) * 10.0);
                if (b < 0) b = 0;
                if (b >= NBINS) b = NBINS - 1;
                bcnt[b]++;
                bd2[b] += def2; bdg[b] += defg;
                for (int k = 0; k < NK; k++) {
                    if (def2 <= Ks[k]) bp2[b][k] += 1.0;
                    if (defg <= Ks[k]) bpg[b][k] += 1.0;
                }
                if (fabs((double)d) <= n23) {
                    tcnt++;
                    td2 += def2; tdg += defg;
                    for (int k = 0; k < NK; k++) {
                        if (def2 <= Ks[k]) tp2[k] += 1.0;
                        if (defg <= Ks[k]) tpg[k] += 1.0;
                    }
                }
            }
        }
        if (smp == 0) {
            tube_sites = tcnt;
            for (int b = 0; b < NBINS; b++) bin_sites[b] = bcnt[b];
        }
        if (tcnt > 0) {
            double v2 = td2 / tcnt, vg = tdg / tcnt;
            tube_d2_s1 += v2; tube_d2_s2 += v2 * v2;
            tube_dg_s1 += vg; tube_dg_s2 += vg * vg;
            for (int k = 0; k < NK; k++) {
                double p2 = tp2[k] / tcnt, pg = tpg[k] / tcnt;
                tube_p2_s1[k] += p2; tube_p2_s2[k] += p2 * p2;
                tube_pg_s1[k] += pg; tube_pg_s2[k] += pg * pg;
            }
        }
        for (int b = 0; b < NBINS; b++) {
            if (bcnt[b] == 0) continue;
            double v2 = bd2[b] / bcnt[b], vg = bdg[b] / bcnt[b];
            bin_d2_s1[b] += v2; bin_d2_s2[b] += v2 * v2;
            bin_dg_s1[b] += vg; bin_dg_s2[b] += vg * vg;
            for (int k = 0; k < NK; k++) {
                double p2 = bp2[b][k] / bcnt[b], pg = bpg[b][k] / bcnt[b];
                bin_p2_s1[b][k] += p2; bin_p2_s2[b][k] += p2 * p2;
                bin_pg_s1[b][k] += pg; bin_pg_s2[b][k] += pg * pg;
            }
        }
    }

    if (max_fr_err > 1e-9 || max_order_viol > 1e-8) {
        fprintf(stderr, "twoleg validation failed: fr_err=%.3e order_viol=%.3e\n", max_fr_err, max_order_viol);
        return 2;
    }

    char fn[1024];
    snprintf(fn, sizeof fn, "%s.json", pre);
    FILE *js = fopen(fn, "w");
    double Tm = T_s1 / nsamp;
    double Tse = sqrt(fmax(0.0, T_s2 / nsamp - Tm * Tm) / (nsamp > 1 ? nsamp - 1 : 1));
    fprintf(js, "{\n  \"mode\": \"twoleg\", \"model\": \"%s\", \"par1\": %.17g, \"par2\": %.17g, "
                "\"n\": %d, \"nsamp\": %ld, \"seed\": %llu, \"gdiag\": %.10f,\n",
            mn, ppar1, ppar2, n, nsamp, (unsigned long long)seed, gdiag);
    fprintf(js, "  \"max_fr_err\": %.3e, \"max_order_viol\": %.3e, \"tube_sites\": %ld,\n",
            max_fr_err, max_order_viol, tube_sites);
    fprintf(js, "  \"T_mean\": %.10f, \"T_se\": %.3e, \"T_mean_over_n\": %.10f,\n", Tm, Tse, Tm / n);
    fprintf(js, "  \"Ks\": [0, 1, 2, 4, 6, 8, 10, 12, 16, 20],\n");

    double dm2 = tube_d2_s1 / nsamp, dse2 = sqrt(fmax(0.0, tube_d2_s2 / nsamp - dm2 * dm2) / (nsamp > 1 ? nsamp - 1 : 1));
    double dmg = tube_dg_s1 / nsamp, dseg = sqrt(fmax(0.0, tube_dg_s2 / nsamp - dmg * dmg) / (nsamp > 1 ? nsamp - 1 : 1));
    fprintf(js, "  \"tube_def2_mean\": %.6f, \"tube_def2_se\": %.3e, \"tube_defg_mean\": %.6f, \"tube_defg_se\": %.3e,\n",
            dm2, dse2, dmg, dseg);

    fprintf(js, "  \"tube_p2_mean\": [");
    for (int k = 0; k < NK; k++) fprintf(js, "%.6f%s", tube_p2_s1[k] / nsamp, k + 1 < NK ? ", " : "");
    fprintf(js, "],\n  \"tube_p2_se\": [");
    for (int k = 0; k < NK; k++) {
        double m = tube_p2_s1[k] / nsamp;
        double se = sqrt(fmax(0.0, tube_p2_s2[k] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1));
        fprintf(js, "%.3e%s", se, k + 1 < NK ? ", " : "");
    }
    fprintf(js, "],\n  \"tube_pg_mean\": [");
    for (int k = 0; k < NK; k++) fprintf(js, "%.6f%s", tube_pg_s1[k] / nsamp, k + 1 < NK ? ", " : "");
    fprintf(js, "],\n  \"tube_pg_se\": [");
    for (int k = 0; k < NK; k++) {
        double m = tube_pg_s1[k] / nsamp;
        double se = sqrt(fmax(0.0, tube_pg_s2[k] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1));
        fprintf(js, "%.3e%s", se, k + 1 < NK ? ", " : "");
    }
    fprintf(js, "],\n  \"bin_u\": [");
    for (int b = 0; b < NBINS; b++) fprintf(js, "%.2f%s", -1.45 + 0.1 * b, b + 1 < NBINS ? ", " : "");
    fprintf(js, "],\n  \"bin_sites\": [");
    for (int b = 0; b < NBINS; b++) fprintf(js, "%ld%s", bin_sites[b], b + 1 < NBINS ? ", " : "");
    fprintf(js, "],\n  \"bin_def2_mean\": [");
    for (int b = 0; b < NBINS; b++) fprintf(js, "%.6f%s", bin_d2_s1[b] / nsamp, b + 1 < NBINS ? ", " : "");
    fprintf(js, "],\n  \"bin_def2_se\": [");
    for (int b = 0; b < NBINS; b++) {
        double m = bin_d2_s1[b] / nsamp;
        double se = sqrt(fmax(0.0, bin_d2_s2[b] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1));
        fprintf(js, "%.3e%s", se, b + 1 < NBINS ? ", " : "");
    }
    fprintf(js, "],\n  \"bin_p2_K6\": [");
    for (int b = 0; b < NBINS; b++) fprintf(js, "%.6f%s", bin_p2_s1[b][4] / nsamp, b + 1 < NBINS ? ", " : "");
    fprintf(js, "],\n  \"bin_p2_K6_se\": [");
    for (int b = 0; b < NBINS; b++) {
        double m = bin_p2_s1[b][4] / nsamp;
        double se = sqrt(fmax(0.0, bin_p2_s2[b][4] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1));
        fprintf(js, "%.3e%s", se, b + 1 < NBINS ? ", " : "");
    }
    fprintf(js, "],\n  \"bin_p2_K10\": [");
    for (int b = 0; b < NBINS; b++) fprintf(js, "%.6f%s", bin_p2_s1[b][6] / nsamp, b + 1 < NBINS ? ", " : "");
    fprintf(js, "],\n  \"bin_p2_K10_se\": [");
    for (int b = 0; b < NBINS; b++) {
        double m = bin_p2_s1[b][6] / nsamp;
        double se = sqrt(fmax(0.0, bin_p2_s2[b][6] / nsamp - m * m) / (nsamp > 1 ? nsamp - 1 : 1));
        fprintf(js, "%.3e%s", se, b + 1 < NBINS ? ", " : "");
    }
    fprintf(js, "]\n}\n");
    fclose(js);
    free(W); free(prev); free(cur); free(Fband); free(Rband);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 8) {
        fprintf(stderr, "usage:\n"
                        "  %s square model par1 par2 n nsamp seed outprefix\n"
                        "  %s shape  model par1 par2 N nsamp seed outprefix\n"
                        "  %s twoleg model par1 par2 n nsamp seed gdiag outprefix\n", argv[0], argv[0], argv[0]);
        return 1;
    }
    const char *mode = argv[1];
    const char *mn = argv[2];
    double par1 = atof(argv[3]), par2 = atof(argv[4]);
    if (!parse_model(mn, par1, par2)) { fprintf(stderr, "unknown model %s\n", mn); return 1; }
    int n = atoi(argv[5]);
    long nsamp = atol(argv[6]);
    uint64_t seed = strtoull(argv[7], 0, 10);
    pbase = mix64(seed ^ 0x5bd1e9955bd1e995ULL);
    if (!strcmp(mode, "square")) return run_square(mn, n, nsamp, seed, argv[8]);
    if (!strcmp(mode, "shape"))  return run_shape(mn, n, nsamp, seed, argv[8]);
    if (!strcmp(mode, "twoleg")) {
        if (argc < 10) { fprintf(stderr, "twoleg needs gdiag and outprefix\n"); return 1; }
        double gdiag = atof(argv[8]);
        return run_twoleg(mn, n, nsamp, seed, gdiag, argv[9]);
    }
    fprintf(stderr, "unknown mode %s\n", mode);
    return 1;
}
