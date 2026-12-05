/*
 * busemann_ring.c
 *
 * Stationary horizontal Busemann increments of planar directed LPP, computed as the
 * stationary state of the LPP (queueing) recursion on a periodic row Z_L.
 *
 * State on row y+1:  I[j] = B((j,y+1),(j+1,y+1)),  j in Z_L,  sum_j I[j] = L*mu (conserved).
 * One step down (row y+1 -> row y), with fresh i.i.d. weights w[j] = omega_(j,y):
 *   vertical increments J[j] = B((j,y),(j,y+1)) solve, with J[L] = J[0],
 *       J[j] = w[j] + max(J[j+1] - I[j], 0),
 *   and the new horizontal increments are
 *       I'[j] = w[j] + max(I[j] - J[j+1], 0)        ( = I[j] + J[j] - J[j+1] ).
 * The periodic J exists and is unique when sum_j w[j] < L*mu: the composition of the maps
 * J -> max(J + w[j] - I[j], w[j]) around the ring is J -> max(J + A, Bc) with
 * A = sum(w) - sum(I) < 0, whose fixed point is Bc = image of -infinity.
 *
 * These are exactly the recursions G(x) = w_x + max(G(x+e1), G(x+e2)) for the tilted
 * point-to-row last-passage value on the horizontal cylinder (x ~ x + L e1, G(x+Le1) = G(x) - L mu).
 *
 * Usage:
 *   busemann_ring model eps L mu Tburn Trun NB severy init v0 seed prefix [row_seed]
 *     model : exp | gauss | pexp (Exp(1)+eps*N(0,1)) | unif (U[0,1]) | pexpu (Exp(1)+eps*U[-1,1])
 *             | bern<p> (Bernoulli(p) + eps*U[0,1]), e.g. bern0.5 | weib<k> (E^(1/k), E ~ Exp(1))
 *             | lognorm (exp(eps*N(0,1))) | pareto<alpha> (U^(-1/alpha)) | gamma<k> (Gamma(k,1))
 *             | hyp<c> (Exp with mean 1-c or 1+c, probability 1/2 each)
 *             | ptail<a> or plog0, Exp(1) bulk to log(50), then a Pareto tail of mass 0.02
 *     L     : ring length, power of two
 *     mu    : mean horizontal increment (fixes the direction)
 *     Tburn : rows discarded
 *     Trun  : rows used for statistics, split into NB blocks
 *     severy: statistics every severy rows
 *     init  : flat (I = mu) | iid (I = mu + sqrt(v0) * N(0,1), recentred to sum L*mu)
 *             | integer, an integer-valued rough Bernoulli row with at most one fractional site
 *
 * Output (all doubles, little endian):
 *   prefix_R.bin     [NB][L/2+1]   sum over the sampled rows of R(k) = (1/L) sum_j x_j x_{j+k},  x = I - mu
 *   prefix_mom.bin   [NB][nlag][9] block sums (every 4th statistics row): cnt, d^2, d^3, d^4, d_j d_{j+n}, U_j U_{j+n},
 *                                  U_j U_{j+2n}, U_j, U_j^2   with d_j = S(j,j+n) - n mu, U = d^2
 *   prefix_J.bin     [NB][4]       snapshots, sum J, sum J^2, sum I*J (per-site means)
 *   prefix_trace.bin [ntr][6]      row index, snapshot Var of window sums at n = L/64, L/16, L/4, L/2,
 *                                  and snapshot R(1)
 *   prefix_snap.bin  [4][L]        four final snapshots of I, 1/8 of Trun apart
 *   prefix_meta.json
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
#if defined(__APPLE__) && !defined(PORTABLE_FFT)
#define USE_VDSP 1
#include <Accelerate/Accelerate.h>
#endif

#include "rng_zig.h"

/* ---------------- one row of the recursion ---------------- */
static long npass2 = 0, nrows = 0;
/* Draws the row weights while running pass 1 (the two are independent, so they overlap).
   Returns 0 if sum(w) >= L*mu (no periodic solution); then the caller redraws the row. */
