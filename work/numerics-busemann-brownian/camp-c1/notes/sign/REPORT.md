# Bounds on the covariance contributed by successive rows

Take independent uniform $[0,1]$ weights and the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$ as in [01, Corollary 2](../../results/01-moments/proof.md). Let $B$ be the point-to-point Busemann cocycle in direction $(t,1-t)$, $\mu_i=\mathbb E B(0,e_i)$ and $\rho=t/(1-t)$. Write $S(a,n)=B(ae_1,(a+n)e_1)-n\mu_1$, $v(n)=\mathbb E S(0,n)^2$ and $C(m,n)=\mathbb E[S(0,m)S(m,n)]$.

For each positive integer $T$ let $\mathcal F_T$ be the sigma field of all weights in rows at heights at least $T$. Use the notation of [05, Theorem 1](../../results/05-slab/proof.md),
$$
\begin{aligned}
A_T(a,n)&=\mathbb E[S(a,n)\mid\mathcal F_T],\quad C_T(m,n)=\mathbb E[A_T(0,m)A_T(m,n)],\\
D_T(x)&=B((x,0),(x,T))-\mathbb E[B((x,0),(x,T))\mid\mathcal F_T],\\
k_T(d)&=\mathbb E[D_T(0)D_T(d)]\,.
\end{aligned}
$$
All constants may depend on the law and the direction. Use $\ell_T=\log(2T)$ throughout. Every proof below is an author claim pending check.

**Theorem 1.** Proved at author level. There is a finite $C$ such that for every integer $T\geq1$,
$$
k_T(0)\leq C T/\ell_T,\qquad \lim_{T\to\infty}\frac{k_T(0)}{\ell_T}=\infty\,.
\tag{SG1}
$$
For all integers $T\geq1$ and $d\geq0$,
$$
0\leq k_{T+1}(d)-k_T(d)\leq k_{T+1}(0)-k_T(0)\,.
\tag{SG2}
$$
For each fixed $0<\gamma<1/4$ the existence of a finite $A$ with
$$
C(m,n)\geq-A(m+n)^\gamma\qquad(m,n\geq1)
\tag{SG3}
$$
is equivalent to the same bound with a possibly different constant for $C_T(m,n)$ at $T=\lceil(m+n)^\gamma\log(2(m+n))\rceil$.

The upper and lower bounds improve the separate entries of [05, (B1)](../../results/05-slab/proof.md). The moment and direction inputs are [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), using differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint](../../sources/2611.33433v1.pdf). The latter results and 05 have the author checks [01 to 04](../../checks/whole-proofs-01-04.md) and [05](../../checks/whole-proof-05.md). The target (SG3) comes from [R37, Section 9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), with the partial review status in [the registry](../../inputs/RESULTS.md).

For the upper bound we use the random translation method of Benjamini, Kalai and Schramm in a form proved below. When translating the starting point and the weights, we keep the same upper profile as a function of displacement from the start. Conditional on this profile, averaging the translated maxima reduces the first moments of the single-site derivatives. The error on returning to the original maximum is bounded by the short horizontal sums at the two ends. For the lower bound we localize the level test of 05 to arbitrarily small fixed angular widths.

## Proof of Theorem 1

**Step 1. A bit inequality, proved.** For a square integrable real function $F$ of countably many independent fair signs let $D_iF$ be half the difference of $F$ from its value with the sign at $i$ flipped. For every integer $L\geq1$,
$$
\operatorname{Var}F\leq L^{-1}\sum_i\|D_iF\|_2^2+
3^L\left(\sum_i\|D_iF\|_2^2\sum_i\|D_iF\|_1^2\right)^{1/2}\,.
\tag{SG4}
$$
Expand in products of distinct signs. These are an orthonormal basis by the finite product expansion and density of cylinder functions. The squared coefficients of degree above $L$ have sum at most the first term, since $D_i$ keeps just the products containing $i$. For the lower nonconstant degrees count each coefficient at least once in the sum over $i$.

