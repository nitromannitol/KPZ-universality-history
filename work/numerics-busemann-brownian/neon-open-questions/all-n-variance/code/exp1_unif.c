#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <string.h>
#include <omp.h>

/* xoshiro256** PRNG */
static inline uint64_t rotl(const uint64_t x, int k) {
    return (x << k) | (x >> (64 - k));
}

typedef struct {
    uint64_t s[4];
} rng_t;

static uint64_t splitmix64(uint64_t *x) {
    uint64_t z = (*x += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

static void rng_seed(rng_t *r, uint64_t seed) {
    uint64_t x = seed;
    for (int i = 0; i < 4; i++) r->s[i] = splitmix64(&x);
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

static inline double rng_unif(rng_t *r) {
    return (rng_next(r) >> 11) * (1.0 / 9007199254740992.0);
}

static int cmp_double(const void *a, const void *b) {
    double da = *(const double *)a, db = *(const double *)b;
    return (da > db) - (da < db);
}

/* Experiment 1A: Characteristic L1 cancellation vs horizontal L1 growth */
static void run_exp1a(double rho, double mu1, double mu2, int m, int nsamples,
                      uint64_t seed_base,
                      double *out_char_l1, double *out_char_se,
                      double *out_horiz_l1, double *out_horiz_se,
                      double *out_char_cl1, double *out_char_cse,
                      double *out_horiz_cl1, double *out_horiz_cse,
                      double *out_char_mean, double *out_horiz_mean) {
    int YK = 8 * m;
    int XK = (int)floor(rho * YK + 1e-9);
    int km = (int)floor(rho * m + 1e-9);
    if (XK < m) XK = m;

    double *char_vals = (double *)malloc((size_t)nsamples * sizeof(double));
    double *horiz_vals = (double *)malloc((size_t)nsamples * sizeof(double));

    #pragma omp parallel
    {
        double *row_next = (double *)malloc((size_t)(XK + 1) * sizeof(double));
        double *row_curr = (double *)malloc((size_t)(XK + 1) * sizeof(double));

        #pragma omp for schedule(static)
        for (int s = 0; s < nsamples; s++) {
            rng_t rng;
            rng_seed(&rng, seed_base + (uint64_t)s * 1000003ULL);

            double h_km_m = 0.0, h_0_0 = 0.0, h_m_0 = 0.0;

            /* Top row y = YK */
            double acc = 0.0;
            for (int x = XK; x >= 0; x--) {
                acc += rng_unif(&rng);
                row_next[x] = acc;
            }
            if (YK == m) h_km_m = row_next[km];

            /* Rows y = YK - 1 down to 0 */
            for (int y = YK - 1; y >= 0; y--) {
                double w = rng_unif(&rng);
                row_curr[XK] = w + row_next[XK];
                for (int x = XK - 1; x >= 0; x--) {
                    double wx = rng_unif(&rng);
                    double a = row_curr[x + 1];
                    double b = row_next[x];
                    row_curr[x] = wx + (a > b ? a : b);
                }
                if (y == m) h_km_m = row_curr[km];
                if (y == 0) {
                    h_0_0 = row_curr[0];
                    h_m_0 = row_curr[m];
                }
                double *tmp = row_next;
                row_next = row_curr;
                row_curr = tmp;
            }

            double b_char = (h_0_0 - h_km_m) - (mu1 * km + mu2 * m);
            double b_horiz = (h_0_0 - h_m_0) - (mu1 * m);
            char_vals[s] = b_char;
            horiz_vals[s] = b_horiz;
        }
        free(row_next);
        free(row_curr);
    }

    double mc = 0.0, mh = 0.0;
    for (int s = 0; s < nsamples; s++) {
        mc += char_vals[s];
        mh += horiz_vals[s];
    }
    mc /= nsamples;
    mh /= nsamples;
    *out_char_mean = mc;
    *out_horiz_mean = mh;

    double sc1 = 0.0, sc2 = 0.0, sh1 = 0.0, sh2 = 0.0;
    double scc1 = 0.0, scc2 = 0.0, shc1 = 0.0, shc2 = 0.0;
    for (int s = 0; s < nsamples; s++) {
        double ac = fabs(char_vals[s]);
        double ah = fabs(horiz_vals[s]);
        double acc_c = fabs(char_vals[s] - mc);
        double ahc_c = fabs(horiz_vals[s] - mh);
        sc1 += ac; sc2 += ac * ac;
        sh1 += ah; sh2 += ah * ah;
        scc1 += acc_c; scc2 += acc_c * acc_c;
        shc1 += ahc_c; shc2 += ahc_c * ahc_c;
    }
    sc1 /= nsamples; sh1 /= nsamples;
    scc1 /= nsamples; shc1 /= nsamples;
    double vc = (sc2 / nsamples - sc1 * sc1);
    double vh = (sh2 / nsamples - sh1 * sh1);
    double vcc = (scc2 / nsamples - scc1 * scc1);
    double vhc = (shc2 / nsamples - shc1 * shc1);
    *out_char_l1 = sc1;
    *out_char_se = sqrt((vc > 0 ? vc : 0) / nsamples);
    *out_horiz_l1 = sh1;
    *out_horiz_se = sqrt((vh > 0 ? vh : 0) / nsamples);
    *out_char_cl1 = scc1;
    *out_char_cse = sqrt((vcc > 0 ? vcc : 0) / nsamples);
    *out_horiz_cl1 = shc1;
    *out_horiz_cse = sqrt((vhc > 0 ? vhc : 0) / nsamples);

    free(char_vals);
    free(horiz_vals);
}

/* Experiment 1B: Single-row confinement identity and exit vs prefix wandering */
static void run_exp1b(double rho, int N, int nsamples, uint64_t seed_base,
                      double *out_exit_mean, double *out_exit_se, double *out_exit_q90,
                      double *out_pref_mean, double *out_pref_se, double *out_pref_q90,
                      long long *out_split_checks, long long *out_split_viol,
                      double *out_max_err) {
    int YK = 4 * N;
    int XK = (int)floor(rho * YK + 1e-9);
    if (XK < N) XK = N;

    double *exit_dev = (double *)malloc((size_t)nsamples * sizeof(double));
    double *pref_dev = (double *)malloc((size_t)nsamples * sizeof(double));
    long long total_checks = 0;
    long long total_viol = 0;
    double global_max_err = 0.0;

    #pragma omp parallel reduction(+:total_checks,total_viol) reduction(max:global_max_err)
    {
        double *row_next = (double *)malloc((size_t)(XK + 1) * sizeof(double));
        double *row_curr = (double *)malloc((size_t)(XK + 1) * sizeof(double));
        /* Store step direction (1 = UP, 0 = RIGHT) for y <= N and x <= XK, plus weights for y <= N-1 */
        uint8_t *dir_up = (uint8_t *)malloc((size_t)(N + 1) * (size_t)(XK + 1));
        double *w_low = (double *)malloc((size_t)N * (size_t)(XK + 1) * sizeof(double));
        double *F_dp = (double *)malloc((size_t)N * (size_t)(XK + 1) * sizeof(double));
        double *B_dp = (double *)malloc((size_t)N * (size_t)(XK + 1) * sizeof(double));
        int *px = (int *)malloc((size_t)(N + 1) * sizeof(int));
        int *py = (int *)malloc((size_t)(N + 1) * sizeof(int));

        #pragma omp for schedule(static)
        for (int s = 0; s < nsamples; s++) {
            rng_t rng;
            rng_seed(&rng, seed_base + (uint64_t)s * 1000033ULL);

            double acc = 0.0;
            for (int x = XK; x >= 0; x--) {
                acc += rng_unif(&rng);
                row_next[x] = acc;
            }

            for (int y = YK - 1; y >= 0; y--) {
                double w_edge = rng_unif(&rng);
                row_curr[XK] = w_edge + row_next[XK];
                if (y <= N) dir_up[(size_t)y * (XK + 1) + XK] = 1;
                if (y < N) w_low[(size_t)y * (XK + 1) + XK] = w_edge;

                for (int x = XK - 1; x >= 0; x--) {
                    double wx = rng_unif(&rng);
                    double right_v = row_curr[x + 1];
                    double up_v = row_next[x];
                    uint8_t go_up = (up_v >= right_v) ? 1 : 0;
                    row_curr[x] = wx + (go_up ? up_v : right_v);
                    if (y <= N) dir_up[(size_t)y * (XK + 1) + x] = go_up;
                    if (y < N) w_low[(size_t)y * (XK + 1) + x] = wx;
                }
                double *tmp = row_next;
                row_next = row_curr;
                row_curr = tmp;
            }

            /* Trace leftmost geodesic from (0,0) until first hit on y = N */
            int cx = 0, cy = 0, step = 0;
            double max_pref = 0.0;
            px[0] = 0; py[0] = 0;
            while (cy < N) {
                if (dir_up[(size_t)cy * (XK + 1) + cx]) {
                    cy++;
                } else {
                    cx++;
                }
                step++;
                if (step < N) {
                    px[step] = cx;
                    py[step] = cy;
                    double dev = fabs((double)cx - rho * (double)cy);
                    if (dev > max_pref) max_pref = dev;
                }
            }
            int KN = cx;
            exit_dev[s] = fabs((double)KN - rho * (double)N);
            pref_dev[s] = max_pref;

            /* Verify exact 4-line additive split on [0, KN] x [0, N-1] */
            int Wx = KN + 1;
            for (int y = 0; y < N; y++) {
                for (int x = 0; x <= KN; x++) {
                    double w = w_low[(size_t)y * (XK + 1) + x];
                    double best = 0.0;
                    if (x > 0 && y > 0) {
                        double a = F_dp[(size_t)y * Wx + (x - 1)];
                        double b = F_dp[(size_t)(y - 1) * Wx + x];
                        best = a > b ? a : b;
                    } else if (x > 0) {
                        best = F_dp[(size_t)y * Wx + (x - 1)];
                    } else if (y > 0) {
                        best = F_dp[(size_t)(y - 1) * Wx + x];
                    }
                    F_dp[(size_t)y * Wx + x] = w + best;
                }
            }
            for (int y = N - 1; y >= 0; y--) {
                for (int x = KN; x >= 0; x--) {
                    double w = w_low[(size_t)y * (XK + 1) + x];
                    double best = 0.0;
                    if (x < KN && y < N - 1) {
                        double a = B_dp[(size_t)y * Wx + (x + 1)];
                        double b = B_dp[(size_t)(y + 1) * Wx + x];
                        best = a > b ? a : b;
                    } else if (x < KN) {
                        best = B_dp[(size_t)y * Wx + (x + 1)];
                    } else if (y < N - 1) {
                        best = B_dp[(size_t)(y + 1) * Wx + x];
                    }
                    B_dp[(size_t)y * Wx + x] = w + best;
                }
            }
            double total_G = F_dp[(size_t)(N - 1) * Wx + KN];
            for (int i = 1; i < N; i++) {
                int x = px[i], y = py[i];
                double lhs = total_G;
                double rhs = (F_dp[(size_t)y * Wx + x] - w_low[(size_t)y * (XK + 1) + x])
                           + B_dp[(size_t)y * Wx + x];
                double err = fabs(lhs - rhs);
                total_checks++;
                if (err > global_max_err) global_max_err = err;
                if (err > 1e-10) total_viol++;
            }
        }
        free(row_next);
        free(row_curr);
        free(dir_up);
        free(w_low);
        free(F_dp);
        free(B_dp);
        free(px);
        free(py);
    }

    double se1 = 0.0, se2 = 0.0, sp1 = 0.0, sp2 = 0.0;
    for (int s = 0; s < nsamples; s++) {
        se1 += exit_dev[s]; se2 += exit_dev[s] * exit_dev[s];
        sp1 += pref_dev[s]; sp2 += pref_dev[s] * pref_dev[s];
    }
    se1 /= nsamples; sp1 /= nsamples;
    double ve = se2 / nsamples - se1 * se1;
    double vp = sp2 / nsamples - sp1 * sp1;
    qsort(exit_dev, (size_t)nsamples, sizeof(double), cmp_double);
    qsort(pref_dev, (size_t)nsamples, sizeof(double), cmp_double);

    *out_exit_mean = se1;
    *out_exit_se = sqrt((ve > 0 ? ve : 0) / nsamples);
    *out_exit_q90 = exit_dev[(int)(0.90 * (nsamples - 1))];
    *out_pref_mean = sp1;
    *out_pref_se = sqrt((vp > 0 ? vp : 0) / nsamples);
    *out_pref_q90 = pref_dev[(int)(0.90 * (nsamples - 1))];
    *out_split_checks = total_checks;
    *out_split_viol = total_viol;
    *out_max_err = global_max_err;

    free(exit_dev);
    free(pref_dev);
}

int main(void) {
    /* RNG verification on 10^7 draws */
    rng_t r;
    rng_seed(&r, 20261206ULL);
    const long long N_rng = 10000000LL;
    double s1 = 0.0, s2 = 0.0;
    for (long long i = 0; i < N_rng; i++) {
        double u = rng_unif(&r);
        s1 += u;
        s2 += u * u;
    }
    double m_hat = s1 / N_rng;
    double v_hat = s2 / N_rng - m_hat * m_hat;
    double z_m = (m_hat - 0.5) / sqrt((1.0 / 12.0) / N_rng);
    double z_v = (v_hat - 1.0 / 12.0) / sqrt((1.0 / 180.0) / N_rng);

    printf("{\n");
    printf("  \"rng_check\": {\"n\": %lld, \"mean\": %.8f, \"z_mean\": %.4f, \"var\": %.8f, \"z_var\": %.4f},\n",
           N_rng, m_hat, z_m, v_hat, z_v);

    /* Experiment 1A */
    const double rhos[2] = {1.0, 0.5};
    const double tstars[2] = {0.5, 1.0 / 3.0};
    const double mu1s[2] = {0.749037, 0.843608};
    const double mu2s[2] = {0.749037, 0.682188};
    const int ms[4] = {32, 64, 128, 256};
    const int ns_a[4] = {600, 600, 600, 400};

    printf("  \"exp1a\": [\n");
    int first = 1;
    for (int d = 0; d < 2; d++) {
        for (int i = 0; i < 4; i++) {
            double cl1, cse, hl1, hse, ccl1, ccse, hcl1, hcse, cm, hm;
            run_exp1a(rhos[d], mu1s[d], mu2s[d], ms[i], ns_a[i],
                      100000ULL + (uint64_t)d * 10000ULL + (uint64_t)i * 1000ULL,
                      &cl1, &cse, &hl1, &hse, &ccl1, &ccse, &hcl1, &hcse, &cm, &hm);
            if (!first) printf(",\n");
            first = 0;
            printf("    {\"t_star\": %.6f, \"rho\": %.4f, \"m\": %d, \"nsamples\": %d, "
                   "\"char_l1\": %.6f, \"char_se\": %.6f, \"char_mean\": %.6f, "
                   "\"horiz_l1\": %.6f, \"horiz_se\": %.6f, \"horiz_mean\": %.6f, "
                   "\"char_cl1\": %.6f, \"char_cse\": %.6f, "
                   "\"horiz_cl1\": %.6f, \"horiz_cse\": %.6f, "
                   "\"char_over_m13\": %.6f, \"char_cl1_over_m13\": %.6f, "
                   "\"char_over_sqrt_mlog\": %.6f, "
                   "\"horiz_cl1_over_sqrt_m\": %.6f, \"cancel_ratio_centered\": %.6f}",
                   tstars[d], rhos[d], ms[i], ns_a[i],
                   cl1, cse, cm, hl1, hse, hm,
                   ccl1, ccse, hcl1, hcse,
                   cl1 / pow((double)ms[i], 1.0 / 3.0),
                   ccl1 / pow((double)ms[i], 1.0 / 3.0),
                   cl1 / sqrt((double)ms[i] * log(2.0 * ms[i])),
                   hcl1 / sqrt((double)ms[i]),
                   ccl1 / hcl1);
        }
    }
    printf("\n  ],\n");

    /* Experiment 1B */
    const int Ns[4] = {64, 128, 256, 512};
    const int ns_b[4] = {400, 400, 400, 400};
    printf("  \"exp1b\": [\n");
    first = 1;
    for (int d = 0; d < 2; d++) {
        for (int i = 0; i < 4; i++) {
            double em, ese, eq90, pm, pse, pq90, max_err;
            long long checks, viol;
            run_exp1b(rhos[d], Ns[i], ns_b[i],
                      500000ULL + (uint64_t)d * 10000ULL + (uint64_t)i * 1000ULL,
                      &em, &ese, &eq90, &pm, &pse, &pq90, &checks, &viol, &max_err);
            if (!first) printf(",\n");
            first = 0;
            printf("    {\"t_star\": %.6f, \"rho\": %.4f, \"N\": %d, \"nsamples\": %d, "
                   "\"exit_mean\": %.6f, \"exit_se\": %.6f, \"exit_q90\": %.4f, "
                   "\"pref_mean\": %.6f, \"pref_se\": %.6f, \"pref_q90\": %.4f, "
                   "\"pref_over_exit\": %.6f, \"split_checks\": %lld, \"split_viol\": %lld, \"max_err\": %.3e}",
                   tstars[d], rhos[d], Ns[i], ns_b[i],
                   em, ese, eq90, pm, pse, pq90, pm / em, checks, viol, max_err);
        }
    }
    printf("\n  ]\n}\n");
    return 0;
}
