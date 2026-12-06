/*
 * trunc_exp_check.c
 *
 * Pre-registered Experiment A for h2-only:
 *   1. --verify-rng : verifies mean and variance of all 7 laws on 5e6 draws.
 *   2. ring         : periodic Busemann ring simulator measuring:
 *                     - mean_J (for exact diagonal mu_K calibration)
 *                     - R(0..64) autocovariance (negative association sign test)
 *                     - S_low[1..32] low-q power spectrum (sigma_B^2 plateau)
 *                     - Kurt(S_n) = E[S_n^4] / (Var(S_n))^2 for n in {1,4,16,64,256} (condition (38))
 *                     - Reversibility diagnostic E[X_0^2 X_1 - X_0 X_1^2] / Var(X_0)^{3/2}
 *   3. tilted_p2l   : parabolically tilted point-to-line maxima M_{m,kappa,0.5} for Theorem 3(2),
 *                     plus empirical count of truncated sites (omega_z > K) in [0, floor(1.5m)] x [0, m-1].
 *
 * Compile: cc -O3 -march=native -pthread code/trunc_exp_check.c -lm -o .build/trunc_exp_check
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <pthread.h>

/* ---------------- xoshiro256** RNG ---------------- */
typedef struct { uint64_t s[4]; } rng_t;

static inline uint64_t rotl64(const uint64_t x, int k) {
    return (x << k) | (x >> (64 - k));
}

