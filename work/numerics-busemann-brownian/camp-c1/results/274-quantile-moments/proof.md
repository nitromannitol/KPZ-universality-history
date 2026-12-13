# A spatial moment bound linear in a quantile scale

Fix the real weight law of [272](../272-one-quantile/proof.md), any compact range for the labels and an exponent
$$
                       \frac{r}{2(r-2)}<\beta<1.
$$
In particular one can take $\beta=5/6$. Let $A$ satisfy (VQ1) of [273](../273-variable-quantile/proof.md). Thus $A(w)\ge\sqrt w$ and $h(w)=A(w)/w$ decreases at powers between $1-\beta$ and $1/2$. Choose sufficiently small fixed $\epsilon>0$ as in that result.

**Theorem.** There are $p>2$, $C<\infty$ and $P<\infty$ such that if
$$
              \mathbb P(M_k^a>A(k))\le\epsilon
                        \quad(a\in I^+,\ k\ge1),              \tag{QM1}
$$
where $I^+$ denotes an enlargement by $10\sigma$ on both sides of an interval $I$, $0<\sigma\le1$, with $I^+$ in the compact range, then
$$
          \|Z_k^d\|_p\le C A(k)+C\sigma^{-P}\sqrt k
                                   \quad(d\in I,\ k\ge1).      \tag{QM2}
$$
Here $Z_j^d=H_j^d(0)-H_0^d(0)-dj$, $M_k^d=\max_{|j|\le k} Z_j^d$ in the arriving coordinates of [117](../117-limits/proof.md). All constants are uniform over $A,I,\sigma$. In particular the size of the enlargement does not enter the coefficient of $A(k)$.

## 1. Two separated inputs in variable units

We first give the version of [271](../271-separated-inputs/proof.md) needed below. Fix an integer $L\ge4$. With constants $K,C_*,p_*>0$ depending on $L$ in addition to the fixed data, let $k$ be sufficiently large, $h(k)\le s\le1$ and $[a-4s,a+4s]\subset I^+$. Set
$$
                  m_*=m(a,s),\qquad T=\lceil K k/m_*\rceil .
$$
If $T m(a,h(k))\le k$, then with probability at least $p_*$ two paths to a prescribed output over these $T$ steps have starting stations separated by at least $L k$, both with $R_a\ge-C_* s k$.

Here are details to check the uniformity. Reverse time and station and set $U=sk\ge A(k)$ and $x=(i-v(a)t)/k$ as in 271. The second line of (VQ4) with $w=k$ and slope radius $h(k)$ gives bounded $p_0$-moments of the positive supremum from translated unit windows in units of $U$, for any fixed $1<p_0<2/\beta-1$. The fixed extensions in 273 §1 cost at most $H A(k)$ and $H$ transverse units. To prove (SI3) use the same larger side of the variation, $D=T|v(a)-v(e)|$, $D_0\ge Kk/2$ at distance $s$. Select on the next band a center $e$ and radius $\rho$ by [265, (OB3)](../265-one-sided-origins/proof.md) with exponent $1/(1-\beta)$. For small fixed $\delta>0$ this gives
$$
             T m(e,\rho)\le\delta D,\qquad
                  \rho\ge c_\beta\delta s(D_0/D)^{1-\beta}.
$$
Take $w'=\delta D$. Choose $K$ large enough to have $w'\ge k$ and
$$
     h(w')\le h(k)(k/w')^{1-\beta}
        \le s (k/(\delta D))^{1-\beta}\le\rho .
