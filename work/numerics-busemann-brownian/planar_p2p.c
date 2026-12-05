/*
 * planar_p2p.c : point-to-point directed LPP on Z^2 with paired clipped copies, geodesic geometry
 * and the endpoint profile, for testing KPZ scaling outside the integrable class.
 *
 * Geometry. Sites (x, y), 0 <= x, y. T = L(n,n) is the maximum over up-right paths from (0,0) to
 * (n-1,n-1) of the sum of vertex weights, both endpoints included (n x n sites, as in
 * work/numerics-tracy-widom). The sweep covers {x, y <= n-1+J, x + y <= 2(n-1)} with
 * J = ceil(2 n^(2/3)), which contains every up-right path from (0,0) to the anti-diagonal points
 * (n-1+j, n-1-j), |j| <= J; their passage times form the endpoint profile.
 *
 * Weights. The weight at (x, y) of sample s is a deterministic function of (seed, s, x, y): a
 * splitmix64 stream seeded by a hash of the four values. The geodesic is traced from stored
 * direction bits and its weights are regenerated exactly; the traced path sum is checked against T.
 *
 * Clipped copies. For each cap c_k (command line), the same environment with weights min(w, c_k)
 * is solved in the same sweep: T_clip[k].
 *
 * Models: exp | unif | gauss | pareto<a> (U^(-1/a) on [1,inf)) | lognorm<s> (exp(s Z)) |
 *         weib<k> (E^(1/k)) | plog<g>: Exp(1) below u = ln 50 (P(w > u) = 0.02), and above u
 *         P(w > s) = 0.02 (s/u)^(-5) (1 + ln(s/u))^(-g) |
 *         ptail<a>: the same Exp(1) bulk, and above u P(w > s) = 0.02 (s/u)^(-a) (ptail5 = plog0).
 *
 * Usage: planar_p2p model n nsamp seed outprefix [cap ...]
 * Output: outprefix.bin, one record per sample:
 *   doubles: T, T_clip[K], W (max |x-y| on the geodesic), M (x-y where the geodesic meets x+y = n-1),
 *            top1, top3, top10 (sums of the largest 1, 3, 10 weights on the geodesic),
 *            path_exc[K], tube_exc[K], square_exc[K] (numbers of weights > c_k on the geodesic,
 *            in the tube |x-y| <= n^(2/3) of the n x n square, and in the n x n square)
 *   floats:  profile G(n-1+j, n-1-j) - T for j = -J, -J+stride, ..., J (NP values)
 * and outprefix.json with the parameters and the record layout.
 */
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define KMAX 8
static int model; static double par;
enum { M_EXP, M_UNIF, M_GAUSS, M_PARETO, M_LOGN, M_WEIB, M_PLOG, M_PTAIL };
static uint64_t base;

