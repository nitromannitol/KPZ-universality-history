/* Extended RNG and weight laws for neon-open-questions, adapted from ../rng_zig.h. */
#ifndef RNG_ZIG_EXT_H
#define RNG_ZIG_EXT_H
#include <stdint.h>
#include <math.h>

/* ---------------- RNG: xoshiro256** seeded by splitmix64 ---------------- */
static uint64_t s_[4];
static inline uint64_t rotl(const uint64_t x, int k) { return (x << k) | (x >> (64 - k)); }
static inline uint64_t next_u64(void) {
    const uint64_t result = rotl(s_[1] * 5, 7) * 9;
    const uint64_t t = s_[1] << 17;
    s_[2] ^= s_[0]; s_[3] ^= s_[1]; s_[1] ^= s_[2]; s_[0] ^= s_[3];
    s_[2] ^= t; s_[3] = rotl(s_[3], 45);
    return result;
}
static void seed_rng(uint64_t seed) {
    for (int i = 0; i < 4; i++) {
        uint64_t z = (seed += 0x9e3779b97f4a7c15ULL);
        z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
        z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
        s_[i] = z ^ (z >> 31);
    }
}
static inline double uni(void) { return ((double)(next_u64() >> 11) + 0.5) * 0x1.0p-53; } /* (0,1) */

/* ---------------- Ziggurat (Marsaglia-Tsang 2000) ---------------- */
static uint32_t kn[128], ke[256];
static double wn[128], fn[128], we[256], fe[256];
static void zigset(void) {
    const double m1 = 2147483648.0, m2 = 4294967296.0;
    double dn = 3.442619855899, tn = dn, vn = 9.91256303526217e-3, q;
    double de = 7.697117470131487, te = de, ve = 3.949659822581572e-3;
    int i;
    q = vn / exp(-.5 * dn * dn);
    kn[0] = (uint32_t)((dn / q) * m1); kn[1] = 0;
    wn[0] = q / m1; wn[127] = dn / m1;
    fn[0] = 1.; fn[127] = exp(-.5 * dn * dn);
    for (i = 126; i >= 1; i--) {
        dn = sqrt(-2. * log(vn / dn + exp(-.5 * dn * dn)));
        kn[i + 1] = (uint32_t)((dn / tn) * m1);
        tn = dn; fn[i] = exp(-.5 * dn * dn); wn[i] = dn / m1;
    }
    q = ve / exp(-de);
    ke[0] = (uint32_t)((de / q) * m2); ke[1] = 0;
    we[0] = q / m2; we[255] = de / m2;
    fe[0] = 1.; fe[255] = exp(-de);
    for (i = 254; i >= 1; i--) {
        de = -log(ve / de + exp(-de));
        ke[i + 1] = (uint32_t)((de / te) * m2);
        te = de; fe[i] = exp(-de); we[i] = de / m2;
    }
}
static double nfix(int64_t hz, int iz) {
    const double r = 3.442619855899, rinv = 0.29047645161474317;
    double x, y;
    for (;;) {
        x = (double)hz * wn[iz];
        if (iz == 0) {
            do { x = -log(uni()) * rinv; y = -log(uni()); } while (y + y < x * x);
            return (hz > 0) ? r + x : -r - x;
        }
        if (fn[iz] + uni() * (fn[iz - 1] - fn[iz]) < exp(-.5 * x * x)) return x;
        uint64_t u = next_u64(); iz = (int)(u & 127); hz = (int32_t)(u >> 32);
        if ((uint64_t)(hz < 0 ? -hz : hz) < kn[iz]) return (double)hz * wn[iz];
    }
}
static inline double rnor(void) {
    uint64_t u = next_u64(); int iz = (int)(u & 127); int64_t hz = (int32_t)(u >> 32);
    if ((uint64_t)(hz < 0 ? -hz : hz) < kn[iz]) return (double)hz * wn[iz];
    return nfix(hz, iz);
}
static double efix(uint32_t jz, int iz) {
    double x;
    for (;;) {
        if (iz == 0) return 7.697117470131487 - log(uni());
        x = (double)jz * we[iz];
        if (fe[iz] + uni() * (fe[iz - 1] - fe[iz]) < exp(-x)) return x;
        uint64_t u = next_u64(); iz = (int)(u & 255); jz = (uint32_t)(u >> 32);
        if (jz < ke[iz]) return (double)jz * we[iz];
    }
}
static inline double rexp(void) {
    uint64_t u = next_u64(); int iz = (int)(u & 255); uint32_t jz = (uint32_t)(u >> 32);
    if (jz < ke[iz]) return (double)jz * we[iz];
    return efix(jz, iz);
}

