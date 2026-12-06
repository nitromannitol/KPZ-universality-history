/*
 * p2l_tilted.c
 *
 * Planar directed LPP experiments for brownian-limit:
 *   1. --verify-rng : verifies mean and variance of every weight sampler on 1e7 draws.
 *   2. p2p_calib    : diagonal point-to-point G_{(0,0),(n,n)}/(2n) calibration across n.
 *   3. tilted_p2l   : parabolically tilted point-to-line maxima M_{m,kappa,r0} for Hypothesis (H2).
 *   4. planar_col   : finite-volume Busemann horizontal vs diagonal std for column-filtration test.
 *
 * Compile: cc -O3 -march=native -pthread brownian-limit/code/p2l_tilted.c -lm -o brownian-limit/.build/p2l_tilted
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <pthread.h>
#include <time.h>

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

/* ---------------- Weight laws ---------------- */
typedef enum {
    LAW_EXP = 0,
    LAW_UNIF = 1,
    LAW_BERN05 = 2,
    LAW_EXP_UNIF = 3,
    LAW_BERN08 = 4,
    LAW_SECB6 = 5
} law_t;

static const double P_CRIT = 0.70548522; /* Jensen arXiv:cond-mat/9906036v1 eq. (16) */

static int parse_law(const char *name, law_t *out) {
    if (strcmp(name, "exp") == 0) { *out = LAW_EXP; return 0; }
    if (strcmp(name, "unif") == 0) { *out = LAW_UNIF; return 0; }
    if (strcmp(name, "bern0.5") == 0) { *out = LAW_BERN05; return 0; }
    if (strcmp(name, "exp_unif") == 0) { *out = LAW_EXP_UNIF; return 0; }
    if (strcmp(name, "bern0.8") == 0) { *out = LAW_BERN08; return 0; }
    if (strcmp(name, "secb6_e0") == 0) { *out = LAW_SECB6; return 0; }
    return -1;
}

static inline double sample_weight(rng_t *r, law_t law) {
    switch (law) {
        case LAW_EXP:
            return -log(rng_unif_pos(r));
        case LAW_UNIF:
            return rng_unif(r);
        case LAW_BERN05:
            return (rng_u64(r) >> 63) ? 1.0 : 0.0;
        case LAW_EXP_UNIF:
            return -log(rng_unif_pos(r)) + 0.5 * rng_unif(r);
        case LAW_BERN08:
            return (rng_unif(r) < 0.8) ? 1.0 : 0.0;
        case LAW_SECB6: {
            double u = rng_unif(r);
            if (u < P_CRIT) return 1.0;
            double v = rng_unif(r);
            double v2 = v * v;
            double v6 = v2 * v2 * v2;
            return 1.0 - v6;
        }
    }
    return 0.0;
}

static void verify_rng(void) {
    const char *names[6] = {"exp", "unif", "bern0.5", "exp_unif", "bern0.8", "secb6_e0"};
    const double q = 1.0 - P_CRIT;
    /* For secb6_e0: W = 1 - U^6 with prob q, else 1.
       E[1 - W] = q * E[U^6] = q / 7. E[(1 - W)^2] = q * E[U^12] = q / 13.
       Var(W) = q/13 - (q/7)^2. */
    const double true_mean[6] = {
        1.0,
        0.5,
        0.5,
        1.25,
        0.8,
        1.0 - q / 7.0
    };
    const double true_var[6] = {
        1.0,
        1.0 / 12.0,
        0.25,
        1.0 + 0.25 / 12.0,
        0.16,
        q / 13.0 - (q / 7.0) * (q / 7.0)
    };
    const long N = 10000000L;
    rng_t r;
    rng_seed(&r, 20261206ULL);
    printf("law,mean,true_mean,z_mean,var,true_var\n");
    for (int i = 0; i < 6; i++) {
        double s1 = 0.0, s2 = 0.0;
        for (long k = 0; k < N; k++) {
            double w = sample_weight(&r, (law_t)i);
            s1 += w;
            s2 += w * w;
        }
        double m = s1 / N;
        double v = s2 / N - m * m;
        double z = (m - true_mean[i]) / sqrt(true_var[i] / N);
        printf("%s,%.8f,%.8f,%+.3f,%.8f,%.8f\n", names[i], m, true_mean[i], z, v, true_var[i]);
    }
}