static int row_update(double *I, double *J, double *w, int L, double Lmu) {
    /* pass 1: J[L] = -infinity */
    double wj = draw(), Jc = wj, sw = wj;
    w[L - 1] = wj; J[L - 1] = Jc;
    for (int j = L - 2; j >= 0; j--) {
        wj = draw(); w[j] = wj; sw += wj;
        double d = Jc - I[j]; Jc = wj + (d > 0 ? d : 0); J[j] = Jc;
    }
    if (sw >= Lmu) return 0;
    /* fixed point: J[0] = Jc. pass 2 from J[L] = J[0] until it merges with pass 1 */
    for (int j = L - 1; j >= 1; j--) {
        double d = Jc - I[j]; double nv = w[j] + (d > 0 ? d : 0);
        npass2++;
        if (nv == J[j]) break;
        J[j] = nv; Jc = nv;
    }
    nrows++;
    J[L] = J[0];
    for (int j = 0; j < L; j++) { double d = I[j] - J[j + 1]; I[j] = w[j] + (d > 0 ? d : 0); }
    return 1;
}

/* ---------------- FFT autocorrelation ----------------
   autocorr(x, L, out): out[k] = fscale * sum_j x_j x_{(j+k) mod L}, k = 0..L-1; fscale is calibrated
   against direct sums at startup. vDSP on macOS, a radix-2 complex FFT elsewhere. */
static int log2L; static double *fre, *fim, *fout, fscale;
#ifdef USE_VDSP
static FFTSetupD fsetup;
static void fft_init(int L) { (void)L; fsetup = vDSP_create_fftsetupD(log2L, kFFTRadix2); }
static void autocorr(const double *x, int L, double *out) {
    DSPDoubleSplitComplex sc = { fre, fim };
    vDSP_ctozD((const DSPDoubleComplex *)x, 2, &sc, 1, L / 2);
    vDSP_fft_zripD(fsetup, &sc, 1, log2L, kFFTDirection_Forward);
    fre[0] = fre[0] * fre[0]; fim[0] = fim[0] * fim[0];
    for (int k = 1; k < L / 2; k++) { fre[k] = fre[k] * fre[k] + fim[k] * fim[k]; fim[k] = 0; }
    vDSP_fft_zripD(fsetup, &sc, 1, log2L, kFFTDirection_Inverse);
    vDSP_ztocD(&sc, 1, (DSPDoubleComplex *)out, 2, L / 2);
}
#else
static double *twr, *twi, *cre, *cim; static int *brev;
static void fft_init(int L) {
    twr = malloc(sizeof(double) * L / 2); twi = malloc(sizeof(double) * L / 2);
    for (int k = 0; k < L / 2; k++) { twr[k] = cos(2 * M_PI * k / L); twi[k] = -sin(2 * M_PI * k / L); }
    brev = malloc(sizeof(int) * L);
    for (int i = 0; i < L; i++) { int r = 0; for (int b = 0; b < log2L; b++) if (i >> b & 1) r |= 1 << (log2L - 1 - b); brev[i] = r; }
    cre = malloc(sizeof(double) * L); cim = malloc(sizeof(double) * L);
}
static void fft(double *re, double *im, int L, int inv) {
    for (int i = 0; i < L; i++) { int j = brev[i]; if (i < j) { double t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; } }
    for (int len = 2; len <= L; len <<= 1) {
        int half = len >> 1, step = L / len;
        for (int i = 0; i < L; i += len)
            for (int k = 0; k < half; k++) {
                double wr = twr[k * step], wi = inv ? -twi[k * step] : twi[k * step];
                double ar = re[i + k + half], ai = im[i + k + half];
                double vr = ar * wr - ai * wi, vi = ar * wi + ai * wr;
                double ur = re[i + k], ui = im[i + k];
                re[i + k] = ur + vr; im[i + k] = ui + vi;
                re[i + k + half] = ur - vr; im[i + k + half] = ui - vi;
            }
    }
}
static void autocorr(const double *x, int L, double *out) {
    for (int j = 0; j < L; j++) { cre[j] = x[j]; cim[j] = 0; }
    fft(cre, cim, L, 0);
    for (int j = 0; j < L; j++) { cre[j] = cre[j] * cre[j] + cim[j] * cim[j]; cim[j] = 0; }
    fft(cre, cim, L, 1);
    for (int j = 0; j < L; j++) out[j] = cre[j];
}
#endif

