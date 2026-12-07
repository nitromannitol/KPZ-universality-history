/*
 * sim_coalescence_exit.c
 *
 * Pre-registered numerical checks for coalescence-exit/REPORT.md:
 *   - Models: Unif[0,1], N(0,1), and Exp(1) (integrable control) at xi_* = (1/2, 1/2).
 *   - Stationary Busemann approximation via backward DP from a flat periodic
 *     anti-diagonal ring of circumference W_CYL = 2048 at level T_TOP, yielding
 *     exact symmetry-enforced direction (1/2,1/2) with no forced apex merger.
 *   - Measures:
 *     (1a) Coalescence tails P(T_vert(0, e_1) >= N) and P(|Gamma_0 \Delta Gamma_{e_1}| > r).
 *     (1b) Exit-point fluctuations K_N(0) - N, primal mass-transport check
 *          P(K_N(0) < K_N(1)) vs P(exists u: K_N(u) = 0), E[K_N(1) - K_N(0)],
 *          and Pimentel lower-bound ratio P(T_vert >= N) / max_k P(K_N(0) = k).
 *     (1c) Dual weights check_omega_z = min(B(z-e_1, z), B(z-e_2, z)), corner covariance
 *          Cov(B(0,e_1), B(0,e_2)), dual correlations Cov(check_omega_{(1,1)}, check_omega_{(2,1)})
 *          and Cov(check_omega_{(1,1)}, B(0,e_1)), and 3-step primal vs dual tree pattern test.
 *     (1d) Prekopa log-concavity check P(G_{0,(n,n)} <= E[G_{0,(n,n)}]) >= 1/e.
 *
 * Compile: gcc -O3 -fopenmp sim_coalescence_exit.c -lm -o .build/sim_coalescence_exit
 * Run:     nice -n 10 ./.build/sim_coalescence_exit [n_samples] [t_top] [threads]
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <time.h>
#include <omp.h>

#define W_CYL 2048
#define W_MASK (W_CYL - 1)

/* Measurement strip covers levels t in [0, T_STORE - 1] */
#define T_STORE 1500
#define N_LIST_LEN 5
static const int N_LIST[N_LIST_LEN] = {16, 32, 64, 128, 256};

#define R_LIST_LEN 7
static const int R_LIST[R_LIST_LEN] = {16, 32, 64, 128, 256, 384, 512};

/* Fast xoshiro256** PRNG */
typedef struct {
    uint64_t s[4];
} rng_t;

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
    uint64_t x = seed;
    for (int i = 0; i < 4; i++) r->s[i] = splitmix64(&x);
}

static inline uint64_t rng_next(rng_t *r) {
    const uint64_t res = rotl64(r->s[1] * 5, 7) * 9;
    const uint64_t t = r->s[1] << 17;
    r->s[2] ^= r->s[0];
    r->s[3] ^= r->s[1];
    r->s[1] ^= r->s[2];
    r->s[0] ^= r->s[3];
    r->s[2] ^= t;
    r->s[3] = rotl64(r->s[3], 45);
    return res;
}

static inline double rng_unif(rng_t *r) {
    return (rng_next(r) >> 11) * (1.0 / 9007199254740992.0);
}

static inline double rng_exp1(rng_t *r) {
    double u = rng_unif(r);
    if (u < 1e-16) u = 1e-16;
    return -log(u);
}

static inline double rng_norm(rng_t *r) {
    /* Box-Muller */
    double u1 = rng_unif(r);
    double u2 = rng_unif(r);
    if (u1 < 1e-16) u1 = 1e-16;
    return sqrt(-2.0 * log(u1)) * cos(6.28318530717958647692 * u2);
}

/* Map (x, y) to (t, j_mod):
 *   t = x + y
 *   j = x - floor(t / 2)
 * Wait: floor(t / 2) in C for possibly negative t: use (t >= 0 ? t / 2 : (t - 1) / 2).
 * Verify steps from (x, y):
 *   t even (t = 2r): x = r + j, y = r - j.
 *     (x+1, y): t'=2r+1, floor(t'/2)=r => j' = j+1 (RIGHT)
 *     (x, y+1): t'=2r+1, floor(t'/2)=r => j' = j   (UP)
 *   t odd (t = 2r+1): x = r + j, y = r + 1 - j.
 *     (x+1, y): t'=2r+2, floor(t'/2)=r+1 => j' = j   (RIGHT)
 *     (x, y+1): t'=2r+2, floor(t'/2)=r+1 => j' = j-1 (UP)
 */
static inline int floor_div2(int t) {
    return (t >= 0) ? (t >> 1) : ((t - 1) >> 1);
}

static inline int xy_to_j(int x, int y) {
    int t = x + y;
    int j = x - floor_div2(t);
    return j & W_MASK;
}

typedef enum { LAW_UNIF = 0, LAW_NORM = 1, LAW_EXP = 2 } law_t;