/* ---------------- Mode: p2p_calib ---------------- */
typedef struct {
    law_t law;
    int n;
    int nsamp;
    uint64_t seed;
    double sum1;
    double sum2;
} p2p_job_t;

static void *p2p_worker(void *arg) {
    p2p_job_t *j = (p2p_job_t *)arg;
    rng_t r;
    rng_seed(&r, j->seed);
    int n = j->n;
    double *dp = (double *)malloc((size_t)(n + 1) * sizeof(double));
    double s1 = 0.0, s2 = 0.0;
    for (int s = 0; s < j->nsamp; s++) {
        /* Inclusive G_{(0,0),(n,n)}: rows y = 0..n, cols x = 0..n */
        double acc = 0.0;
        for (int x = 0; x <= n; x++) {
            acc += sample_weight(&r, j->law);
            dp[x] = acc;
        }
        for (int y = 1; y <= n; y++) {
            dp[0] += sample_weight(&r, j->law);
            for (int x = 1; x <= n; x++) {
                double prev = dp[x] > dp[x - 1] ? dp[x] : dp[x - 1];
                dp[x] = prev + sample_weight(&r, j->law);
            }
        }
        double val = dp[n] / (2.0 * n);
        s1 += val;
        s2 += val * val;
    }
    free(dp);
    j->sum1 = s1;
    j->sum2 = s2;
    return NULL;
}

static void run_p2p_calib(law_t law, const char *law_name, int n, int nsamp, int nthreads, uint64_t seed) {
    pthread_t *th = (pthread_t *)malloc((size_t)nthreads * sizeof(pthread_t));
    p2p_job_t *jobs = (p2p_job_t *)malloc((size_t)nthreads * sizeof(p2p_job_t));
    int base = nsamp / nthreads, rem = nsamp % nthreads;
    for (int t = 0; t < nthreads; t++) {
        jobs[t].law = law;
        jobs[t].n = n;
        jobs[t].nsamp = base + (t < rem ? 1 : 0);
        jobs[t].seed = seed + 1000003ULL * (uint64_t)(t + 1) + 97ULL * (uint64_t)n;
        pthread_create(&th[t], NULL, p2p_worker, &jobs[t]);
    }
    double s1 = 0.0, s2 = 0.0;
    for (int t = 0; t < nthreads; t++) {
        pthread_join(th[t], NULL);
        s1 += jobs[t].sum1;
        s2 += jobs[t].sum2;
    }
    double mean = s1 / nsamp;
    double var = (s2 / nsamp - mean * mean) * ((double)nsamp / (nsamp - 1));
    double se = sqrt(var / nsamp);
    printf("p2p,%s,%d,%d,%.8f,%.8f\n", law_name, n, nsamp, mean, se);
    free(th);
    free(jobs);
}