static int cmpint(const void *a, const void *b) { return *(const int *)a - *(const int *)b; }

int main(int argc, char **argv) {
    if (argc != 13 && argc != 14) {
        fprintf(stderr, "usage: %s model eps L mu Tburn Trun NB severy init v0 seed prefix [row_seed]\n", argv[0]);
        return 1;
    }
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
    else if (!strncmp(mname, "ptail", 5)) { model = M_PTAIL; par_a = atof(mname + 5); }
    else if (!strcmp(mname, "plog0")) { model = M_PTAIL; par_a = 5.0; }
    else if (!strncmp(mname, "gamma", 5)) { model = M_GAMMA; par_a = atof(mname + 5); }
    else if (!strncmp(mname, "hyp", 3)) { model = M_HYP; par_a = atof(mname + 3); }
    else { fprintf(stderr, "unknown model\n"); return 1; }
    eps = atof(argv[2]);
    int L = atoi(argv[3]);
    double mu = atof(argv[4]);
    long Tburn = atol(argv[5]), Trun = atol(argv[6]);
    int NB = atoi(argv[7]), severy = atoi(argv[8]);
    const char *init = argv[9];
    double v0 = atof(argv[10]);
    uint64_t seed = strtoull(argv[11], 0, 10);
    const char *prefix = argv[12];
    log2L = 0; while ((1 << log2L) < L) log2L++;
    if ((1 << log2L) != L) { fprintf(stderr, "L must be a power of two\n"); return 1; }
    seed_rng(seed); zigset();

    /* lag list: 1..16, then geometric ratio 1.25 up to L/2 */
    int *nl = malloc(sizeof(int) * 200), nlag = 0;
    for (int n = 1; n <= 16 && n <= L / 2; n++) nl[nlag++] = n;
    for (double z = 16; ; z *= 1.25) {
        int n = (int)floor(z + 0.5); if (n > L / 2) break;
        if (n > nl[nlag - 1]) nl[nlag++] = n;
    }
    if (nl[nlag - 1] != L / 2) nl[nlag++] = L / 2;
    qsort(nl, nlag, sizeof(int), cmpint);

    double *I = malloc(sizeof(double) * L), *J = malloc(sizeof(double) * (L + 1));
    double *w = malloc(sizeof(double) * L), *x = malloc(sizeof(double) * L);
    double *S2 = malloc(sizeof(double) * (2 * L + 1)), *R = malloc(sizeof(double) * L);
    fre = malloc(sizeof(double) * L / 2); fim = malloc(sizeof(double) * L / 2); fout = R;
    fft_init(L);

    /* calibrate FFT scale against a direct sum */
    {
        for (int j = 0; j < L; j++) x[j] = uni() - 0.5;
        autocorr(x, L, R);
        double d0 = 0; for (int j = 0; j < L; j++) d0 += x[j] * x[j];
        fscale = R[0] / d0;
        int lagchk[6] = { 1, 2, 7, L / 4 + 3, L / 2 - 1, L / 2 };
        for (int c = 0; c < 6; c++) {
            int k = lagchk[c]; double dk = 0;
            for (int j = 0; j < L; j++) dk += x[j] * x[(j + k) % L];
            if (fabs(R[k] / fscale - dk) > 1e-9 * d0) { fprintf(stderr, "FFT calibration failed at lag %d\n", k); return 1; }
        }
    }

    /* initial condition */
    if (!strcmp(init, "flat")) { for (int j = 0; j < L; j++) I[j] = mu; }
    else if (!strcmp(init, "integer")) {
        /* Bernoulli runs: integral increments except for a possible fractional total. */
        double base = floor(mu), extra = L * (mu - base);
        int whole = (int)floor(extra);
        for (int j = 0; j < L; j++) I[j] = base + (j < whole);
        if (whole < L) I[whole] += extra - whole;
        for (int j = 1; j < L; j += 2) {
            if (I[j] >= 1 && uni() < 0.5) { I[j]--; I[j - 1]++; }
        }
        for (int j = L - 1; j > 0; j--) {
            int k = (int)(next_u64() % (uint64_t)(j + 1));
            double tmp = I[j]; I[j] = I[k]; I[k] = tmp;
        }
    }
    else {
        double s = 0; for (int j = 0; j < L; j++) { I[j] = mu + sqrt(v0) * rnor(); s += I[j]; }
        double dlt = (L * mu - s) / L; for (int j = 0; j < L; j++) I[j] += dlt;
    }

    int K = L / 2 + 1;
    double *Racc = calloc((size_t)NB * K, sizeof(double));
    double *Macc = calloc((size_t)NB * nlag * 9, sizeof(double));
    double *Jacc = calloc((size_t)NB * 4, sizeof(double));
    long trace_every = 256; long ntr_max = (Tburn + Trun) / trace_every + 2, ntr = 0;
    double *trace = malloc(sizeof(double) * 6 * ntr_max);
    double *snap = calloc((size_t)4 * L, sizeof(double)); int nsnap = 0;
    long unstable = 0;
    int trl[4] = { L / 64, L / 16, L / 4, L / 2 };

    /* In a paired experiment both initial conditions see the same new rows. */
    if (argc == 14) seed_rng(strtoull(argv[13], NULL, 10));
    for (long t = 0; t < Tburn + Trun; t++) {
        if (!row_update(I, J, w, L, L * mu)) { unstable++; t--; continue; }   /* redraw the row */
        if ((t & 1023) == 1023) {
            double s = 0; for (int j = 0; j < L; j++) s += I[j];
            double dlt = (L * mu - s) / L; for (int j = 0; j < L; j++) I[j] += dlt;
        }
        int do_stats = (t >= Tburn) && ((t - Tburn) % severy == 0);
        int do_trace = (t % trace_every == 0);
        if (!do_stats && !do_trace) continue;
        for (int j = 0; j < L; j++) x[j] = I[j] - mu;
        S2[0] = 0; for (int k = 0; k < 2 * L; k++) S2[k + 1] = S2[k] + x[k & (L - 1)];
        if (do_trace) {
            double *tr = trace + 6 * ntr++;
            tr[0] = (double)t;
            for (int q = 0; q < 4; q++) {
                int n = trl[q]; double a = 0;
                if (n < 1) n = 1;
                for (int j = 0; j < L; j++) { double d = S2[j + n] - S2[j]; a += d * d; }
                tr[1 + q] = a / L;
            }
            double r1 = 0; for (int j = 0; j < L; j++) r1 += x[j] * x[(j + 1) & (L - 1)];
            tr[5] = r1 / L;
        }
        if (!do_stats) continue;
        long tt = t - Tburn; int b = (int)(tt * NB / Trun);
        /* autocorrelation */
        autocorr(x, L, R);
        double *Rb = Racc + (size_t)b * K;
        double sc = 1.0 / (fscale * L);
        for (int k = 0; k < K; k++) Rb[k] += R[k] * sc;
        /* window moments, every 4th statistics snapshot */
        if (((t - Tburn) / severy) % 4 == 0) {
        double *Mb = Macc + (size_t)b * nlag * 9;
        for (int q = 0; q < nlag; q++) {
            int n = nl[q]; int st = n / 16; if (st < 1) st = 1;
            double c = 0, a2 = 0, a3 = 0, a4 = 0, dd = 0, uu1 = 0, uu2 = 0, u1 = 0, u2 = 0;
            for (int j = 0; j < L; j += st) {
                double d = S2[j + n] - S2[j];
                int j1 = (j + n) & (L - 1), j2 = (j + 2 * n) & (L - 1);
                double d1 = S2[j1 + n] - S2[j1], dB = S2[j2 + n] - S2[j2];
                double U = d * d;
                c += 1; a2 += U; a3 += U * d; a4 += U * U; dd += d * d1;
                uu1 += U * d1 * d1; uu2 += U * dB * dB; u1 += U; u2 += U * U;
            }
            double *m = Mb + q * 9;
            m[0] += c; m[1] += a2; m[2] += a3; m[3] += a4; m[4] += dd; m[5] += uu1; m[6] += uu2; m[7] += u1; m[8] += u2;
        }
        }
        /* vertical increments */
        {
            double sj = 0, sj2 = 0, sij = 0;
            for (int j = 0; j < L; j++) { sj += J[j]; sj2 += J[j] * J[j]; sij += I[j] * J[j]; }
            double *Jb = Jacc + (size_t)b * 4;
            Jb[0] += 1; Jb[1] += sj / L; Jb[2] += sj2 / L; Jb[3] += sij / L;
        }
        if (nsnap < 4 && tt >= (long)(Trun - severy - (3 - nsnap) * (Trun / 8))) {
            memcpy(snap + (size_t)nsnap * L, I, sizeof(double) * L); nsnap++;
        }
    }

    char fnm[1024]; FILE *f;
    snprintf(fnm, sizeof fnm, "%s_R.bin", prefix); f = fopen(fnm, "wb"); fwrite(Racc, sizeof(double), (size_t)NB * K, f); fclose(f);
    snprintf(fnm, sizeof fnm, "%s_mom.bin", prefix); f = fopen(fnm, "wb"); fwrite(Macc, sizeof(double), (size_t)NB * nlag * 9, f); fclose(f);
    snprintf(fnm, sizeof fnm, "%s_J.bin", prefix); f = fopen(fnm, "wb"); fwrite(Jacc, sizeof(double), (size_t)NB * 4, f); fclose(f);
    snprintf(fnm, sizeof fnm, "%s_trace.bin", prefix); f = fopen(fnm, "wb"); fwrite(trace, sizeof(double), (size_t)6 * ntr, f); fclose(f);
    snprintf(fnm, sizeof fnm, "%s_snap.bin", prefix); f = fopen(fnm, "wb"); fwrite(snap, sizeof(double), (size_t)4 * L, f); fclose(f);
    snprintf(fnm, sizeof fnm, "%s_meta.json", prefix); f = fopen(fnm, "w");
    fprintf(f, "{\"model\": \"%s\", \"eps\": %.17g, \"L\": %d, \"mu\": %.17g, \"Tburn\": %ld, \"Trun\": %ld, "
               "\"NB\": %d, \"severy\": %d, \"init\": \"%s\", \"v0\": %.17g, \"seed\": %llu, "
               "\"unstable_rows\": %ld, \"mean_pass2_len\": %.6g, \"nsnap\": %d, \"ntrace\": %ld, \"lags\": [",
            mname, eps, L, mu, Tburn, Trun, NB, severy, init, v0, (unsigned long long)seed,
            unstable, (double)npass2 / nrows, nsnap, ntr);
    for (int q = 0; q < nlag; q++) fprintf(f, "%d%s", nl[q], q + 1 < nlag ? ", " : "");
    fprintf(f, "]");
    if (argc == 14) fprintf(f, ", \"row_seed\": %llu", strtoull(argv[13], NULL, 10));
    fprintf(f, "}\n"); fclose(f);
    return 0;
}
