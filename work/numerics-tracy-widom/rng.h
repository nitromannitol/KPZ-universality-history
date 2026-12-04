/* xoshiro256** seeded by splitmix64; Exp(1) via -log(1-U), U uniform on [0,1). */
#include <stdint.h>
#include <math.h>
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
static inline double exp_rv(void) {
    double u = (double)(next_u64() >> 11) * 0x1.0p-53; /* [0,1) */
    return -log1p(-u);                                   /* Exp(1) */
}
