/*
 * unif_checks.c: Fast OpenMP C simulator for Unif[0,1] directed LPP checks (Experiment 1).
 * Modes:
 *   rng_test <N_draws> <seed>
 *   shape <N> <samples> <seed>
 *   tilted <m> <rho> <mu1> <mu2> <samples> <seed>
 *   prefix <N> <K_mult> <t_star> <samples> <seed>
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <omp.h>

/* xoshiro256** + splitmix64 seeding */
typedef struct { uint64_t s[4]; } rng_t;

static inline uint64_t splitmix64(uint64_t *x) {
    uint64_t z = (*x += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

static inline void rng_seed(rng_t *r, uint64_t seed) {
    uint64_t x = seed;
    for (int i = 0; i < 4; i++) r->s[i] = splitmix64(&x);
}

static inline uint64_t rotl64(const uint64_t x, int k) {
    return (x << k) | (x >> (64 - k));
}

static inline uint64_t rng_next(rng_t *r) {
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

static inline double rng_unif01(rng_t *r) {
    return (double)(rng_next(r) >> 11) * (1.0 / 9007199254740992.0);
}

static int run_rng_test(long long n_draws, uint64_t seed) {
    rng_t r;
    rng_seed(&r, seed);
    double sum = 0.0, sum2 = 0.0;
    for (long long i = 0; i < n_draws; i++) {
        double u = rng_unif01(&r);
        sum += u;
        sum2 += u * u;
    }
    double mean = sum / (double)n_draws;
    double var = sum2 / (double)n_draws - mean * mean;
    double z_mean = (mean - 0.5) / sqrt((1.0 / 12.0) / (double)n_draws);
    double var_se = sqrt((1.0 / 80.0 - 1.0 / 144.0) / (double)n_draws);
    double z_var = (var - 1.0 / 12.0) / var_se;
    printf("{\"n_draws\":%lld,\"mean\":%.10f,\"var\":%.10f,\"z_mean\":%.4f,\"z_var\":%.4f}\n",
           n_draws, mean, var, z_mean, z_var);
    return 0;
}

/* Compute G'_{0, (k, N-k)} for k in a list of t values on anti-diagonal a+b=N.
 * Note G'_{0, (a,b)} = G_{0, (a,b)} - omega_{(a,b)}.
 * We do a single sweep over a+b <= N (actually 0<=x<=Xmax, 0<=y<=Ymax with x+y<=N)
 * and record dp[x] - w_end at each (k, N-k).
 */
static int run_shape(int N, int samples, uint64_t seed) {
    double t_vals[] = {0.01, 0.02, 0.04, 0.08, 0.12, 0.16, 0.25, 0.35, 0.40, 0.50, 0.60, 0.65, 0.75};
    int nt = (int)(sizeof(t_vals) / sizeof(t_vals[0]));
    int ks[32];
    int max_x = 0, max_y = 0;
    for (int i = 0; i < nt; i++) {
        ks[i] = (int)llround(t_vals[i] * N);
        if (ks[i] > max_x) max_x = ks[i];
        if (N - ks[i] > max_y) max_y = N - ks[i];
    }

    double sum[32] = {0}, sum2[32] = {0};

    #pragma omp parallel
    {
        double lsum[32] = {0}, lsum2[32] = {0};
        double *dp = (double *)malloc((size_t)(max_x + 1) * sizeof(double));
        int *row_idx = (int *)malloc((size_t)(max_y + 1) * sizeof(int));
        for (int y = 0; y <= max_y; y++) row_idx[y] = -1;
        for (int i = 0; i < nt; i++) row_idx[N - ks[i]] = i;

        #pragma omp for schedule(dynamic, 4)
        for (int s = 0; s < samples; s++) {
            rng_t r;
            rng_seed(&r, seed + (uint64_t)s * 1000003ULL + 17ULL);
            for (int y = 0; y <= max_y; y++) {
                int x_lim = N - y;
                if (x_lim > max_x) x_lim = max_x;
                int hit = row_idx[y];
                int hit_x = (hit >= 0) ? ks[hit] : -1;
                if (y == 0) {
                    double cur = 0.0;
                    for (int x = 0; x <= x_lim; x++) {
                        double w = rng_unif01(&r);
                        if (x == hit_x) {
                            double val = cur / (double)N; /* G'_{0,(x,0)} excludes w_(x,0) */
                            lsum[hit] += val;
                            lsum2[hit] += val * val;
                        }
                        cur += w;
                        dp[x] = cur;
                    }
                } else {
                    double w0 = rng_unif01(&r);
                    double prev_x = dp[0];
                    if (0 == hit_x) {
                        double val = prev_x / (double)N;
                        lsum[hit] += val;
                        lsum2[hit] += val * val;
                    }
                    double cur = prev_x + w0;
                    dp[0] = cur;
                    for (int x = 1; x <= x_lim; x++) {
                        double w = rng_unif01(&r);
                        double up = dp[x];
                        double best = (cur > up) ? cur : up;
                        if (x == hit_x) {
                            double val = best / (double)N;
                            lsum[hit] += val;
                            lsum2[hit] += val * val;
                        }
                        cur = best + w;
                        dp[x] = cur;
                    }
                }
            }
        }
        free(dp);
        free(row_idx);
        #pragma omp critical
        {
            for (int i = 0; i < nt; i++) {
                sum[i] += lsum[i];
                sum2[i] += lsum2[i];
            }
        }
    }

    printf("{\"N\":%d,\"samples\":%d,\"points\":[", N, samples);
    for (int i = 0; i < nt; i++) {
        double mean = sum[i] / samples;
        double var = sum2[i] / samples - mean * mean;
        if (var < 0.0) var = 0.0;
        double se = sqrt(var / samples);
        printf("%s{\"t\":%.4f,\"k\":%d,\"mean\":%.8f,\"se\":%.8f}",
               (i ? "," : ""), t_vals[i], ks[i], mean, se);
    }
    printf("]}\n");
    return 0;
}

/* Measure G_{(0,0),(k,m-1)} for 0 <= k <= K_max = floor(2*rho*m) + 16,
 * outputting:
 *  - tilted mean profile E[G_{(0,0),(k,m-1)}] - mu1*k - mu2*m and maximizer k_*(m),
 *  - empirical lower tail of G_{(0,0),(k0,m-1)} at k0 = round(rho*m).
 */
static int run_tilted(int m, double rho, double mu1, double mu2, int samples, uint64_t seed) {
    int Kmax = (int)floor(2.0 * rho * m) + 16;
    if (Kmax < 32) Kmax = 32;
    int k0 = (int)llround(rho * m);
    double *sum_k = (double *)calloc((size_t)(Kmax + 1), sizeof(double));
    double *sum2_k = (double *)calloc((size_t)(Kmax + 1), sizeof(double));
    double *g_k0 = (double *)malloc((size_t)samples * sizeof(double));

    #pragma omp parallel
    {
        double *lsum = (double *)calloc((size_t)(Kmax + 1), sizeof(double));
        double *lsum2 = (double *)calloc((size_t)(Kmax + 1), sizeof(double));
        double *dp = (double *)malloc((size_t)(Kmax + 1) * sizeof(double));

        #pragma omp for schedule(dynamic, 4)
        for (int s = 0; s < samples; s++) {
            rng_t r;
            rng_seed(&r, seed + (uint64_t)s * 1000033ULL + 31ULL);
            for (int y = 0; y < m; y++) {
                if (y == 0) {
                    double cur = 0.0;
                    for (int x = 0; x <= Kmax; x++) {
                        cur += rng_unif01(&r);
                        dp[x] = cur;
                    }
                } else {
                    double cur = dp[0] + rng_unif01(&r);
                    dp[0] = cur;
                    for (int x = 1; x <= Kmax; x++) {
                        double up = dp[x];
                        cur = ((cur > up) ? cur : up) + rng_unif01(&r);
                        dp[x] = cur;
                    }
                }
            }
            for (int x = 0; x <= Kmax; x++) {
                lsum[x] += dp[x];
                lsum2[x] += dp[x] * dp[x];
            }
            g_k0[s] = dp[k0];
        }
        free(dp);
        #pragma omp critical
        {
            for (int x = 0; x <= Kmax; x++) {
                sum_k[x] += lsum[x];
                sum2_k[x] += lsum2[x];
            }
        }
        free(lsum);
        free(lsum2);
    }

    /* Find empirical maximizer k_*(m) of E[G_{(0,0),(k,m-1)}] - mu1*k - mu2*m */
    int k_star = 0;
    double best_phi = -1e100;
    double best_se = 0.0;
    for (int x = 0; x <= Kmax; x++) {
        double mean_x = sum_k[x] / samples;
        double phi_x = mean_x - mu1 * x - mu2 * m;
        if (phi_x > best_phi) {
            best_phi = phi_x;
            k_star = x;
            double var_x = sum2_k[x] / samples - mean_x * mean_x;
            if (var_x < 0.0) var_x = 0.0;
            best_se = sqrt(var_x / samples);
        }
    }

    double mean_k0 = sum_k[k0] / samples;
    double var_k0 = sum2_k[k0] / samples - mean_k0 * mean_k0;
    if (var_k0 < 0.0) var_k0 = 0.0;
    int L = k0 + m;
    double thresh_mults[] = {0.25, 0.5, 1.0, 1.5, 2.0, 3.0};
    int ntr = 6;
    printf("{\"m\":%d,\"rho\":%.6f,\"mu1\":%.8f,\"mu2\":%.8f,\"samples\":%d,"
           "\"k0\":%d,\"mean_k0\":%.6f,\"sd_k0\":%.6f,\"k_star\":%d,"
           "\"Phi_hat\":%.6f,\"Phi_se\":%.6f,\"minus_Phi_over_m13\":%.6f,"
           "\"lower_tail\":[",
           m, rho, mu1, mu2, samples, k0, mean_k0, sqrt(var_k0), k_star,
           best_phi, best_se, -best_phi / cbrt((double)m));
    for (int i = 0; i < ntr; i++) {
        double s_val = thresh_mults[i] * sqrt((double)L);
        int cnt = 0;
        for (int s = 0; s < samples; s++) {
            if (mean_k0 - g_k0[s] >= s_val) cnt++;
        }
        double emp_p = (double)cnt / samples;
        double bound_exp = fmin((s_val * s_val) / (4.0 * L), s_val / 2.0);
        double bound_p = exp(-bound_exp);
        printf("%s{\"s_over_sqrtL\":%.2f,\"emp_prob\":%.6f,\"pv3_bound\":%.6e}",
               (i ? "," : ""), thresh_mults[i], emp_p, bound_p);
    }
    printf("]}\n");

    free(sum_k);
    free(sum2_k);
    free(g_k0);
    return 0;
}

/* Measure prefix wandering of length N of leftmost geodesic from 0 to v_K = (floor(K*t*), floor(K*(1-t*)))
 * with K = K_mult * N.
 */
static int run_prefix(int N, int K_mult, double t_star, int samples, uint64_t seed) {
    int K = K_mult * N;
    int vx = (int)floor(K * t_star);
    int vy = (int)floor(K * (1.0 - t_star));
    double rho = t_star / (1.0 - t_star);
    double sum_w = 0.0, sum2_w = 0.0;
    double *ws = (double *)malloc((size_t)samples * sizeof(double));

    #pragma omp parallel
    {
        /* Store 1 bit per cell for parent direction: 1 = from left (x-1,y), 0 = from down (x,y-1).
         * Leftmost geodesic breaks ties in favor of e2 step (down->up from origin, meaning parent from down?
         * Wait: leftmost means SMALLEST x-coordinate at each level, so if dp[x-1,y] == dp[x,y-1]
         * when backtracking from (x,y), going to (x-1,y) has SMALLER x-coordinate, i.e., taking e1 last
         * and e2 earlier!). Exact tie-breaking doesn't matter for continuous Unif[0,1] (a.s. unique).
         */
        size_t stride = (size_t)((vx + 8) >> 3) + 1;
        uint8_t *dir = (uint8_t *)malloc((size_t)(vy + 1) * stride);
        double *dp = (double *)malloc((size_t)(vx + 1) * sizeof(double));

        #pragma omp for schedule(dynamic, 2)
        for (int s = 0; s < samples; s++) {
            rng_t r;
            rng_seed(&r, seed + (uint64_t)s * 1000037ULL + 73ULL);
            for (int y = 0; y <= vy; y++) {
                uint8_t *drow = dir + (size_t)y * stride;
                memset(drow, 0, stride);
                if (y == 0) {
                    double cur = 0.0;
                    for (int x = 0; x <= vx; x++) {
                        cur += rng_unif01(&r);
                        dp[x] = cur;
                        if (x > 0) drow[x >> 3] |= (uint8_t)(1u << (x & 7));
                    }
                } else {
                    double cur = dp[0] + rng_unif01(&r);
                    dp[0] = cur;
                    for (int x = 1; x <= vx; x++) {
                        double up = dp[x];
                        double w = rng_unif01(&r);
                        if (cur > up) {
                            drow[x >> 3] |= (uint8_t)(1u << (x & 7));
                            cur = cur + w;
                        } else {
                            cur = up + w;
                        }
                        dp[x] = cur;
                    }
                }
            }
            /* Backtrack from (vx, vy) to (0, 0) and record max |x - rho*y| over x+y <= N */
            int cx = vx, cy = vy;
            double max_dev = 0.0;
            while (cx > 0 || cy > 0) {
                if (cx + cy <= N) {
                    double dev = fabs((double)cx - rho * (double)cy);
                    if (dev > max_dev) max_dev = dev;
                }
                if (cy == 0) {
                    cx--;
                } else if (cx == 0) {
                    cy--;
                } else {
                    uint8_t bit = (dir[(size_t)cy * stride + (size_t)(cx >> 3)] >> (cx & 7)) & 1u;
                    if (bit) cx--; else cy--;
                }
            }
            ws[s] = max_dev;
        }
        free(dir);
        free(dp);
    }

    for (int s = 0; s < samples; s++) {
        sum_w += ws[s];
        sum2_w += ws[s] * ws[s];
    }
    double mean_w = sum_w / samples;
    double var_w = sum2_w / samples - mean_w * mean_w;
    if (var_w < 0.0) var_w = 0.0;
    double se_w = sqrt(var_w / samples);
    /* 90th percentile */
    for (int i = 0; i < samples; i++) {
        for (int j = i + 1; j < samples; j++) {
            if (ws[j] < ws[i]) { double tmp = ws[i]; ws[i] = ws[j]; ws[j] = tmp; }
        }
    }
    double q90 = ws[(int)(0.9 * (samples - 1))];
    printf("{\"N\":%d,\"K\":%d,\"t_star\":%.6f,\"samples\":%d,\"mean_W\":%.4f,\"se_W\":%.4f,\"q90_W\":%.4f}\n",
           N, K, t_star, samples, mean_w, se_w, q90);
    free(ws);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <rng_test|shape|tilted|prefix> ...\n", argv[0]);
        return 1;
    }
    if (strcmp(argv[1], "rng_test") == 0 && argc == 4) {
        return run_rng_test(atoll(argv[2]), (uint64_t)atoll(argv[3]));
    } else if (strcmp(argv[1], "shape") == 0 && argc == 5) {
        return run_shape(atoi(argv[2]), atoi(argv[3]), (uint64_t)atoll(argv[4]));
    } else if (strcmp(argv[1], "tilted") == 0 && argc == 8) {
        return run_tilted(atoi(argv[2]), atof(argv[3]), atof(argv[4]), atof(argv[5]),
                          atoi(argv[6]), (uint64_t)atoll(argv[7]));
    } else if (strcmp(argv[1], "prefix") == 0 && argc == 7) {
        return run_prefix(atoi(argv[2]), atoi(argv[3]), atof(argv[4]),
                          atoi(argv[5]), (uint64_t)atoll(argv[6]));
    }
    fprintf(stderr, "Invalid arguments\n");
    return 1;
}
