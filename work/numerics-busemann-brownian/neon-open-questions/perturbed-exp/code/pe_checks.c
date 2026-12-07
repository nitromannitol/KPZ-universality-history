#include <math.h>
#include <omp.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    uint64_t s[4];
    int has_spare;
    double spare;
} rng_t;

static inline uint64_t splitmix64(uint64_t *x) {
    uint64_t z = (*x += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

static inline void rng_seed(rng_t *r, uint64_t seed) {
    uint64_t x = seed;
    for (int i = 0; i < 4; ++i) r->s[i] = splitmix64(&x);
    r->has_spare = 0;
    r->spare = 0.0;
}

static inline uint64_t rotl(const uint64_t x, int k) {
    return (x << k) | (x >> (64 - k));
}

static inline uint64_t rng_next(rng_t *r) {
    const uint64_t result = rotl(r->s[1] * 5, 7) * 9;
    const uint64_t t = r->s[1] << 17;
    r->s[2] ^= r->s[0];
    r->s[3] ^= r->s[1];
    r->s[1] ^= r->s[2];
    r->s[0] ^= r->s[3];
    r->s[2] ^= t;
    r->s[3] = rotl(r->s[3], 45);
    return result;
}

/* Uniform in (0, 1) strictly */
static inline double rng_unif(rng_t *r) {
    return ((double)(rng_next(r) >> 11) + 0.5) * (1.0 / 9007199254740992.0);
}

static inline double rng_exp1(rng_t *r) {
    return -log(rng_unif(r));
}

static inline double rng_norm01(rng_t *r) {
    if (r->has_spare) {
        r->has_spare = 0;
        return r->spare;
    }
    double u1 = rng_unif(r);
    double u2 = rng_unif(r);
    double rad = sqrt(-2.0 * log(u1));
    double ang = 6.28318530717958647692 * u2;
    r->spare = rad * sin(ang);
    r->has_spare = 1;
    return rad * cos(ang);
}

/* law: 0 = Exp(1) + 0.5 Unif[0,1]; 1 = Exp(1) + 0.5 N(0,1); 2 = N(0,1) */
static inline double draw_weight(rng_t *r, int law) {
    if (law == 0) {
        return rng_exp1(r) + 0.5 * rng_unif(r);
    } else if (law == 1) {
        return rng_exp1(r) + 0.5 * rng_norm01(r);
    } else {
        return rng_norm01(r);
    }
}

static void run_rng_check(int law, long long n_draws) {
    double sum = 0.0, sum2 = 0.0;
    int nthreads = omp_get_max_threads();
    long long per = n_draws / nthreads;
    long long rem = n_draws % nthreads;
    #pragma omp parallel reduction(+:sum, sum2)
    {
        int tid = omp_get_thread_num();
        long long cnt = per + (tid < rem ? 1 : 0);
        rng_t r;
        rng_seed(&r, 1000003ULL * (uint64_t)(law + 1) + 7919ULL * (uint64_t)(tid + 1));
        for (long long i = 0; i < cnt; ++i) {
            double w = draw_weight(&r, law);
            sum += w;
            sum2 += w * w;
        }
    }
    double mean = sum / (double)n_draws;
    double var = sum2 / (double)n_draws - mean * mean;
    double true_m = (law == 0) ? 1.25 : (law == 1 ? 1.0 : 0.0);
    double true_v = (law == 0) ? (49.0 / 48.0) : (law == 1 ? 1.25 : 1.0);
    /* Fourth central moments for variance SE:
       Exp(1): mu4 = 9; 0.5*Unif: var=1/48, mu4=1/(16*80)=1/1280;
       0.5*N(0,1): var=1/4, mu4=3/16; N(0,1): mu4=3.
       For independent A+B: mu4(A+B) = mu4(A) + mu4(B) + 6 Var(A) Var(B). */
    double true_mu4 = (law == 0) ? (9.0 + 1.0 / 1280.0 + 6.0 * 1.0 * (1.0 / 48.0))
                     : (law == 1 ? (9.0 + 3.0 / 16.0 + 6.0 * 1.0 * 0.25) : 3.0);
    double z_m = (mean - true_m) / sqrt(true_v / (double)n_draws);
    double z_v = (var - true_v) / sqrt((true_mu4 - true_v * true_v) / (double)n_draws);
    printf("{\"law\":%d,\"n\":%lld,\"mean\":%.8f,\"true_mean\":%.8f,\"z_mean\":%.4f,\"var\":%.8f,\"true_var\":%.8f,\"z_var\":%.4f}\n",
           law, n_draws, mean, true_m, z_m, var, true_v, z_v);
}

static void run_conc(int law, int m, int samples) {
    double *vals = (double *)malloc((size_t)samples * sizeof(double));
    if (!vals) exit(1);
    #pragma omp parallel
    {
        double *dp = (double *)malloc((size_t)(m + 1) * sizeof(double));
        if (!dp) exit(1);
        #pragma omp for schedule(static)
        for (int s = 0; s < samples; ++s) {
            rng_t r;
            rng_seed(&r, 2000003ULL * (uint64_t)(law + 1) + 10007ULL * (uint64_t)m + (uint64_t)(s + 1));
            dp[0] = draw_weight(&r, law);
            for (int k = 1; k <= m; ++k) {
                dp[k] = dp[k - 1] + draw_weight(&r, law);
            }
            for (int y = 1; y < m; ++y) {
                dp[0] = dp[0] + draw_weight(&r, law);
                for (int k = 1; k <= m; ++k) {
                    double prev = (dp[k - 1] > dp[k]) ? dp[k - 1] : dp[k];
                    dp[k] = prev + draw_weight(&r, law);
                }
            }
            vals[s] = dp[m];
        }
        free(dp);
    }
    double sum = 0.0;
    for (int s = 0; s < samples; ++s) sum += vals[s];
    double mean = sum / (double)samples;
    double vsum = 0.0;
    for (int s = 0; s < samples; ++s) {
        double d = vals[s] - mean;
        vsum += d * d;
    }
    double var = vsum / (double)(samples - 1);
    double L = 2.0 * (double)m;
    double sqL = sqrt(L);
    double cs[3] = {0.5, 1.0, 1.5};
    int up[3] = {0, 0, 0}, lo[3] = {0, 0, 0};
    for (int s = 0; s < samples; ++s) {
        double d = vals[s] - mean;
        for (int j = 0; j < 3; ++j) {
            double thr = cs[j] * sqL;
            if (d >= thr) up[j]++;
            if (-d >= thr) lo[j]++;
        }
    }
    printf("{\"law\":%d,\"m\":%d,\"L\":%.0f,\"samples\":%d,\"mean\":%.6f,\"var\":%.6f,"
           "\"up_05\":%.6f,\"up_10\":%.6f,\"up_15\":%.6f,"
           "\"lo_05\":%.6f,\"lo_10\":%.6f,\"lo_15\":%.6f}\n",
           law, m, L, samples, mean, var,
           (double)up[0] / samples, (double)up[1] / samples, (double)up[2] / samples,
           (double)lo[0] / samples, (double)lo[1] / samples, (double)lo[2] / samples);
    free(vals);
}

/* Compute E[G'_{0,(k, N-k)}] for all k = 0..N, plus paired-sample curvature and slope at 1/3 */
static void run_shape(int law, int N, int samples) {
    double *sum = (double *)calloc((size_t)(N + 1), sizeof(double));
    double *sum2 = (double *)calloc((size_t)(N + 1), sizeof(double));
    if (!sum || !sum2) exit(1);
    double hs[3] = {0.10, 0.15, 0.25};
    int kh_lo[3], kh_hi[3];
    int k_mid = N / 2;
    for (int j = 0; j < 3; ++j) {
        int dk = (int)llround(hs[j] * (double)N);
        kh_lo[j] = k_mid - dk;
        kh_hi[j] = k_mid + dk;
    }
    int k_third = (int)llround((double)N / 3.0);
    int dk_slope = (int)llround((double)N / 64.0);
    if (dk_slope < 2) dk_slope = 2;
    double curv_sum[3] = {0, 0, 0}, curv_sum2[3] = {0, 0, 0};
    double slope_sum = 0.0, slope_sum2 = 0.0;
    #pragma omp parallel
    {
        double *dp = (double *)malloc((size_t)(N + 1) * sizeof(double));
        double *ant = (double *)malloc((size_t)(N + 1) * sizeof(double));
        double *lsum = (double *)calloc((size_t)(N + 1), sizeof(double));
        double *lsum2 = (double *)calloc((size_t)(N + 1), sizeof(double));
        double lc[3] = {0, 0, 0}, lc2[3] = {0, 0, 0};
        double ls = 0.0, ls2 = 0.0;
        if (!dp || !ant || !lsum || !lsum2) exit(1);
        #pragma omp for schedule(static)
        for (int s = 0; s < samples; ++s) {
            rng_t r;
            rng_seed(&r, 3000017ULL * (uint64_t)(law + 1) + 100003ULL * (uint64_t)N + (uint64_t)(s + 1));
            double acc = 0.0;
            for (int k = 0; k <= N; ++k) {
                double gp = acc;
                if (k == N) ant[N] = gp;
                acc = gp + draw_weight(&r, law);
                dp[k] = acc;
            }
            for (int y = 1; y <= N; ++y) {
                int kmax = N - y;
                double gp0 = dp[0];
                if (kmax == 0) ant[0] = gp0;
                dp[0] = gp0 + draw_weight(&r, law);
                for (int k = 1; k <= kmax; ++k) {
                    double gp = (dp[k - 1] > dp[k]) ? dp[k - 1] : dp[k];
                    if (k == kmax) {
                        ant[k] = gp;
                    } else {
                        dp[k] = gp + draw_weight(&r, law);
                    }
                }
            }
            for (int k = 0; k <= N; ++k) {
                lsum[k] += ant[k];
                lsum2[k] += ant[k] * ant[k];
            }
            for (int j = 0; j < 3; ++j) {
                double h_eff = (double)(k_mid - kh_lo[j]) / (double)N;
                double cv = (2.0 * ant[k_mid] - ant[kh_lo[j]] - ant[kh_hi[j]]) / ((double)N * h_eff * h_eff);
                lc[j] += cv;
                lc2[j] += cv * cv;
            }
            double sl = (ant[k_third + dk_slope] - ant[k_third - dk_slope]) / (2.0 * (double)dk_slope);
            ls += sl;
            ls2 += sl * sl;
        }
        #pragma omp critical
        {
            for (int k = 0; k <= N; ++k) {
                sum[k] += lsum[k];
                sum2[k] += lsum2[k];
            }
            for (int j = 0; j < 3; ++j) {
                curv_sum[j] += lc[j];
                curv_sum2[j] += lc2[j];
            }
            slope_sum += ls;
            slope_sum2 += ls2;
        }
        free(dp);
        free(ant);
        free(lsum);
        free(lsum2);
    }
    double ts[] = {0.01, 0.02, 0.05, 0.10, 0.25, 1.0/3.0, 0.35, 0.40, 0.50};
    int nt = (int)(sizeof(ts) / sizeof(ts[0]));
    printf("{\"law\":%d,\"N\":%d,\"samples\":%d,\"points\":[", law, N, samples);
    for (int i = 0; i < nt; ++i) {
        int k = (int)llround(ts[i] * (double)N);
        if (k < 0) k = 0;
        if (k > N) k = N;
        double mean = sum[k] / (double)samples;
        double var = (sum2[k] / (double)samples - mean * mean) * ((double)samples / (double)(samples - 1));
        double fhat = mean / (double)N;
        double se = sqrt(var > 0 ? var : 0.0) / ((double)N * sqrt((double)samples));
        printf("%s{\"t_req\":%.8f,\"k\":%d,\"t\":%.8f,\"fhat\":%.8f,\"se\":%.8f}",
               (i == 0 ? "" : ","), ts[i], k, (double)k / (double)N, fhat, se);
    }
    printf("],\"curv\":[");
    for (int j = 0; j < 3; ++j) {
        double cm = curv_sum[j] / samples;
        double cv = (curv_sum2[j] / samples - cm * cm) * samples / (samples - 1);
        double cse = sqrt(cv > 0 ? cv : 0.0) / sqrt((double)samples);
        printf("%s{\"h\":%.2f,\"val\":%.6f,\"se\":%.6f}", (j == 0 ? "" : ","), hs[j], cm, cse);
    }
    double sl_m = slope_sum / samples;
    double sl_v = (slope_sum2 / samples - sl_m * sl_m) * samples / (samples - 1);
    double sl_se = sqrt(sl_v > 0 ? sl_v : 0.0) / sqrt((double)samples);
    printf("],\"fprime_third\":{\"val\":%.6f,\"se\":%.6f}}\n", sl_m, sl_se);
    free(sum);
    free(sum2);
}

/* Compute E[G_{(0,0),(k,m-1)}] for k = 0..kmax */
static void run_tilted(int law, int m, int kmax, int samples, double mu1_d, double mu2_d, double mu1_o, double mu2_o) {
    double *sum = (double *)calloc((size_t)(kmax + 1), sizeof(double));
    double *sum2 = (double *)calloc((size_t)(kmax + 1), sizeof(double));
    if (!sum || !sum2) exit(1);
    #pragma omp parallel
    {
        double *dp = (double *)malloc((size_t)(kmax + 1) * sizeof(double));
        double *lsum = (double *)calloc((size_t)(kmax + 1), sizeof(double));
        double *lsum2 = (double *)calloc((size_t)(kmax + 1), sizeof(double));
        if (!dp || !lsum || !lsum2) exit(1);
        #pragma omp for schedule(static)
        for (int s = 0; s < samples; ++s) {
            rng_t r;
            rng_seed(&r, 4000037ULL * (uint64_t)(law + 1) + 100003ULL * (uint64_t)m + (uint64_t)(s + 1));
            dp[0] = draw_weight(&r, law);
            for (int k = 1; k <= kmax; ++k) {
                dp[k] = dp[k - 1] + draw_weight(&r, law);
            }
            for (int y = 1; y < m; ++y) {
                dp[0] = dp[0] + draw_weight(&r, law);
                for (int k = 1; k <= kmax; ++k) {
                    double prev = (dp[k - 1] > dp[k]) ? dp[k - 1] : dp[k];
                    dp[k] = prev + draw_weight(&r, law);
                }
            }
            for (int k = 0; k <= kmax; ++k) {
                lsum[k] += dp[k];
                lsum2[k] += dp[k] * dp[k];
            }
        }
        #pragma omp critical
        {
            for (int k = 0; k <= kmax; ++k) {
                sum[k] += lsum[k];
                sum2[k] += lsum2[k];
            }
        }
        free(dp);
        free(lsum);
        free(lsum2);
    }
    double best_d = -1e300, best_o = -1e300;
    int kd = 0, ko = 0;
    for (int k = 0; k <= kmax; ++k) {
        double mean = sum[k] / (double)samples;
        double vd = mean - mu1_d * k - mu2_d * m;
        double vo = mean - mu1_o * k - mu2_o * m;
        if (vd > best_d) { best_d = vd; kd = k; }
        if (vo > best_o) { best_o = vo; ko = k; }
    }
    double md = sum[kd] / samples, vard = (sum2[kd] / samples - md * md) * samples / (samples - 1);
    double mo = sum[ko] / samples, varo = (sum2[ko] / samples - mo * mo) * samples / (samples - 1);
    double sed = sqrt(vard > 0 ? vard : 0.0) / sqrt((double)samples);
    double seo = sqrt(varo > 0 ? varo : 0.0) / sqrt((double)samples);
    printf("{\"law\":%d,\"m\":%d,\"samples\":%d,"
           "\"diag\":{\"kstar\":%d,\"Phi\":%.6f,\"se\":%.6f,\"negPhi_m13\":%.6f,\"negPhi_sqrtmlog\":%.6f},"
           "\"off\":{\"kstar\":%d,\"Phi\":%.6f,\"se\":%.6f,\"negPhi_m13\":%.6f,\"negPhi_sqrtmlog\":%.6f}}\n",
           law, m, samples,
           kd, best_d, sed, -best_d / cbrt((double)m), -best_d / sqrt((double)m * log(2.0 * m)),
           ko, best_o, seo, -best_o / cbrt((double)m), -best_o / sqrt((double)m * log(2.0 * m)));
    free(sum);
    free(sum2);
}

static int cmp_double(const void *a, const void *b) {
    double da = *(const double *)a, db = *(const double *)b;
    return (da > db) - (da < db);
}

static void run_wander(int law, int N, int K_factor, int rho_num, int rho_den, int samples) {
    /* Endpoint (a_end, b_end) with a_end + b_end = K_factor * N and a_end / b_end = rho_num / rho_den */
    int Ktot = K_factor * N;
    int a_end = (int)llround((double)Ktot * (double)rho_num / (double)(rho_num + rho_den));
    int b_end = Ktot - a_end;
    double rho = (double)rho_num / (double)rho_den;
    double *wmax = (double *)malloc((size_t)samples * sizeof(double));
    if (!wmax) exit(1);
    size_t row_bytes = (size_t)((a_end + 1 + 7) / 8);
    #pragma omp parallel
    {
        double *dp = (double *)malloc((size_t)(a_end + 1) * sizeof(double));
        uint8_t *dir = (uint8_t *)malloc((size_t)(b_end + 1) * row_bytes);
        if (!dp || !dir) exit(1);
        #pragma omp for schedule(static)
        for (int s = 0; s < samples; ++s) {
            rng_t r;
            rng_seed(&r, 5000011ULL * (uint64_t)(law + 1) + 100003ULL * (uint64_t)N + 97ULL * (uint64_t)rho_num + (uint64_t)(s + 1));
            memset(dir, 0, (size_t)(b_end + 1) * row_bytes);
            dp[0] = draw_weight(&r, law);
            for (int x = 1; x <= a_end; ++x) {
                dp[x] = dp[x - 1] + draw_weight(&r, law);
                /* bit = 0 means came from left (x-1, y) */
            }
            for (int y = 1; y <= b_end; ++y) {
                uint8_t *drow = dir + (size_t)y * row_bytes;
                dp[0] = dp[0] + draw_weight(&r, law);
                drow[0] |= 1U; /* bit = 1 means came from below (x, y-1) */
                for (int x = 1; x <= a_end; ++x) {
                    double from_left = dp[x - 1];
                    double from_down = dp[x];
                    double w = draw_weight(&r, law);
                    if (from_down >= from_left) {
                        dp[x] = from_down + w;
                        drow[x >> 3] |= (uint8_t)(1U << (x & 7));
                    } else {
                        dp[x] = from_left + w;
                    }
                }
            }
            /* Backtrack from (a_end, b_end) to (0, 0), measuring max |x - rho*y| over 1 <= x+y <= N */
            int x = a_end, y = b_end;
            double mw = 0.0;
            while (x > 0 || y > 0) {
                int lv = x + y;
                if (lv >= 1 && lv <= N) {
                    double dev = fabs((double)x - rho * (double)y);
                    if (dev > mw) mw = dev;
                }
                uint8_t bit = (dir[(size_t)y * row_bytes + (x >> 3)] >> (x & 7)) & 1U;
                if (bit) {
                    y--;
                } else {
                    x--;
                }
            }
            wmax[s] = mw;
        }
        free(dp);
        free(dir);
    }
    double sum = 0.0;
    for (int s = 0; s < samples; ++s) sum += wmax[s];
    double mean = sum / samples;
    double vsum = 0.0;
    for (int s = 0; s < samples; ++s) {
        double d = wmax[s] - mean;
        vsum += d * d;
    }
    double se = sqrt(vsum / (double)(samples - 1) / (double)samples);
    qsort(wmax, (size_t)samples, sizeof(double), cmp_double);
    double q90 = wmax[(int)(0.9 * (samples - 1))];
    printf("{\"law\":%d,\"N\":%d,\"K\":%d,\"rho_num\":%d,\"rho_den\":%d,\"samples\":%d,\"mean_W\":%.6f,\"se_W\":%.6f,\"q90_W\":%.4f}\n",
           law, N, Ktot, rho_num, rho_den, samples, mean, se, q90);
    free(wmax);
}

static void run_remainder(int law, int N, int trials) {
    double W = pow((double)N, 0.75) * pow(log(4.0 * (double)N), 0.25);
    int L0 = (int)floor(sqrt((double)N * log(4.0 * (double)N)));
    if (L0 < 1) L0 = 1;
    int K = (int)ceil(W / (double)L0);
    int nblocks = 2 * K + 1;
    double true_m = (law == 0) ? 1.25 : (law == 1 ? 1.0 : 0.0);
    double sigma_minus = (law == 0) ? sqrt(1.25) : (law == 1 ? sqrt(1.25) : 1.0);
    double *vals = (double *)malloc((size_t)trials * sizeof(double));
    if (!vals) exit(1);
    #pragma omp parallel for schedule(static)
    for (int t = 0; t < trials; ++t) {
        rng_t r;
        rng_seed(&r, 6000011ULL * (uint64_t)(law + 1) + 100003ULL * (uint64_t)N + (uint64_t)(t + 1));
        double maxR = 0.0;
        for (int b = 0; b < nblocks; ++b) {
            double s = 0.0;
            for (int j = 0; j < L0 - 1; ++j) {
                s += (true_m - draw_weight(&r, law));
                if (s > maxR) maxR = s;
            }
        }
        vals[t] = maxR;
    }
    double sum = 0.0, sum2 = 0.0, vmax = 0.0;
    for (int t = 0; t < trials; ++t) {
        sum += vals[t];
        sum2 += vals[t] * vals[t];
        if (vals[t] > vmax) vmax = vals[t];
    }
    double mean = sum / trials;
    double rms = sqrt(sum2 / trials);
    double var_sq = 0.0;
    for (int t = 0; t < trials; ++t) {
        double d = vals[t] * vals[t] - sum2 / trials;
        var_sq += d * d;
    }
    double se_rms = sqrt(var_sq / (trials - 1) / trials) / (2.0 * rms);
    double proved_rms = sigma_minus * sqrt(2.0 * (double)L0 * (log(5.0 * W) + 1.0));
    double shell_scale = sqrt((double)N * log(4.0 * (double)N));
    printf("{\"law\":%d,\"N\":%d,\"W\":%.4f,\"L0\":%d,\"K\":%d,\"trials\":%d,"
           "\"mean_maxR\":%.6f,\"rms_maxR\":%.6f,\"se_rms\":%.6f,\"max_obs\":%.6f,"
           "\"proved_rms_bound\":%.6f,\"ratio_to_shell\":%.6f}\n",
           law, N, W, L0, K, trials, mean, rms, se_rms, vmax, proved_rms, mean / shell_scale);
    free(vals);
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: pe_checks <rng|conc|shape|tilted|wander|remainder> ...\n");
        return 1;
    }
    if (strcmp(argv[1], "rng") == 0 && argc == 4) {
        run_rng_check(atoi(argv[2]), atoll(argv[3]));
    } else if (strcmp(argv[1], "conc") == 0 && argc == 5) {
        run_conc(atoi(argv[2]), atoi(argv[3]), atoi(argv[4]));
    } else if (strcmp(argv[1], "shape") == 0 && argc == 5) {
        run_shape(atoi(argv[2]), atoi(argv[3]), atoi(argv[4]));
    } else if (strcmp(argv[1], "tilted") == 0 && argc == 10) {
        run_tilted(atoi(argv[2]), atoi(argv[3]), atoi(argv[4]), atoi(argv[5]),
                   atof(argv[6]), atof(argv[7]), atof(argv[8]), atof(argv[9]));
    } else if (strcmp(argv[1], "wander") == 0 && argc == 8) {
        run_wander(atoi(argv[2]), atoi(argv[3]), atoi(argv[4]), atoi(argv[5]), atoi(argv[6]), atoi(argv[7]));
    } else if (strcmp(argv[1], "remainder") == 0 && argc == 5) {
        run_remainder(atoi(argv[2]), atoi(argv[3]), atoi(argv[4]));
    } else {
        fprintf(stderr, "Bad args\n");
        return 1;
    }
    return 0;
}
