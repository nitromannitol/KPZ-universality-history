/*
 * lpp_nonrandom.c: OpenMP C simulator for non-random fluctuation checks
 * on Unif[0,1] and Ber(1/2) planar directed LPP (Experiment 1).
 *
 * Modes:
 *   rng_test <unif|bern> <N_draws> <seed>
 *   doubling_mid <unif|bern> <n> <samples> <seed>
 *   tube_pair <unif|bern> <K> <W> <samples> <seed>
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <omp.h>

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

static inline double rng_bern05(rng_t *r) {
    return (double)(rng_next(r) >> 63);
}

static inline double sample_w(rng_t *r, int law_id) {
    return (law_id == 0) ? rng_unif01(r) : rng_bern05(r);
}

static int parse_law(const char *s) {
    if (strcmp(s, "unif") == 0) return 0;
    if (strcmp(s, "bern") == 0) return 1;
    fprintf(stderr, "Unknown law: %s\n", s);
    exit(2);
}

static int run_rng_test(int law_id, long long n_draws, uint64_t seed) {
    rng_t r;
    rng_seed(&r, seed);
    double sum = 0.0, sum2 = 0.0;
    for (long long i = 0; i < n_draws; i++) {
        double u = sample_w(&r, law_id);
        sum += u;
        sum2 += u * u;
    }
    double mean = sum / (double)n_draws;
    double var = sum2 / (double)n_draws - mean * mean;
    double exp_mean = 0.5;
    double exp_var = (law_id == 0) ? (1.0 / 12.0) : 0.25;
    double se_mean = sqrt(exp_var / (double)n_draws);
    double z_mean = (mean - exp_mean) / se_mean;
    /* Var(X^2 - 2*mu*X + mu^2) = mu_4 - sigma^4 */
    double mu4 = (law_id == 0) ? (1.0 / 80.0) : (1.0 / 16.0);
    double var_of_var = mu4 - exp_var * exp_var;
    double z_var = (var_of_var > 0.0) ? (var - exp_var) / sqrt(var_of_var / (double)n_draws) : 0.0;
    printf("{\"mode\":\"rng_test\",\"law\":\"%s\",\"n_draws\":%lld,\"mean\":%.10f,\"var\":%.10f,\"z_mean\":%.4f,\"z_var\":%.4f}\n",
           law_id == 0 ? "unif" : "bern", n_draws, mean, var, z_mean, z_var);
    return 0;
}