static inline uint64_t mix64(uint64_t z) {
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}
static inline double nextu(uint64_t *s) {   /* uniform on (0,1) */
    *s += 0x9e3779b97f4a7c15ULL;
    return ((double)(mix64(*s) >> 11) + 0.5) * 0x1.0p-53;
}
static double plog_tail(double p) {          /* s with P(w > s) = p for 0 < p <= 0.02 */
    const double u = log(50.0);
    double y = log(0.02 / p), x = y / 5.0;
    for (int it = 0; it < 50; it++) {
        double f = 5 * x + par * log1p(x) - y, df = 5 + par / (1 + x);
        double dx = f / df; x -= dx;
        if (x < 0) x = 0;
        if (fabs(dx) < 1e-14 * (1 + x)) break;
    }
    return u * exp(x);
}
static inline double weight(long smp, int x, int y) {
    uint64_t s = mix64(base ^ mix64((uint64_t)smp * 0x9e3779b97f4a7c15ULL + (((uint64_t)(uint32_t)x << 32) | (uint32_t)y)));
    double u = nextu(&s);
    switch (model) {
    case M_EXP: return -log(u);
    case M_UNIF: return u;
    case M_GAUSS: { double v = nextu(&s); return sqrt(-2 * log(u)) * cos(2 * M_PI * v); }
    case M_PARETO: return pow(u, par);                       /* par = -1/alpha */
    case M_LOGN: { double v = nextu(&s); return exp(par * sqrt(-2 * log(u)) * cos(2 * M_PI * v)); }
    case M_WEIB: return pow(-log(u), par);                   /* par = 1/k */
    case M_PLOG: return u < 0.98 ? -log1p(-u) : plog_tail(1.0 - u);
    case M_PTAIL: return u < 0.98 ? -log1p(-u) : log(50.0) * pow(0.02 / (1.0 - u), 1.0 / par);
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 6) { fprintf(stderr, "usage: %s model n nsamp seed outprefix [cap ...]\n", argv[0]); return 1; }
    const char *mn = argv[1];
    if (!strcmp(mn, "exp")) model = M_EXP;
    else if (!strcmp(mn, "unif")) model = M_UNIF;
    else if (!strcmp(mn, "gauss")) model = M_GAUSS;
    else if (!strncmp(mn, "pareto", 6)) { model = M_PARETO; par = -1.0 / atof(mn + 6); }
    else if (!strncmp(mn, "lognorm", 7)) { model = M_LOGN; par = atof(mn + 7); }
    else if (!strncmp(mn, "weib", 4)) { model = M_WEIB; par = 1.0 / atof(mn + 4); }
    else if (!strncmp(mn, "plog", 4)) { model = M_PLOG; par = atof(mn + 4); }
    else if (!strncmp(mn, "ptail", 5)) { model = M_PTAIL; par = atof(mn + 5); }
    else { fprintf(stderr, "unknown model %s\n", mn); return 1; }
    int n = atoi(argv[2]); long ns = atol(argv[3]); uint64_t seed = strtoull(argv[4], 0, 10);
    const char *pre = argv[5];
    int K = argc - 6; if (K > KMAX) K = KMAX;
    double cap[KMAX]; for (int k = 0; k < K; k++) cap[k] = atof(argv[6 + k]);
    base = mix64(seed ^ 0x5bd1e9955bd1e995ULL);
    int J = (int)ceil(2.0 * pow(n, 2.0 / 3.0)); if (J > n - 1) J = n - 1;
    int stride = J / 64 > 1 ? J / 64 : 1;
    int NP = 2 * (J / stride) + 1;
    double tube = pow(n, 2.0 / 3.0);
    int X = n - 1 + J;                         /* largest coordinate in the sweep */
    const double NEG = -INFINITY;
    double *prev = malloc(sizeof(double) * (X + 2)), *cur = malloc(sizeof(double) * (X + 2));
    double *pc[KMAX], *cc[KMAX];
    for (int k = 0; k < K; k++) { pc[k] = malloc(sizeof(double) * (X + 2)); cc[k] = malloc(sizeof(double) * (X + 2)); }
    size_t nbits = (size_t)n * n; uint64_t *dir = calloc((nbits + 63) / 64, 8);
    double *prof = malloc(sizeof(double) * (2 * J + 1));
    int nd = 1 + K + 2 + 3 + 3 * K;
    double *rec = malloc(sizeof(double) * nd); float *pf = malloc(sizeof(float) * NP);
    char fn[1024]; snprintf(fn, sizeof fn, "%s.bin", pre);
    FILE *out = fopen(fn, "wb"); if (!out) { perror(fn); return 1; }
    double maxerr = 0;
    for (long smp = 0; smp < ns; smp++) {
        double T = 0, Tc[KMAX] = {0}; double tex[KMAX] = {0}, sex[KMAX] = {0};
        memset(dir, 0, ((nbits + 63) / 64) * 8);
        for (int x = 0; x <= X; x++) { prev[x] = NEG; for (int k = 0; k < K; k++) pc[k][x] = NEG; }
        for (int y = 0; y <= X; y++) {
            int xm = 2 * (n - 1) - y; if (xm > X) xm = X; if (xm < 0) break;
            double left = NEG, lc[KMAX]; for (int k = 0; k < K; k++) lc[k] = NEG;
            for (int x = 0; x <= xm; x++) {
                double w = weight(smp, x, y);
                double up = prev[x];
                double best = (x == 0 && y == 0) ? 0.0 : (left > up ? left : up);
                double g = w + best; cur[x] = g;
                int insq = (x < n && y < n);
                if (insq && left > up) { size_t b = (size_t)y * n + x; dir[b >> 6] |= 1ULL << (b & 63); }
                for (int k = 0; k < K; k++) {
                    double wc = w < cap[k] ? w : cap[k];
                    double l = lc[k], u2 = pc[k][x];
                    double bc = (x == 0 && y == 0) ? 0.0 : (l > u2 ? l : u2);
                    lc[k] = cc[k][x] = wc + bc;
                    if (insq && w > cap[k]) { sex[k] += 1; if (fabs((double)(x - y)) <= tube) tex[k] += 1; }
                }
                left = g;
            }
            if (y >= n - 1 - J && y <= n - 1 + J) prof[J + (n - 1 - y)] = cur[2 * (n - 1) - y];
            if (y == n - 1) { T = cur[n - 1]; for (int k = 0; k < K; k++) Tc[k] = cc[k][n - 1]; }
            double *t = prev; prev = cur; cur = t;
            for (int k = 0; k < K; k++) { t = pc[k]; pc[k] = cc[k]; cc[k] = t; }
        }
        /* geodesic from (n-1,n-1) back to (0,0) */
        int x = n - 1, y = n - 1; double sum = 0, W = 0, M = 0, top[10]; int ntop = 0;
        double pex[KMAX] = {0};
        for (;;) {
            double w = weight(smp, x, y); sum += w;
            if (abs(x - y) > W) W = abs(x - y);
            if (x + y == n - 1) M = x - y;
            for (int k = 0; k < K; k++) if (w > cap[k]) pex[k] += 1;
            if (ntop < 10) { top[ntop++] = w; } else {
                int im = 0; for (int i = 1; i < 10; i++) if (top[i] < top[im]) im = i;
                if (w > top[im]) top[im] = w;
            }
            if (x == 0 && y == 0) break;
            if (x == 0) y--; else if (y == 0) x--;
            else { size_t b = (size_t)y * n + x; if ((dir[b >> 6] >> (b & 63)) & 1ULL) x--; else y--; }
        }
        double err = fabs(sum - T) / (fabs(T) + 1); if (err > maxerr) maxerr = err;
        for (int i = 0; i < ntop; i++) for (int j = i + 1; j < ntop; j++) if (top[j] > top[i]) { double t = top[i]; top[i] = top[j]; top[j] = t; }
        double t1 = top[0], t3 = 0, t10 = 0;
        for (int i = 0; i < ntop; i++) { if (i < 3) t3 += top[i]; t10 += top[i]; }
        int q = 0; rec[q++] = T; for (int k = 0; k < K; k++) rec[q++] = Tc[k];
        rec[q++] = W; rec[q++] = M; rec[q++] = t1; rec[q++] = t3; rec[q++] = t10;
        for (int k = 0; k < K; k++) rec[q++] = pex[k];
        for (int k = 0; k < K; k++) rec[q++] = tex[k];
        for (int k = 0; k < K; k++) rec[q++] = sex[k];
        fwrite(rec, sizeof(double), nd, out);
        for (int i = 0, j = -(J / stride) * stride; j <= (J / stride) * stride; j += stride, i++) pf[i] = (float)(prof[J + j] - T);
        fwrite(pf, sizeof(float), NP, out);
        if ((smp & 63) == 63) fflush(out);
    }
    fclose(out);
    snprintf(fn, sizeof fn, "%s.json", pre);
    FILE *js = fopen(fn, "w");
    fprintf(js, "{\"model\": \"%s\", \"n\": %d, \"nsamp\": %ld, \"seed\": %llu, \"J\": %d, \"stride\": %d, \"NP\": %d, \"K\": %d, \"caps\": [",
            mn, n, ns, (unsigned long long)seed, J, stride, NP, K);
    for (int k = 0; k < K; k++) fprintf(js, "%s%.17g", k ? ", " : "", cap[k]);
    fprintf(js, "], \"nd\": %d, \"max_trace_relerr\": %.3e}\n", nd, maxerr);
    fclose(js);
    if (maxerr > 1e-9) { fprintf(stderr, "geodesic trace mismatch %.3e\n", maxerr); return 2; }
    return 0;
}
