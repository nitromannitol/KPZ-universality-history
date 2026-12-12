# Stability at fixed lengths and a diagonal alternative

Use the i.i.d. signed vertex model and the notation of [Theorem 1](moments.md). For a law $F$ satisfying its assumptions, write $f_F$ for the shape on the unit simplex. For a real label $a$ let $I(F,a)$ be the set of maximizers of $f_F(t)-at$ on $[0,1]$. By (LC3), concavity and differentiability it is a nonempty compact interval in $(0,1)$ with common derivative $a$. Write $B^{F,a}$ for the Busemann limit at its least point. Any other fixed point of this interval gives the same cocycle almost surely by monotonicity and equality of the two mean gradients. Set $v(F,a,n)=\operatorname{Var}B^{F,a}(0,ne_1)$.

**Theorem 4. Proved, author claim pending review.** Fix $p>4$. Suppose that nonconstant laws $F_j$ converge weakly to a nonconstant law $F$, that $\sup_j\int |w|^p\,dF_j(w)<\infty$ and that $a_j\to a\in\mathbb R$. Couple the weights by applying the quantile functions to a common i.i.d. uniform field. For each fixed pair $x,y\in\mathbb Z^2$ one has
$$
B^{F_j,a_j}(x,y)\longrightarrow B^{F,a}(x,y)\quad\text{in }L^q,\qquad 1\le q<p-1.
\tag{LC13}
$$
If the $p$th absolute moments also converge to that of $F$, then this holds at $q=p-1$ as well. In particular $v(F_j,a_j,n)\to v(F,a,n)$ for every fixed $n$.

The input is [Theorem 1](moments.md), including its references, and [Martin, Lemma 3.5(iii), (3.9)](../../sources/Martin.pdf). The compactness argument identifies a possible joint weak limit by stationarity, recovery and the unique supporting vector of the limiting shape. It does not require the approximating directions to be uniformly separated from flat edges.

## Proof

**1. Shapes and directions, proved.** Under the quantile coupling let $\omega^{(j)}$ and $\omega$ denote the fields. At each vertex the first converges to the second almost surely by weak convergence and continuity of the limiting quantile function at almost every argument. The absolute difference of passage times is bounded by the last-passage time for the i.i.d. absolute differences. By Martin's estimate applied to these nonnegative weights,
$$
\sup_{v\in[0,1]}|f_{F_j}(v)-f_F(v)|
\le C\int_0^\infty\mathbb P(|\omega_0^{(j)}-\omega_0|>s)^{1/2}\,ds\longrightarrow0.
$$
The integrand is bounded by $\min(1,Cs^{-p/2})$. The derivatives converge uniformly on compact interior intervals, by bounding them from each side by fixed-distance difference quotients and using continuity of $f_F'$. All subsequential limits of $t_j=\min I(F_j,a_j)$ lie in $I(F,a)$ by the uniform convergence of the objectives. In particular for large $j$ these points belong to $[d,1-d]$ for a fixed $d>0$. The mean vectors $h^{(j)}$ converge to the common vector $h$ on $I(F,a)$, since the coordinates are $f_{F_j}(t_j)+(1-t_j)a_j$ and $f_{F_j}(t_j)-t_j a_j$.

**2. Uniform moment bounds, proved.** We check that the constants in (LC1) and (LC6) can be taken independent of $j$ in this sequence. The ordinary passage estimate (LC2) uses just the common moment bound and $p$. For the auxiliary direction in (LC4) one can choose a different $s$ for each law and each $k$. We give the details since a finite derivative of $f_{F_j}'$ at a fixed $s$ need not have a uniform bound.

Use the interval $D=[d/4,d/2]$ and write $f_j=f_{F_j}$ and $m_j=\int w\,dF_j(w)$. The least value of $f_j(s)-s f_j'(s)-m_j$ on $D$ is bounded below by a common positive number for large $j$ by Step 1 and (LC3) for $F$. Thus $\eta$ in (LC4) can be fixed for all $s\in D$. The total variation of $f_j'$ on $[d/8,3d/4]$ is uniformly bounded by Step 1. For $0<r<d/8$ this implies
$$
\int_D\{ f_j'(s-r)-f_j'(s+r)\}\,ds\le C r,
$$
by integrating each drop over an interval of length at most $2r$. Set $N=\lceil k^{2/(1+\kappa)}\rceil$ as in Step 2 of Theorem 1 and $r=(k+1)/N$. For large $k$ choose $s\in D$ with the integrand at most $C r/|D|$. Then the two tangent errors used in (LC4) are bounded by $C(N+k)r^2$, since both endpoint fractions differ from $s$ by at most $r$. This proves (LC4) uniformly. Reflection gives the other axis.