static int run_doubling_mid(int law_id, int n, int samples, uint64_t base_seed) {
    int N2 = 2 * n;
    int W = N2 + 1;

    double sum_g1 = 0.0, sum2_g1 = 0.0;
    double sum_g2 = 0.0, sum2_g2 = 0.0;
    double sum_dbl = 0.0, sum2_dbl = 0.0;
    long long cnt_hit0 = 0, cnt_hitA2 = 0, cnt_hitA4 = 0, cnt_hitA8 = 0;
    long long assert_fail = 0;

    #pragma omp parallel reduction(+:sum_g1,sum2_g1,sum_g2,sum2_g2,sum_dbl,sum2_dbl,cnt_hit0,cnt_hitA2,cnt_hitA4,cnt_hitA8,assert_fail)
    {
        double *dp1_prev = (double *)malloc((size_t)W * sizeof(double));
        double *dp1_curr = (double *)malloc((size_t)W * sizeof(double));
        double *dp2_prev = (double *)malloc((size_t)(n + 1) * sizeof(double));
        double *dp2_curr = (double *)malloc((size_t)(n + 1) * sizeof(double));
        /* dir bit: 1 = came from (x-1, y) [left step back], 0 = came from (x, y-1) [down step back] */
        uint8_t *dir = (uint8_t *)malloc((size_t)W * (size_t)W * sizeof(uint8_t));
        if (!dp1_prev || !dp1_curr || !dp2_prev || !dp2_curr || !dir) {
            fprintf(stderr, "Allocation failed\n");
            exit(3);
        }

        #pragma omp for schedule(dynamic, 4)
        for (int s = 0; s < samples; s++) {
            rng_t rng;
            rng_seed(&rng, base_seed + 1000003ULL * (uint64_t)(s + 1));

            double g1_first = 0.0, g1_second = 0.0, g2_full = 0.0;

            for (int y = 0; y <= N2; y++) {
                uint8_t *drow = dir + (size_t)y * (size_t)W;
                for (int x = 0; x <= N2; x++) {
                    double w = sample_w(&rng, law_id);

                    /* Full DP from (0,0) */
                    double best1 = 0.0;
                    uint8_t d = 0;
                    if (x == 0 && y == 0) {
                        best1 = w;
                        d = 0;
                    } else if (x == 0) {
                        best1 = dp1_prev[0] + w;
                        d = 0; /* from (0, y-1) */
                    } else if (y == 0) {
                        best1 = dp1_curr[x - 1] + w;
                        d = 1; /* from (x-1, 0) */
                    } else {
                        double from_left = dp1_curr[x - 1];
                        double from_down = dp1_prev[x];
                        /* Leftmost geodesic maximizes y at each level -> prefers coming from (x-1, y) on tie */
                        if (from_left >= from_down) {
                            best1 = from_left + w;
                            d = 1;
                        } else {
                            best1 = from_down + w;
                            d = 0;
                        }
                    }
                    dp1_curr[x] = best1;
                    drow[x] = d;

                    if (x == n && y == n) {
                        g1_first = best1 - w; /* G'_{0,(n,n)} excludes endpoint (n,n) */
                    }

                    /* Second-half DP from (n,n) on x>=n, y>=n */
                    if (y >= n && x >= n) {
                        int xr = x - n;
                        int yr = y - n;
                        double best2 = 0.0;
                        if (xr == 0 && yr == 0) {
                            best2 = w;
                        } else if (xr == 0) {
                            best2 = dp2_prev[0] + w;
                        } else if (yr == 0) {
                            best2 = dp2_curr[xr - 1] + w;
                        } else {
                            double fl = dp2_curr[xr - 1];
                            double fd = dp2_prev[xr];
                            best2 = (fl >= fd ? fl : fd) + w;
                        }
                        dp2_curr[xr] = best2;
                        if (x == N2 && y == N2) {
                            g1_second = best2 - w; /* G'_{(n,n),(2n,2n)} */
                            g2_full = best1 - w;   /* G'_{0,(2n,2n)} */
                        }
                    }
                }
                double *tmp1 = dp1_prev; dp1_prev = dp1_curr; dp1_curr = tmp1;
                if (y >= n) {
                    double *tmp2 = dp2_prev; dp2_prev = dp2_curr; dp2_curr = tmp2;
                }
            }

            double dbl = 0.5 * (g2_full - g1_first - g1_second);
            if (dbl < -1e-9) assert_fail++;

            double g1_avg = 0.5 * (g1_first + g1_second);
            sum_g1 += g1_avg;
            sum2_g1 += g1_avg * g1_avg;
            sum_g2 += g2_full;
            sum2_g2 += g2_full * g2_full;
            sum_dbl += dbl;
            sum2_dbl += dbl * dbl;

            /* Backtrack leftmost geodesic from (2n,2n) to (0,0) */
            int cx = N2, cy = N2;
            int h0 = 0, h2 = 0, h4 = 0, h8 = 0;
            while (cx > 0 || cy > 0) {
                if (cx == n && cy == n) h0 = 1;
                if (cx >= n && cy >= n) {
                    int dist = (cx - n) + (cy - n);
                    if (dist >= 1) {
                        if (dist <= 2) h2 = 1;
                        if (dist <= 4) h4 = 1;
                        if (dist <= 8) h8 = 1;
                    }
                }
                uint8_t d = dir[(size_t)cy * (size_t)W + (size_t)cx];
                if (d == 1) cx--;
                else cy--;
            }
            cnt_hit0 += h0;
            cnt_hitA2 += h2;
            cnt_hitA4 += h4;
            cnt_hitA8 += h8;
        }

        free(dp1_prev);
        free(dp1_curr);
        free(dp2_prev);
        free(dp2_curr);
        free(dir);
    }

    double m = (double)samples;
    double mean_g1 = sum_g1 / m;
    double se_g1 = sqrt(fmax(0.0, sum2_g1 / m - mean_g1 * mean_g1) / m);
    double mean_g2 = sum_g2 / m;
    double se_g2 = sqrt(fmax(0.0, sum2_g2 / m - mean_g2 * mean_g2) / m);
    double mean_dbl = sum_dbl / m;
    double se_dbl = sqrt(fmax(0.0, sum2_dbl / m - mean_dbl * mean_dbl) / m);

    printf("{\"mode\":\"doubling_mid\",\"law\":\"%s\",\"n\":%d,\"samples\":%d,"
           "\"mean_Gprime_n\":%.8f,\"se_Gprime_n\":%.8f,"
           "\"mean_Gprime_2n\":%.8f,\"se_Gprime_2n\":%.8f,"
           "\"mean_dbl\":%.8f,\"se_dbl\":%.8f,"
           "\"p_hit0\":%.8f,\"p_hitA2\":%.8f,\"p_hitA4\":%.8f,\"p_hitA8\":%.8f,"
           "\"assert_fail\":%lld}\n",
           law_id == 0 ? "unif" : "bern", n, samples,
           mean_g1, se_g1, mean_g2, se_g2, mean_dbl, se_dbl,
           (double)cnt_hit0 / m, (double)cnt_hitA2 / m,
           (double)cnt_hitA4 / m, (double)cnt_hitA8 / m, assert_fail);
    return 0;
}