Every polynomial $u$ in the signs of degree at most $L$ satisfies $\|u\|_4^2\leq 3^L\|u\|_2^2$. Indeed split off the last sign as $u=a+\epsilon b$. Expansion of the fourth moment and Cauchy–Schwarz give $\|u\|_4^2\leq\|a\|_4^2+3\|b\|_4^2$. Induct on the number of signs, using degree at most $L-1$ for $b$ when $b\ne0$. By duality with such polynomials of unit second norm, the squared norm of the projection of $D_i F$ onto degrees at most $L$ is bounded by $3^L\|D_iF\|_{4/3}^2\leq3^L\|D_i F\|_1\|D_i F\|_2$. Summing and using Cauchy–Schwarz gives (SG4).

**Step 2. Averaging the translated maxima, proved.** Let $L(x,y)$ omit its terminal weight. For $s,r\geq0$ define
$$
G_s(r)=L((s,0),(s+r,T-1))+\omega_{(s+r,T-1)},\qquad H(r)=B((0,T),(r,T))\,.
$$
For $M=\lfloor T^{1/4}\rfloor$ put
$$
F_s=\max_{r\geq0}\{G_s(r)-H(r)\},\qquad
X=M^{-1}\sum_{s=0}^{M-1} F_s\,.
$$
By [05, Step 2](../../results/05-slab/proof.md), $F_0=B((0,0),(0,T))$. For every $s$ the conditional law of $F_s$ given $\mathcal F_T$ is that of $F_0$ by translation of the fresh slab alone. Conditional on the upper rows, write $p_z$ for the average over $s$ of the probability that the maximizing path for $F_s$ uses slab site $z=(i,j)$, where $0\leq j<T$ and $i\geq0$. These maxima have unique paths almost surely by the same step of 05. If $L_j$ denotes the number of counted vertices of the maximizing path for $F_0$ in row $j$ and $K_T$ its final column, then
$$
\sum_i p_{(i,j)}=\mathbb E[L_j\mid\mathcal F_T],\qquad
\sup_i p_{(i,j)}\leq M^{-1}\mathbb E[L_j\mid\mathcal F_T],\qquad
\sum_j L_j=T+K_T\,.
\tag{SG5}
$$
Indeed every probability being averaged at $i$ is the corresponding conditional visit probability for $F_0$ at $i-s$, taken as zero if $i-s<0$.

We have $\mathbb E\max_{0\leq j<T} L_j^2\leq C\ell_T^{12}$. On $K_T<T^2$, each row starts in the rectangle $[0,T^2]\times[0,T-1]$ and every visit after the first in the row requires a consecutive recovering horizontal step. Thus the probability that the largest length exceeds an integer $u\geq1$ and $K_T<T^2$ is at most $CT(T^2+1)e^{-cu^{1/6}}$ by [01, (M1)](../../results/01-moments/proof.md). Summing above $u=C_1\ell_T^6$ with sufficiently large $C_1$ costs a bounded second moment, and the part below the threshold costs its square. On $K_T\geq T^2$ use the fourth moment of $T+K_T$ from [05, (B6)](../../results/05-slab/proof.md) and the stretched exponential tail (B7) there. Thus by (SG5), Jensen and Cauchy–Schwarz,
$$
\mathbb E\sum_z p_z\leq C T,\qquad
\mathbb E\sum_z p_z^2\leq M^{-1}\mathbb E\sum_j L_j^2
\leq C M^{-1}T\ell_T^6\,.
\tag{SG6}
$$

**Step 3. The small first moments, proved.** Represent the slab weights by independent binary digits of the uniforms. Apply (SG4) to $X$ for a fixed upper profile with the asserted almost sure properties and finite conditional second moment. Let $i=(z,q)$ denote digit $q\geq1$ at site $z$. A change from digit zero to one increases each maximum by at most $2^{-q}$ times the indicator that its path in the higher configuration uses $z$, by using this path as a candidate in the lower configuration. The higher configuration has the law conditional on digit one, so its mean indicator costs at most twice the unconditional one for the fixed upper profile. Therefore, for norms in the fresh weights alone,
$$
\|D_i X\|_1\leq2^{-q}p_z,\qquad
\|D_i X\|_2^2\leq 2^{-q}\|D_i X\|_1\,.
$$
Taking expectations of (SG4), summing the squares of the digit coefficients and applying (SG6) and Cauchy–Schwarz gives
$$
\mathbb E\operatorname{Var}(X\mid\mathcal F_T)\leq C T\left(L^{-1}+3^L M^{-1/2}\ell_T^3\right)\,.
$$
For large $T$ take $L=\lfloor\log T/(16\log 3)\rfloor$. The second term inside the parentheses is $O(T^{-1/16}\ell_T^3)$ and the first is $O(\ell_T^{-1})$.

