/*
 * ring_h1.c
 *
 * Periodic Busemann ring simulator for brownian-limit:
 *   - Measures mean vertical increment E[J], horizontal variance R(0), autocovariance R(k),
 *     spectral density S(q), low-q diffusivity plateau sigma_B^2, flat-vs-rough equilibration,
 *     and sufficient statistics for out-of-fold nonlinear conditional expectation proxy
 *     ||E[S_n | H_0]||_2 (Hypothesis H1).
 *   - Runs R independent replicas on <= 8 threads (half flat, half recentered Gaussian rough starts).
 *   - Outputs compact JSON per law to stdout.
 *
 * Compile: cc -O3 -march=native -pthread brownian-limit/code/ring_h1.c -lm -o brownian-limit/.build/ring_h1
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

typedef enum {
    LAW_EXP = 0,
    LAW_UNIF = 1,
    LAW_BERN05 = 2,
    LAW_EXP_UNIF = 3,
    LAW_BERN08 = 4,
    LAW_SECB6 = 5
} law_t;

static const double P_CRIT = 0.70548522;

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
        case LAW_EXP: return -log(rng_unif_pos(r));
        case LAW_UNIF: return rng_unif(r);
        case LAW_BERN05: return (rng_u64(r) >> 63) ? 1.0 : 0.0;
        case LAW_EXP_UNIF: return -log(rng_unif_pos(r)) + 0.5 * rng_unif(r);
        case LAW_BERN08: return (rng_unif(r) < 0.8) ? 1.0 : 0.0;
        case LAW_SECB6: {
            double u = rng_unif(r);
            if (u < P_CRIT) return 1.0;
            double v = rng_unif(r);
            double v2 = v * v;
            return 1.0 - v2 * v2 * v2;
        }
    }
    return 0.0;
}

/* ---------------- Radix-2 Cooley-Tukey FFT ---------------- */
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

/* ---------------- One ring row update ---------------- */
/* Exact periodic fixed point of J[j] = w[j] + max(J[j+1] - I[j], 0) around Z_L. */
static int ring_step(double *I, double *J, double *w, int L, double Lmu, rng_t *r, law_t law) {
    double sum_w = 0.0;
    for (int j = 0; j < L; j++) {
        w[j] = sample_weight(r, law);
        sum_w += w[j];
    }
    if (sum_w >= Lmu) return 0;

    /* Pass 1 from j = L-1 down to 0 with boundary J[L] = -inf */
    double cur = w[L - 1];
    J[L - 1] = cur;
    for (int j = L - 2; j >= 0; j--) {
        double cand = cur - I[j];
        cur = w[j] + (cand > 0.0 ? cand : 0.0);
        J[j] = cur;
    }
    /* Pass 2 wraps J[0] into j = L-1 and stops once J stops changing */
    cur = J[0];
    for (int j = L - 1; j >= 0; j--) {
        double cand = cur - I[j];
        double nv = w[j] + (cand > 0.0 ? cand : 0.0);
        if (nv <= J[j] + 1e-15) break;
        J[j] = nv;
        cur = nv;
    }
    /* Update I'[j] = I[j] + J[j] - J[(j+1)%L] */
    double j0 = J[0];
    for (int j = 0; j < L - 1; j++) {
        I[j] = I[j] + J[j] - J[j + 1];
    }
    I[L - 1] = I[L - 1] + J[L - 1] - j0;
    return 1;
}

/* Nonlinear H1 feature basis:
   phi[0] = 1
   phi[1..5] = past dyadic block sums S_{-1}, S_{-4}, S_{-16}, S_{-64}, S_{-256}
   phi[6..10] = squares of those 5 block sums */
#define N_FEAT 11
#define N_FUT  9
static const int FUT_NS[N_FUT] = {1, 2, 4, 8, 16, 32, 64, 128, 256};
static const int PAST_BS[5] = {1, 4, 16, 64, 256};

typedef struct {
    law_t law;
    int L;
    double mu;
    long Tburn;
    long Trun;
    int severy;
    int is_rough;
    uint64_t seed;
    int max_lag; /* number of R(k) lags to store (up to L/2) */
    /* outputs */
    long nsnap;
    long nunstable;
    double mean_J;
    double *S_pow; /* [L/2 + 1] average power spectrum |FFT|^2 / L */
    double *R_cov; /* [max_lag + 1] average autocovariance R(k) */
    double A[N_FEAT][N_FEAT];
    double B[N_FUT][N_FEAT];
    double var_S[N_FUT];
} rep_job_t;