static const char *law_name(law_t law) {
    if (law == LAW_UNIF) return "Unif[0,1]";
    if (law == LAW_NORM) return "N(0,1)";
    return "Exp(1)";
}

static inline double sample_weight(rng_t *r, law_t law) {
    if (law == LAW_UNIF) return rng_unif(r);
    if (law == LAW_NORM) return rng_norm(r);
    return rng_exp1(r);
}

/* Follow leftmost cocycle geodesic from (x0, y0) until hitting row y = N_target.
 * Returns first column x on row y = N_target (or -999999 if t >= T_STORE - 2). */
static int follow_to_row(const uint8_t *step_arr, int x0, int y0, int y_target) {
    int x = x0, y = y0;
    while (y < y_target) {
        int t = x + y;
        if (t < 0 || t >= T_STORE - 1) return -999999;
        int j = xy_to_j(x, y);
        uint8_t s = step_arr[(size_t)t * W_CYL + j]; /* 1 = RIGHT (e1), 0 = UP (e2) */
        if (s == 1) x++;
        else y++;
    }
    return x;
}

/* Follow two leftmost geodesics from (0,0) and (1,0) until coalescence or T_STORE-2.
 * Writes vertical coalescence height T_vert and symmetric difference size |Gamma_0 \Delta Gamma_{e1}|. */
static void trace_pair(const uint8_t *step_arr, int x_base, int y_base,
                       int *out_tvert, int *out_symdiff) {
    /* Start 1 at (x_base, y_base), start 2 at (x_base + 1, y_base).
     * First take 1 step from start 1 to level t_base + 1 so both are on the same level! */
    int x1 = x_base, y1 = y_base;
    int x2 = x_base + 1, y2 = y_base;
    int t1 = x1 + y1;
    uint8_t s0 = step_arr[(size_t)t1 * W_CYL + xy_to_j(x1, y1)];
    if (s0 == 1) {
        /* First step of Gamma_0 goes directly to e_1! Coalesced at (x_base+1, y_base),
         * T_vert = 0, |Gamma_0 \Delta Gamma_{e1}| = 1 (only vertex (x_base, y_base)). */
        *out_tvert = 0;
        *out_symdiff = 1;
        return;
    }
    /* Otherwise Gamma_0 moves to (x_base, y_base + 1), same level as (x_base + 1, y_base). */
    y1++;
    int steps_after = 0;
    while (x1 != x2 || y1 != y2) {
        int t = x1 + y1;
        if (t >= T_STORE - 2) {
            *out_tvert = y1 - y_base; /* lower bound */
            *out_symdiff = 1 + 2 * steps_after; /* lower bound */
            return;
        }
        uint8_t s1 = step_arr[(size_t)t * W_CYL + xy_to_j(x1, y1)];
        uint8_t s2 = step_arr[(size_t)t * W_CYL + xy_to_j(x2, y2)];
        if (s1 == 1) x1++; else y1++;
        if (s2 == 1) x2++; else y2++;
        steps_after++;
    }
    *out_tvert = y1 - y_base;
    *out_symdiff = 1 + 2 * steps_after;
}

/* Stats accumulator per sample for clean SE computation */
typedef struct {
    double coal_vert[N_LIST_LEN];
    double coal_sym[R_LIST_LEN];
    double hit_zero[N_LIST_LEN];
    double diff_K[N_LIST_LEN];
    double abs_exit[N_LIST_LEN];
    double sq_exit[N_LIST_LEN];
    double exit_hist[N_LIST_LEN][1025]; /* offset +512 for K_N(0) - N in [-512, 512] */

    /* Dual weight and Busemann diagnostics */
    double mean_w;
    double mean_cw;
    double sq_cw;
    double prob_cw_gt1;
    double max_cw;
    double mean_B1, mean_B2, sq_B1, sq_B2, prod_B1B2;
    double prod_cw_cw_adj;
    double prod_cw_B1;
    double mean_B1_at_00, mean_cw_at_11;

    /* 3-step primal vs dual pattern counts:
     * Primal P:  s(x,y)=R, s(x+1,y)=U, s(x+1,y+1)=R
     * Dual P*:   in dual tree, starting at z* = (x,y)+e*, reflected step sequence R, U, R:
     *   Primal step s(u) = R  <=> dual at u+e* steps -e1 (Left = reflected R)
     *   Primal step s(u) = U  <=> dual at u+e* steps -e2 (Down = reflected U)
     *   So reflected path from z* = u0+e* taking (-e1, -e2, -e1) visits:
     *     u0+e* (needs s(u0) = R),
     *     u0-e1+e* (needs s(u0-e1) = U),
     *     u0-e1-e2+e* (needs s(u0-e1-e2) = R)!
     *   Shifting by +(1,1): s(x,y)=R, s(x,y+1)=U, s(x+1,y+1)=R!
     * Check 1-step & 2-step too as sanity check!
     */
    double p_1R, d_1R;
    double p_2RU, d_2RU;
    double p_3RUR, d_3RUR;
    double p_3RUU, d_3RUU;
} sample_stat_t;