**Step 4. Cost of the translation, proved.** The maximum with the actual boundary at start $s$ is
$$
Y_s=\max_{r\geq0}\{G_s(r)-H(s+r)\}=F_0-B((0,0),(s,0))\,.
$$
Indeed adding $H(s)$ to $Y_s$ gives the true vertical increment sum at $s$ by the formula of 05, and additivity gives the equality. In comparing $Y_s$ with $F_s$, restricting both to $r<T^2$ costs a bounded error in $L^2$ uniformly in $T,s$. Use [05, (B7) and (B10)](../../results/05-slab/proof.md) for $Y_s+H(s)$ and for $F_s$, whose law together with its restriction is the same as that of $F_0$ with its restriction. On the restricted domain the difference is bounded by
$$
s\max_{0\leq i\leq T^2+M} B((i,T),(i+1,T))\,.
$$
This maximum has second norm at most $C\ell_T^4$ by a union bound in [01, (M1)](../../results/01-moments/proof.md) with exponent $1/4$, summing the tail above a sufficiently large multiple of $\ell_T^4$. The second norm of $F_0-Y_s$ is at most $s\|B(0,e_1)\|_2$. It follows that $\|X-F_0\|_2\leq C M\ell_T^4$. Consequently
$$
k_T(0)\leq2\mathbb E\operatorname{Var}(X\mid\mathcal F_T)+2\|X-F_0\|_2^2\leq CT/\ell_T\,,
$$
with an enlarged constant at bounded $T$ by (B1) of 05.

**Step 5. Directional concentration, proved.** Let $P_r$ be the vertex at level $r$ of the recovering path from the origin. We use
$$
(P_r)_1/r\longrightarrow t\quad\text{in probability.}
\tag{SG7}
$$
Here is a direct argument. For the first entry $K_j$ to row $j$, the bound (B8) of 05 gives $\mathbb P(K_j>C_2 j)=o(1)$ for sufficiently large fixed $C_2>\rho$. On $0\leq k\leq C_2 j$ the centered upper horizontal profile divided by $j$ tends to zero uniformly in probability by the ergodic theorem on a row and stationarity in the row index. Explicitly, a sequence of partial sums which is $o(k)$ has maximum absolute value through $C_2 j$ equal to $o(j)$. The ordinary reward to $k$, with its last vertical step forced, is bounded above by $g(k,j)+o(j)$ uniformly in probability by (M3) of 01 and a union bound. At $k_0=\lfloor\rho j\rfloor$ it is bounded below by $g(k_0,j-1)-o(j)=\mu_1 k_0+\mu_2 j-o(j)$ in probability by the same estimate and local Lipschitz continuity of the shape near $(\rho,1)$. By the quadratic deficit [03, (E4)](../../results/03-exits/proof.md), these comparisons in the maximum (B9) of 05 imply $K_j/j\to\rho$ in probability. Taking $j=\lfloor(1-t)r\rfloor$ and comparing the entrance level $K_j+j$ with $r$ gives (SG7), since the horizontal coordinate changes by at most one per step.

**Step 6. A thin level test, proved.** Write $\phi(u)=u(1-u)$. For an integer $s\geq1$ and real $w\geq1$ with $2s\leq T$ define
$$
Z_{s,w}=\sum_{r=s}^{2s-1}\sum_{i=0}^r\mathbf1_{\{|i-tr|\leq w\}}(2\omega_{(i,r-i)}-1)\,.
$$
This has mean zero and variance at most $Csw$. As in [05, (B11) and Step 4](../../results/05-slab/proof.md), integration by parts in a fresh uniform weight gives
$$
\mathbb E[D_T(0)Z_{s,w}]=\sum_{r=s}^{2s-1}\mathbb E\left[\phi(\omega_{P_r})\mathbf1_{\{|(P_r)_1-tr|\leq w\}}\right]\,.
\tag{SG8}
$$
The sum without the indicators is at least $s/2048$ for all sufficiently large $s$ by the path count of that step. Thus if
$$
\max_{s\leq r<2s}\mathbb P(|(P_r)_1-tr|>w)\leq1/2048\,,
\tag{SG9}
$$
the right side of (SG8) is at least $s/4096$ since $\phi\leq1/4$. The normalized squared projection of $D_T(0)$ onto $Z_{s,w}$ is then at least $c s/w$ with a numerical $c>0$.