/* ---------------- models ---------------- */
enum {
    M_EXP, M_GAUSS, M_PEXP, M_UNIF, M_PEXPU, M_BERN, M_WEIB, M_LOGN,
    M_PARETO, M_GAMMA, M_HYP,
    M_SECB,        /* secb<k>: w.p. p_* = 0.70548522 draw 1 - eps*V, else draw 1 - W^k */
    M_POWTOP,      /* powtop<k>: 1 - U^k (strictly log-convex on (0,1), zero atom at 1) */
    M_BIMOD_RARE,  /* bimod_rare: U[0,1] + 10 * Ber(0.02) */
    M_BIMOD_SYM,   /* bimod_sym: 0.2 * U[0,1] + 0.8 * Ber(0.5) */
    M_POIS,        /* pois<lam>: Poisson(lam) */
    M_PTAIL        /* ptail<a>: Exp(1) below u = ln 50, else u * (0.02/(1-U))^(1/a) */
};

static int model;
static double eps, bern_p, par_a, pois_L;
static const double P_CRIT_NUM = 0.70548522;

static inline double rgamma_ge1(double k) {
    double d = k - 1.0 / 3.0, c = 1.0 / sqrt(9.0 * d);
    for (;;) {
        double x = rnor(), v = 1.0 + c * x;
        if (v <= 0) continue;
        v = v * v * v;
        double u = uni();
        if (u < 1.0 - 0.0331 * x * x * x * x) return d * v;
        if (log(u) < 0.5 * x * x + d * (1.0 - v + log(v))) return d * v;
    }
}
static inline double rgamma(double k) {
    if (k >= 1) return rgamma_ge1(k);
    double u; do u = uni(); while (u <= 0);
    return rgamma_ge1(k + 1.0) * pow(u, 1.0 / k);
}
static inline double rpois_knuth(void) {
    double p = 1.0;
    int k = 0;
    do { k++; p *= uni(); } while (p > pois_L);
    return (double)(k - 1);
}
static inline double draw(void) {
    switch (model) {
    case M_EXP:   return rexp();
    case M_GAUSS: return rnor();
    case M_PEXP:  return rexp() + eps * rnor();
    case M_UNIF:  return uni();
    case M_BERN:  return (uni() < bern_p ? 1.0 : 0.0) + eps * uni();
    case M_WEIB:  return pow(rexp(), par_a);
    case M_LOGN:  return exp(eps * rnor());
    case M_PARETO: return pow(uni(), par_a);
    case M_GAMMA: return rgamma(par_a);
    case M_HYP:   return rexp() * (uni() < 0.5 ? 1.0 - par_a : 1.0 + par_a);
    case M_SECB: {
        double u = uni();
        if (u < P_CRIT_NUM) return 1.0 - eps * uni();
        double w = (u - P_CRIT_NUM) / (1.0 - P_CRIT_NUM);
        return 1.0 - pow(w, par_a);
    }
    case M_POWTOP: return 1.0 - pow(uni(), par_a);
    case M_BIMOD_RARE: return uni() + (uni() < 0.02 ? 10.0 : 0.0);
    case M_BIMOD_SYM:  return 0.2 * uni() + (uni() < 0.5 ? 0.8 : 0.0);
    case M_POIS:  return rpois_knuth();
    case M_PTAIL: {
        double u = uni();
        return u < 0.98 ? -log1p(-u) : log(50.0) * pow(0.02 / (1.0 - u), 1.0 / par_a);
    }
    default: return rexp() + eps * (2. * uni() - 1.);
    }
}
#endif