$$
The last inequality follows by increasing $K$ in terms of $\beta,\delta$. Apply (VQ4)–(VQ5) with $w'$ and slope radius $h(w')$ at $e$, since $T m(e,h(w'))\le w'$ and the band of radius $2h(w')$ is allowed. With probability at least $3/4$ a best affine path from the prescribed start has displacement error at most $C_1 w'$ about $Tv(e)$ and $R_e\ge-C_1 A(w')$. We have $A(w')\le s w'$. Choose $\delta$ small enough that $C_1\delta\le1/4$ before taking $K$ large. This proves (SI3) with the same constants $K/4$ and 10 as there by the convex plane comparison.

For the rest of 271 use the exact sequence of windows with integer $Jk$ shifts. In bounding $\mathbb E Y_0^\sigma$ there, replace Cauchy–Schwarz by Hölder with $p_0>1$. For the estimates of $V_l^\sigma$ use the convergent sum $C\sum_{l\ge l_0}(Jl)^{-p_0}$. Here the superscripts in 271 indicate signs. Thus the fixed positive probability for a cheap crossing is uniform. The two searches use the extensions just stated and the exchange uses the unconditional positive bound of (VQ4) on a fixed number of windows. With the translated crossing and the central path positively associated as in 271 §3 this proves the assertion, with the new constants.

## 2. A spatial tail estimate

Fix
$$
                           2<q<\gamma<2/\beta .
$$
Uniformly for $d\in I$, $k$ sufficiently large and $z=u/A(k)\ge z_L$ with $u\le\sigma k$, we claim
$$
     \mathbb P(Z_k^d>u)\le C_L z^{-q}
                +\mathbb P\{\exists j\ge L k:\ Z_j^d>u j/(16k)\}.
                                                               \tag{QM3}
$$
Use the stopped event (OQ3) in 272 §1, with the same error allowances and separation $Lk$. Its deterministic implications and input independence are unchanged. Choose
$$
  a=d+u/(8k),\quad s=\lambda u/k,\quad h=h(k),\quad
        m_0=m(a,h),\quad m_*=m(a,s),\quad
        n=\lceil 5 p_*^{-1}\log z\rceil ,
$$
with $\lambda\le1/100$ positive, $C_*\lambda\le1/16$. For $z_L$ sufficiently large $s\ge4h$. These constants are chosen in the order of 272 and are independent of $A,I,\sigma$.

If $m_*\ge (K+1)n m_0$, take the same trials as in 272 §2.1 using §1 above. Then $nT m_0\le k$. Stop at the first success, or after $n$ trials with failure probability at most $z^{-5}$. To prove (OQ3) it suffices to have the best score to zero bounded below by $-u/16$ and every score to $k$ bounded above by $u/8$ at each duration up to $nT$, using slope $a$. Indeed concatenate the two paths on the successful slab with the chosen optimal suffix.

If $m_*<(K+1)n m_0$, use the single duration $\tau=\lceil 2L k/m_0\rceil$ of 272 §2.2. Set $b_\pm=a\pm h$ and $f_\pm=a\pm s/2$. It suffices to have the best scores in both signs at outputs zero and $k$ at these four slopes within
$$
                  E=\min(u/16,Lks/32)
$$
of zero. Indeed the affine secants at the two intermediate slopes bound each location error by $2 E/(s/2-h)\le Lk/4$ relative to the two centers at distance $\tau m_0\ge2Lk$.

We verify **both** sets of score tests with the required probability. Let $t_*$ be the full duration $nT$ or $\tau$ as applicable. Then
$$
                t_* m_*\le w'=(2L+1)(K+1)n k
$$
in both cases, using the definition of $T$ in the first case and the ratio bound in the second. Put
$$
                   s'=E/w',\qquad Z'=s'/h(w')=E/A(w').
$$
We may use the displayed $E$ also in the first case. We have $s'\le s/4$, and $Z'\ge c_L z n^{-\beta}$ by (VQ1), so $s'\ge h(w')$ for all $z\ge z_L$ with a uniform choice of $z_L$. For each tested label $g$, $|g-a|\le s/2$ and $t_* m(g,s')\le w'$. The slope margins of (VQ3) lie in $I^+$. Apply the **third** line of (VQ4) and (VQ5) at $w',s'$ with transverse origin through the corresponding fixed output. All the score errors outside $[-E,E]$ together have probability at most
$$
              C_L' (Z')^{-\gamma}\le C_L'' z^{-q}.
$$
Indeed $r>5>\gamma$ and the logarithmic power from $n$ is absorbed by $\gamma-q>0$. The bound is simultaneous over the free-start durations with that endpoint. Use the stopped event as in 272, bounding its failure via the unconditional estimates without using weights beyond the stop in the witness. This proves (QM3).

## 3. Integration and localization in the label

Choose $p>2$ smaller than $q$ and the exponent $p_1$ of [158](../158-stationary-power/proof.md) at $\beta$, sufficiently close to two for (TC1) of [269](../269-tight-criterion/proof.md). With $\epsilon_1>0$ as there,
$$
          \mathbb E[|Z_k^d|^p\mathbf1_{\{|Z_k^d|>\sigma k\}}]
                           \le C\sigma^{-p/(2\epsilon_1)} k^{p/2}.
$$
For $k\ge\sigma^{-1/\epsilon_1}$ use (TC1) directly and otherwise use $\|Z_k^d\|_p\le C k$ from 117.

For $R\ge1$ replace $A$ by $A_R(w)=\max(A(w),w^\beta/R)$. This still satisfies (VQ1) since the maximum preserves both ratio bounds. It satisfies (QM1), hence (QM3) in these units with unchanged constants. Define
$$
                D_R=\sup_{d\in I\cup(-I),\ k\ge1}
                              \|Z_k^d\|_p/A_R(k)<\infty ,
$$
finite by 158. Reflection exchanges the two displacement signs and preserves the maximum in (QM1). We use the reflected enlargement whenever working on $-I$. From the scale ratios and $p>2$, dyadic subdivision bounds $\|\max_{1\le j\le k}|Z_j^d|\|_p$ by $C_p D_R A_R(k)$, with a fixed rounding cost. On $j\ge L k$ split into intervals with endpoints doubling each time and use the upper growth exponent $\beta$. Thus
$$
        \left\|\sup_{j\ge L k} 16 k |Z_j^d|/j\right\|_p
                            \le C_{p,\beta}D_R A_R(k)L^{\beta-1}.
$$
As in 272 §3 integration of both tails in (QM3) against $p u^{p-1}\,du$ now gives
$$
         \|Z_k^d\|_p\le C_L A_R(k)+C\sigma^{-P}\sqrt k
                         +C_{p,\beta}' D_R A_R(k)L^{\beta-1},
                     \qquad P=1/(2\epsilon_1).
$$
The small lengths are absorbed by a fixed constant, thresholds below $z_L A_R(k)$ by the first term and above $\sigma k$ by the second even if these ranges overlap. To retain the additive localization term in (QM2), instead of absorbing with this $D_R$ apply the same proof throughout with the enlarged scale
$$
                        \widehat A_R(w)=\max(A_R(w),\sigma^{-P}\sqrt w)
$$
and its own finite ratio supremum. It satisfies (VQ1) and (QM1) as well. The term $C\sigma^{-P}\sqrt k$ is now bounded by $C\widehat A_R(k)$. Divide by $\widehat A_R(k)$ and take the supremum. Choosing $L$ sufficiently large in terms of $p,\beta$ alone allows absorption with factor at most $1/2$. This yields $\|Z_k^d\|_p\le C\widehat A_R(k)$ uniformly. Let $R$ tend to infinity. This proves (QM2). $\square$
