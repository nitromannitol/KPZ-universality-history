# A necessary cancellation for independent upper profiles

Take independent uniform vertex weights on $[0,1]$. Let $L(x,y)$ omit the last weight and let $g$ be the shape. Write $t$ for the smallest maximizer on $[0,1]$ of $g(t,1-t)+(t-1/2)^2$, and take the point-to-point Busemann limit $B$ in direction $(t,1-t)$. Write $\mu_i=\mathbb E B(0,e_i)$ and $S(a,n)=B(ae_1,(a+n)e_1)-n\mu_1$ for $a\in\mathbb Z$ and $n\geq1$.

For each integer $h\geq0$ couple two environments by sharing all rows below $h$ and taking independent profiles from row $h$ upward. Use a prime for the second copy and put
$$
 X_{h,n}=S(0,n)-S'(0,n),\qquad Y_{h,n}=S(n,n)-S'(n,n),\qquad
 Z_{h,n}=(-X_{h,n}Y_{h,n})^+\,.
$$
Here $a^+=\max(a,0)$. Put $\rho_{h,n}=\mathbf1_{\{X_{h,n}Y_{h,n}<0\}}\min(|X_{h,n}|,|Y_{h,n}|)$. The upper profiles are independent as in [the common slab argument](../common/proof.md). Constants may depend on the law and the chosen direction.

**Theorem 1.** Proved at author level with the recorded inputs below. Put $w_n=(n/\log(2n))^{1/6}$. There are constants $c,c_0>0$ such that
$$
 \mathbb E|S(0,n)|\geq c w_n\qquad(n\geq1)\,.
 \tag{OC1}
$$
For an unbounded sequence of positive integers $n$ one has simultaneously for all indicated heights
$$
 \mathbb E\sqrt{Z_{h,n}}\geq \mathbb E\rho_{h,n}\geq c w_n,\qquad
 \mathbb E Z_{h,n}\geq c^2 w_n^2
 \qquad(0\leq h\leq c_0 w_n^2)\,.
 \tag{OC2}
$$
In particular for every $0\leq\gamma<1/3$ and $K<\infty$, the estimate $\mathbb E Z_{h,n}\leq K(2n)^\gamma$ fails at $h=\lceil(2n)^\gamma\rceil$ along that sequence. For $0\leq\eta<1$ one also has
$$
 \sum_{h\geq0}(1+h)^{-\eta}\mathbb E Z_{h,n}
 \geq c_\eta\big(n/\log(2n)\big)^{(2-\eta)/3}
 \tag{OC3}
$$
on the same sequence with $c_\eta>0$. The target (B4) concerns the signed covariance and is not refuted.

The direction and moment inputs are [01, Theorem 1, Corollary 2 and (M3)](../../main/results/01-moments/proof.md), with differentiability from Janjigian, Rassoul-Agha and Seppäläinen, [version 1 preprint, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1). The two-start comparison follows [the row argument, proof of (RP10)](../row/power.md) with a common terminal point directly on a level, and the test follows [02, (V9)–(V11)](../../main/results/02-variance/proof.md). A bounded cutoff in the integration by parts gives the first-moment conclusion without a further logarithm. The resampling cost in (OC2) is [05, (B1) and Step 5](../../main/results/05-slab/proof.md). No coalescence rate or conjectured variance upper bound is used.

## Proof

**Step 1. Confinement with one small first moment, proved.** Let $n$ be large and choose a fixed $a>0$ sufficiently small below. Set
$$
 T=\lfloor a n^{4/3}(\log(2n))^{-1/3}\rfloor\,.
$$
It suffices for (OC1) to treat the case $\mathbb E|S(0,n)|\leq w_n$. Let $P_l$ be the vertex at level $l$ of the recovering path from zero, where the level of a vertex is the sum of its coordinates. We claim that under this assumption
$$
 \mathbb P\{\text{some }T\leq l\leq2T\text{ has }|(P_l)_1-tl|>4n\}=o(1)\,.
 \tag{OC4}
$$
Write $\rho=t/(1-t)$. For $m\geq0$ and $u\geq0$ set $\Delta_m(u)=\mu_1 u+\mu_2 m-g(u,m)$. By 01 the supporting tangent has quadratic deficit at least one times the squared horizontal fraction difference. Thus $\Delta_m$ is convex, vanishes at $\rho m$, and satisfies
$$
 \Delta_m(u)\geq\frac{(1-t)^2(u-\rho m)^2}{u+m}\qquad(u+m>0)\,.
