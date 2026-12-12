# Enlarging the prediction window by dyadic shifts

Use the ordering $Z_i$, past $\mathcal P_m$, centered sum $U_n$ and predictor norms $b_n(m)$ of [the finite observation note](../../results/information/finite.md). The process needed for the first lemma is only stationary, centered after subtracting its common mean, and square integrable. All powers for the observation length use ceilings. All predictor assumptions below are for dyadic lengths only.

**Lemma 1.** Let $p\geq1$ and $0\leq a<1/2$. Suppose there is $K<\infty$ such that $b_n(\lceil n^p\rceil)\leq K n^a$ for every dyadic $n$. Then for every
$$
 p\leq q< p/(2a)
$$
there exist $a_q<1/2$ and $K_q<\infty$ with $b_n(\lceil n^q\rceil)\leq K_q n^{a_q}$ for every dyadic $n$, where $p/(2a)$ is interpreted as infinity when $a=0$.

The comparison writes the difference of two short shifted sums as the difference of two long sums. The lead prover observed that summing over dyadic lengths in increasing order controls every displacement on an arithmetic grid, even if the original observation window is just the block length.

**Proof.** First $\|U_n\|_2\leq C\sqrt n$ for dyadic $n$. Indeed for $w_n=n^{-1/2}\|U_n\|_2$ the covariance comparison of [the implication note](../../results/implication.md) gives $|w_{2n}-w_n|\leq b_n(n)/\sqrt n\leq K n^{a-1/2}$, summable over dyadic lengths.

Write $U_l(s)=\sum_{i=s+1}^{s+l}(Z_i-\mathbb E Z_0)$. If $R$ is dyadic, $d\geq R$ is a multiple of $R$, and $1\leq h\leq R^p$, then
$$
 \|\mathbb E[U_d\mid\mathcal P_h]\|_2
 \leq C_a K d^a \ell_a(d),
 \qquad \ell_a(d)=
 \begin{cases}1,&a>0,\\ \log(2d),&a=0.\end{cases}
 \tag{EW1}
$$
In fact split $d$ according to its binary expansion in increasing order of the dyadic lengths $r\geq R$. At each $r$ the previous lengths sum to $s\leq r-R$, so the entire initial history belongs to the immediately preceding history of length
$$
 h+s\leq R^p+r-R\leq r^p\,.
$$
Use the hypothesis at $r$, the tower property and the triangle inequality over the distinct lengths.

Now take dyadic $n$, $m=\lceil n^q\rceil$, $R$ the smallest dyadic integer with $R\geq (m+n)^{1/p}$, and $M\geq2$ any integer. In particular $R\geq n$. At any $d=jR$, $1\leq j<M$,
$$
 U_n-U_n(d)=U_d-U_d(n).
$$
The conditional expectation on $\mathcal P_m$ of either long sum has norm bounded by the right side of (EW1), using history lengths $m$ and $m+n$ respectively. Thus
$$
 \left\|\mathbb E\left[U_n- M^{-1}\sum_{j=0}^{M-1}U_n(jR)\ \middle|\ \mathcal P_m\right]\right\|_2
 \leq C B,\qquad B=K(MR)^a \ell_a(MR).
$$
For $0\leq i<j<M$, put $d=(j-i)R$. After translating the earlier block to start at zero we have
$$
 U_n(d)=U_d(n)-U_{d-n}(n)\,,
$$
with an empty sum interpreted as zero. Both lengths are multiples of $n$. Using (EW1) with grid size $n$ and history length $n$ after translation, and applying Cauchy–Schwarz, gives
$$
 |\mathbb E[U_n(iR)U_n(jR)]|\leq C \sqrt n B\,,
 \qquad
 \left\|M^{-1}\sum_{j=0}^{M-1}U_n(jR)\right\|_2^2
 \leq C'\left(n/M+\sqrt n B\right)\,.
$$
Consequently
$$
 b_n(m)\leq C\big(B+\sqrt{n/M}+n^{1/4}\sqrt B\big)\,. \tag{EW2}
$$
Since $R\leq C_p n^{q/p}$ we may take $M=\lceil n^\gamma\rceil\vee2$ with $\gamma=(1/2-aq/p)/(1+a)>0$. The right side of (EW2) has order $O(n^{1/2-\gamma/2})$ for $a>0$ and $O(n^{1/4}\sqrt{\log(2n)})$ for $a=0$. This proves the claim. $\square$

**Corollary 2.** In the uniform model and direction of [the finite observation note](../../results/information/finite.md), its assumption (FW1) with $m(n)=\lceil n^p\rceil$ for any $p\geq1$ with $p>8a$ implies projective summability. With $a<1/3$ it yields the positive Brownian functional limit using (P2), and with $a=1/3$ it yields the same conclusion using (CP1).

**Proof.** If $p\leq4$, choose $4<q<p/(2a)$ and use Lemma 1. If $p>4$, use the original assumption directly. Part 1 of Theorem 1 of [the finite observation note](../../results/information/finite.md) gives summability. The dyadic comparison in the first paragraph of the lemma uses the original exponent. If the limiting variance were zero it would give $\|U_n\|_2\leq C n^a$ at dyadic lengths. Binary decomposition extends the estimate to every length when $a>0$, and gives $O(\log(2n))$ when $a=0$. This contradicts [04 (P2)](../../main/results/04-spread/proof.md) for $a<1/3$ and [the endpoint estimate (CP1)](../../results/endpoint/proof.md) at equality. $\square$

**Corollary 3.** With the additional calculations in [the cubic observation estimate](../influence/history.md), Corollary 2 holds under the weaker condition $p\geq1$, $p>6a$.

Indeed choose $q>3$ with $q<p/(2a)$ if $p\leq3$, and take $q=p$ otherwise. Lemma 1 gives a dyadic predictor power strictly below $1/2$ with this window, so part 1 of Theorem 2 of the cubic observation estimate applies. Positivity at $a\leq1/3$ uses the original exponent exactly as in Corollary 2.

The predictor bound for the smaller windows is an assumption. The comparison proves no such bound unconditionally.