For each fixed $0<\eta<1$, (SG7) gives (SG9) with $w=\eta s$ for all sufficiently large $s$ depending on $\eta$. Tests on different dyadic $s$ have disjoint level ranges and are orthogonal. Summing their projection bounds gives $\liminf_T k_T(0)/\ell_T\geq c'/\eta$ with $c'>0$ independent of $\eta$. Letting $\eta$ decrease to zero proves the other assertion of (SG1).

**Step 7. Successive rows and the equivalent estimate, proved.** By additivity the increment $D_{T+1}(x)-D_T(x)$ equals the residual of $\mathbb E[B((x,0),(x,T+1))\mid\mathcal F_T]$ after centering given $\mathcal F_{T+1}$, since the last vertical edge is $\mathcal F_T$-measurable. It is orthogonal to every $D_T(y)$. For fixed rows at heights at least $T+1$, the conditional mean before centering is increasing in row $T$ by the maximum (B9) of 05 and independence of the lower rows. Thus the two such residuals have nonnegative conditional covariance by the product inequality from Step 3 of 05. For countably many weights one may condition on successive finite subsets, preserving monotonicity and passing to the limit in second norm. Expanding gives (SG2), with its upper bound by stationarity and Cauchy–Schwarz. Finally (B3) of 05 and $0\leq k_T(d)\leq k_T(0)$ give
$$
|C(m,n)-C_T(m,n)|\leq2k_T(0)\,.
$$
At the stated ceiling $T/\ell_T\leq C_\gamma(m+n)^\gamma$, proving the equivalence.

## What remains

Open. The sign or a sufficient lower bound for $C_T$ itself is missing. The bound (SG2) gives no sign for $C_{T+1}-C_T$, which combines four different separations. Neither (SG3) nor a Brownian limit has been established here.

See [conditional.md](conditional.md) for conditional power estimates and a necessary sign of the predictor under a linear upper variance bound and (SG3).

See [clipping.md](clipping.md) for the unconditional probability comparison (CL1) between a row sum and an ordinary difference in a finite slab. Its power estimates (CL2) and (CL3) are conditional on a variance upper bound with exponent below one. This comparison does not prove (SG3).

[The mean cost of a terminal column](intrinsic.md) gives author proofs of (IN1) to (IN4) and (IN10) without a variance bound. In particular the first absolute moment of the ordinary maximum is at least a constant times $m^{1/5}$ on a dyadic subsequence. Its negative mean also has this lower bound on a dyadic subsequence by (IN6), without a variance hypothesis.

[Higher moments](higher.md) bounds all $p$th norms of the ordinary maximum with $1\leq p<1/\alpha$ by $C(\alpha,p)\sup_{j\geq0}2^{-\alpha j}b_{2^jm}$ for $0<\alpha<1/2$, where $b_l=-\mathbb E U_l$. The bounds (HM2) and (HM3) use the respective variance hypotheses there.

[Ordinary coalescence](ordinary.md) gives (OB1) for a deterministic linear terminal profile under a power bound for the $q$th moment averaged over a dyadic band, $q>2$. The horizontal first-entrance map has change probability $p_T\leq C T^{-1/3}\log^{20/3}(2T)$ under the linear upper bound on stationary variances, by (OB4). This concerns ordinary optimizing paths only.

[Comparing upper profiles](alternating.md) gives the unconditional bounds (AL1)–(AL3) by decomposing each selected interval into the gaps of the other family of exits. This controls stationary and ordinary comparisons separately. It bounds the first moment of the largest prediction on a block and yields the remote-column estimates (AL6) under the indicated variance bounds.

[Testing the chosen terminal column](terminal.md) gives the estimate $\mathbb E|U_m|\geq c m^{1/5}$ at every positive integer height, strengthening (IN10), and a bound on the probability of simultaneous short intervals of heights and terminal columns. The same test gives (TW3) for the stationary variance after upper prediction using the terminal distribution at a single height. These are author proofs without any variance hypothesis.