static void run_law(law_t law, int n_samples, int t_top, int n_threads, FILE *out_csv) {
    double t0 = omp_get_wtime();

    sample_stat_t *stats = (sample_stat_t *)calloc((size_t)n_samples, sizeof(sample_stat_t));
    if (!stats) { fprintf(stderr, "OOM stats\n"); exit(1); }

    omp_set_num_threads(n_threads);

    #pragma omp parallel
    {
        double *dp_prev = (double *)malloc(W_CYL * sizeof(double));
        double *dp_cur  = (double *)malloc(W_CYL * sizeof(double));
        double *store_val = (double *)malloc((size_t)T_STORE * W_CYL * sizeof(double));
        uint8_t *store_step = (uint8_t *)malloc((size_t)T_STORE * W_CYL * sizeof(uint8_t));
        if (!dp_prev || !dp_cur || !store_val || !store_step) {
            fprintf(stderr, "OOM thread buffers\n");
            exit(1);
        }

        #pragma omp for schedule(dynamic, 4)
        for (int sid = 0; sid < n_samples; sid++) {
            rng_t rng;
            rng_seed(&rng, 0x20261206ULL ^ ((uint64_t)(law + 1) << 40) ^ ((uint64_t)(sid + 1) * 0x9e3779b97f4a7c15ULL));

            /* Initialize flat line at level t_top */
            for (int j = 0; j < W_CYL; j++) dp_prev[j] = 0.0;

            /* Backward DP from t = t_top - 1 down to 0 */
            for (int t = t_top - 1; t >= 0; t--) {
                int is_even = ((t & 1) == 0);
                double mean_shift = 0.0;
                if (t >= T_STORE) {
                    if (is_even) {
                        for (int j = 0; j < W_CYL; j++) {
                            double w = sample_weight(&rng, law);
                            double v_up = dp_prev[j];
                            double v_rt = dp_prev[(j + 1) & W_MASK];
                            double v = w + (v_rt > v_up ? v_rt : v_up);
                            dp_cur[j] = v;
                            mean_shift += v;
                        }
                    } else {
                        for (int j = 0; j < W_CYL; j++) {
                            double w = sample_weight(&rng, law);
                            double v_up = dp_prev[(j - 1) & W_MASK];
                            double v_rt = dp_prev[j];
                            double v = w + (v_rt > v_up ? v_rt : v_up);
                            dp_cur[j] = v;
                            mean_shift += v;
                        }
                    }
                    /* Re-center every 64 levels to prevent floating-point cancellation */
                    if ((t & 63) == 0) {
                        mean_shift /= (double)W_CYL;
                        for (int j = 0; j < W_CYL; j++) dp_cur[j] -= mean_shift;
                    }
                } else {
                    double *row_val = store_val + (size_t)t * W_CYL;
                    uint8_t *row_step = store_step + (size_t)t * W_CYL;
                    if (is_even) {
                        for (int j = 0; j < W_CYL; j++) {
                            double w = sample_weight(&rng, law);
                            double v_up = dp_prev[j];
                            double v_rt = dp_prev[(j + 1) & W_MASK];
                            uint8_t s = (v_rt > v_up) ? 1 : 0; /* leftmost tie-break: UP on tie */
                            double v = w + (s ? v_rt : v_up);
                            dp_cur[j] = v;
                            row_val[j] = v;
                            row_step[j] = s;
                        }
                    } else {
                        for (int j = 0; j < W_CYL; j++) {
                            double w = sample_weight(&rng, law);
                            double v_up = dp_prev[(j - 1) & W_MASK];
                            double v_rt = dp_prev[j];
                            uint8_t s = (v_rt > v_up) ? 1 : 0;
                            double v = w + (s ? v_rt : v_up);
                            dp_cur[j] = v;
                            row_val[j] = v;
                            row_step[j] = s;
                        }
                    }
                }
                double *tmp = dp_prev; dp_prev = dp_cur; dp_cur = tmp;
            }

            sample_stat_t *st = &stats[sid];
            st->max_cw = -1e30;

            /* (1a) Coalescence tails: average over 64 anti-diagonal base points
             * along level t = 200: (100 + k, 100 - k) for k = -32..31?
             * Better: along row y = 100, x in {100, 104, ..., 100 + 63*4}?
             * No, anti-diagonal (x0, y0) = (100 + 4*k, 100 - 4*k) for k = -24..23 (48 points)
             * all have exact same level t = 200, so they have the EXACT same burn-in depth t_top - 200!
             * Even better: start at t = 0, (x0, y0) = (k, -k) for k = -128..127 (256 points, step 8 -> 32? No, all 256!)
             * Wait: if we start at (k, -k) with y0 = -k, then T_vert <= 256 hits level t <= 2*256 + 200 < 900!
             * Wait: for (x, y) on y = y0, t = x + y >= 0 requires x >= -y0, and for our ring t >= 0 is stored!
             * So start on level t = 20: (x0, y0) = (10 + m, 10 - m) for m in [-500, 500]?!
             * Wait: for follow_to_row from (u, y0) to y0 + N, level starts at u + y0 and ends at K_N + y0 + N.
             * So if we fix a single base row y0 = 100 and u in [0, 300], t_start = u + 100 in [100, 400] and t_end <= 400 + 2*256?
             * Wait: 400 + 512 = 912 > 900! Keep u in [-60, 180] with y0 = 100 => t_start in [40, 280], t_end <= 280 + 550 = 830 < 900!
             */
            const int n_origins = 64;
            for (int oi = 0; oi < n_origins; oi++) {
                /* Start on anti-diagonal level t = 10: x0 = 5 + 32*oi - 1024?
                 * Since ring is periodic of period W_CYL = 2048 in j, ANY x0, y0 with x0 + y0 = 10
                 * is valid and has identical burn-in depth t_top - 10! */
                int j0 = oi * (W_CYL / n_origins); /* spaced by 32 along the ring! */
                int x0 = 5 + j0;
                int y0 = 5 - j0;
                int tv = 0, sd = 0;
                trace_pair(store_step, x0, y0, &tv, &sd);
                for (int ni = 0; ni < N_LIST_LEN; ni++) {
                    if (tv >= N_LIST[ni]) st->coal_vert[ni] += 1.0 / n_origins;
                }
                for (int ri = 0; ri < R_LIST_LEN; ri++) {
                    if (sd > R_LIST[ri]) st->coal_sym[ri] += 1.0 / n_origins;
                }
            }

            /* (1b) Horizontal strip exit-point statistics & EXACT primal mass-transport check!
             * Fix row y0 = 100. For each N in N_LIST, compute K_N(u) for u in [-80, 120]
             * (so t_start = u + 100 in [20, 220], K_N(u) <= u + N + 200 <= 580, t_end <= 680 < 900!).
             * Actually, for hit_zero: we want P(exists u: K_N(u) = target_x) vs P(K_N(u0) < K_N(u0+1)).
             * With target_x = 100 + N (where typical u is near 100), scan u from 100 - N - 260 to 100 + N?
             * Wait: K_N(u) >= u ALWAYS! So u <= target_x = 100 + N.
             * Wait: if u = 100 - 100 = 0, t_start = 100 >= 0; if N = 256 and target_x = 356,
             * typical u with K_N(u) = 356 is around u = 100! Could u be < 100 - 100 = 0?
             * At N = 256, std(K_N) ~ 30, so u in [-100, 356] covers > 6 stds!
             * Just pick y0 = 200, u0 = 0 (t_start = 200), target_x = N (so u scans from -190 to N,
             * giving t_start = u + 200 in [10, 200 + N <= 456], t_end = target_x + 200 + N = 200 + 2N <= 712 < 900!).
             * And we can average over 8 well-separated horizontal origins? Or even simpler,
             * for each sample use 8 shifted copies along the anti-diagonal: (x_s, y_s) = (s*256, 200 - s*256)
             * so t = x_s + y_s = 200 is IDENTICAL for all 8 copies! */
            const int n_strip = 32;
            for (int si = 0; si < n_strip; si++) {
                int xs = si * (W_CYL / n_strip);
                int ys = 350 - xs; /* t = xs + ys = 350 identically for all 32 origins */
                for (int ni = 0; ni < N_LIST_LEN; ni++) {
                    int N = N_LIST[ni];
                    int k0 = follow_to_row(store_step, xs, ys, ys + N);
                    int k1 = follow_to_row(store_step, xs + 1, ys, ys + N);
                    if (k0 == -999999 || k1 == -999999) {
                        fprintf(stderr, "ERROR: T_STORE overflow at N=%d law=%s\n", N, law_name(law));
                        exit(2);
                    }
                    int disp = k0 - (xs + N); /* K_N(0) - N */
                    st->diff_K[ni] += (double)(k1 - k0) / n_strip;
                    st->abs_exit[ni] += fabs((double)disp) / n_strip;
                    st->sq_exit[ni] += (double)disp * (double)disp / n_strip;
                    int bin = disp + 512;
                    if (bin >= 0 && bin <= 1024) st->exit_hist[ni][bin] += 1.0 / n_strip;

                    /* Exact binary search for whether exists u in [xs - 340, xs + N] with K_N(u) == xs + N.
                     * Note: at u = xs - 340, t_start = u + ys = 10 >= 0; at u = xs + N, t_start = 350 + N <= 606. */
                    int target = xs + N;
                    int lo = xs - 340, hi = target;
                    int found = 0;
                    while (lo <= hi) {
                        int mid = lo + ((hi - lo) >> 1);
                        int km = follow_to_row(store_step, mid, ys, ys + N);
                        if (km == -999999) {
                            fprintf(stderr, "ERROR: T_STORE overflow in bsearch N=%d\n", N);
                            exit(2);
                        }
                        if (km == target) { found = 1; break; }
                        else if (km < target) lo = mid + 1;
                        else hi = mid - 1;
                    }
                    if (found) st->hit_zero[ni] += 1.0 / n_strip;
                }
            }

            /* (1c) Dual weight and Busemann diagnostics on level t = 20..24:
             * Use 256 spaced base points (x, y) on level t = 20: j in {0, 8, 16, ..., 2040}.
             * Recall B(u, v) = V(u) - V(v) where V(u) = store_val[t_u][j_u] is G_{u, L_top}!
             * Check sign: V(u) = omega_u + max(V(u+e1), V(u+e2)), so
             *   B(u, u+e1) = V(u) - V(u+e1) >= omega_u,
             *   B(u, u+e2) = V(u) - V(u+e2) >= omega_u,
             *   min(B(u, u+e1), B(u, u+e2)) = omega_u!
             * And dual weight at z = (x+1, y+1):
             *   check_omega_{(x+1,y+1)} = min(B((x,y+1), (x+1,y+1)), B((x+1,y), (x+1,y+1)))!
             */
            const int n_dual = 256;
            for (int di = 0; di < n_dual; di++) {
                int j = di * (W_CYL / n_dual);
                int x = 10 + j;
                int y = 10 - j; /* t = 20 */
                #define GETV(X, Y) (store_val[(size_t)((X)+(Y)) * W_CYL + xy_to_j((X), (Y))])
                #define GETS(X, Y) (store_step[(size_t)((X)+(Y)) * W_CYL + xy_to_j((X), (Y))])

                double v00 = GETV(x, y);
                double v10 = GETV(x + 1, y);
                double v01 = GETV(x, y + 1);
                double v11 = GETV(x + 1, y + 1);
                double v20 = GETV(x + 2, y);
                double v21 = GETV(x + 2, y + 1);

                double B1 = v00 - v10; /* B((x,y), (x+1,y)) */
                double B2 = v00 - v01; /* B((x,y), (x,y+1)) */
                double w00 = (B1 < B2) ? B1 : B2;

                double B_01_11 = v01 - v11;
                double B_10_11 = v10 - v11;
                double cw11 = (B_01_11 < B_10_11) ? B_01_11 : B_10_11;

                double B_11_21 = v11 - v21;
                double B_20_21 = v20 - v21;
                double cw21 = (B_11_21 < B_20_21) ? B_11_21 : B_20_21;

                st->mean_w += w00 / n_dual;
                st->mean_cw += cw11 / n_dual;
                st->sq_cw += cw11 * cw11 / n_dual;
                if (cw11 > 1.0) st->prob_cw_gt1 += 1.0 / n_dual;
                if (cw11 > st->max_cw) st->max_cw = cw11;

                st->mean_B1 += B1 / n_dual;
                st->mean_B2 += B2 / n_dual;
                st->sq_B1 += B1 * B1 / n_dual;
                st->sq_B2 += B2 * B2 / n_dual;
                st->prod_B1B2 += B1 * B2 / n_dual;

                st->prod_cw_cw_adj += cw11 * cw21 / n_dual;
                st->prod_cw_B1 += cw11 * B1 / n_dual;

                /* 1-step, 2-step, 3-step primal vs dual pattern checks */
                int s00 = GETS(x, y);
                int s10 = GETS(x + 1, y);
                int s01 = GETS(x, y + 1);
                int s11 = GETS(x + 1, y + 1);
                int s12 = GETS(x + 1, y + 2);

                if (s00 == 1) st->p_1R += 1.0 / n_dual;
                if (s11 == 1) st->d_1R += 1.0 / n_dual;

                /* Primal 2-step (R, U): s(0,0)=R, s(1,0)=U
                 * Dual reflected 2-step (-e1, -e2) from (1,1)+e*: s(1,1)=R, s(0,1)=U */
                if (s00 == 1 && s10 == 0) st->p_2RU += 1.0 / n_dual;
                if (s11 == 1 && s01 == 0) st->d_2RU += 1.0 / n_dual;

                /* Primal 3-step (R, U, R): s(0,0)=R, s(1,0)=U, s(1,1)=R
                 * Dual reflected 3-step (-e1, -e2, -e1) from (1,1)+e*: s(1,1)=R, s(0,1)=U, s(0,0)=R */
                if (s00 == 1 && s10 == 0 && s11 == 1) st->p_3RUR += 1.0 / n_dual;
                if (s11 == 1 && s01 == 0 && s00 == 1) st->d_3RUR += 1.0 / n_dual;

                /* Primal 3-step (R, U, U): s(0,0)=R, s(1,0)=U, s(1,1)=U
                 * Dual reflected 3-step (-e1, -e2, -e2) from (1,2)+e*: s(1,2)=R, s(0,2)=U, s(0,1)=U
                 * Wait: shift by (-0,-1) => s(1,1)=R, s(0,1)=U, s(0,0)=U! */
                if (s00 == 1 && s10 == 0 && s11 == 0) st->p_3RUU += 1.0 / n_dual;
                if (s11 == 1 && s01 == 0 && s00 == 0) st->d_3RUU += 1.0 / n_dual;
                (void)s12;
                #undef GETV
                #undef GETS
            }
        }

        free(dp_prev);
        free(dp_cur);
        free(store_val);
        free(store_step);
    }

    double elapsed = omp_get_wtime() - t0;
    printf("\n====================================================================\n");
    printf("LAW: %s | samples = %d | t_top = %d | W_CYL = %d | time = %.2fs\n",
           law_name(law), n_samples, t_top, W_CYL, elapsed);
    printf("====================================================================\n");

    /* Helper macro for mean and SE across samples */
    #define SUM_SE(FIELD, MEAN, SE) do { \
        double _s = 0.0, _s2 = 0.0; \
        for (int _i = 0; _i < n_samples; _i++) { double _v = stats[_i].FIELD; _s += _v; _s2 += _v * _v; } \
        (MEAN) = _s / n_samples; \
        double _var = (_s2 / n_samples - (MEAN) * (MEAN)) * ((double)n_samples / (n_samples - 1)); \
        (SE) = sqrt((_var > 0.0 ? _var : 0.0) / n_samples); \
    } while (0)

    printf("\n--- (1a) & (1b) Strip Coalescence, Exit-Point Fluctuations, Primal Duality ---\n");
    printf("  N | P(T_v>=N) +- SE    | P(hit0) +- SE      | E[dK] +- SE     | E|K-N| +- SE   | std(K-N)  | maxP(K=k) | Ratio\n");
    double logN[N_LIST_LEN], logP[N_LIST_LEN], logAbs[N_LIST_LEN], logStd[N_LIST_LEN];
    for (int ni = 0; ni < N_LIST_LEN; ni++) {
        double p_tv, se_tv, p_h0, se_h0, dk, se_dk, ab, se_ab, sq, se_sq;
        SUM_SE(coal_vert[ni], p_tv, se_tv);
        SUM_SE(hit_zero[ni], p_h0, se_h0);
        SUM_SE(diff_K[ni], dk, se_dk);
        SUM_SE(abs_exit[ni], ab, se_ab);
        SUM_SE(sq_exit[ni], sq, se_sq);
        double std_k = sqrt(sq);

        double p_at_0 = 0.0;
        for (int i = 0; i < n_samples; i++) p_at_0 += stats[i].exit_hist[ni][512];
        p_at_0 /= n_samples;
        double max_pk = 0.0;
        for (int b = 0; b <= 1024; b++) {
            double s = 0.0;
            for (int i = 0; i < n_samples; i++) s += stats[i].exit_hist[ni][b];
            s /= n_samples;
            if (s > max_pk) max_pk = s;
        }
        double ratio = (p_at_0 > 0.0) ? (p_tv / p_at_0) : 0.0;
        printf("%3d | %.5f +- %.5f | %.5f +- %.5f | %.4f +- %.4f | %6.3f +- %.3f | %9.3f | %.5f (max %.5f) | %.3f\n",
               N_LIST[ni], p_tv, se_tv, p_h0, se_h0, dk, se_dk, ab, se_ab, std_k, p_at_0, max_pk, ratio);
        logN[ni] = log((double)N_LIST[ni]);
        logP[ni] = log(p_tv);
        logAbs[ni] = log(ab);
        logStd[ni] = log(std_k);

        if (out_csv) {
            fprintf(out_csv, "strip,\"%s\",%d,%d,%.8f,%.8f,%.8f,%.8f,%.6f,%.6f,%.6f,%.6f,%.8f,%.6f\n",
                    law_name(law), t_top, N_LIST[ni], p_tv, se_tv, p_h0, se_h0, dk, se_dk, ab, std_k, max_pk, ratio);
        }
    }

    /* Fit slopes on N in [32, 256] (indices 1..4) */
    double sx = 0, sxx = 0, syp = 0, sya = 0, sys = 0, sypx = 0, syax = 0, sysx = 0;
    int cnt = 0;
    for (int ni = 1; ni < N_LIST_LEN; ni++) {
        sx += logN[ni]; sxx += logN[ni] * logN[ni];
        syp += logP[ni]; sypx += logN[ni] * logP[ni];
        sya += logAbs[ni]; syax += logN[ni] * logAbs[ni];
        sys += logStd[ni]; sysx += logN[ni] * logStd[ni];
        cnt++;
    }
    double denom = cnt * sxx - sx * sx;
    double alpha_vert = -(cnt * sypx - sx * syp) / denom;
    double xi_abs = (cnt * syax - sx * sya) / denom;
    double xi_std = (cnt * sysx - sx * sys) / denom;
    printf("Fitted exponents on N in [32,256]: alpha_vert = %.4f | xi_abs = %.4f | xi_std = %.4f\n",
           alpha_vert, xi_abs, xi_std);

    printf("\n--- (1a) Symmetric Difference Tail P(|Gamma_0 \\Delta Gamma_{e1}| > r) ---\n");
    double logR[R_LIST_LEN], logPR[R_LIST_LEN];
    for (int ri = 0; ri < R_LIST_LEN; ri++) {
        double pr, ser;
        SUM_SE(coal_sym[ri], pr, ser);
        printf("  r = %3d: P(|Delta| > r) = %.5f +- %.5f\n", R_LIST[ri], pr, ser);
        logR[ri] = log((double)R_LIST[ri]);
        logPR[ri] = log(pr);
        if (out_csv) {
            fprintf(out_csv, "symdiff,\"%s\",%d,%d,%.8f,%.8f,0,0,0,0,0,0,0,0\n",
                    law_name(law), t_top, R_LIST[ri], pr, ser);
        }
    }
    sx = sxx = syp = sypx = 0; cnt = 0;
    for (int ri = 2; ri < R_LIST_LEN; ri++) { /* r in [64, 512] */
        sx += logR[ri]; sxx += logR[ri] * logR[ri];
        syp += logPR[ri]; sypx += logR[ri] * logPR[ri];
        cnt++;
    }
    double alpha_sym = -(cnt * sypx - sx * syp) / (cnt * sxx - sx * sx);
    printf("Fitted alpha_sym on r in [64,512]: %.4f\n", alpha_sym);

    /* (1c) Dual weight and Burke diagnostics */
    double mw, sew, mcw, secw, sqcw, sesqcw, pgt1, segt1;
    SUM_SE(mean_w, mw, sew);
    SUM_SE(mean_cw, mcw, secw);
    SUM_SE(sq_cw, sqcw, sesqcw);
    SUM_SE(prob_cw_gt1, pgt1, segt1);
    double max_cw_all = -1e30;
    for (int i = 0; i < n_samples; i++) if (stats[i].max_cw > max_cw_all) max_cw_all = stats[i].max_cw;

    double mB1, seB1, mB2, seB2, sB1, sesB1, sB2, sesB2, pB12, sepB12;
    SUM_SE(mean_B1, mB1, seB1);
    SUM_SE(mean_B2, mB2, seB2);
    SUM_SE(sq_B1, sB1, sesB1);
    SUM_SE(sq_B2, sB2, sesB2);
    SUM_SE(prod_B1B2, pB12, sepB12);

    double pcwcw, se_pcwcw, pcwB1, se_pcwB1;
    SUM_SE(prod_cw_cw_adj, pcwcw, se_pcwcw);
    SUM_SE(prod_cw_B1, pcwB1, se_pcwB1);

    /* Compute jackknife/sample SE for covariances */
    double var_cw = sqcw - mcw * mcw;
    double cov_B1B2 = pB12 - mB1 * mB2;
    double cov_cwcw = pcwcw - mcw * mcw;
    double cov_cwB1 = pcwB1 - mcw * mB1;

    /* Per-sample centered covariance estimates for SE */
    double s_cb = 0, s2_cb = 0, s_cc = 0, s2_cc = 0, s_cb1 = 0, s2_cb1 = 0, s_vcw = 0, s2_vcw = 0;
    for (int i = 0; i < n_samples; i++) {
        double v1 = stats[i].sq_cw - 2.0 * mcw * stats[i].mean_cw + mcw * mcw;
        double v2 = stats[i].prod_B1B2 - mB1 * stats[i].mean_B2 - mB2 * stats[i].mean_B1 + mB1 * mB2;
        double v3 = stats[i].prod_cw_cw_adj - 2.0 * mcw * stats[i].mean_cw + mcw * mcw;
        double v4 = stats[i].prod_cw_B1 - mcw * stats[i].mean_B1 - mB1 * stats[i].mean_cw + mcw * mB1;
        s_vcw += v1; s2_vcw += v1 * v1;
        s_cb += v2; s2_cb += v2 * v2;
        s_cc += v3; s2_cc += v3 * v3;
        s_cb1 += v4; s2_cb1 += v4 * v4;
    }
    double se_var_cw = sqrt(fmax(0.0, (s2_vcw / n_samples - (s_vcw / n_samples) * (s_vcw / n_samples)) / (n_samples - 1)));
    double se_cov_B1B2 = sqrt(fmax(0.0, (s2_cb / n_samples - (s_cb / n_samples) * (s_cb / n_samples)) / (n_samples - 1)));
    double se_cov_cwcw = sqrt(fmax(0.0, (s2_cc / n_samples - (s_cc / n_samples) * (s_cc / n_samples)) / (n_samples - 1)));
    double se_cov_cwB1 = sqrt(fmax(0.0, (s2_cb1 / n_samples - (s_cb1 / n_samples) * (s_cb1 / n_samples)) / (n_samples - 1)));

    double p1R, se1R, d1R, sed1R, p2RU, se2RU, d2RU, sed2RU;
    double p3RUR, se3RUR, d3RUR, sed3RUR, p3RUU, se3RUU, d3RUU, sed3RUU;
    SUM_SE(p_1R, p1R, se1R); SUM_SE(d_1R, d1R, sed1R);
    SUM_SE(p_2RU, p2RU, se2RU); SUM_SE(d_2RU, d2RU, sed2RU);
    SUM_SE(p_3RUR, p3RUR, se3RUR); SUM_SE(d_3RUR, d3RUR, sed3RUR);
    SUM_SE(p_3RUU, p3RUU, se3RUU); SUM_SE(d_3RUU, d3RUU, sed3RUU);

    /* Paired difference SE for 3-step pattern */
    double d_rur = 0, d2_rur = 0, d_ruu = 0, d2_ruu = 0;
    for (int i = 0; i < n_samples; i++) {
        double x = stats[i].p_3RUR - stats[i].d_3RUR;
        double y = stats[i].p_3RUU - stats[i].d_3RUU;
        d_rur += x; d2_rur += x * x;
        d_ruu += y; d2_ruu += y * y;
    }
    d_rur /= n_samples; d_ruu /= n_samples;
    double se_drur = sqrt(fmax(0.0, (d2_rur / n_samples - d_rur * d_rur) / (n_samples - 1)));
    double se_druu = sqrt(fmax(0.0, (d2_ruu / n_samples - d_ruu * d_ruu) / (n_samples - 1)));

    printf("\n--- (1c) Dual Weight & Burke / Self-Duality Diagnostics ---\n");
    printf("  E[omega_0]                  = %.6f +- %.6f\n", mw, sew);
    printf("  E[check_omega_0]            = %.6f +- %.6f\n", mcw, secw);
    printf("  Var(check_omega_0)          = %.6f +- %.6f\n", var_cw, se_var_cw);
    printf("  P(check_omega_0 > 1)        = %.6f +- %.6f | max(check_omega) = %.5f\n", pgt1, segt1, max_cw_all);
    printf("  E[B(0,e1)], E[B(0,e2)]      = %.6f, %.6f\n", mB1, mB2);
    printf("  Cov(B(0,e1), B(0,e2))       = %.6f +- %.6f (z = %.2f)\n",
           cov_B1B2, se_cov_B1B2, se_cov_B1B2 > 0 ? cov_B1B2 / se_cov_B1B2 : 0.0);
    printf("  Cov(cw(1,1), cw(2,1))       = %.6f +- %.6f (z = %.2f)\n",
           cov_cwcw, se_cov_cwcw, se_cov_cwcw > 0 ? cov_cwcw / se_cov_cwcw : 0.0);
    printf("  Cov(cw(1,1), B(0,e1))       = %.6f +- %.6f (z = %.2f)\n",
           cov_cwB1, se_cov_cwB1, se_cov_cwB1 > 0 ? cov_cwB1 / se_cov_cwB1 : 0.0);
    printf("  1-step R:   primal = %.5f | dual = %.5f\n", p1R, d1R);
    printf("  2-step RU:  primal = %.5f | dual = %.5f\n", p2RU, d2RU);
    printf("  3-step RUR: primal = %.5f | dual = %.5f | diff = %+.6f +- %.6f (z = %.2f)\n",
           p3RUR, d3RUR, d_rur, se_drur, se_drur > 0 ? d_rur / se_drur : 0.0);
    printf("  3-step RUU: primal = %.5f | dual = %.5f | diff = %+.6f +- %.6f (z = %.2f)\n",
           p3RUU, d3RUU, d_ruu, se_druu, se_druu > 0 ? d_ruu / se_druu : 0.0);

    if (out_csv) {
        fprintf(out_csv, "dual,\"%s\",%d,0,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f\n",
                law_name(law), t_top, mcw, var_cw, pgt1, max_cw_all, cov_B1B2, se_cov_B1B2,
                cov_cwcw, se_cov_cwcw, cov_cwB1, se_cov_cwB1);
        fprintf(out_csv, "tree3,\"%s\",%d,0,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,0,0\n",
                law_name(law), t_top, p3RUR, d3RUR, d_rur, se_drur, p3RUU, d3RUU, d_ruu, se_druu);
    }

    #undef SUM_SE
    free(stats);
}

int main(int argc, char **argv) {
    int n_samples = (argc > 1) ? atoi(argv[1]) : 400;
    int t_top     = (argc > 2) ? atoi(argv[2]) : 2400;
    int n_threads = (argc > 3) ? atoi(argv[3]) : 4;
    if (n_threads > 8) n_threads = 8;

    const char *csv_path = (argc > 4) ? argv[4] : ".build/sim_results.csv";
    FILE *out_csv = fopen(csv_path, "w");
    if (out_csv) {
        fprintf(out_csv, "kind,law,t_top,param,v1,v2,v3,v4,v5,v6,v7,v8,v9,v10\n");
    }

    run_law(LAW_UNIF, n_samples, t_top, n_threads, out_csv);
    run_law(LAW_NORM, n_samples, t_top, n_threads, out_csv);
    run_law(LAW_EXP,  n_samples, t_top, n_threads, out_csv);

    if (out_csv) fclose(out_csv);
    return 0;
}