static inline uint64_t splitmix64(uint64_t *x) {
    uint64_t z = (*x += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

static void rng_seed(rng_t *r, uint64_t seed) {
    for (int i = 0; i < 4; i++) r->s[i] = splitmix64(&seed);
}

static inline uint64_t rng_u64(rng_t *r) {
    const uint64_t result = rotl64(r->s[1] * 5ULL, 7) * 9ULL;
    const uint64_t t = r->s[1] << 17;
    r->s[2] ^= r->s[0];
    r->s[3] ^= r->s[1];
    r->s[1] ^= r->s[2];
    r->s[0] ^= r->s[3];
    r->s[2] ^= t;
    r->s[3] = rotl64(r->s[3], 45);
    return result;
}

static inline double rng_unif(rng_t *r) {
    return (rng_u64(r) >> 11) * (1.0 / 9007199254740992.0);
}

static inline double rng_unif_pos(rng_t *r) {
    return ((rng_u64(r) >> 11) + 0.5) * (1.0 / 9007199254740992.0);
}

static inline double rng_gauss(rng_t *r) {
    double u1 = rng_unif_pos(r), u2 = rng_unif(r);
    return sqrt(-2.0 * log(u1)) * cos(6.28318530717958647692 * u2);
}

/* ---------------- Weight laws ---------------- */
typedef enum {
    LAW_EXP = 0,
    LAW_TRUNC4 = 1,
    LAW_TRUNC6 = 2,
    LAW_TRUNC8 = 3,
    LAW_TRUNC10 = 4,
    LAW_UNIF = 5,
    LAW_BERN05 = 6
} law_t;

static int parse_law(const char *name, law_t *out) {
    if (strcmp(name, "exp") == 0)     { *out = LAW_EXP; return 0; }
    if (strcmp(name, "trunc4") == 0)  { *out = LAW_TRUNC4; return 0; }
    if (strcmp(name, "trunc6") == 0)  { *out = LAW_TRUNC6; return 0; }
    if (strcmp(name, "trunc8") == 0)  { *out = LAW_TRUNC8; return 0; }
    if (strcmp(name, "trunc10") == 0) { *out = LAW_TRUNC10; return 0; }
    if (strcmp(name, "unif") == 0)    { *out = LAW_UNIF; return 0; }
    if (strcmp(name, "bern0.5") == 0) { *out = LAW_BERN05; return 0; }
    return -1;
}

static double trunc_cap(law_t law) {
    switch (law) {
        case LAW_TRUNC4:  return 4.0;
        case LAW_TRUNC6:  return 6.0;
        case LAW_TRUNC8:  return 8.0;
        case LAW_TRUNC10: return 10.0;
        default:          return 1e300;
    }
}

static inline double sample_weight(rng_t *r, law_t law, long *trunc_hits) {
    switch (law) {
        case LAW_EXP:
            return -log(rng_unif_pos(r));
        case LAW_TRUNC4: {
            double x = -log(rng_unif_pos(r));
            if (x > 4.0) { if (trunc_hits) (*trunc_hits)++; return 4.0; }
            return x;
        }
        case LAW_TRUNC6: {
            double x = -log(rng_unif_pos(r));
            if (x > 6.0) { if (trunc_hits) (*trunc_hits)++; return 6.0; }
            return x;
        }
        case LAW_TRUNC8: {
            double x = -log(rng_unif_pos(r));
            if (x > 8.0) { if (trunc_hits) (*trunc_hits)++; return 8.0; }
            return x;
        }
        case LAW_TRUNC10: {
            double x = -log(rng_unif_pos(r));
            if (x > 10.0) { if (trunc_hits) (*trunc_hits)++; return 10.0; }
            return x;
        }
        case LAW_UNIF:
            return rng_unif(r);
        case LAW_BERN05:
            return (rng_u64(r) >> 63) ? 1.0 : 0.0;
    }
    return 0.0;
}

static void verify_rng(void) {
    const char *names[7] = {"exp", "trunc4", "trunc6", "trunc8", "trunc10", "unif", "bern0.5"};
    const double Ks[4] = {4.0, 6.0, 8.0, 10.0};
    double true_mean[7], true_var[7];
    true_mean[0] = 1.0; true_var[0] = 1.0;
    for (int j = 0; j < 4; j++) {
        double K = Ks[j];
        double ek = exp(-K);
        true_mean[1 + j] = 1.0 - ek;
        true_var[1 + j] = 1.0 - 2.0 * K * ek - ek * ek;
    }
    true_mean[5] = 0.5; true_var[5] = 1.0 / 12.0;
    true_mean[6] = 0.5; true_var[6] = 0.25;

    const long N = 5000000L;
    rng_t r;
    rng_seed(&r, 2026120601ULL);
    printf("law,mean,true_mean,z_mean,var,true_var,rel_var_err\n");
    for (int i = 0; i < 7; i++) {
        double s1 = 0.0, s2 = 0.0;
        for (long k = 0; k < N; k++) {
            double w = sample_weight(&r, (law_t)i, NULL);
            s1 += w;
            s2 += w * w;
        }
        double m = s1 / N;
        double v = s2 / N - m * m;
        double z = (m - true_mean[i]) / sqrt(true_var[i] / N);
        double rv = (v - true_var[i]) / true_var[i];
        printf("%s,%.8f,%.8f,%+.3f,%.8f,%.8f,%+.5f\n", names[i], m, true_mean[i], z, v, true_var[i], rv);
    }
}

/* ---------------- Radix-2 FFT ---------------- */
static void fft_real(double *re, double *im, int n) {
    for (int i = 1, j = 0; i < n; i++) {
        int bit = n >> 1;
        for (; j & bit; bit >>= 1) j ^= bit;
        j ^= bit;
        if (i < j) {
            double tr = re[i]; re[i] = re[j]; re[j] = tr;
            double ti = im[i]; im[i] = im[j]; im[j] = ti;
        }
    }
    for (int len = 2; len <= n; len <<= 1) {
        double ang = -6.28318530717958647692 / (double)len;
        double wlen_r = cos(ang), wlen_i = sin(ang);
        int half = len >> 1;
        for (int i = 0; i < n; i += len) {
            double wr = 1.0, wi = 0.0;
            for (int j = 0; j < half; j++) {
                double ur = re[i + j], ui = im[i + j];
                double vr = re[i + j + half] * wr - im[i + j + half] * wi;
                double vi = re[i + j + half] * wi + im[i + j + half] * wr;
                re[i + j] = ur + vr;
                im[i + j] = ui + vi;
                re[i + j + half] = ur - vr;
                im[i + j + half] = ui - vi;
                double nwr = wr * wlen_r - wi * wlen_i;
                wi = wr * wlen_i + wi * wlen_r;
                wr = nwr;
            }
        }
    }
}

/* ---------------- Ring mode ---------------- */
#define N_KURT 5
static const int KURT_NS[N_KURT] = {1, 4, 16, 64, 256};

static int ring_step(double *I, double *J, double *w, int L, double Lmu, rng_t *r, law_t law) {
    double sum_w = 0.0;
    for (int j = 0; j < L; j++) {
        w[j] = sample_weight(r, law, NULL);
        sum_w += w[j];
    }
    if (sum_w >= Lmu) return 0;

    double cur = w[L - 1];
    J[L - 1] = cur;
    for (int j = L - 2; j >= 0; j--) {
        double cand = cur - I[j];
        cur = w[j] + (cand > 0.0 ? cand : 0.0);
        J[j] = cur;
    }
    cur = J[0];
    for (int j = L - 1; j >= 0; j--) {
        double cand = cur - I[j];
        double nv = w[j] + (cand > 0.0 ? cand : 0.0);
        if (nv <= J[j] + 1e-15) break;
        J[j] = nv;
        cur = nv;
    }
    double j0 = J[0];
    for (int j = 0; j < L - 1; j++) I[j] = I[j] + J[j] - J[j + 1];
    I[L - 1] = I[L - 1] + J[L - 1] - j0;
    return 1;
}

typedef struct {
    law_t law;
    int L;
    double mu;
    long Tburn;
    long Trun;
    int severy;
    int is_rough;
    uint64_t seed;
    int max_lag;
    /* outputs */
    long nsnap;
    long nunstable;
    double mean_J;
    double rev_num; /* E[X_0^2 X_1 - X_0 X_1^2] */
    double *S_pow;
    double *R_cov;
    double m2[N_KURT];
    double m4[N_KURT];
} ring_job_t;

static void *ring_worker(void *arg) {
    ring_job_t *job = (ring_job_t *)arg;
    int L = job->L;
    int half = L / 2;
    double mu = job->mu;
    double Lmu = (double)L * mu;
    rng_t r;
    rng_seed(&r, job->seed);

    double *I = (double *)malloc((size_t)L * sizeof(double));
    double *J = (double *)malloc((size_t)L * sizeof(double));
    double *w = (double *)malloc((size_t)L * sizeof(double));
    double *re = (double *)malloc((size_t)L * sizeof(double));
    double *im = (double *)malloc((size_t)L * sizeof(double));
    double *pref = (double *)malloc((size_t)(2 * L + 1) * sizeof(double));

    if (!job->is_rough) {
        for (int j = 0; j < L; j++) I[j] = mu;
    } else {
        double mean = 0.0;
        for (int j = 0; j < L; j++) {
            I[j] = mu + 0.5 * rng_gauss(&r);
            mean += I[j];
        }
        mean /= L;
        for (int j = 0; j < L; j++) I[j] += (mu - mean);
    }

    long nunstable = 0;
    for (long t = 0; t < job->Tburn; t++) {
        while (!ring_step(I, J, w, L, Lmu, &r, job->law)) nunstable++;
    }

    job->S_pow = (double *)calloc((size_t)(half + 1), sizeof(double));
    job->R_cov = (double *)calloc((size_t)(job->max_lag + 1), sizeof(double));
    memset(job->m2, 0, sizeof(job->m2));
    memset(job->m4, 0, sizeof(job->m4));

    double sum_J = 0.0;
    double sum_rev = 0.0;
    long nsnap = 0;
    long npts_k[N_KURT] = {0};

    for (long t = 0; t < job->Trun; t++) {
        while (!ring_step(I, J, w, L, Lmu, &r, job->law)) nunstable++;
        if ((t + 1) % job->severy == 0) {
            nsnap++;
            double jbar = 0.0;
            for (int j = 0; j < L; j++) {
                jbar += J[j];
                re[j] = I[j] - mu;
                im[j] = 0.0;
            }
            sum_J += jbar / L;

            /* Reversibility E[X_0^2 X_1 - X_0 X_1^2] */
            double rev_acc = 0.0;
            for (int j = 0; j < L; j++) {
                double x0 = re[j];
                double x1 = re[(j + 1) & (L - 1)];
                rev_acc += x0 * x0 * x1 - x0 * x1 * x1;
            }
            sum_rev += rev_acc / L;

            /* Block-sum 2nd and 4th moments for kurtosis */
            pref[0] = 0.0;
            for (int j = 0; j < 2 * L; j++) pref[j + 1] = pref[j] + re[j & (L - 1)];
            for (int ki = 0; ki < N_KURT; ki++) {
                int bn = KURT_NS[ki];
                int stride = bn; /* non-overlapping tiles around ring */
                for (int pos = 0; pos < L; pos += stride) {
                    double sn = pref[pos + bn] - pref[pos];
                    double s2 = sn * sn;
                    job->m2[ki] += s2;
                    job->m4[ki] += s2 * s2;
                    npts_k[ki]++;
                }
            }

            /* Power spectrum & autocovariance */
            fft_real(re, im, L);
            for (int k = 0; k <= half; k++) {
                double p = (re[k] * re[k] + im[k] * im[k]) / (double)L;
                job->S_pow[k] += p;
            }
            for (int k = 0; k < L; k++) {
                double p = (re[k] * re[k] + im[k] * im[k]) / (double)L;
                re[k] = p;
                im[k] = 0.0;
            }
            fft_real(re, im, L);
            for (int k = 0; k <= job->max_lag; k++) {
                job->R_cov[k] += re[k] / (double)L;
            }
        }
    }

    job->nsnap = nsnap;
    job->nunstable = nunstable;
    job->mean_J = sum_J / (double)nsnap;
    job->rev_num = sum_rev / (double)nsnap;
    for (int k = 0; k <= half; k++) job->S_pow[k] /= (double)nsnap;
    for (int k = 0; k <= job->max_lag; k++) job->R_cov[k] /= (double)nsnap;
    for (int ki = 0; ki < N_KURT; ki++) {
        job->m2[ki] /= (double)npts_k[ki];
        job->m4[ki] /= (double)npts_k[ki];
    }

    free(I); free(J); free(w); free(re); free(im); free(pref);
    return NULL;
}

static void run_ring(law_t law, const char *law_name, int L, double mu,
                     long Tburn, long Trun, int severy, int nrep, uint64_t seed, int max_lag) {
    pthread_t *th = (pthread_t *)malloc((size_t)nrep * sizeof(pthread_t));
    ring_job_t *jobs = (ring_job_t *)malloc((size_t)nrep * sizeof(ring_job_t));
    for (int r = 0; r < nrep; r++) {
        jobs[r].law = law;
        jobs[r].L = L;
        jobs[r].mu = mu;
        jobs[r].Tburn = Tburn;
        jobs[r].Trun = Trun;
        jobs[r].severy = severy;
        jobs[r].is_rough = (r >= nrep / 2) ? 1 : 0;
        jobs[r].seed = seed + 4000037ULL * (uint64_t)(r + 1);
        jobs[r].max_lag = max_lag;
        pthread_create(&th[r], NULL, ring_worker, &jobs[r]);
    }
    for (int r = 0; r < nrep; r++) pthread_join(th[r], NULL);

    printf("{\n");
    printf("  \"law\": \"%s\", \"L\": %d, \"mu\": %.10f, \"Tburn\": %ld, \"Trun\": %ld, \"severy\": %d, \"nrep\": %d,\n",
           law_name, L, mu, Tburn, Trun, severy, nrep);
    printf("  \"kurt_ns\": [1,4,16,64,256],\n");
    printf("  \"replicas\": [\n");
    for (int r = 0; r < nrep; r++) {
        printf("    {\"rough\": %d, \"nsnap\": %ld, \"nunstable\": %ld, \"mean_J\": %.10f, \"rev_num\": %.10g,\n",
               jobs[r].is_rough, jobs[r].nsnap, jobs[r].nunstable, jobs[r].mean_J, jobs[r].rev_num);
        printf("     \"S_low\": [");
        int nlow = (L / 2 < 32) ? L / 2 : 32;
        for (int m = 1; m <= nlow; m++) printf("%.10g%s", jobs[r].S_pow[m], (m < nlow ? "," : ""));
        printf("],\n");
        printf("     \"R\": [");
        for (int k = 0; k <= max_lag; k++) printf("%.10g%s", jobs[r].R_cov[k], (k < max_lag ? "," : ""));
        printf("],\n");
        printf("     \"m2\": [");
        for (int ki = 0; ki < N_KURT; ki++) printf("%.10g%s", jobs[r].m2[ki], (ki < N_KURT - 1 ? "," : ""));
        printf("],\n");
        printf("     \"m4\": [");
        for (int ki = 0; ki < N_KURT; ki++) printf("%.10g%s", jobs[r].m4[ki], (ki < N_KURT - 1 ? "," : ""));
        printf("]}%s\n", (r < nrep - 1 ? "," : ""));
        free(jobs[r].S_pow);
        free(jobs[r].R_cov);
    }
    printf("  ]\n}\n");
    free(th);
    free(jobs);
}

/* ---------------- Mode: tilted_p2l ---------------- */
#define MAX_KAPPA 8

typedef struct {
    law_t law;
    int m;
    double mu;
    double r0;
    int nk;
    double kappas[MAX_KAPPA];
    int nsamp;
    uint64_t seed;
    double m_sum1[MAX_KAPPA];
    double m_sum2[MAX_KAPPA];
    double arg_sum1[MAX_KAPPA];
    double arg_sum2[MAX_KAPPA];
    double p2p_sum1;
    double p2p_sum2;
    long trunc_hits;
} p2l_job_t;

static void *p2l_worker(void *arg) {
    p2l_job_t *j = (p2l_job_t *)arg;
    rng_t r;
    rng_seed(&r, j->seed);
    int m = j->m;
    int kmin = (int)ceil((1.0 - j->r0) * m);
    int kmax = (int)floor((1.0 + j->r0) * m);
    if (kmin < 0) kmin = 0;
    double *dp = (double *)malloc((size_t)(kmax + 1) * sizeof(double));
    double m13 = cbrt((double)m);
    double m23 = m13 * m13;

    for (int i = 0; i < j->nk; i++) {
        j->m_sum1[i] = j->m_sum2[i] = 0.0;
        j->arg_sum1[i] = j->arg_sum2[i] = 0.0;
    }
    j->p2p_sum1 = j->p2p_sum2 = 0.0;
    long thits = 0;

    for (int s = 0; s < j->nsamp; s++) {
        double acc = 0.0;
        for (int k = 0; k <= kmax; k++) {
            acc += sample_weight(&r, j->law, &thits);
            dp[k] = acc;
        }
        for (int y = 1; y < m; y++) {
            dp[0] += sample_weight(&r, j->law, &thits);
            for (int k = 1; k <= kmax; k++) {
                double prev = dp[k] > dp[k - 1] ? dp[k] : dp[k - 1];
                dp[k] = prev + sample_weight(&r, j->law, &thits);
            }
        }
        double p2p_val = dp[m] - 2.0 * j->mu * m;
        j->p2p_sum1 += p2p_val;
        j->p2p_sum2 += p2p_val * p2p_val;

        for (int ki = 0; ki < j->nk; ki++) {
            double kap = j->kappas[ki];
            double best = -1e300;
            int best_k = m;
            for (int k = kmin; k <= kmax; k++) {
                double dk = (double)(k - m);
                double val = dp[k] - j->mu * (double)(k + m) + (kap / (double)m) * dk * dk;
                if (val > best) {
                    best = val;
                    best_k = k;
                }
            }
            j->m_sum1[ki] += best;
            j->m_sum2[ki] += best * best;
            double abs_u = fabs((double)(best_k - m)) / m23;
            j->arg_sum1[ki] += abs_u;
            j->arg_sum2[ki] += abs_u * abs_u;
        }
    }
    j->trunc_hits = thits;
    free(dp);
    return NULL;
}

static void run_tilted_p2l(law_t law, const char *law_name, int m, double mu, double r0,
                           int nk, const double *kappas, int nsamp, int nthreads, uint64_t seed) {
    pthread_t *th = (pthread_t *)malloc((size_t)nthreads * sizeof(pthread_t));
    p2l_job_t *jobs = (p2l_job_t *)malloc((size_t)nthreads * sizeof(p2l_job_t));
    int base = nsamp / nthreads, rem = nsamp % nthreads;
    for (int t = 0; t < nthreads; t++) {
        jobs[t].law = law;
        jobs[t].m = m;
        jobs[t].mu = mu;
        jobs[t].r0 = r0;
        jobs[t].nk = nk;
        for (int i = 0; i < nk; i++) jobs[t].kappas[i] = kappas[i];
        jobs[t].nsamp = base + (t < rem ? 1 : 0);
        jobs[t].seed = seed + 2000003ULL * (uint64_t)(t + 1) + 131ULL * (uint64_t)m;
        pthread_create(&th[t], NULL, p2l_worker, &jobs[t]);
    }
    double m1[MAX_KAPPA] = {0}, m2[MAX_KAPPA] = {0};
    double a1[MAX_KAPPA] = {0}, a2[MAX_KAPPA] = {0};
    double p1 = 0.0, p2 = 0.0;
    long thits = 0;
    for (int t = 0; t < nthreads; t++) {
        pthread_join(th[t], NULL);
        p1 += jobs[t].p2p_sum1;
        p2 += jobs[t].p2p_sum2;
        thits += jobs[t].trunc_hits;
        for (int i = 0; i < nk; i++) {
            m1[i] += jobs[t].m_sum1[i];
            m2[i] += jobs[t].m_sum2[i];
            a1[i] += jobs[t].arg_sum1[i];
            a2[i] += jobs[t].arg_sum2[i];
        }
    }
    double m13 = cbrt((double)m);
    double mean_hits = (double)thits / (double)nsamp;
    double pmean = p1 / nsamp;
    double pvar = (p2 / nsamp - pmean * pmean) * ((double)nsamp / (nsamp - 1));
    double pse = sqrt(pvar / nsamp);
    printf("p2p_m,%s,%d,%.8f,%d,%.6f,%.6f,%.6f,%.6f,%.3f\n",
           law_name, m, mu, nsamp, pmean, pse, pmean / m13, pse / m13, mean_hits);
    for (int i = 0; i < nk; i++) {
        double mean = m1[i] / nsamp;
        double var = (m2[i] / nsamp - mean * mean) * ((double)nsamp / (nsamp - 1));
        double se = sqrt(var / nsamp);
        double amean = a1[i] / nsamp;
        double avar = (a2[i] / nsamp - amean * amean) * ((double)nsamp / (nsamp - 1));
        double ase = sqrt(avar / nsamp);
        printf("p2l,%s,%d,%.8f,%.4f,%.5f,%d,%.6f,%.6f,%.6f,%.6f,%.4f,%.4f,%.3f\n",
               law_name, m, mu, r0, kappas[i], nsamp,
               mean, se, mean / m13, se / m13, amean, ase, mean_hits);
    }
    free(th);
    free(jobs);
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage:\n"
                        "  %s --verify-rng\n"
                        "  %s ring <law> <L> <mu> <Tburn> <Trun> <severy> <nrep> <seed> [max_lag]\n"
                        "  %s tilted_p2l <law> <m> <mu> <r0> <nsamp> <nthreads> <seed> <k1> [k2 ...]\n",
                argv[0], argv[0], argv[0]);
        return 1;
    }
    if (strcmp(argv[1], "--verify-rng") == 0) {
        verify_rng();
        return 0;
    }
    if (strcmp(argv[1], "ring") == 0 && argc >= 10) {
        law_t law;
        if (parse_law(argv[2], &law) != 0) { fprintf(stderr, "Unknown law %s\n", argv[2]); return 1; }
        int max_lag = (argc >= 11) ? atoi(argv[10]) : 64;
        run_ring(law, argv[2], atoi(argv[3]), atof(argv[4]),
                 atol(argv[5]), atol(argv[6]), atoi(argv[7]), atoi(argv[8]),
                 (uint64_t)atoll(argv[9]), max_lag);
        return 0;
    }
    if (strcmp(argv[1], "tilted_p2l") == 0 && argc >= 10) {
        law_t law;
        if (parse_law(argv[2], &law) != 0) { fprintf(stderr, "Unknown law %s\n", argv[2]); return 1; }
        int m = atoi(argv[3]);
        double mu = atof(argv[4]);
        double r0 = atof(argv[5]);
        int nsamp = atoi(argv[6]);
        int nthreads = atoi(argv[7]);
        uint64_t seed = (uint64_t)atoll(argv[8]);
        int nk = argc - 9;
        if (nk > MAX_KAPPA) nk = MAX_KAPPA;
        double kappas[MAX_KAPPA];
        for (int i = 0; i < nk; i++) kappas[i] = atof(argv[9 + i]);
        run_tilted_p2l(law, argv[2], m, mu, r0, nk, kappas, nsamp, nthreads, seed);
        return 0;
    }
    fprintf(stderr, "Invalid arguments\n");
    return 1;
}
