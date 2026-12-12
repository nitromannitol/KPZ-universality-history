# Thin intervals for a pair of upper profiles in a common slab

Use the uniform model, direction, slopes and layers from [the one-target proof](basin.md). The estimates here are author claims. Use two independent copies of the weights on layers at or above zero, and a common i.i.d. slab on the layers below, independent of both copies. Write $h_i(s),\tilde h_i(s)$ for the two heights at $v_{s,i}=(i,-s-i)$, normalized at the origin. Put
$$
 z_i(s)=h_i(s)-\tilde h_i(s),\qquad
 U_s(m,n)=\big[(z_{-m}(s)-z_0(s))(z_0(s)-z_n(s))\big]^-
$$
where $x^-=\max(0,-x)$. Use the defect of the same realization of the two profiles in both factors. The law of the increments of $z(s)$ is stationary in $i$ but depends on the common depth $s$.

**Theorem 1.** For integers $k\ge1$ and $T\ge2$,
$$
 \sum_{s=1}^T\mathbb E\max_{1\le m,n\le k} U_s(m,n)
 \le C k^3(k+\log(2T))\,k\,\log^{17}(2T). \tag{TF1}
$$
The same sum with the maximum of the *smaller* absolute factor on the event of a negative product, in place of the maximum of $U_s$, is bounded by
$$
 C k^3(k+\log(2T))\log^{13}(2T). \tag{TF2}
$$
If $v_A(l)=\operatorname{Var}(h_l(0)-h_0(0))\le C_0 l^\beta$ for some $1<\beta<2$ and all positive integers $l$, then for fixed $k$ even the sum on the left of (TF1) over $s\ge1$ is finite.

In particular, apply the law of total covariance on retaining the first $s$ layers of a *single* stationary field seen upwards from its observation layer. For adjacent antidiagonal sums $F,G$ of sizes $m,n\le k$ this gives, denoting those layers by $\mathcal H_s$,
$$
 \sum_{s=1}^T
 \big[\operatorname{Cov}(F,G)
   -\operatorname{Cov}(\mathbb E[F\mid\mathcal H_s],
                        \mathbb E[G\mid\mathcal H_s])\big]^-
 \le \tfrac12 C k^4(k+\log(2T))\log^{17}(2T). \tag{TF3}
$$
Indeed the difference is $\tfrac12 \mathbb E[(z_{-m}-z_0)(z_0-z_n)]$ at depth $s$ by drawing two conditionally independent copies. This result controls only the negative part of the conditional error. Its length exponent does not give (AD1).

## Proof

**Step 1. Color intervals.** For a real $b$ use the combined height
$$
 H_i^b(s)=\max\{h_i(s),\tilde h_i(s)+b\}.
$$
It satisfies the same maximum recursion in the common slab, with boundary at zero given by this maximum. Color the interval sites at every layer by whether the first or second term wins. For almost every $b$ the optimizer and color are unique at all sites almost surely. Indeed at any fixed pair of upper profiles there are only countably many excluded values for equality of the two heights over the countably many sites and layers. Ties between two paths having the same color are absent in their individual profiles. Use all statements below under the product of Lebesgue measure in $b$ and the probability law.

At a given base layer $s_0\ge0$ consider a maximal nonempty interval $I$ of the first color, so $z_i(s_0)>b$ there. Its descendants at later layers are the starting sites of combined optimal paths whose entrance to the base layer is in $I$. These sites form an interval by order of the paths, and are of the first color. An empty interval has no descendants. For finite width, the width changes by at most one at a step since each site chooses itself or its immediate right neighbor. For example all sites with both successors inside remain inside, and all with both outside and on the same side remain outside. An infinite interval stays infinite. Intervals that come together are tracked separately by their assigned entrance intervals, even if the colors agree.

The maximum thickness at site zero of the first color at layer $s$ means the Lebesgue measure of the levels $b$ for which this site has the first color but some site in $[-k,-1]$ and some site in $[1,k]$ have the second. It equals
$$
 \left(z_0(s)-\max\left(\min_{-k\le i<0}z_i(s),
                    \min_{0<i\le k}z_i(s)\right)\right)^+.
$$
For every such level the descendant interval containing zero has width at most $K=2k-1$. The assertion for reversed colors is identical after interchanging the profiles and negating $b$. The sum of the two thicknesses bounds the maximum in (TF2).

Anchor a base interval at its first index zero. Integrate over $b$ and the profiles, taking zero mass when there is no such finite interval. For either prescribed color this measure has total mass at most
$$
 V_{s_0}=\mathbb E|z_0(s_0)-z_{-1}(s_0)|\le C. \tag{TF4}