/* ---------------- Mode: tilted_p2l ---------------- */
#define MAX_KAPPA 16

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

    for (int s = 0; s < j->nsamp; s++) {
        /* Inclusive G_{(0,0),(k,m-1)}: rows y = 0..m-1, cols k = 0..kmax */
        double acc = 0.0;
        for (int k = 0; k <= kmax; k++) {
            acc += sample_weight(&r, j->law);
            dp[k] = acc;
        }
        for (int y = 1; y < m; y++) {
            dp[0] += sample_weight(&r, j->law);
            for (int k = 1; k <= kmax; k++) {
                double prev = dp[k] > dp[k - 1] ? dp[k] : dp[k - 1];
                dp[k] = prev + sample_weight(&r, j->law);
            }
        }
        /* Point-to-point at k = m */
        double p2p_val = dp[m] - 2.0 * j->mu * m;
        j->p2p_sum1 += p2p_val;
        j->p2p_sum2 += p2p_val * p2p_val;

        /* Parabolically tilted maxima M_{m,kappa,r0} */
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
    for (int t = 0; t < nthreads; t++) {
        pthread_join(th[t], NULL);
        p1 += jobs[t].p2p_sum1;
        p2 += jobs[t].p2p_sum2;
        for (int i = 0; i < nk; i++) {
            m1[i] += jobs[t].m_sum1[i];
            m2[i] += jobs[t].m_sum2[i];
            a1[i] += jobs[t].arg_sum1[i];
            a2[i] += jobs[t].arg_sum2[i];
        }
    }
    double m13 = cbrt((double)m);
    double pmean = p1 / nsamp;
    double pvar = (p2 / nsamp - pmean * pmean) * ((double)nsamp / (nsamp - 1));
    double pse = sqrt(pvar / nsamp);
    printf("p2p_m,%s,%d,%.8f,%d,%.6f,%.6f,%.6f,%.6f\n",
           law_name, m, mu, nsamp, pmean, pse, pmean / m13, pse / m13);
    for (int i = 0; i < nk; i++) {
        double mean = m1[i] / nsamp;
        double var = (m2[i] / nsamp - mean * mean) * ((double)nsamp / (nsamp - 1));
        double se = sqrt(var / nsamp);
        double amean = a1[i] / nsamp;
        double avar = (a2[i] / nsamp - amean * amean) * ((double)nsamp / (nsamp - 1));
        double ase = sqrt(avar / nsamp);
        printf("p2l,%s,%d,%.8f,%.4f,%.5f,%d,%.6f,%.6f,%.6f,%.6f,%.4f,%.4f\n",
               law_name, m, mu, r0, kappas[i], nsamp,
               mean, se, mean / m13, se / m13, amean, ase);
    }
    free(th);
    free(jobs);
}

/* ---------------- Mode: planar_col ---------------- */
/* Backward DP from (T, T) down to (0, 0) to measure Var(B^{(T)}(0, n e1)) vs Var(B^{(T)}(0, (n,n))). */
#define N_COL_SIZES 5
static const int COL_NS[N_COL_SIZES] = {16, 32, 64, 128, 256};

typedef struct {
    law_t law;
    int T;
    int nsamp;
    uint64_t seed;
    double h_s1[N_COL_SIZES], h_s2[N_COL_SIZES];
    double d_s1[N_COL_SIZES], d_s2[N_COL_SIZES];
} col_job_t;

static void *col_worker(void *arg) {
    col_job_t *j = (col_job_t *)arg;
    rng_t r;
    rng_seed(&r, j->seed);
    int T = j->T;
    double *dp = (double *)malloc((size_t)(T + 1) * sizeof(double));
    for (int i = 0; i < N_COL_SIZES; i++) {
        j->h_s1[i] = j->h_s2[i] = 0.0;
        j->d_s1[i] = j->d_s2[i] = 0.0;
    }
    for (int s = 0; s < j->nsamp; s++) {
        /* Walk backward: y = T down to 0, x = T down to 0.
           dp[x] stores G_{(x,y),(T,T)}. Save diagonal values G_{(n,n),(T,T)} when y == n. */
        double diag_g[N_COL_SIZES];
        double acc = 0.0;
        for (int x = T; x >= 0; x--) {
            acc += sample_weight(&r, j->law);
            dp[x] = acc;
        }
        for (int y = T - 1; y >= 0; y--) {
            dp[T] += sample_weight(&r, j->law);
            for (int x = T - 1; x >= 0; x--) {
                double nxt = dp[x] > dp[x + 1] ? dp[x] : dp[x + 1];
                dp[x] = nxt + sample_weight(&r, j->law);
            }
            for (int i = 0; i < N_COL_SIZES; i++) {
                if (y == COL_NS[i]) diag_g[i] = dp[COL_NS[i]];
            }
        }
        double g0 = dp[0];
        for (int i = 0; i < N_COL_SIZES; i++) {
            int n = COL_NS[i];
            double bh = g0 - dp[n];
            double bd = g0 - diag_g[i];
            j->h_s1[i] += bh; j->h_s2[i] += bh * bh;
            j->d_s1[i] += bd; j->d_s2[i] += bd * bd;
        }
    }
    free(dp);
    return NULL;
}