static void solve_one_tube(int law_id, int K, int W_tube, rng_t *rng,
                           double *dp_prev, double *dp_curr,
                           double *tdp_prev, double *tdp_curr,
                           uint8_t *dir,
                           double *out_full, double *out_tube, int *out_escaped) {
    int W = K + 1;
    int twoW = 2 * W_tube;
    const double NEG_INF = -1e100;

    double g_full = 0.0, g_tube = 0.0;
    for (int y = 0; y <= K; y++) {
        uint8_t *drow = dir + (size_t)y * (size_t)W;
        for (int x = 0; x <= K; x++) {
            double w = sample_w(rng, law_id);

            /* Full DP */
            double best = 0.0;
            uint8_t d = 0;
            if (x == 0 && y == 0) {
                best = w;
                d = 0;
            } else if (x == 0) {
                best = dp_prev[0] + w;
                d = 0;
            } else if (y == 0) {
                best = dp_curr[x - 1] + w;
                d = 1;
            } else {
                double fl = dp_curr[x - 1];
                double fd = dp_prev[x];
                if (fl >= fd) {
                    best = fl + w;
                    d = 1;
                } else {
                    best = fd + w;
                    d = 0;
                }
            }
            dp_curr[x] = best;
            drow[x] = d;

            /* Tube DP: vertex (x,y) allowed iff |x - y| <= 2*W_tube (equivalently |x - 0.5*(x+y)| <= W_tube) */
            double tbest = NEG_INF;
            int in_tube = (abs(x - y) <= twoW);
            if (in_tube) {
                if (x == 0 && y == 0) {
                    tbest = w;
                } else {
                    double cand = NEG_INF;
                    if (x > 0 && tdp_curr[x - 1] > cand) cand = tdp_curr[x - 1];
                    if (y > 0 && tdp_prev[x] > cand) cand = tdp_prev[x];
                    if (cand > NEG_INF * 0.5) tbest = cand + w;
                }
            }
            tdp_curr[x] = tbest;

            if (x == K && y == K) {
                g_full = best - w;
                g_tube = tbest - w;
            }
        }
        double *tmp = dp_prev; dp_prev = dp_curr; dp_curr = tmp;
        double *ttmp = tdp_prev; tdp_prev = tdp_curr; tdp_curr = ttmp;
    }

    /* Check if leftmost geodesic escapes tube */
    int cx = K, cy = K;
    int escaped = 0;
    while (cx > 0 || cy > 0) {
        if (abs(cx - cy) > twoW) escaped = 1;
        uint8_t d = dir[(size_t)cy * (size_t)W + (size_t)cx];
        if (d == 1) cx--;
        else cy--;
    }

    *out_full = g_full;
    *out_tube = g_tube;
    *out_escaped = escaped;
}