$$
Consider a vertex $z=(k,m)$ in the nonnegative quadrant at level $l=k+m\in[T,2T]$ with $|k-tl|>4n$. Put $d=k-\rho m$ and $s=\operatorname{sgn} d$. Since $|d|>4n$ and $k-sn$ lies between $k$ and $\rho m$, convexity gives
$$
 \Delta_m(k)-\Delta_m(k-sn)\geq\frac{n}{|d|}\Delta_m(k)\geq c_1(t)n^2/T\,.
$$
Except on an event of probability $o(1)$, both $L(0,z)$ and $L(sne_1,z)$ differ from their respective shapes by at most $C_1\sqrt{T\log(2T)}$ simultaneously for all those vertices. Indeed $z\geq sne_1$ coordinatewise, the path lengths are at most $3T$ for large $n$, and [01, (M3)](../../main/results/01-moments/proof.md) with a sufficiently large fixed $C_1$ gives this after summing over $O(T^2)$ vertices. Choose $a$ sufficiently small that twice this error is at most $c_1(t)n^2/(2T)$. This is possible since $T^3\log(2T)/n^4\leq C a^3$ for all large $n$.

If the path visits $z$, recovery and domination give
$$
 B(0,sne_1)-sn\mu_1
 \leq L(0,z)-L(sne_1,z)-sn\mu_1
 \leq -c_1(t)n^2/(2T)\,.
$$
For the two signs the variables on the left are $S(0,n)$ and $-S(-n,n)$. Their first absolute moments are both at most $w_n$ by stationarity. The union over the two signs costs at most $4T w_n/(c_1(t)n^2)=o(1)$ by Markov's inequality. This proves (OC4).

**Step 2. The level test, proved.** Write $\phi(u)=u(1-u)$. Choose a continuous function $f$ equal to $s$ at $s\in[-6,6]$, zero off $[-7,7]$, and affine on the two remaining pieces of $[-7,7]$. For $z$ in the nonnegative quadrant at level $l\in[T,2T]$ put $a_z=f((z_1-tl)/n)$ and take $a_z=0$ otherwise. For $S=S(0,n)$ define
$$
 Y=\sum_z a_z(2\omega_z-1),\qquad
 D=\sum_z a_z\phi(\omega_z)\partial_{\omega_z} S\,.
$$
For almost every choice of all other variables the one-coordinate version of $S$ is Lipschitz, and its derivative is the incidence of that vertex on the path from zero minus its incidence on the path from $ne_1$. Indeed represent each starting value to a common anchor above the tested level as a maximum of finite path rewards plus the boundary potential. The boundary is independent of the lower weights by the point-to-point limit. Distinct paths with different counted sets have distinct rewards almost surely by their continuous independent weights. Their slopes in the tested variable are the two incidence indicators, giving [02, (V9)](../../main/results/02-variance/proof.md). Each path visits one vertex per level, so $|D|\leq C_2 T$ deterministically on a set of full measure. Also $\mathbb E Y^2\leq C_3 Tn$ by independence, bounded coefficients and at most $14n+1$ supported sites per level.

Translate the path from $ne_1$ back by $-ne_1$ in the expectation of the second incidence term. The level increases by $n$ and the argument of $f$ increases by $1-t$ under the forward translation. As in [02, (V11)](../../main/results/02-variance/proof.md), with $u_l=((P_l)_1-tl)/n$,
$$
 \mathbb E D=
 \sum_{l=T}^{2T-n}\mathbb E\big[\phi(\omega_{P_l})(f(u_l)-f(u_l+1-t))\big]+O(n)\,.
$$
On $|u_l|\leq4$ the difference is $-(1-t)$. By (OC4) replacing every difference by that value costs $o(T)$. The expected sum of $\phi(\omega_{P_l})$ over these levels is at least $(T-n+1)/2048$ for large $n$. Indeed, put $R=T-n+1$. There are at most $(T+1)2^R$ segments of $R$ vertices starting at level $T$ in the quadrant. For a fixed segment the probability that at least half the weights are outside $[1/256,255/256]$ is at most $2^R(1/128)^{R/2}$. The union bound tends to zero. Otherwise at least half on every segment have $\phi\geq1/512$. Since $n=o(T)$, this proves $\mathbb E D\leq-c_2(t)T$ for large $n$.