$$
Indeed a color change at the left endpoint requires $b$ between those two values. Denote the measure by $\mathcal M$. If we restrict to base widths at most $K+T$, this does not affect any narrow-descendant counts through time $s_0+T$. Translation by an integer along the layers changes the anchoring of the two heights and thus shifts $b$ by an additive random constant. It preserves Lebesgue measure for every sample, and preserves the distribution of the translated, reanchored profiles and the common slab. Consequently for $s_0< s\le s_0+T$ the expected thickness of the first color at zero is bounded by
$$
 \int N_s\mathbf1_{\{1\le N_s\le K\}}\,d\mathcal M
 \le K\mathcal M(1\le N_s\le K), \tag{TF5}
$$
where $N_s$ is the descendant width of the anchored base interval. To verify the translation count explicitly, sum over the first index $l$ at the base of the interval supplying site zero. Translating that index to zero changes the counted site to $-l$. The sum over $l$ thus counts at most all the sites of this descendant interval. This also proves the bound with the restriction on the base width. The analogous statement with the other color uses its own measure.

**Step 2. Occupation bound.** For $T$ a large power of two, $K\le 2T$, and either color,
$$
 \sum_{s=s_0+1}^{s_0+T}\mathcal M(1\le N_s\le K)
 \le C K^2(K+\log(2T))\log^{12}(2T)\, V_{s_0}+O(T^{-6}). \tag{TF6}
$$
We give details of the adaptation of [(B9)–(B12)](basin.md) and [the growing-width proof](growing.md) because the starting interval, terminal heights and measure in this test have changed.

Conditionally on the two histories through $s_0$ and on $b$, the further weights below $s_0$ remain independent uniform. The anchored interval and the restriction of the measure in (TF4) are determined at that time. All its descendants through the next $T$ layers lie in $[-T,K+T]$. Take $L=\lceil C_1\log(2T)\rceil$, $R=C_2 K\log^4(2T)$ with sufficiently large numerical constants. For $i$ in the descendant interval use the gap
$$
 X_{s,i}=H_i^b(s)-H_{i-K}^b(s)+aK,\qquad a=f'(t).
$$
Use exactly the clipped maximum $F_s$ in (B4) with these gaps and the current descendant interval. The score inequality (B7) applies to the uniform weights within the descendant intervals for every later test of this form. In fact a path through a scored site ends in the specified base interval, and increasing its reward can only enlarge later descendant intervals. While their width stays at most $K$, each reference $i-K$ of an old center inside remains outside, so that its height does not change. The same reasoning gives the derivative (B5) inside a nonempty narrow interval whenever the gaps are strictly inside the clipping range. The maximizing gap has a single winning center almost surely by the fresh independent weights at the centers. These facts do not require the base interval to be a singleton.

Apart from a set of $\mathcal M$-measure at most $T^{-30}$ all such gaps satisfy $|X_{s,i}|<R/2$. Indeed the gap is between the two corresponding centered gaps of $h,\tilde h$ regardless of $b$. Each of these is a sum of $2K$ signed unit increments and a centering term. The two fields separately have the stationary Busemann law. By [01, (M1)](../../results/01-moments/proof.md), a union bound over the $O(T^3)$ increments gives a probability as small as $T^{-70}$ for the bad event by the choice of $C_2$. Its $\mathcal M$-measure is bounded by that probability's square root times the bounded second norm of the length of the admissible $b$ interval in (TF4). Also except for $\mathcal M$-measure $T^{-30}$ every up-right segment of $L$ consecutive weights in the indicated box at times $s_0+1,\ldots,s_0+T$ has at least $L/2$ weights in $[1/128,127/128]$. This follows by the path count in [the growing-width proof](growing.md) and the conditional product law below the base.

For clarity write $J_0=\{s_0+1,\ldots,s_0+T\}$ and $M_J$ for the number of narrow visits in a dyadic subinterval $J$. Use $E_J,D_J,L_J$ of (B9), with parent restricted to $J_0$. The identities and bounds of (B9) still hold pathwise by the live prefix property. For $24L\le m\le |J|$ take $G$ equal to the maximum of $L_J$ and the average of the $m$ smallest values $F_s$ in $J$. Score disjoint $L$-layer windows starting at narrow visits of ranks $\lceil m/8\rceil$ to $\lfloor m/4\rfloor$, while fewer than $d'=\lfloor m/4\rfloor-\lceil m/8\rceil+1$ layers have been scored. Stop at the end of $J$ if necessary. The score $Z$ sums $2w-1$ over sites of the descendant interval in the scored layers. The coefficients are predictable. There are at most $m(K+L)$ scored sites since widths increase by at most one per layer. The exponential moment estimate in (B10) conditionally on the base and $b$ gives $|Z|\le C\sqrt{m(K+L)\log(2T)}$ except for $\mathcal M$-measure $T^{-30}$.