static int run_tube_pair(int law_id, int K, int W_tube, int samples, uint64_t base_seed) {
    int W = K + 1;
    double sum_loss = 0.0, sum2_loss = 0.0;
    double sum_gain_full = 0.0, sum2_gain_full = 0.0;
    double sum_gain_tube = 0.0, sum2_gain_tube = 0.0;
    long long cnt_esc = 0, assert_fail = 0;

    #pragma omp parallel reduction(+:sum_loss,sum2_loss,sum_gain_full,sum2_gain_full,sum_gain_tube,sum2_gain_tube,cnt_esc,assert_fail)
    {
        double *dp_prev = (double *)malloc((size_t)W * sizeof(double));
        double *dp_curr = (double *)malloc((size_t)W * sizeof(double));
        double *tdp_prev = (double *)malloc((size_t)W * sizeof(double));
        double *tdp_curr = (double *)malloc((size_t)W * sizeof(double));
        uint8_t *dir = (uint8_t *)malloc((size_t)W * (size_t)W * sizeof(uint8_t));
        if (!dp_prev || !dp_curr || !tdp_prev || !tdp_curr || !dir) {
            fprintf(stderr, "Allocation failed\n");
            exit(3);
        }

        #pragma omp for schedule(dynamic, 4)
        for (int s = 0; s < samples; s++) {
            rng_t rng1, rng2;
            rng_seed(&rng1, base_seed + 2000003ULL * (uint64_t)(2 * s + 1));
            rng_seed(&rng2, base_seed + 2000003ULL * (uint64_t)(2 * s + 2));

            double f1, t1, f2, t2;
            int e1, e2;
            solve_one_tube(law_id, K, W_tube, &rng1, dp_prev, dp_curr, tdp_prev, tdp_curr, dir, &f1, &t1, &e1);
            solve_one_tube(law_id, K, W_tube, &rng2, dp_prev, dp_curr, tdp_prev, tdp_curr, dir, &f2, &t2, &e2);

            double loss1 = f1 - t1;
            double loss2 = f2 - t2;
            if (loss1 < -1e-9 || loss2 < -1e-9) assert_fail++;
            if ((!e1 && fabs(loss1) > 1e-8) || (!e2 && fabs(loss2) > 1e-8)) assert_fail++;

            double avg_loss = 0.5 * (loss1 + loss2);
            double gf = 0.5 * fabs(f1 - f2);
            double gt = 0.5 * fabs(t1 - t2);

            sum_loss += avg_loss;
            sum2_loss += avg_loss * avg_loss;
            sum_gain_full += gf;
            sum2_gain_full += gf * gf;
            sum_gain_tube += gt;
            sum2_gain_tube += gt * gt;
            cnt_esc += e1 + e2;
        }

        free(dp_prev);
        free(dp_curr);
        free(tdp_prev);
        free(tdp_curr);
        free(dir);
    }

    double m = (double)samples;
    double mean_loss = sum_loss / m;
    double se_loss = sqrt(fmax(0.0, sum2_loss / m - mean_loss * mean_loss) / m);
    double mean_gf = sum_gain_full / m;
    double se_gf = sqrt(fmax(0.0, sum2_gain_full / m - mean_gf * mean_gf) / m);
    double mean_gt = sum_gain_tube / m;
    double se_gt = sqrt(fmax(0.0, sum2_gain_tube / m - mean_gt * mean_gt) / m);
    double p_esc = (double)cnt_esc / (2.0 * m);

    printf("{\"mode\":\"tube_pair\",\"law\":\"%s\",\"K\":%d,\"W\":%d,\"samples\":%d,"
           "\"p_escape\":%.8f,\"mean_loss\":%.8f,\"se_loss\":%.8f,"
           "\"mean_gain_full\":%.8f,\"se_gain_full\":%.8f,"
           "\"mean_gain_tube\":%.8f,\"se_gain_tube\":%.8f,\"assert_fail\":%lld}\n",
           law_id == 0 ? "unif" : "bern", K, W_tube, samples,
           p_esc, mean_loss, se_loss, mean_gf, se_gf, mean_gt, se_gt, assert_fail);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <rng_test|doubling_mid|tube_pair> ...\n", argv[0]);
        return 1;
    }
    if (strcmp(argv[1], "rng_test") == 0 && argc == 5) {
        return run_rng_test(parse_law(argv[2]), atoll(argv[3]), strtoull(argv[4], NULL, 10));
    } else if (strcmp(argv[1], "doubling_mid") == 0 && argc == 6) {
        return run_doubling_mid(parse_law(argv[2]), atoi(argv[3]), atoi(argv[4]), strtoull(argv[5], NULL, 10));
    } else if (strcmp(argv[1], "tube_pair") == 0 && argc == 7) {
        return run_tube_pair(parse_law(argv[2]), atoi(argv[3]), atoi(argv[4]), atoi(argv[5]), strtoull(argv[6], NULL, 10));
    }
    fprintf(stderr, "Invalid arguments\n");
    return 1;
}