[The ordinary mean and exit separation](slack.md) gives a perturbation bound (SL1) and an unconditional restriction on prediction of the stationary exit from the ordinary exit, (SL2). Under a power bound on $v$, (SL3) supplies a lower bound on $-\mathbb E U_m$ on a positive fraction of heights in each sufficiently large dyadic interval. Its exponent approaches $1/5$ as the upper variance exponent decreases to $2/3$.

[The logarithmic gain](gain.md) is the main result of this directory, an author proof pending check. For every $0<\epsilon<1/7$, (LG1) gives $\limsup v(n)/(n^{2/3}\log^\epsilon(2+n))=\infty$. The proof uses [the logarithmic estimates](logscale.md) and [the first-entrance comparison](entrances.md), with the supporting estimates listed there. It implies positivity of the variance per site under (LG2). That covariance bound itself and the Brownian functional limit are open.

[Consecutive segments](greedy.md) gives the bound (GS3) on the $2/5$ moment of displacements about the minimizing column at the width $w_m(A)$, and the $21/20$ moment of positive ordinary scores at scale $A$, under the empirical entrance law $Q_T$. The assumptions are (GS1) on the mean absolute reward along the stationary path and (GS2) on fourth moments at heights $m,2m$. These are author estimates pending check. A selection of enough heights satisfying these hypotheses with cheap preceding slabs remains open.

[The bounded stopping rule](stopping.md) gives (ST1) without moment hypotheses beyond those of the project law. For an interval of starts of length $d w_m(A)$ the probability of some ordinary score above $z A$ is at most $C(1/z+d/z^2)$. This is an author proof pending check. It gives a polynomial tail in the range $d=z^{4/3}$ needed to compare adjacent path segments on the logarithmic scale.

[Entropy in two bands](bands.md) and [Cancellation of consecutive scores](cancellation.md) give (EB2) and (CS1), conditional on $v(n)\leq C_0 n^{2/3+\epsilon}$. The average over dyadic heights of the tail probabilities of the normalized segment scores and displacements becomes small for a large fixed threshold and sufficiently small $\epsilon$, with weight $1-A_{2m}/(2A_m)$ at height $m$. Here $A_m=e_m+2\mathbb E U_m^-$ and the displacements are normalized by $w_m(A_m)$. This is an author proof pending check. The weight loses control where the costs grow nearly linearly.

[The exponential bounds in boxes](boxes.md) prove (BX2)–(BX3) at author level. Whenever $m$ is a dyadic record as in (BX1), the supremum over all path pieces in a tube of height $2m$ and width $D w_m$ has exponential upper tail at scale $\sqrt D A_m$. Allowing all endpoints and penalizing displacement gives the exponential bound (BX3) at scale $A_m$. In particular (GS2) holds on these records without a condition on the future growth of the costs. This uses [the stopped strategy](stopping.md). The density of records with negative ordinary mean comparable to their cost scale remains under investigation.

[Two separated paths](separation.md) gives (SP1) and (SP2), author proofs pending check. A positive fraction of dyadic heights have both negative ordinary mean comparable to the cost scale and a past power envelope for those costs. The proof uses the bounds for path pieces in [boxes.md](boxes.md).

[The fixed power gain](power.md) supersedes (LG1). The main result here is (PW1), an author proof pending check. For some fixed $\eta>0$ it gives $\limsup v(n)/n^{2/3+\eta}=\infty$. Its one-sided covariance corollary (PW2) still has the covariance bound as a hypothesis. The new proof uses [two separated paths](separation.md), [exponential bounds on path pieces](boxes.md), [the bounded stopping rule](stopping.md), [moments at a typical entrance](greedy.md), and [entropy on disjoint bands](bands.md). The estimate in [cancellation.md](cancellation.md) is separate and unnecessary for (PW1).

[High rewards on paths](ordinary-power.md) proves (OP1)–(OP7) at author level pending check. Outside a stretched exponentially small event, every path of $N$ rows and centered score at least $-N^{7/10}$ sees a single event of product probability at most $N^{-\gamma}$ at a positive fraction of its entrances, with $\gamma>0$. Testing weighted marked vertices gives a fixed positive power above $1/4$ in the variance of ordinary passage at $\lfloor\rho N\rfloor$ and a power above $1/5$ in $D_N$ at every height. The stationary version (OP7) bounds the variance after upper prediction, subject to the indicated localization and reward hypothesis. The argument uses the tube tail and the choice of delayed tests from [17, (ET4) and (ET7)–(ET9)](../../results/17-variance-power/tests.md).