static void *rep_worker(void *arg) {
    rep_job_t *job = (rep_job_t *)arg;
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
    memset(job->A, 0, sizeof(job->A));
    memset(job->B, 0, sizeof(job->B));
    memset(job->var_S, 0, sizeof(job->var_S));

    double sum_J = 0.0;
    long nsnap = 0;
    long nfeat_pts = 0;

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

            /* Prefix sums on doubled ring for fast O(1) window sums */
            pref[0] = 0.0;
            for (int j = 0; j < 2 * L; j++) {
                pref[j + 1] = pref[j] + (I[j & (L - 1)] - mu);
            }
            /* Stride-16 sampling around the ring for nonlinear H1 regression */
            for (int pos = 256; pos < L + 256; pos += 16) {
                double phi[N_FEAT];
                phi[0] = 1.0;
                for (int b = 0; b < 5; b++) {
                    int bs = PAST_BS[b];
                    double val = pref[pos] - pref[pos - bs];
                    phi[1 + b] = val;
                    phi[6 + b] = val * val;
                }
                for (int a = 0; a < N_FEAT; a++) {
                    double pa = phi[a];
                    for (int b = a; b < N_FEAT; b++) {
                        job->A[a][b] += pa * phi[b];
                    }
                }
                for (int f = 0; f < N_FUT; f++) {
                    int fn = FUT_NS[f];
                    double sn = pref[pos + fn] - pref[pos];
                    job->var_S[f] += sn * sn;
                    for (int a = 0; a < N_FEAT; a++) {
                        job->B[f][a] += phi[a] * sn;
                    }
                }
                nfeat_pts++;
            }

            /* Power spectrum via FFT, then inverse FFT of |F|^2 for exact R(k) */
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
            fft_real(re, im, L); /* real symmetric -> inverse FFT is same / L */
            for (int k = 0; k <= job->max_lag; k++) {
                job->R_cov[k] += re[k] / (double)L;
            }
        }
    }

    job->nsnap = nsnap;
    job->nunstable = nunstable;
    job->mean_J = sum_J / (double)nsnap;
    for (int k = 0; k <= half; k++) job->S_pow[k] /= (double)nsnap;
    for (int k = 0; k <= job->max_lag; k++) job->R_cov[k] /= (double)nsnap;
    for (int a = 0; a < N_FEAT; a++) {
        for (int b = a; b < N_FEAT; b++) {
            job->A[a][b] /= (double)nfeat_pts;
            job->A[b][a] = job->A[a][b];
        }
    }
    for (int f = 0; f < N_FUT; f++) {
        job->var_S[f] /= (double)nfeat_pts;
        for (int a = 0; a < N_FEAT; a++) job->B[f][a] /= (double)nfeat_pts;
    }

    free(I); free(J); free(w); free(re); free(im); free(pref);
    return NULL;
}

int main(int argc, char **argv) {
    if (argc < 9) {
        fprintf(stderr, "Usage: %s <law> <L> <mu> <Tburn> <Trun> <severy> <nrep> <seed> [max_lag]\n", argv[0]);
        return 1;
    }
    law_t law;
    if (parse_law(argv[1], &law) != 0) { fprintf(stderr, "Unknown law %s\n", argv[1]); return 1; }
    int L = atoi(argv[2]);
    double mu = atof(argv[3]);
    long Tburn = atol(argv[4]);
    long Trun = atol(argv[5]);
    int severy = atoi(argv[6]);
    int nrep = atoi(argv[7]);
    uint64_t seed = (uint64_t)atoll(argv[8]);
    int max_lag = (argc >= 10) ? atoi(argv[9]) : 512;
    if (max_lag > L / 2) max_lag = L / 2;

    pthread_t *th = (pthread_t *)malloc((size_t)nrep * sizeof(pthread_t));
    rep_job_t *jobs = (rep_job_t *)malloc((size_t)nrep * sizeof(rep_job_t));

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
        pthread_create(&th[r], NULL, rep_worker, &jobs[r]);
    }
    for (int r = 0; r < nrep; r++) pthread_join(th[r], NULL);

    /* Emit structured JSON for Python analysis */
    printf("{\n");
    printf("  \"law\": \"%s\", \"L\": %d, \"mu\": %.10f, \"Tburn\": %ld, \"Trun\": %ld, \"severy\": %d, \"nrep\": %d, \"max_lag\": %d,\n",
           argv[1], L, mu, Tburn, Trun, severy, nrep, max_lag);
    printf("  \"fut_ns\": [1,2,4,8,16,32,64,128,256],\n");
    printf("  \"replicas\": [\n");
    for (int r = 0; r < nrep; r++) {
        printf("    {\"rough\": %d, \"nsnap\": %ld, \"nunstable\": %ld, \"mean_J\": %.10f,\n",
               jobs[r].is_rough, jobs[r].nsnap, jobs[r].nunstable, jobs[r].mean_J);
        /* Low-q spectrum modes m=1..32 */
        printf("     \"S_low\": [");
        int nlow = (L / 2 < 32) ? L / 2 : 32;
        for (int m = 1; m <= nlow; m++) printf("%.10g%s", jobs[r].S_pow[m], (m < nlow ? "," : ""));
        printf("],\n");
        /* Autocovariance R(0..max_lag) */
        printf("     \"R\": [");
        for (int k = 0; k <= max_lag; k++) printf("%.10g%s", jobs[r].R_cov[k], (k < max_lag ? "," : ""));
        printf("],\n");
        /* var_S */
        printf("     \"var_S\": [");
        for (int f = 0; f < N_FUT; f++) printf("%.10g%s", jobs[r].var_S[f], (f < N_FUT - 1 ? "," : ""));
        printf("],\n");
        /* A matrix */
        printf("     \"A\": [");
        for (int a = 0; a < N_FEAT; a++) {
            printf("[");
            for (int b = 0; b < N_FEAT; b++) printf("%.10g%s", jobs[r].A[a][b], (b < N_FEAT - 1 ? "," : ""));
            printf("]%s", (a < N_FEAT - 1 ? "," : ""));
        }
        printf("],\n");
        /* B matrix */
        printf("     \"B\": [");
        for (int f = 0; f < N_FUT; f++) {
            printf("[");
            for (int a = 0; a < N_FEAT; a++) printf("%.10g%s", jobs[r].B[f][a], (a < N_FEAT - 1 ? "," : ""));
            printf("]%s", (f < N_FUT - 1 ? "," : ""));
        }
        printf("]}%s\n", (r < nrep - 1 ? "," : ""));
        free(jobs[r].S_pow);
        free(jobs[r].R_cov);
    }
    printf("  ]\n}\n");

    free(th);
    free(jobs);
    return 0;
}