On $E_J\cap\{M_J\ge m\}$ apart from the two bad sets for gaps and paths, at least $m/2$ of the selected smallest values are narrow visits after all the scored windows. The windows are untruncated and have total length at least $d'$. The proof is the visit-rank count in [the growing-width proof](growing.md). For every one of those later visits the maximizing path in (B5) passes through the scored descendant interval at every scored layer. The good path estimate supplies a weighted derivative at least $cm/R$ for each such visit. The other derivatives of $G$ along the scored coordinates are nonnegative. Integrating (B7) under $\mathcal M$ and using the conditional mean zero of $Z$ to subtract the indicator of life at the start of $J$ gives
$$
 \mathcal M(E_J,M_J\ge m)
 \le C R\sqrt{\frac{(K+L)\log(2T)}m}
        \mathcal M(D_J,M_J\ge\lceil m/8\rceil)+O(T^{-20}).
$$
Here the subtracted test vanishes off $D_J$ and the score is zero before reaching the first required rank. The deterministic bound $|Z|\le m(K+L)$ controls the exceptional set. Summing as in (B12), take $m_0=\lceil C_3 R^2 (K+L)\log^3(2T)\rceil$. The part below $m_0$ costs at most $m_0(1+\log_2 T)\mathcal M(N_{s_0+1}>0)$. For the other part, after summing over the dyadic intervals, the coefficient of $\int M_{J_0}d\mathcal M$ is at most
$$
 8 C R \sqrt{(K+L)\log(2T)/m_0}\,(1+\log_2 T),
$$
which is at most $1/2$ for $C_3$ sufficiently large. The errors sum to $O(T^{-18})$. This proves (TF6).

**Step 3. Summation.** Multiplying (TF6) by $K$ in (TF5) and adding the two colors proves (TF2) with $s_0=0$, and even with one less logarithm. On the event that all the $O(k+1)$ unit increments in the two observations at time $s$ have magnitude at most $C\log^4(2T)$, each absolute factor in $U_s$ is at most $C k\log^4(2T)$. The exceptional probability can be taken below $T^{-30}$ uniformly for $k\le T$ by (M1), and the maximal product has second norm $O(k^2)$ by the fourth moments and the triangle inequality. This proves (TF1), with one spare logarithm. The proof works more generally on a shifted interval of $T$ times after $s_0$, with the right sides multiplied by $V_{s_0}$ apart from $O(T^{-3})$. Rounding $T$ up for the estimates with $s_0=0$ only changes constants. If $k>T$, the elementary bounds $O(T k^2)$ and $O(T k)$ for the two sums suffice.

For the conditional assertion, the antidiagonal version of [07, (O5)](../../results/07-variation/proof.md) gives $V_s\le C p_s^{1-\beta/2}$, where $p_s$ is the one-field antidiagonal survival probability. To see it directly, couple the two terminal rows by independent copies. For the total variation on $M$ neighboring lower gaps, the alternating-extrema proof of (O7) applies since ordered paths to opposite-ordered antidiagonal endpoints intersect. The ordered upper indices belong to the union of the two individual entrance sets, giving expected list length at most $2+2Mp_s$. They lie in an interval of length at most $M+s$. In the difference of the two upper profiles the second norm of any increment of length $l$ is at most $C l^{\beta/2}$. The maximal second norm on a deterministic interval of length $l$ is bounded by the same expression, by the dyadic prefix decomposition and $\beta>1$. Group selected gaps of lengths in $[l,2l)$ into grid cells of size $l$ according to their left endpoints. At most one selected gap starts per cell and all such gaps fit in the cell enlarged to length $3l$. By Cauchy–Schwarz the mean sum of their absolute increments divided by $M$ is at most $C l^{\beta/2}\sqrt{((M+s)/l+2)(2+2 M p_s)}/M$, and also bounded by the same expression with the second counting factor replaced by the first. Taking $M\to\infty$ then summing formally could lose a term at large $l$. To avoid that issue take $M>s$ and use $l\le M+s$, giving the uniform summable bound
$$
 C l^{\beta/2}\min\left(l^{-1},\sqrt{(p_s+1/M)/l}\right)
$$
over dyadic $l$. Its sum is at most $C(p_s+1/M)^{1-\beta/2}$ since $1<\beta<2$. Letting $M\to\infty$ proves the stated bound on $V_s$. Since $p_s=o(s^{-1/3})$ by (B1), the shifted estimate on dyadic time intervals is summable for each fixed $k$. This finishes the proof.