static void run_planar_col(law_t law, const char *law_name, int T, int nsamp, int nthreads, uint64_t seed) {
    pthread_t *th = (pthread_t *)malloc((size_t)nthreads * sizeof(pthread_t));
    col_job_t *jobs = (col_job_t *)malloc((size_t)nthreads * sizeof(col_job_t));
    int base = nsamp / nthreads, rem = nsamp % nthreads;
    for (int t = 0; t < nthreads; t++) {
        jobs[t].law = law;
        jobs[t].T = T;
        jobs[t].nsamp = base + (t < rem ? 1 : 0);
        jobs[t].seed = seed + 3000017ULL * (uint64_t)(t + 1);
        pthread_create(&th[t], NULL, col_worker, &jobs[t]);
    }
    double hs1[N_COL_SIZES] = {0}, hs2[N_COL_SIZES] = {0};
    double ds1[N_COL_SIZES] = {0}, ds2[N_COL_SIZES] = {0};
    for (int t = 0; t < nthreads; t++) {
        pthread_join(th[t], NULL);
        for (int i = 0; i < N_COL_SIZES; i++) {
            hs1[i] += jobs[t].h_s1[i]; hs2[i] += jobs[t].h_s2[i];
            ds1[i] += jobs[t].d_s1[i]; ds2[i] += jobs[t].d_s2[i];
        }
    }
    for (int i = 0; i < N_COL_SIZES; i++) {
        int n = COL_NS[i];
        double hm = hs1[i] / nsamp, dm = ds1[i] / nsamp;
        double hv = (hs2[i] / nsamp - hm * hm) * ((double)nsamp / (nsamp - 1));
        double dv = (ds2[i] / nsamp - dm * dm) * ((double)nsamp / (nsamp - 1));
        double hsd = sqrt(hv), dsd = sqrt(dv);
        /* Approximate SE of sd for normal-like variable: sd / sqrt(2*(nsamp-1)) */
        double hsd_se = hsd / sqrt(2.0 * (nsamp - 1));
        double dsd_se = dsd / sqrt(2.0 * (nsamp - 1));
        double col_lb = hsd - dsd;
        printf("col,%s,%d,%d,%d,%.6f,%.6f,%.6f,%.6f,%.6f\n",
               law_name, T, n, nsamp, hsd, hsd_se, dsd, dsd_se, col_lb);
    }
    free(th);
    free(jobs);
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage:\n"
                        "  %s --verify-rng\n"
                        "  %s p2p_calib <law> <n> <nsamp> <nthreads> <seed>\n"
                        "  %s tilted_p2l <law> <m> <mu> <r0> <nsamp> <nthreads> <seed> <k1> [k2 ...]\n"
                        "  %s planar_col <law> <T> <nsamp> <nthreads> <seed>\n",
                argv[0], argv[0], argv[0], argv[0]);
        return 1;
    }
    if (strcmp(argv[1], "--verify-rng") == 0) {
        verify_rng();
        return 0;
    }
    if (strcmp(argv[1], "p2p_calib") == 0 && argc >= 7) {
        law_t law;
        if (parse_law(argv[2], &law) != 0) { fprintf(stderr, "Unknown law %s\n", argv[2]); return 1; }
        run_p2p_calib(law, argv[2], atoi(argv[3]), atoi(argv[4]), atoi(argv[5]), (uint64_t)atoll(argv[6]));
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
    if (strcmp(argv[1], "planar_col") == 0 && argc >= 7) {
        law_t law;
        if (parse_law(argv[2], &law) != 0) { fprintf(stderr, "Unknown law %s\n", argv[2]); return 1; }
        run_planar_col(law, argv[2], atoi(argv[3]), atoi(argv[4]), atoi(argv[5]), (uint64_t)atoll(argv[6]));
        return 0;
    }
    fprintf(stderr, "Invalid arguments\n");
    return 1;
}