**Step 3. A bounded test of the first moment, proved.** Take $K>0$ so large that $C_2 C_3/K^2\leq c_2(t)/2$. Let $\psi$ be a continuously differentiable cutoff taking values in $[0,1]$, equal to one on $[-K\sqrt{Tn},K\sqrt{Tn}]$, zero outside $[-2K\sqrt{Tn},2K\sqrt{Tn}]$ and with $|\psi'|\leq C/(K\sqrt{Tn})$. By Chebyshev's inequality and the bound on $D$,
$$
 \mathbb E[\psi(Y)D]\leq-c_2(t)T/2\,.
$$
On the other hand, integration by parts in each uniform variable using $-\phi'(u)=2u-1$ and $\phi(0)=\phi(1)=0$ gives
$$
 \mathbb E[\psi(Y)D]=
 \mathbb E\left[S\left(Y\psi(Y)-2\psi'(Y)\sum_z a_z^2\phi(\omega_z)\right)\right]\,.
$$
The factor multiplying $S$ is bounded by $C(K)\sqrt{Tn}$, since $\sum_z a_z^2\leq C Tn$. Therefore $\mathbb E|S|\geq c\sqrt{T/n}\geq c' w_n$. This proves (OC1) at all sufficiently large $n$. At the remaining lengths the independent additive first weight of $B(0,ne_1)$ gives $\mathbb E|S|\geq1/4$ by minimizing the expected distance of a uniform variable to a constant.

**Step 4. Independent replicas and common slabs, proved.** Set $d(n)=\mathbb E|X_{0,n}|$. Jensen's inequality gives $d(n)\geq\mathbb E|S(0,n)|$, since the copies at height zero are independent. Also $d(n)/n\to0$ by the mean ergodic theorem and the horizontal ergodicity and square integrability in 01. For $h\geq1$, replacing the lower $h$ rows of one independent copy by the corresponding rows of the other changes its block of any length by at most $2\sqrt{k_h(0)}$ in $L^2$. In fact the conditional variance of the difference of the two block values given the unchanged upper rows is twice the conditional variance of one value. Its expectation is $4(k_h(0)-k_h(l))\leq4k_h(0)$ for a block of length $l$, by [05, Step 5 and (B1)](../../main/results/05-slab/proof.md). Thus with $k_0(0)=0$,
$$
 \left|\mathbb E|X_{h,n}|-d(n)\right|\leq2\sqrt{k_h(0)}\,,
$$
and the analogous inequalities hold for $Y_{h,n}$ and $X_{h,n}+Y_{h,n}$ with lengths $n$ and $2n$ respectively.

For real $u,v$ one has $|u|+|v|-|u+v|=2\mathbf1_{\{uv<0\}}\min(|u|,|v|)\leq2\sqrt{(-uv)^+}$. Taking expectations gives
$$
 d(n)-\tfrac12 d(2n)\leq\mathbb E\rho_{h,n}+3\sqrt{k_h(0)}\,.
 \tag{OC4a}
$$
Choose a constant $C_4$ with $k_h(0)\leq C_4 h$ by (B1) of 05 and let
$$
 a(n)=\min_{0\leq h\leq c_0 w_n^2}\mathbb E\rho_{h,n}
$$
over integer heights. For $j\geq0$ the bound $w_{2^j n}\leq 2^{j/6}w_n$ holds. Apply (OC4a) at successive dyadic multiples, taking a minimizing height at each. The final term tends to zero by $d(l)/l\to0$, and one obtains
$$
 d(n)\leq\sum_{j\geq0}2^{-j} a(2^j n)
       +3\sqrt{C_4 c_0}\,w_n\sum_{j\geq0}2^{-5j/6}\,.
$$
This conclusion also holds if the first series diverges. Choose $c_0>0$ so small that the second term is at most half the lower bound from (OC1). Then $a(l)\geq c_5 w_l$ for arbitrarily large integers $l$, since otherwise the first series would be smaller than half that lower bound for all large $n$ upon taking $c_5$ sufficiently small. Jensen's inequality proves (OC2), reducing the common constant $c$ if needed. Summing over $0\leq h\leq c_0 w_n^2$ gives (OC3).

## What remains

Open. The estimate in (B4) is a lower bound on a signed expectation. At the prescribed height $h=\lceil(2n)^\gamma\rceil$ with $0\leq\gamma<1/4$, (OC2) rules out bounding the negative part alone by $O(n^\gamma)$. To control the signed expectation, a positive contribution of at least the order in (OC2) would be needed on the same subsequence.