The finitely many thresholds $b_i$ used in Step 3 of Theorem 1 may first be chosen for $F$ with strict slack. Step 1 then preserves the positive gaps, the bound near the endpoint and the positive minimum of $2f_j(v/2)-f_j(v)-m_j$ on $[b_0,1]$ uniformly. The remaining estimates through (LC6) now have common constants. Hence the unit moments of order $p-1$ are bounded uniformly. If the $p$th absolute moments converge, then $|\omega_0^{(j)}|^p$ are uniformly integrable by almost sure convergence and convergence of expectations. Integrating (LC6) over $u>A$ against $u^{p-2}du$ gives a quantity tending uniformly to zero. Indeed each summand in its series is bounded after integration by
$$
C 2^{-\ell(p-1)}
\mathbb E\big[|\omega_0^{(j)}|^p\mathbf1_{\{|\omega_0^{(j)}|>\beta A\}}\big]
$$
for the series index $\ell$. The term involving $\delta u$ has the same bound without the geometric factor and with $\delta$ in place of $\beta$. The first two terms have integrable powers. For a nonnegative $Z$, the expectation of $Z^{p-1}$ on $Z>2A$ is bounded by a constant times this tail integral with $\mathbb P(Z>u)$, by integrating from $A$ to $Z$. Negative parts are bounded by the corresponding negative weights. We conclude uniform integrability of the unit increments to power $p-1$ under the extra hypothesis.

**3. A subsequential limit, proved.** On the countable product of the spaces of fields and cocycles consider
$$
(\omega^{(j)},B^{F_j,a_j},\omega,B^{F,a}).
$$
The family is tight by the coordinate bounds and a union bound over coordinates with summably small probabilities of leaving compact intervals. Take any weak subsequential limit. Its two weight fields agree almost surely and the fourth coordinate is the original cocycle as a measurable function of that common field, since the last two coordinates have their fixed joint law. Denote the second coordinate by $B_*$. Stationarity, additivity and recovery pass to this limit by invariance of the laws and closedness of the finite-coordinate relations. In particular $B_*$ dominates all passage times. Its mean vector is $h$ by Step 2 and convergence of the means.

For each $v\in\mathbb Z_+^2$ the ergodic theorem for translation by $v$ gives a limit
$$
b_v=\lim_{k\to\infty} k^{-1}B_*(0,kv)
$$
almost surely and in $L^1$. This limit is invariant under every fixed lattice translation $x$. Indeed the numerator changes by $B_*(kv,kv+x)-B_*(0,x)$, which divided by $k$ converges to zero almost surely by stationarity, integrability and Borel-Cantelli. Thus, for the invariant sigma field $\mathcal I$ of all translations, $b_v=\mathbb E[B_*(0,v)\mid\mathcal I]$, by conditioning the ergodic theorem's conditional expectation once more. Stationarity and additivity imply $b_v=h_*\cdot v$ with $h_*=(b_{e_1},b_{e_2})$. No ergodicity of the extension has been assumed.

By domination and (LC2), $h_*\cdot v\ge g_F(v)$ simultaneously for all $v\in\mathbb Z_+^2$ almost surely. Homogeneity and continuity extend this to the entire quadrant. At $t=\min I(F,a)$ equality holds almost surely at $\xi(t)$ because $\mathbb E h_*=h$ and $h\cdot\xi(t)=g_F(\xi(t))$. Differentiability forces $h_*=h$.

