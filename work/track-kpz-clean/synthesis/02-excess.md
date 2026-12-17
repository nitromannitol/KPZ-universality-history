# The same observation gives strict excess

**Theorem, conditional on (4.7), (4.9), the insertion estimate, the fine-level tests below and (11.1).** For a compact interval of slopes take constants on the union with its reflection and its convex hull. Write $D(d)$ for the stationary variance rate, $V(k)$ for the variance of an increment over $k$ stations, and $q_k=D_{0k}(1)$ for the mass of the two-site measure. Then
$$
 D(d)\geq d^2+c
$$
uniformly on this interval. The proof uses (11.1) at the constant test. The scale estimates and proof of (11.1) must therefore precede this step. Their early lower bound is the one obtained by insertion, which has no dependence on the strict inequality.

## Shifted weights at a source

**Proved given the fine-level estimates.** Take $k$ large, $0\leq\beta\leq\alpha\leq1/8$. Use the experiment (4.5) of the release for terminals $0,k$, with two independent weights of the original law increased by $\alpha,\beta$. For each candidate $O=(x,-s)$, $0\leq s<T$, $-s\leq x\leq0$, retain the event that the two chosen ancestors are the prescribed marked sites, in order. Write $\nu$ for the sum of these restricted laws, retaining $O$. Thus $\nu(1)=\sum_{s<T}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)$ in (4.9). We use a polynomial time cutoff $T$ as specified below.

At fine level $i$, use the cells and observations of [the comparison](02-comparison.md). Let $a$ denote the probability, under fresh product sampling inside the box given the exterior and input, that the ordinary meeting belongs to that cell. Write $\Delta(l)$ for the raw difference of the two continuation scores from station $l$ on the upper cut, and let
$$
 I=[\Delta(l_+),\Delta(l_-)],\qquad g=|I|/A_i .
$$
The two bracketing stations are fixed before the interior is sampled. Use the following two consequences of the fine-level tests.

1. Except for $\nu$-mass $Ck^{-10}$, at least half the levels have $a\geq c_0g$, both arms meet the upper cut between the bracketing stations, and the two continuations from each bracketing station are feasible.
2. Each cell has at most $CT_i^2$ candidates, $A_i\leq CT_i$, $T_i\leq k^{9\zeta/5}$, and the forward cones of $O(\log k)$ steps from the two marks are inside the box for large $k$.

On these levels the actual raw difference lies in $I$ by switching paths at an intersection. There is a short way of estimating the probability of this constraint that requires only an absolutely continuous weight law.

**A bounded part of one density, proved.** Choose $M<\infty$ with $\mathbb P(f_0(\omega)>M)<1/4$. Take $m=\lceil (2K_0+12)\log_2 k\rceil$. For any fixed source the probability there is a path starting at its first mark and having all $m$ next arrival weights outside $\{f_0\leq M\}$ is at most $2^{-m}$ by the path count. All these arrivals are ordinary, and every success has $s\geq k-1$. Summing over $O(T^2)$ sources costs at most $C k^{-10}$ for the polynomial cutoff $T=\lfloor k^{K_0}\rfloor$. All possible arrivals lie inside the box by (9.4) since $m=o(\sqrt{T_i})$, $W_i\geq c\sqrt{T_i}$ and $T_i\geq c k^\zeta$.

On a remaining success the two arms are disjoint by exchange and uniqueness. Take the first vertex $z$ in the next $m$ steps of the first arm with $f_0(\omega_z)\leq M$. Fix a possible prefix ending there, of length $j$, and expose all variables except that arrival. On the event in question the first optimum equals the best value constrained to visit $z$, a fixed number plus $\omega_z$. The second equals the best value avoiding $z$, which is fixed. The conditional probability of the difference lying in $I$ together with these constraints is at most $M|I|$. This uses the fresh product law before imposing any requirement on the selected cell. The $j-1$ previous arrivals on the prescribed prefix must all have densities above $M$, at cost at most $4^{1-j}$ after integration. Sum $2^j4^{1-j} M|I|$ over $1\leq j\leq m$.

Hence the restricted density at that cell and exterior is at most $C T_i^2 A_i g\leq C' T_i^2 A_i a$. The estimate also holds for $g=0$. Integrate over the exterior and sum over cells. The integral of $a$ is at most one since the ordinary meeting can be in at most one cell. Average over the fine levels, so each nonexceptional outcome is counted with weight at least $1/2$. Consequently
$$
 \sum_{s<T}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)
 \leq C k^{27\zeta/5}+Ck^{-10}\leq C' k^{6\zeta}.
 \tag{EX1}
$$

**Scope of the fine-level input, conditional on §§9–10 of the release with the indicated changes in the comparison.** The original probability estimate for the marked measure uses the kernel $K_F$. For (EX1) include the shifted pair as an additional possible old realization for the ordinary probability test. Each fixed shifted experiment uses the ordinary product array before imposing the success event. Thus the polynomial union over the deterministic list of sources still applies. In Lemma 9.1 the single change is bounded by $2+\max(|H_l-H_{l-1}|,|H_{l+1}-H_l|)$, and the intervening geodesics off that step still use the ordinary array. In (10.1) the modified step costs at most $C/A_i$ and permits the same stay. Use the successful old realization for the normalization in (10.2). For the comparison in (10.3) evolve the old array in the same option as the fresh path under test. This distinction allows the maximizing paths of the two options to differ. The changes of the input heights cost $C\log k=o(A_i)$ on the stated tests. Interior resampling to force an ordinary meeting uses unshifted product sampling. The exterior interval is independent of the interior and no slack at a prescribed bin endpoint is needed. All estimates are for each fixed pair of shifts with common constants. They give the integrated bound by Tonelli. No simultaneous event over all shifts is required.

## Concluding the estimate

**Proved under the inputs of the theorem.** Use the choices $\rho=\eta_*/8$ and $0<\zeta<\eta_*/48$ at the end of [the comparison](02-comparison.md), so $|q_k-\delta(d)|\leq C k^{-\rho}$ by (11.1) and $6\zeta<\rho$. Use $T=\lfloor k^{K_0}\rfloor$ in (4.9), with $K_0$ sufficiently large for the original age estimates and larger than $12/\gamma_4+4$, where $\gamma_4$ is the exponent in (4.9). The same fine band serves for the displaced mass and for (EX1). The shifted experiment is used only for the latter, so it requires no new age estimate.

Reflect in the diagonal for a negative slope. This preserves the variance and hence $q_k$ by (4.7). Set $B=k^{-(\rho+6\zeta)/2}$, integrate (EX1) on the triangle $0\leq\beta\leq\alpha\leq B$ and use (4.9). Since $V(k)-V(k-1)=d^2+2q_k$,
$$
 q_k\geq |d|B+\tfrac12B^2-C kT^{-\gamma_4}-C k^{6\zeta}B^2.
$$
The two errors and $k^{-\rho}$ are $o(B)$. For every $d_*>0$ one sufficiently large fixed $k$ gives $\delta(d)\geq d_*B/2$ for $|d|\geq d_*$. Summing the variance identity gives $D(d)=d^2+2\delta(d)$. For $|d|\leq d_*$ use $V(k+1)-V(k)\geq c_{\rm ins}>0$ for $k\geq1$ by [insertion](../../../unified/kpz-unified-short.tex#L3874-L4129), with $d_*=\sqrt{c_{\rm ins}/2}$. This proves the assertion.
