#include <math.h>
#include <omp.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

/* SplitMix64 for seeding xoshiro256** */
static uint64_t splitmix64(uint64_t *x) {
    uint64_t z = (*x += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

typedef struct {
    uint64_t s[4];
} rng_t;

static inline uint64_t rotl64(const uint64_t x, int k) {
    return (x << k) | (x >> (64 - k));
}

static void rng_seed(rng_t *r, uint64_t seed) {
    uint64_t x = seed;
    for (int i = 0; i < 4; i++) {
        r->s[i] = splitmix64(&x);
    }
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

static inline double rng_unif(rng_t *r) {
    return (rng_next(r) >> 11) * (1.0 / 9007199254740992.0);
}

static inline double rng_range(rng_t *r, double lo, double hi) {
    return lo + (hi - lo) * rng_unif(r);
}

/* Validate RNG on 10^7 draws */
static void validate_rng(double *out_mean, double *out_var, double *out_lag1) {
    rng_t r;
    rng_seed(&r, 2026120601ULL);
    const long long N = 10000000LL;
    double sum = 0.0, sum2 = 0.0, sum_prod = 0.0;
    double prev = rng_unif(&r);
    sum += prev;
    sum2 += prev * prev;
    for (long long i = 1; i < N; i++) {
        double u = rng_unif(&r);
        sum += u;
        sum2 += u * u;
        sum_prod += prev * u;
        prev = u;
    }
    double mean = sum / (double)N;
    double var = sum2 / (double)N - mean * mean;
    double cov1 = sum_prod / (double)(N - 1) - mean * mean;
    *out_mean = mean;
    *out_var = var;
    *out_lag1 = cov1 / var;
}

/* Exp 1A: Theorem 1(2) counterexample on [0,3]^2 with boundary tolerances h(u) in [0, 0.02] */
static void solve_4x4(const double w[4][4], const double h_right[4], const double h_top[4],
                      double V[5][5], int dir[4][4]) {
    for (int j = 0; j < 4; j++) V[4][j] = h_right[j];
    for (int i = 0; i < 4; i++) V[i][4] = h_top[i];
    V[4][4] = 0.0;
    for (int i = 3; i >= 0; i--) {
        for (int j = 3; j >= 0; j--) {
            double vr = V[i + 1][j];
            double vu = V[i][j + 1];
            if (vr >= vu) {
                V[i][j] = w[i][j] + vr;
                dir[i][j] = 0; /* right e1 */
            } else {
                V[i][j] = w[i][j] + vu;
                dir[i][j] = 1; /* up e2 */
            }
        }
    }
}

static void trace_4x4(const int dir[4][4], int x0, int y0, int *coal_x, int *coal_y,
                      int *visits_22, int *x1_out, int *y1_out) {
    /* Trace from (0,0) and (1,0) simultaneously inside [0,3]^2 */
    int ax = 0, ay = 0, bx = 1, by = 0;
    (void)x0; (void)y0; (void)x1_out; (void)y1_out;
    /* Step (0,0) once to reach level 1 */
    if (dir[0][0] == 0) ax++; else ay++;
    *coal_x = -1;
    *coal_y = -1;
    *visits_22 = 0;
    if (ax == bx && ay == by) {
        *coal_x = ax;
        *coal_y = ay;
    }
    while (ax < 4 && ay < 4 && bx < 4 && by < 4) {
        if ((ax == 2 && ay == 2) || (bx == 2 && by == 2)) *visits_22 = 1;
        if (*coal_x == -1 && ax == bx && ay == by) {
            *coal_x = ax;
            *coal_y = ay;
        }
        int da = dir[ax][ay];
        int db = dir[bx][by];
        if (da == 0) ax++; else ay++;
        if (db == 0) bx++; else by++;
    }
}

typedef struct {
    int n_draws;
    int count_coal_10_orig;
    int count_avoid_22_orig;
    int count_coal_11_resamp;
    int count_visit_22_resamp;
    double min_dB;
    double mean_dB;
    double max_dB;
} exp1a_res_t;

static exp1a_res_t run_exp1a(int n_draws) {
    exp1a_res_t res;
    memset(&res, 0, sizeof(res));
    res.n_draws = n_draws;
    res.min_dB = 1e9;
    res.max_dB = -1e9;
    double sum_dB = 0.0;

    rng_t r;
    rng_seed(&r, 2026120611ULL);

    for (int t = 0; t < n_draws; t++) {
        double w[4][4], w2[4][4], h_right[4], h_top[4];
        for (int i = 0; i < 4; i++) {
            for (int j = 0; j < 4; j++) {
                w[i][j] = rng_range(&r, 0.0, 0.005);
            }
        }
        w[0][1] = rng_range(&r, 0.44, 0.46);
        w[1][1] = rng_range(&r, 0.49, 0.51);
        w[1][2] = rng_range(&r, 0.44, 0.46);
        w[2][0] = rng_range(&r, 0.59, 0.61);
        w[3][0] = rng_range(&r, 0.94, 0.96);
        w[2][2] = rng_range(&r, 0.0, 0.05);

        memcpy(w2, w, sizeof(w));
        w2[2][2] = rng_range(&r, 0.85, 0.95);

        for (int k = 0; k < 4; k++) {
            h_right[k] = rng_range(&r, 0.0, 0.02);
            h_top[k] = rng_range(&r, 0.0, 0.02);
        }

        double V1[5][5], V2[5][5];
        int dir1[4][4], dir2[4][4];
        solve_4x4(w, h_right, h_top, V1, dir1);
        solve_4x4(w2, h_right, h_top, V2, dir2);

        int cx1, cy1, vis1, cx2, cy2, vis2, dummy1, dummy2;
        trace_4x4(dir1, 0, 0, &cx1, &cy1, &vis1, &dummy1, &dummy2);
        trace_4x4(dir2, 0, 0, &cx2, &cy2, &vis2, &dummy1, &dummy2);

        if (cx1 == 1 && cy1 == 0) res.count_coal_10_orig++;
        if (vis1 == 0) res.count_avoid_22_orig++;
        if (cx2 == 1 && cy2 == 1) res.count_coal_11_resamp++;
        if (vis2 == 1) res.count_visit_22_resamp++;

        double B1 = V1[0][0] - V1[1][0];
        double B2 = V2[0][0] - V2[1][0];
        double dB = B2 - B1;
        if (dB < res.min_dB) res.min_dB = dB;
        if (dB > res.max_dB) res.max_dB = dB;
        sum_dB += dB;
    }
    res.mean_dB = sum_dB / (double)n_draws;
    return res;
}

/* Exp 1B & 1C: Finite-horizon Unif[0,1] LPP on [0,K]^2 */
static const int N_LIST[4] = {1, 4, 16, 64};
static const double U_GRID[13] = {0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0, 5.5, 6.0, 7.0};
static const int R_GRID[7] = {8, 16, 32, 64, 128, 192, 256};

typedef struct {
    int K;
    int n_samp;
    double elapsed_sec;
    int exit_dom_violations;
    double mean_B1, var_B1, m4_B1, max_B1;
    double mean_tau1, var_tau1, max_tau1;
    double cov_H00_V00, cov_H01_V10, alevy_krishnan_rhs;
    double tail_B1[13];
    double tail_tau1[13];
    /* Coalescence and functional inequalities */
    double coal_tail[513]; /* P(D_K(0, e1) > r) for r = 0..512 */
    double mean_D1;
    double es_trunc[7];
    double tal_jensen_trunc[7];
    double tal_exact_trunc[7];
    double E_abs_Sn[4];
    double Var_Sn[4];
    double pisier_rhs[4]; /* 0.5 * E[sqrt(M_K(n))] */
    double mean_M[4];
} exp1bc_res_t;

static exp1bc_res_t run_exp1bc(int K, int n_samp, int do_vertex_tal, uint64_t base_seed) {
    exp1bc_res_t res;
    memset(&res, 0, sizeof(res));
    res.K = K;
    res.n_samp = n_samp;

    double t0 = omp_get_wtime();

    double *H00_arr = (double *)malloc((size_t)n_samp * sizeof(double));
    double *V00_arr = (double *)malloc((size_t)n_samp * sizeof(double));
    double *H01_arr = (double *)malloc((size_t)n_samp * sizeof(double));
    double *V10_arr = (double *)malloc((size_t)n_samp * sizeof(double));
    double *Bn_arr[4];
    for (int q = 0; q < 4; q++) {
        Bn_arr[q] = (double *)malloc((size_t)n_samp * sizeof(double));
    }

    int R_MAX_TAL = 256;
    if (R_MAX_TAL > K) R_MAX_TAL = K;
    long long *hit_counts = NULL;
    if (do_vertex_tal) {
        hit_counts = (long long *)calloc((size_t)(R_MAX_TAL + 1) * (R_MAX_TAL + 1), sizeof(long long));
    }

    long long g_coal_gt[513];
    memset(g_coal_gt, 0, sizeof(g_coal_gt));
    long long g_tail_B1[13], g_tail_tau1[13];
    memset(g_tail_B1, 0, sizeof(g_tail_B1));
    memset(g_tail_tau1, 0, sizeof(g_tail_tau1));

    int g_viol = 0;
    double g_max_B1 = 0.0, g_max_tau1 = 0.0;
    double g_sum_tau1 = 0.0, g_sum2_tau1 = 0.0;
    double g_sum_D1 = 0.0;
    double g_sum_sqrtM[4] = {0, 0, 0, 0};
    double g_sum_M[4] = {0, 0, 0, 0};

    #pragma omp parallel
    {
        int tid = omp_get_thread_num();
        int nthreads = omp_get_num_threads();
        int stride = K + 1;

        double *dp_cur = (double *)malloc((size_t)stride * sizeof(double));
        double *dp_next = (double *)malloc((size_t)stride * sizeof(double));
        uint8_t *dir = (uint8_t *)malloc((size_t)stride * (size_t)stride);

        long long l_coal_gt[513];
        memset(l_coal_gt, 0, sizeof(l_coal_gt));
        long long l_tail_B1[13], l_tail_tau1[13];
        memset(l_tail_B1, 0, sizeof(l_tail_B1));
        memset(l_tail_tau1, 0, sizeof(l_tail_tau1));
        long long *l_hits = NULL;
        if (do_vertex_tal) {
            l_hits = (long long *)calloc((size_t)(R_MAX_TAL + 1) * (R_MAX_TAL + 1), sizeof(long long));
        }

        int l_viol = 0;
        double l_max_B1 = 0.0, l_max_tau1 = 0.0;
        double l_sum_tau1 = 0.0, l_sum2_tau1 = 0.0, l_sum_D1 = 0.0;
        double l_sum_sqrtM[4] = {0, 0, 0, 0};
        double l_sum_M[4] = {0, 0, 0, 0};

        rng_t rng;
        rng_seed(&rng, base_seed + (uint64_t)(tid + 1) * 1000003ULL);

        #pragma omp for schedule(static)
        for (int s = 0; s < n_samp; s++) {
            double dp_row0[65]; /* store dp[i][0] for i = 0..64 */
            double dp_01 = 0.0, dp_11 = 0.0;

            /* Backward DP: i from K down to 0, j from K down to 0 */
            for (int i = K; i >= 0; i--) {
                uint8_t *dir_row = dir + (size_t)i * (size_t)stride;
                for (int j = K; j >= 0; j--) {
                    double w = rng_unif(&rng);
                    if (i == K && j == K) {
                        dp_cur[j] = w;
                        dir_row[j] = 0;
                    } else if (i == K) {
                        dp_cur[j] = w + dp_cur[j + 1];
                        dir_row[j] = 1; /* up */
                    } else if (j == K) {
                        dp_cur[j] = w + dp_next[j];
                        dir_row[j] = 0; /* right */
                    } else {
                        double vr = dp_next[j];
                        double vu = dp_cur[j + 1];
                        if (vr >= vu) {
                            dp_cur[j] = w + vr;
                            dir_row[j] = 0;
                        } else {
                            dp_cur[j] = w + vu;
                            dir_row[j] = 1;
                        }
                    }
                }
                if (i <= 64) dp_row0[i] = dp_cur[0];
                if (i == 1) dp_11 = dp_cur[1];
                if (i == 0) dp_01 = dp_cur[1];
                double *tmp = dp_next;
                dp_next = dp_cur;
                dp_cur = tmp;
            }

            double B1 = dp_row0[0] - dp_row0[1];
            double V00 = dp_row0[0] - dp_01;
            double H01 = dp_01 - dp_11;
            double V10 = dp_row0[1] - dp_11;

            H00_arr[s] = B1;
            V00_arr[s] = V00;
            H01_arr[s] = H01;
            V10_arr[s] = V10;
            for (int q = 0; q < 4; q++) {
                Bn_arr[q][s] = dp_row0[0] - dp_row0[N_LIST[q]];
            }

            /* Trace geodesic from (0,0) and record x0(r) for r = 0..2K */
            int x0_arr[1025];
            int cx = 0, cy = 0;
            int tau1 = 0;
            int exited = 0;
            for (int r = 0; r <= 2 * K; r++) {
                x0_arr[r] = cx;
                if (r == 2 * K) break;
                uint8_t d = dir[(size_t)cx * (size_t)stride + (size_t)cy];
                if (d == 0) {
                    if (!exited) exited = 1;
                    cx++;
                } else {
                    if (!exited) tau1++;
                    cy++;
                }
            }

            if (B1 < -1e-12 || B1 > (double)(tau1 + 1) + 1e-12) {
                l_viol++;
            }
            if (B1 > l_max_B1) l_max_B1 = B1;
            if ((double)tau1 > l_max_tau1) l_max_tau1 = (double)tau1;
            l_sum_tau1 += (double)tau1;
            l_sum2_tau1 += (double)tau1 * (double)tau1;

            for (int idx = 0; idx < 13; idx++) {
                if (B1 > U_GRID[idx]) l_tail_B1[idx]++;
                if ((double)tau1 >= U_GRID[idx]) l_tail_tau1[idx]++;
            }

            /* Trace geodesics from (n, 0) for n in {1, 4, 16, 64} to find coalescence level D_K(0, n*e1) */
            for (int q = 0; q < 4; q++) {
                int n = N_LIST[q];
                int bx = n, by = 0;
                int D = 2 * K;
                for (int r = n; r <= 2 * K; r++) {
                    if (bx == x0_arr[r]) {
                        D = r;
                        break;
                    }
                    if (q == 0 && do_vertex_tal && r <= R_MAX_TAL) {
                        int ax = x0_arr[r];
                        int ay = r - ax;
                        l_hits[(size_t)ax * (size_t)(R_MAX_TAL + 1) + (size_t)ay]++;
                        l_hits[(size_t)bx * (size_t)(R_MAX_TAL + 1) + (size_t)by]++;
                    }
                    if (r == 2 * K) break;
                    uint8_t d = dir[(size_t)bx * (size_t)stride + (size_t)by];
                    if (d == 0) bx++; else by++;
                }
                int M = 2 * D - n;
                l_sum_M[q] += (double)M;
                l_sum_sqrtM[q] += sqrt((double)M);

                if (q == 0) {
                    l_sum_D1 += (double)D;
                    int rmax = (D - 1 < 512) ? (D - 1) : 512;
                    for (int r = 0; r <= rmax; r++) {
                        l_coal_gt[r]++;
                    }
                }
            }
        }

        (void)nthreads;
        #pragma omp critical
        {
            g_viol += l_viol;
            if (l_max_B1 > g_max_B1) g_max_B1 = l_max_B1;
            if (l_max_tau1 > g_max_tau1) g_max_tau1 = l_max_tau1;
            g_sum_tau1 += l_sum_tau1;
            g_sum2_tau1 += l_sum2_tau1;
            g_sum_D1 += l_sum_D1;
            for (int idx = 0; idx < 13; idx++) {
                g_tail_B1[idx] += l_tail_B1[idx];
                g_tail_tau1[idx] += l_tail_tau1[idx];
            }
            for (int r = 0; r <= 512; r++) {
                g_coal_gt[r] += l_coal_gt[r];
            }
            for (int q = 0; q < 4; q++) {
                g_sum_M[q] += l_sum_M[q];
                g_sum_sqrtM[q] += l_sum_sqrtM[q];
            }
            if (do_vertex_tal) {
                size_t sz = (size_t)(R_MAX_TAL + 1) * (size_t)(R_MAX_TAL + 1);
                for (size_t k = 0; k < sz; k++) hit_counts[k] += l_hits[k];
            }
        }

        free(dp_cur);
        free(dp_next);
        free(dir);
        if (l_hits) free(l_hits);
    }

    double invN = 1.0 / (double)n_samp;
    res.exit_dom_violations = g_viol;
    res.max_B1 = g_max_B1;
    res.max_tau1 = g_max_tau1;
    res.mean_tau1 = g_sum_tau1 * invN;
    res.var_tau1 = g_sum2_tau1 * invN - res.mean_tau1 * res.mean_tau1;
    res.mean_D1 = g_sum_D1 * invN;

    double mH00 = 0.0, mV00 = 0.0, mH01 = 0.0, mV10 = 0.0;
    for (int s = 0; s < n_samp; s++) {
        mH00 += H00_arr[s];
        mV00 += V00_arr[s];
        mH01 += H01_arr[s];
        mV10 += V10_arr[s];
    }
    mH00 *= invN; mV00 *= invN; mH01 *= invN; mV10 *= invN;
    res.mean_B1 = mH00;

    double s2 = 0.0, s4 = 0.0, c00 = 0.0, c01 = 0.0;
    for (int s = 0; s < n_samp; s++) {
        double d = H00_arr[s] - mH00;
        double d2 = d * d;
        s2 += d2;
        s4 += d2 * d2;
        c00 += d * (V00_arr[s] - mV00);
        c01 += (H01_arr[s] - mH01) * (V10_arr[s] - mV10);
    }
    res.var_B1 = s2 / (double)(n_samp - 1);
    res.m4_B1 = s4 * invN;
    res.cov_H00_V00 = c00 / (double)(n_samp - 1);
    res.cov_H01_V10 = c01 / (double)(n_samp - 1);
    res.alevy_krishnan_rhs = (1.0 / 12.0) - (mH00 - 0.5) * (mV00 - 0.5);

    for (int idx = 0; idx < 13; idx++) {
        res.tail_B1[idx] = (double)g_tail_B1[idx] * invN;
        res.tail_tau1[idx] = (double)g_tail_tau1[idx] * invN;
    }
    for (int r = 0; r <= 512; r++) {
        res.coal_tail[r] = (double)g_coal_gt[r] * invN;
    }

    for (int q = 0; q < 4; q++) {
        double mn = 0.0;
        for (int s = 0; s < n_samp; s++) mn += Bn_arr[q][s];
        mn *= invN;
        double abs_sum = 0.0, sq_sum = 0.0;
        for (int s = 0; s < n_samp; s++) {
            double d = Bn_arr[q][s] - mn;
            abs_sum += fabs(d);
            sq_sum += d * d;
        }
        res.E_abs_Sn[q] = abs_sum * invN;
        res.Var_Sn[q] = sq_sum / (double)(n_samp - 1);
        res.mean_M[q] = g_sum_M[q] * invN;
        res.pisier_rhs[q] = 0.5 * (g_sum_sqrtM[q] * invN);
    }

    /* Truncated Efron-Stein and Talagrand sums */
    for (int g = 0; g < 7; g++) {
        int R = R_GRID[g];
        if (R > K) R = K;
        double es = 0.0, tj = 0.0, te = 0.0;
        for (int r = 1; r <= R; r++) {
            double sr = 2.0 * res.coal_tail[r];
            es += sr;
            if (sr > 0.0) {
                double ratio = (double)(r + 1) / sr;
                if (ratio < 1.0) ratio = 1.0;
                tj += sr / (1.0 + log(ratio));
            }
        }
        if (do_vertex_tal && R <= R_MAX_TAL) {
            for (int x = 0; x <= R; x++) {
                for (int y = 0; y <= R - x; y++) {
                    if (x + y == 0) continue;
                    long long c = hit_counts[(size_t)x * (size_t)(R_MAX_TAL + 1) + (size_t)y];
                    if (c > 0) {
                        double p = (double)c * invN;
                        te += p / (1.0 + log(1.0 / p));
                    }
                }
            }
        }
        res.es_trunc[g] = es;
        res.tal_jensen_trunc[g] = tj;
        res.tal_exact_trunc[g] = te;
    }

    free(H00_arr);
    free(V00_arr);
    free(H01_arr);
    free(V10_arr);
    for (int q = 0; q < 4; q++) free(Bn_arr[q]);
    if (hit_counts) free(hit_counts);

    res.elapsed_sec = omp_get_wtime() - t0;
    return res;
}

static void write_exp1bc_json(FILE *fp, const char *name, const exp1bc_res_t *r, int is_last) {
    fprintf(fp, "  \"%s\": {\n", name);
    fprintf(fp, "    \"K\": %d,\n", r->K);
    fprintf(fp, "    \"n_samp\": %d,\n", r->n_samp);
    fprintf(fp, "    \"elapsed_sec\": %.4f,\n", r->elapsed_sec);
    fprintf(fp, "    \"exit_dom_violations\": %d,\n", r->exit_dom_violations);
    fprintf(fp, "    \"mean_B1\": %.8f,\n", r->mean_B1);
    fprintf(fp, "    \"var_B1\": %.8f,\n", r->var_B1);
    fprintf(fp, "    \"m4_B1\": %.8f,\n", r->m4_B1);
    fprintf(fp, "    \"max_B1\": %.8f,\n", r->max_B1);
    fprintf(fp, "    \"mean_tau1\": %.8f,\n", r->mean_tau1);
    fprintf(fp, "    \"var_tau1\": %.8f,\n", r->var_tau1);
    fprintf(fp, "    \"max_tau1\": %.1f,\n", r->max_tau1);
    fprintf(fp, "    \"cov_H00_V00\": %.8f,\n", r->cov_H00_V00);
    fprintf(fp, "    \"cov_H01_V10\": %.8f,\n", r->cov_H01_V10);
    fprintf(fp, "    \"alevy_krishnan_rhs\": %.8f,\n", r->alevy_krishnan_rhs);
    fprintf(fp, "    \"mean_D1\": %.6f,\n", r->mean_D1);

    fprintf(fp, "    \"u_grid\": [");
    for (int i = 0; i < 13; i++) fprintf(fp, "%.1f%s", U_GRID[i], (i < 12) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"tail_B1\": [");
    for (int i = 0; i < 13; i++) fprintf(fp, "%.8g%s", r->tail_B1[i], (i < 12) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"tail_tau1\": [");
    for (int i = 0; i < 13; i++) fprintf(fp, "%.8g%s", r->tail_tau1[i], (i < 12) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"R_grid\": [");
    for (int i = 0; i < 7; i++) fprintf(fp, "%d%s", R_GRID[i], (i < 6) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"es_trunc\": [");
    for (int i = 0; i < 7; i++) fprintf(fp, "%.6f%s", r->es_trunc[i], (i < 6) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"tal_jensen_trunc\": [");
    for (int i = 0; i < 7; i++) fprintf(fp, "%.6f%s", r->tal_jensen_trunc[i], (i < 6) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"tal_exact_trunc\": [");
    for (int i = 0; i < 7; i++) fprintf(fp, "%.6f%s", r->tal_exact_trunc[i], (i < 6) ? ", " : "");
    fprintf(fp, "],\n");

    fprintf(fp, "    \"n_list\": [1, 4, 16, 64],\n");
    fprintf(fp, "    \"E_abs_Sn\": [%.6f, %.6f, %.6f, %.6f],\n",
            r->E_abs_Sn[0], r->E_abs_Sn[1], r->E_abs_Sn[2], r->E_abs_Sn[3]);
    fprintf(fp, "    \"Var_Sn\": [%.6f, %.6f, %.6f, %.6f],\n",
            r->Var_Sn[0], r->Var_Sn[1], r->Var_Sn[2], r->Var_Sn[3]);
    fprintf(fp, "    \"pisier_rhs\": [%.6f, %.6f, %.6f, %.6f],\n",
            r->pisier_rhs[0], r->pisier_rhs[1], r->pisier_rhs[2], r->pisier_rhs[3]);
    fprintf(fp, "    \"mean_M\": [%.6f, %.6f, %.6f, %.6f],\n",
            r->mean_M[0], r->mean_M[1], r->mean_M[2], r->mean_M[3]);

    int r_save[] = {1, 2, 4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384};
    int nr = 15;
    fprintf(fp, "    \"coal_r\": [");
    for (int i = 0; i < nr; i++) fprintf(fp, "%d%s", r_save[i], (i < nr - 1) ? ", " : "");
    fprintf(fp, "],\n");
    fprintf(fp, "    \"coal_tail\": [");
    for (int i = 0; i < nr; i++) {
        double v = (r_save[i] <= 512) ? r->coal_tail[r_save[i]] : 0.0;
        fprintf(fp, "%.8g%s", v, (i < nr - 1) ? ", " : "");
    }
    fprintf(fp, "]\n");
    fprintf(fp, "  }%s\n", is_last ? "" : ",");
}

int main(int argc, char **argv) {
    int quick = 0;
    const char *out_path = "data/exp1_unif_busemann.json";
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--quick") == 0) quick = 1;
        else if (strcmp(argv[i], "--out") == 0 && i + 1 < argc) out_path = argv[++i];
    }

    int threads = omp_get_max_threads();
    if (threads > 8) {
        omp_set_num_threads(8);
        threads = 8;
    }
    fprintf(stderr, "Using %d OpenMP threads (quick=%d)\n", threads, quick);

    double rng_mean = 0.0, rng_var = 0.0, rng_lag1 = 0.0;
    validate_rng(&rng_mean, &rng_var, &rng_lag1);
    fprintf(stderr, "RNG validation (1e7 draws): mean=%.6f var=%.6f lag1=%.6f\n",
            rng_mean, rng_var, rng_lag1);

    exp1a_res_t r1a = run_exp1a(quick ? 10000 : 100000);
    fprintf(stderr, "Exp 1A (%d draws): coal10=%d avoid22=%d coal11=%d visit22=%d min_dB=%.5f mean_dB=%.5f\n",
            r1a.n_draws, r1a.count_coal_10_orig, r1a.count_avoid_22_orig,
            r1a.count_coal_11_resamp, r1a.count_visit_22_resamp, r1a.min_dB, r1a.mean_dB);

    int n256 = quick ? 500 : 20000;
    int n512 = quick ? 200 : 8000;

    exp1bc_res_t r256 = run_exp1bc(256, n256, 0, 20261206256ULL);
    fprintf(stderr, "Exp 1B K=256 (%d samp, %.2fs): mean=%.5f var=%.5f viol=%d cov00=%.5f cov01=%.5f AK=%.5f\n",
            r256.n_samp, r256.elapsed_sec, r256.mean_B1, r256.var_B1, r256.exit_dom_violations,
            r256.cov_H00_V00, r256.cov_H01_V10, r256.alevy_krishnan_rhs);

    exp1bc_res_t r512 = run_exp1bc(512, n512, 1, 20261206512ULL);
    fprintf(stderr, "Exp 1B/1C K=512 (%d samp, %.2fs): mean=%.5f var=%.5f viol=%d cov00=%.5f cov01=%.5f AK=%.5f\n",
            r512.n_samp, r512.elapsed_sec, r512.mean_B1, r512.var_B1, r512.exit_dom_violations,
            r512.cov_H00_V00, r512.cov_H01_V10, r512.alevy_krishnan_rhs);

    FILE *fp = fopen(out_path, "w");
    if (!fp) {
        perror("fopen");
        return 1;
    }
    fprintf(fp, "{\n");
    fprintf(fp, "  \"rng_validation\": {\n");
    fprintf(fp, "    \"n_draws\": 10000000,\n");
    fprintf(fp, "    \"mean\": %.8f,\n", rng_mean);
    fprintf(fp, "    \"var\": %.8f,\n", rng_var);
    fprintf(fp, "    \"lag1_autocorr\": %.8f\n", rng_lag1);
    fprintf(fp, "  },\n");
    fprintf(fp, "  \"exp1a\": {\n");
    fprintf(fp, "    \"n_draws\": %d,\n", r1a.n_draws);
    fprintf(fp, "    \"count_coal_10_orig\": %d,\n", r1a.count_coal_10_orig);
    fprintf(fp, "    \"count_avoid_22_orig\": %d,\n", r1a.count_avoid_22_orig);
    fprintf(fp, "    \"count_coal_11_resamp\": %d,\n", r1a.count_coal_11_resamp);
    fprintf(fp, "    \"count_visit_22_resamp\": %d,\n", r1a.count_visit_22_resamp);
    fprintf(fp, "    \"min_dB\": %.8f,\n", r1a.min_dB);
    fprintf(fp, "    \"mean_dB\": %.8f,\n", r1a.mean_dB);
    fprintf(fp, "    \"max_dB\": %.8f\n", r1a.max_dB);
    fprintf(fp, "  },\n");
    write_exp1bc_json(fp, "exp1bc_K256", &r256, 0);
    write_exp1bc_json(fp, "exp1bc_K512", &r512, 1);
    fprintf(fp, "}\n");
    fclose(fp);
    return 0;
}