**4. Identification and convergence, proved.** Uniformly over $y\in\mathbb Z_+^2$ of length $N$, we have $B_*(0,y)\ge h\cdot y-o(N)$ almost surely. To prove this fix an integer $M\ge1$, put $v_i=\lfloor M y_i/N\rfloor$ for $i=1,2$ and $y'=\lfloor N/M\rfloor v$. Then $y'\le y$ and $|y-y'|_1\le 2N/M+2M$. There are finitely many choices of $v$. By Step 3, $B_*(0,y')=h\cdot y'+o(N)$ uniformly for fixed $M$. Also
$$
B_*(y',y)\ge L(y',y)\ge m|y-y'|_1-o(N)
$$
by (LC2) and Borel-Cantelli. Divide by $N$, take the limit inferior as $N\to\infty$ and then send $M\to\infty$. This proves the asserted lower bound, also from every translated start by stationarity.

Every path following $B_*$-recovering edges has all subsequential directions in $I(F,a)$, by equality of the cocycle and the passage time along the path and (LC2). Use the neighboring deterministic directions just to the left and right of $I(F,a)$ as in Step 2 of Theorem 1. For each such right direction a canonical recovering path from zero crosses a $B_*$-recovering path from $e_1$. At the crossing $x$ we have
$$
B_*(0,e_1)\ge L(0,x)-L(e_1,x)\ge B_{\rm right}(0,e_1).
$$
The left direction with the roles of the starting sites exchanged gives the upper bound. Sending both directions to the respective ends identifies the horizontal edge with $B^{F,a}$ by monotonicity and convergence of means as before. Reflection and translation identify the whole cocycle.

All joint weak subsequential limits therefore have equal second and fourth coordinates. This yields convergence in probability in the common coupling for each fixed difference by the continuous mapping theorem. The bounds and uniform integrability of Step 2, followed by addition along a fixed finite path, give (LC13) and the endpoint assertion.

## A diagonal alternative

Fix $p>5$ and let $E=\{0,1,2,4,8,\ldots\}$. Use the space $\mathcal P_p(E)$ of laws on $E$ with finite $p$th moment, with distance the $L^p(0,1)$ distance between their quantile functions. Let $\mathcal U$ be its subset of laws with top mass less than $p_c$. No law in $\mathcal U$ is a point mass or an affine exponential or geometric law. A nonconstant geometric law after affine transformation has support an infinite arithmetic progression, which $E$ cannot contain. The top mass includes the convention zero for unbounded support.

**Corollary 5. Proved, author claim.** At least one of the following alternatives holds.

1. For some $F\in\mathcal U$ and label $a$ with $I(F,a)$ a singleton, the ratio $v(F,a,n)/n$ has limit inferior zero or limit superior infinity.
2. There is an open dense subset of $\mathcal U\times\mathbb R$ on which the following bounds hold locally uniformly. Each point of that subset has an open neighborhood $O$ in $\mathcal U\times\mathbb R$ and integers $k,N\ge1$ such that for every $(F,a)\in O$ and every $n\ge N$,
$$
k^{-1}\le v(F,a,n)/n\le k.
\tag{LC14}
$$

This extends the category argument of [the direction-only Corollary 3](../moments/contact.md) to joint variation in the law and the slope label, using Theorem 4.

**Proof, proved.** The quantile space is complete, since an $L^p$ limit has a subsequence converging almost everywhere, and its limit is nondecreasing on a full-measure set and $E$-valued there. It agrees almost everywhere with the quantile function of its distribution. This topology implies weak convergence and convergence of the $p$th absolute moments. Thus $\mathcal U$ is open by [Proposition 3](REPORT.md) and $\mathcal U\times\mathbb R$ is Baire. The pairs with a nonsingleton interval $I(F,a)$ are a countable union of closed sets with empty interior. Indeed prescribe two distinct rational points of $[0,1]$ to be maximizers, using shape continuity from Step 1 for closedness. For fixed $F$ this fixes at most one label. Conversely every nontrivial interval contains such a pair.

For each $k,N$ the set on which (LC14) holds for all $n\ge N$ is closed in $\mathcal U\times\mathbb R$ by Theorem 4. If the first alternative fails, then these countably many closed sets together with the nonsingleton exceptional sets cover the space. In every nonempty open subset at least one of the closed sets for (LC14) must have nonempty relative interior by the Baire theorem, so the union of their interiors is open and dense.

The alternatives need not be exclusive. The proof does not select one. In particular approaching a top-critical law from the below-critical side does not by itself contradict the local statement (LC14), since its neighborhood and constants can vary with the point.
