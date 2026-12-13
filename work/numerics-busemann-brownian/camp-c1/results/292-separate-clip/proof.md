# Different costs for clipping the two tails

Take the original laws of [117](../117-limits/proof.md), with some absolute moment of order $r>5$ and the top mass condition. Suppose also that for some $q\ge r$,
$$
             \mathbb P(\omega>u)\le C_q u^{-q}\qquad(u\ge1).
                                                               \tag{AC1}
$$
No assumption on a lower tail of order $q$ is made.

**Theorem.** The statements (WR1) and (WR2) of [287](../287-stationary-width-rates/proof.md) hold with $q$ in place of $r$ in the rates, i.e. with
$$
 \beta=\max(1/2,2/(q-2)),\qquad \sigma=(1-\beta)/(2\beta)
$$
and the respective corrections $(\log x)^B$, $\exp(B\sqrt{\log x\log\log x})$ and $\exp(B(\log\log x)^2)$ for $q<6,\ q=6,\ q>6$. Thus for a bounded upper support, or a positive tail with exponent strictly above six, one gets
$$
    \left\|\max_{|j|\le k}|Z_j^d|\right\|_p+\sqrt{k q_k^d}
       \le C\sqrt k\,\exp(B(\log\log k)^2)                  \tag{AC2}
$$
locally in $d$ for some $p>2$ and all sufficiently large $k$. Here $q_k^d$ continues to denote the area in 117. The local Hölder orders of $f'$ then include all those strictly below $1/2$ even with only the original lower-tail moment.

## 1. The price of raising low sites

For a deterministic finite collection of paths with at most $t$ distinct charged sites each, no repeats, and arbitrary fixed offsets, maximize score plus offset. Write $\widehat V$ for the value with weights clipped to $[-U,U]$, and $V^+$ with only upper clipping to $U$, $U\ge1$. Then
$$
  0\le\widehat V-V^+,\qquad
  \mathbb P(\widehat V\ne V^+)\le t\mathbb P(\omega<-U),\qquad
  \mathbb E(\widehat V-V^+)\le t\,\mathbb E(-U-\omega)^+ .   \tag{AC3}
$$
Indeed choose one clipped maximizing path by fixed priority. At each site, given all others, the indicator of use by this path is nondecreasing in the original weight there. The product expectation of this indicator with either lower-tail test is bounded by the product of the expectations, by multiplying differences in two independent copies. Summing uses expected path length at most $t$. Without a lower alteration on the chosen path the two maxima agree. In general their difference is bounded by the sum of the removed deficits on this path, proving (AC3). If the random choice of tests and offsets is independent of the array, condition on it first. This proof allows signed offsets and also paths of zero length.

## 2. A version of the clipped score comparison

Use (CA1)–(CA3) of [282](../282-clipped-scores/proof.md). One can replace the probability requirement in (CA1) by
$$
              L t w\,\mathbb P(\omega>U)
                     +t\,\mathbb P(\omega<-U)\le c_1             \tag{AC4}
$$
with a sufficiently small constant. Then (CA2) holds with the same stretched exponential estimates proved there. The last term in (CA3) can be replaced by a constant times the left side of (AC4).

Indeed for the initial upper quantile in 282 §1, take the family of pieces staying in the indicated box with the deterministic plane and absolute displacement penalty as offset. Multiply by $A(w)$ to return to raw units. Each has length at most $t$. The upper clip cannot increase scores, and the second test of (AC3) bounds the loss of the upper quantile for the entire clipped maximum by $t\mathbb P(\omega<-U)$. All subsequent disjoint upper tests work as in that section by bounded increments and independence. In particular this step needs no upper-tail volume condition.

For the initial lower quantile in §2 of 282, the original winners for every duration to the same final station are in the fixed box there with probability at least $7/8$. When no upper clip occurs in this box their scores cannot be diminished by the remaining clipping. This costs $O(tw\mathbb P(\omega>U))$. The stopping and extension argument then gives the same lower bound in (CA2). For (CA3), on localization of both original and clipped winners to the box of radius $L$, an upper alteration there costs at most $C Ltw\mathbb P(\omega>U)$. A lower alteration on the chosen clipped winner over all starts costs at most $t\mathbb P(\omega<-U)$ by the same increasing use test as in (AC3). Excluding these two events, the original winner still provides at least its old score in the clipped environment, and the chosen clipped winner has the same score in the original one. This proves the comparison.

## 3. Checking both tests at the two widths

Use the proof of [286](../286-logarithmic-width/proof.md) with the first exponent of the volume comparison in (LW1) changed from $r$ to $q$ in the sense
$$
                   k^2 A(k)^2\ell^{110}\le A(n)^q,\qquad
                    \ell=\log k .
$$
Keep $k^{99/100}\le n\le k$, $\bar\beta=5/6$. At $U=A(n)$ and $L=\ell^{24}$ in all tests (LW4), the upper-tail part of (AC4) is at most $C\ell^{-9}$ as in 286. Uniformly the lower-tail part is at most
$$
 C k A(k)^2\ell^{56} A(n)^{-r}
  \le C\ell^{56} k^{1+r\bar\beta/100} A(k)^{2-r}
  \le C\ell^{56} k^{2-r/2+r\bar\beta/100}=o(1).
$$
Here $A(n)\ge A(k)(n/k)^{\bar\beta}$, $A(k)\ge\sqrt k$ and the exponent is strictly negative already at $r=5$. Thus the amplified bounds for the clipped comparisons and the $o(1)$ for returning the two prescribed outputs to the ordinary law both hold. This last return is only used at a fixed number of tests. Sections 2–3 of 286 use no further tail assumption beyond the original one. In particular the squared spatial estimate uses the clipped chain throughout, with the same deterministic bound on the exceptional contribution, and the final localization of stationary input uses the original quantiles.

This proves (LW2) with the stated change. Now the sufficient condition (WR3) is valid with $q$ in the first inequality there. For clarity, (VQ1) for the envelope in the absorption argument of 287, and the lower ratio bound for $A(n)$ above, turn
$$
                k^2\ell^{110}(k/n)^{q\bar\beta}\le F(k)^{q-2}
$$
into the changed width test for every $A\ge F$ used there. The second inequality of (WR3) is unchanged, so the absorption using [275](../275-one-tail/proof.md) and the initial stationary power at $\bar\beta$ uses only $r>5$. The choices of $n$ and the inversion of [287 §§2–3](../287-stationary-width-rates/proof.md) now use $q$ in the deterministic rate conditions. This proves the theorem. $\square$

The use indicator in (AC3) has the same monotonicity for an **upper** alteration. This gives the reverse covariance sign for its product with a positive upper-tail test. The estimate by path length here makes no such claim on the positive side.