[The mean of the ordinary maximum](mean.md) proves (ME1) at author level pending check. At every fixed interior differentiability point of the uniform shape, $-\mathbb E U_m\geq c\mathbb E|U_m|$ at every height. The comparison uses no curvature bound. Under the quadratic supporting inequality, [17, (OT3)](../../results/17-variance-power/ordinary.md) then gives $-\mathbb E U_m\geq c m^{1/5+\eta}$ for a fixed $\eta>0$ at every height. The proof uses separation by displacement quantiles and a symmetric convolution estimate summing the later gains without a logarithmic factor.

[Sublinear growth](sublinear.md) and [the width of a shape level set](contact.md) give the author estimates (SU1) and (CT1)–(CT2). For the running maximum $C_m$ of ordinary costs and $w_m$ the width at parameter $C_m$, they prove $C_n\leq C(n/m)^{1-\epsilon} C_m$ for all $n\geq m$, $|j_m-\rho m|\leq Cw_m$ and $w_m\asymp m|\{x\geq0:\mu_1 x+\mu_2-g(x,1)\leq C_m/m\}|$. They use [the all-height path estimate (AB4)](../nondegeneracy/boxes.md) and the grouping argument of [the profile maximum proof, Step 4](../nondegeneracy/equivalence.md).

[The mean cost at every terminal column](all-endpoints.md) proves (AE1) and (AE12) at author level pending check. With $\psi(x)=\mu_1 x+\mu_2-g(x,1)$, every deterministic displacement $d\geq0$ at height $m$ has mean cost between $m\psi(d/m)$ and $C(C_m+m\psi(d/m))$. The absolute reward has an exponential upper tail at the latter scale. In particular the characteristic displacement $\lfloor\rho m\rfloor$ costs at most $C C_m$. The proof uses [the all-height estimates](../nondegeneracy/boxes.md), [the width comparison](contact.md), and summation over selected moves along a path as in [the simultaneous path estimate](ordinary-power.md). The characteristic estimate was considered independently also by the nondegeneracy helper.

[Uniformity on compact intervals of supporting planes](uniform.md) verifies (UN1)–(UN3) at author level. The preceding estimates (SU1), (CT1), (AE1), (AE12) are uniform on such intervals without lower curvature, by [the all-height input](../moments/allscales.md). [Comparing two planes](tilts.md) gives author proofs of (TI1)–(TI3). If the horizontal coefficients are $p,q$ and the vertical coefficient is $b(p)$, put $\mathcal D(p,q)=b(p)+b(q)-2b((p+q)/2)$. Then $C_m^q\leq C C_m^p(1+m\mathcal D(p,q)/C_m^p)^{1-\epsilon}$. From a fixed start the supremum of the centered ordinary reward plus half the shape deficit has a stretched exponential upper tail in units $C_m^p$. The absolute deviation of any fixed passage from shape has an exponential tail at scale $C_m^p(1+m\psi_p(d/m)/C_m^p)^{1-\epsilon}$. This does not control a full width of adaptive starts at the same scale.

