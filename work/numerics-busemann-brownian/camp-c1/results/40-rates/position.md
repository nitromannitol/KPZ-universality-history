# A quantitative bound for the position from either side

Write $n=W(s)$ and let $X_s$ be the upstream index of the sweep ancestor of the terminal $D_0$ from age $s$ as in (AV11). Let $\mathcal G$ be either the history at the split, or the intervening clock word alone. For $x\ge1$ write
$$
 \mathcal R_c(x)=\exp(-c\sqrt{\log x}) .
$$

**Theorem 2.** For $s\ge1$ and $0\le d\le n-1$,
$$
 E\sup_{k\in\mathbb Z} P\{|X_s-k|\le d\mid\mathcal G\}
       \le C\mathcal R_c(n/(1+d)).
 \tag{RA5}
$$

**Proof.** Put $M=\lfloor\frac14\log_2(n/(1+d))\rfloor$ and consider large $M$. Use the notation $d_j$ of [Lemma 1](excursions.md). Then $n\ge 2^{4M}$ and $d\le n2^{-4M}$. Let $K=2^{M/32}$. Use the two tilted labels $p\pm K/\sqrt n$. For either label with parameters $\widetilde v,\widetilde n=W(s;p\pm K/\sqrt n)$ the comparison of [WO5](../39-words/cost.md) gives, for a fixed $\beta\in(0,1]$,
$$
 |\widetilde v-v|s\ge c K^\beta \max(n,\widetilde n).
 \tag{RA6}
$$
Indeed use (SG11) and the power comparison at $p$ and, if $\widetilde n\ge n$, at the new label also, comparing the common half-interval as for (AV10). Here the perturbation tends uniformly to zero and the labels stay on the compact interval. Also $|\widetilde\lambda-\lambda|\le CK/\sqrt n$.

Put $B=K^{\beta/2}$. The probability $|X_s-vs|>(B-1)n$ is at most $C e^{-cM}$ by (OR5). Thus as in (AV11) consider a $\mathcal G$-measurable $k$ within $Bn$ of $vs$ by taking measurable near-maximizers, allowing this error. On the enlarged window of radius $(B+2)n$ use the reversed stationary comparison with the plus tilt for the history case, the minus tilt for the word case. The window lies at positive indices for large $M$. To see this without a bound on the numerical power in (SG7), (RA6) gives $Bn/s\le C K^{-\beta/2}|\widetilde v-v|$. By the uniform (OR5) and (RA6), the failure probability of the required one-sided comparison (AV9) or (WO11) is at most $C e^{-c M}$. Indeed the single extreme stationary path misses its designated side only on a deviation at least $c K^\beta\widetilde n$. All the swapped-rate uses are as in [37](../37-avoidance/dual.md).

Write $Y$ for the comparison departure profile and $Z$ for the split profile in upstream indices. If $|X_s-k|\le d$ then for $i=X_s$,
$$
 Z_l+Y_l\ge Z_i+Y_i-1
$$
for $l>i$ in the window in the history case, and for $l<i$ there in the word case, by (AV12) or (WO11) and (AV8). In the first case take $l=k+d_j$ and use (RA1) for the increments of $Z$. In the second take $l=k-d_j$ and use (RA1) for the increments of $Y$, translated and reflected to be upstream. The deterministic center near $vs$ and the window of radius $Bn$ are covered by (RA1). The failure probability there is at most $C e^{-cM}$. Discard all indices $j<M/4$. This leaves a set $J$ of size at least $M/4$ on which the indicated normalized centered increments are at most $K_0$. For each of these distances,
$$
 |\lambda-\widetilde\lambda|\sqrt{d_j}
       \le C K 2^{-j/2}\le1
$$
for large $M$. Conditional on the given history in the first case, or on the word and added comparison data in the second, the other profile is independent. Apply (RA2) to its downstream increments with the now **fixed** list $J$ and origin $k$, using the constant $K_0+5$. Except with probability at most $C e^{-c\sqrt M}$ there is a tested $l$ with
$$
 Z_l+Y_l < Z_k+Y_k-4\sqrt{d_j}.
$$
The comparison event itself need not be conditioned on.

Finally the modulus of $Z+Y$ for distances at most $d$ in the window is at most $2^{-M/2}\sqrt n$ except with probability $C e^{-c M}$. Cover by intervals of length at most $3\lceil n2^{-4M}\rceil+3$ with $O((B+2)2^{4M})$ members. The centered maxima each have $q$-norm bounded by $C_q\sqrt{n2^{-4M}}$ for arbitrarily high $q$ by (ST1) and dyadic summation. The residual drift is at most $C K 2^{-4M}\sqrt n$. The claimed probability follows by a union bound. Since $d_M\ge n2^{-M}/2$ and $d<d_M$, the cited inequalities are incompatible when $|X_s-k|\le d$. The estimates were uniform over the choice of the center, hence prove (RA5). $\square$

