/* Validate exact moments of every sampler in rng_zig_ext.h against analytical formulas. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "rng_zig_ext.h"

static void check(const char *name, int m, double e, double bp, double pa,
                  double exact_mean, double exact_var) {
    model = m; eps = e; bern_p = bp; par_a = pa;
    if (m == M_POIS) pois_L = exp(-pa);
    long N = 5000000;
    double s1 = 0, s2 = 0;
    for (long i = 0; i < N; i++) {
        double w = draw();
        s1 += w;
        s2 += w * w;
    }
    double mean = s1 / N;
    double var = s2 / N - mean * mean;
    double se_m = sqrt(exact_var / N);
    double z = (mean - exact_mean) / se_m;
    printf("%-18s mean=%.6f (exact %.6f, z=%+.2f)  var=%.6f (exact %.6f)\n",
           name, mean, exact_mean, z, var, exact_var);
    if (fabs(z) > 4.0 || fabs(var - exact_var) > 0.01 * (exact_var + 0.01)) {
        fprintf(stderr, "FAIL on %s\n", name);
        exit(1);
    }
}

int main(void) {
    seed_rng(123456789ULL);
    zigset();
    double pc = P_CRIT_NUM;
    /* bern0.8 + 0.2 U */
    check("bern0.8_eps0.2", M_BERN, 0.2, 0.8, 0.0, 0.8 + 0.1, 0.16 + 0.04 / 12.0);
    /* secb6 eps=0.1: w.p. pc draw 1-0.1*V (mean 1-0.05, E[d]=0.05, E[d^2]=0.01/3),
       w.p. 1-pc draw 1-W^6 (E[d]=1/7, E[d^2]=1/13) */
    {
        double ed = pc * 0.05 + (1 - pc) / 7.0;
        double ed2 = pc * (0.01 / 3.0) + (1 - pc) / 13.0;
        check("secb6_eps0.1", M_SECB, 0.1, 0.0, 6.0, 1.0 - ed, ed2 - ed * ed);
    }
    /* powtop10: 1 - U^10 -> E[d]=1/11, E[d^2]=1/21 */
    check("powtop10", M_POWTOP, 0.0, 0.0, 10.0, 10.0 / 11.0, 1.0 / 21.0 - 1.0 / 121.0);
    /* powtop20: 1 - U^20 -> E[d]=1/21, E[d^2]=1/41 */
    check("powtop20", M_POWTOP, 0.0, 0.0, 20.0, 20.0 / 21.0, 1.0 / 41.0 - 1.0 / 441.0);
    /* powtop2: 1 - U^2 -> E[d]=1/3, E[d^2]=1/5 */
    check("powtop2", M_POWTOP, 0.0, 0.0, 2.0, 2.0 / 3.0, 1.0 / 5.0 - 1.0 / 9.0);
    /* bimod_rare: U[0,1] + 10*Ber(0.02) */
    check("bimod_rare", M_BIMOD_RARE, 0.0, 0.0, 0.0, 0.5 + 0.2, 1.0 / 12.0 + 100.0 * 0.02 * 0.98);
    /* bimod_sym: 0.2*U[0,1] + 0.8*Ber(0.5) */
    check("bimod_sym", M_BIMOD_SYM, 0.0, 0.0, 0.0, 0.1 + 0.4, 0.04 / 12.0 + 0.64 * 0.25);
    /* pois1: Poisson(1) */
    check("pois1", M_POIS, 0.0, 0.0, 1.0, 1.0, 1.0);
    /* ptail5: Exp(1) below u=ln 50, else u*(0.02/(1-U))^(1/5) */
    {
        double u = log(50.0);
        /* E[w] = int_0^u e^{-s} ds + int_u^inf 0.02 (s/u)^(-5) ds = 1 - 0.02 + 0.02 * u / 4 + 0.02 * u?
           Wait: E[w] = int_0^inf P(w>s) ds = (1 - e^{-u}) + 0.02 * u / 4 = 0.98 + 0.005 * u?
           Check carefully: int_u^inf 0.02 (s/u)^(-5) ds = 0.02 * u^5 * [s^(-4)/(-4)]_u^inf = 0.02 * u / 4.
           Wait: P(w>s) for s<u is e^{-s}; int_0^u e^{-s} ds = 1 - e^{-u} = 0.98.
           So E[w] = 0.98 + 0.02 * u / 4? NO! Check w = -ln(1-U) for U<0.98, and u*(0.02/(1-U))^(1/5) for U>=0.98!
           For s >= u, P(w > s) = P(u*(0.02/(1-U))^(1/5) > s) = P(1-U < 0.02*(u/s)^5) = 0.02*(u/s)^5.
           So E[w] = int_0^u e^{-s} ds + int_u^inf 0.02 (u/s)^5 ds = 0.98 + 0.02*u/4 = 0.98 + 0.005*u!
           Wait: E[w^2] = 2 int_0^u s e^{-s} ds + 2 int_u^inf s * 0.02 (u/s)^5 ds
                      = 2(1 - (1+u)e^{-u}) + 0.04 * u^2 / 3. */
        double ew = 0.98 + 0.02 * u / 4.0;
        double ew2 = 2.0 * (1.0 - (1.0 + u) * 0.02) + 0.04 * u * u / 3.0;
        check("ptail5", M_PTAIL, 0.0, 0.0, 5.0, ew, ew2 - ew * ew);
    }
    /* pareto5: U^(-1/5) -> E[w]=5/4, Var[w]=5/3 - 25/16 = 5/48 */
    check("pareto5", M_PARETO, 0.0, 0.0, -1.0 / 5.0, 5.0 / 4.0, 5.0 / 48.0);
    printf("ALL SAMPLER CHECKS PASSED.\n");
    return 0;
}