[The horizontal mean](slope.md) gives an author proof of (MS1) pending check. At the selected maximizer $\mu_1>1$ and $t_*<1/3$. The input beyond the strict shape bound in [16, (SP3)](../../results/16-corner/shape.md) is [Martin, Sly and Zhang, Theorem 1.1, Proposition 1.5, Section 4 and Lemma 4.2](https://doi.org/10.4171/JEMS/1594) on the exponential geodesic environment. A path through pairs of vertical uniforms gives the lower bound at a specific slope after optimizing one-site exchanges. The [certificate](certificate.py) uses integer arithmetic for a lower estimate. At mesh denominator 512 the lower truncation of the shape plus the quadratic is $0.805572107632>29/36$.

[The one-edge cap](cap.md) gives an author proof of (CP1) pending check. For $I=B(0,e_1)$ and $J=B(0,e_2)$ we have $\operatorname{Cov}(I,\min(J,r))>0$ for every $r>0$. This uses (MS1), triangular smoothing from the two fresh successor weights and a scalar concavity test. An increasing indicator at a threshold above one gives the opposite sign whenever the event has positive probability. For the west strip [corner, (DC2)](../corner/REPORT.md), restricting the admissible entrance heights to zero and one gives nonpositive covariance with $I$. The next threshold in a longer strip depends on the higher vertical edges and the same successor weights. This is the first gap to a sign comparison there. A uniform lower bound on the full adjacent covariance in [05, (B4)](../../results/05-slab/proof.md) remains open.

[The variation of the conditional mean](mixture.md) contains author proofs of (MX1)–(MX10) pending check. Take a stationary terminal profile and its translate. For every vertical offset, the higher of the two profiles has occupied entrances only among the two individual sets of occupied entrances. Integrating over the offset controls the spatial variation of the conditional mean at height $T$ by $p_{T-1}\Lambda(n)$ times a power of $\log(2T)$. This yields a signed estimate for $C_T$ at a height determined by $v(N)$ and [18, (DW1)](../../results/18-delayed/proof.md). A fixed terminal, as in [nondegeneracy, (GR3)](../nondegeneracy/grid.md), gives another estimate at the ordinary width.

[The covariance estimates](variation.md) give author proofs of (VC1)–(VC9) without a power hypothesis pending check. The fixed terminal controls the sum of the absolute changes of the horizontal gaps on $w_h$ sites when changing the upper field above $h$ by $O(A_h)$ in every finite norm. This replaces the number of entrances and the two-sided power assumption of [moments, (MV88)](../moments/one-mean.md) in the argument for the absolute covariance sum. Grouping heights by ordinary width then gives
$$
 \sum_{d=N}^{2N}|\operatorname{Cov}(I_0,I_d)|+
 |v(N+1)-v(N)|\leq C\Lambda(N)^2/N .
$$
The same absolute sum bound holds for total variation distances of the joint laws of the two increments from the product law. Under only the linear variance upper bound one gets $|C(m,n)|\leq C\min(m,n)$, sufficient in the range $\min(m,n)\leq(m+n)^\gamma$ for every fixed $\gamma<1/4$.

[The independent coupling](tube.md) gives (VX1)–(VX5) at author level pending check. Replacing all weights outside a rectangle of radius $D$ in the characteristic frame and height $m(D,a)$ changes a single horizontal gap in first norm by at most $C\Lambda(D)/D$. The key comparison uses monotonicity of expected absolute change under increasing the resampled set. Intervals of size at most $n$ and distance greater than $2D$ couple simultaneously to independent copies with expected maximum error in their centered partial sums at most $C\Lambda(n)(n/D)^{1-\beta}$ per interval. This gives a separation estimate in the form of [21, (WC8)](../../results/21-counts/counts.md) at ordinary scales unconditionally. The sign at distances comparable to the block lengths, required in [05, (B4)](../../results/05-slab/proof.md) and [23, (FT2)](../../results/23-tests/proof.md), remains open.

[First moment at one length](first.md) proves (MF1)–(MF3) at author level pending check. Without a power hypothesis, for every fixed $p\geq1$,
$$
 \Lambda(n)+\max_{k\leq n}\|S(0,k)\|_p
 \leq C_p e^{C\sqrt{\log(2n)}}\mathbb E|S(0,n)|.
$$
Use (VX3) over several periods and iterate the proof of [20, (PF14)](../../results/20-profile/proof.md) at ratio $\exp(\sqrt{\log(2n)})$. Together with (VC1) this gives $v(n+1)/v(n)\to1$, but not $v(n)/n\to d$.

[Exponential tails](exponential.md) gives author proofs pending check of (ED1) and (ED2). In the uniform model the probabilities of fixed positive fractional deviations of either axis increment decay exponentially in the length. Each unit gap has a positive exponential moment, uniformly in compact direction intervals. The shape derivative has a local Hölder bound by [20, (PF15)](../../results/20-profile/proof.md). Apply [01, (M6)](../../results/01-moments/proof.md) at successive doublings to the change of the derivative, clipped away from the axes. This avoids the angular difficulty in [the direction log](../direction/log.md) on nearly affine intervals.

[Quota transition](QUOTA.md) records the exact first gap, two provisional arguments on individual flips of (SW12), and the next check. Neither (B4) nor the Brownian theorem has been established.
