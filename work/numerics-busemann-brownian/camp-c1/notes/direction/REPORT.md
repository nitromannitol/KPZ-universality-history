# Varying the direction in the uniform model

Use independent uniform weights on $[0,1]$ and the notation $L,g,f,B_t$ of [09](../../results/09-labels/proof.md). Put $a=f'(t)$ and call $a$ the slope label. Write $B^a$ for $B_t$, taking the leftmost $t$ with this label. The centered horizontal block with integer endpoints $i<j$ is
$$
 S^a[i,j)=B^a(ie_1,je_1)-(j-i)\mu_1(a),\qquad
 \mu_1(a)=f(t)+(1-t)a\,.
$$
Write $v_a(n)=\mathbb E(S^a[0,n))^2$. We use common weights for the labels. For any two fixed directions with the same label their cocycles coincide almost surely by monotonicity and equality of the means. The existence, moments and monotonicity here are as in [01, Theorem 1 and Step 1](../../results/01-moments/proof.md), using [JRS, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf) and [GRS, Theorems 3.1 and 5.2](../../sources/1510.00859v2.pdf). In particular $f'$ is continuous in the interior with limits $+\infty$ and $-\infty$ at the endpoints. Use the same symbols for those limits.

For an open bounded interval $J$ of slope labels suppose
$$
 |f'(t)-f'(u)|\leq C_0 |t-u|^{1/2}\log^{5/2}(2/|t-u|)
 \quad(t\ne u,\ f'(t),f'(u)\in J)\,.
 \tag{DA1}
$$
The hypothesis follows on $J$ if $v_a(n)\leq C n$ for all $a\in J$ and $n\geq1$, under the author argument in [the moments report, Theorem 2 and Corollary 3](../moments/contact.md). Suppose no strict supporting direction of this law has unbounded variance divided by length. The same corollary then supplies such a $J$ inside each prescribed open interval of labels.

**Theorem 1. Conditional on (DA1), author argument.** Let $I$ be a nontrivial closed interval contained in $J$. Denote by $Z_k^a$ the vertex reached after $k$ steps on the recovering path from zero with label $a$. For every $M>0$ there is $C_M<\infty$ depending only on $C_0,I,J,M$ such that, for all $a\in I$ and integers $k,R\geq1$,
$$
 \mathbb P\left(\left|f'(Z_k^a\cdot e_1/k)-a\right|
      > C_M k^{-1/6}\log^2(2Rk)\right)
 \leq C_M (Rk)^{-M}
 \tag{DA2}
$$
whenever $C_M k^{-1/6}\log^2(2Rk)<\operatorname{dist}(I,J^c)/2$. For distinct $a,b\in I$ put $d=\min(1,|a-b|)$. For integer intervals $U,V$ whose four endpoints have diameter at most $N\geq1$, and real one-Lipschitz functions $F,G$, one has
$$
 \big|\operatorname{Cov}\big(F(S^a(U)),G(S^b(V))\big)\big|
 \leq C d^{-6}\log^{12}(2N/d)\,.
 \tag{DA3}
$$
The constant depends only on $C_0,I,J$.

Here (DA3) allows both orders of the labels and overlapping intervals. The fixed-label estimates [09, (L2) and (L3)](../../results/09-labels/proof.md) already give bounds at distinct fixed labels, with no control as the labels approach one another. We control the loss by summing changes of the clipped label over all future doublings. The input at infinity only uses the fixed-angular-width result in 09. Its constants disappear upon taking a limit.

## Proof of Theorem 1

**Step 1. Conditional on (DA1).** Write $J=(u,v)$ and take $J_0=[u+\eta,v-\eta]$ with $\eta=\operatorname{dist}(I,J^c)/2$. Clip $f'$ to $J_0$ to obtain a function $\ell$ on $[0,1]$. The same modulus as (DA1) holds for $\ell$ on the whole interval with an enlarged constant. Indeed for sufficiently small distances the modulus is increasing, and a nonconstant clipped increment can be realized by two interior points in the same segment with original labels in $J_0$. The other distances are covered by boundedness.

For $0\leq p,q,2q-p\leq1$ set $D(p,q)=2f(q)-f(p)-f(2q-p)$. With $h=|\ell(p)-\ell(q)|>0$, one has
$$
 D(p,q)\geq c h^3 \log^{-5}(2+1/h)\,.
 \tag{DA4}
$$
For $p<q$, there is $s$ strictly between them with $\ell(s)=(\ell(p)+\ell(q))/2$. The modulus gives
$|p-s|\geq c_1 h^2\log^{-5}(2+1/h)$.
Indeed substitution of the right side into the increasing portion of the modulus gives at most $C\sqrt{c_1}(1+|\log c_1|)^{5/2}h$, which is less than $h/2$ for $c_1$ small depending only on $C_0,J$. By concavity,
$$
 D(p,q)\geq\int_p^q(f'(z)-f'(q))\,dz\geq(s-p)h/2\,.
$$
The integral is interpreted by a limit at zero. For $p>q$ use $\int_q^p(f'(q)-f'(z))\,dz$ and the same interior point construction. The case $h>0$ ensures $q$ is interior.

**Step 2. Conditional on (DA1).** Fix $k,R,a$ and put $k_j=2^j k$ and $p_j=Z_{k_j}^a\cdot e_1/k_j$. For every $j\geq0$ consider all triples $0,x,y$ with $0\leq x\leq y$ and levels $k_j,2k_j$ at $x,y$ respectively. At most $C k_j^2$ triples occur. By [01, (M3)](../../results/01-moments/proof.md), with probability at least $1-C_M(Rk)^{-M}$ every passage value between the three points on every such triple differs from its shape by at most $C_M\sqrt{k_j\log(2Rk_j)}$. Indeed choose the constant so each exceptional probability is at most $(2R k_j)^{-M-4}$ and sum. Optimality on the recovering path yields
$$
 D(p_j,p_{j+1})\leq C_M k_j^{-1/2}\log^{1/2}(2Rk_j)\,.
$$
If $h_j=|\ell(p_j)-\ell(p_{j+1})|$ is larger than $k_j^{-1/6}$, then $\log(2+1/h_j)\leq C\log(2Rk_j)$. Hence (DA4) gives $h_j\leq C_M k_j^{-1/6}\log^{11/6}(2Rk_j)$ in either case. Summing over $j\geq0$ costs at most $C_M k^{-1/6}\log^2(2Rk)$, since $\sum_{j\geq0}2^{-j/6}(1+j)^2<\infty$.

For each fixed $a$, [09, (L1)](../../results/09-labels/proof.md) and the first Borel–Cantelli lemma show that the distance of $p_j$ to the closed supporting interval with label $a$ tends to zero almost surely. Thus $\ell(p_j)\to a$ almost surely. This uses no event simultaneous over all labels. We have shown the estimate in (DA2) for the clipped label without the restriction there. Under the restriction the bound on the clipped label forces the same bound for the original $f'$.

**Step 3. Conditional on (DA1).** In two fields with arbitrary coupling of their product marginals, let $\Gamma$ and $\Lambda$ be recovering paths from $x,y$ with labels $a,b$ respectively, where $|x-y|_1\leq N$. We bound their expected number of common vertices. Put $R=\lceil(C_1 N/d)^8\rceil$, with $C_1$ sufficiently large depending on $C_0,I,J$. A meeting at step $k>R$ from $x$ comes at step $l$ from $y$ with $|k-l|\leq N$. The displacement fractions for the two paths differ by at most $2N/k$. Thus their clipped labels differ by at most $C (N/k)^{1/2}\log^{5/2}(2k)$. For $k>R$ this is less than $d/4$. For the same $k$ both errors $C_M j^{-1/6}\log^2(2j)$ at $j=k,l$ are less than $d/4$ with $M=4$. Both choices follow on increasing $C_1$ since powers of $N/d$ of strictly negative exponent absorb the logarithms. The clipped estimate in Step 2 with auxiliary parameter one therefore bounds the probability of a meeting at this $k$ by $C k^{-4}$. Its sum is bounded.

For meetings up to step $R$, union bound the clipped estimate with auxiliary parameter $R$, $M=6$, over the $O(R^2)$ possible common vertices and all suffix lengths $1\leq s\leq R$ from each such vertex in both fields. The exceptional probability is at most $C R^{-4}$. On its complement two meetings $s$ steps apart imply
$$
 d\leq 2 C_6 s^{-1/6}\log^2(2Rs)\,,
$$
since their common displacement has the same clipped label in both fields. The suffix is the recovering path from the first meeting by uniqueness as in [09, Step 1 of Theorem 1](../../results/09-labels/proof.md). Thus the number of meetings is at most $1+C d^{-6}\log^{12}(2R)$ on the complement and at most $R+1$ on the exceptional event. In all,
$$
 \mathbb E|\Gamma\cap\Lambda|\leq C d^{-6}\log^{12}(2N/d)\,.
$$
This is the estimate for individual pairs of starting points used in Gaussian interpolation in [09, (L8) and (L9)](../../results/09-labels/proof.md). The derivative of a one-Lipschitz function of a centered horizontal block is bounded by the sum of the two path indicators at its endpoints times $1/\sqrt{2\pi}$. The interpolation bound sums at most four expected intersections and integrates over a unit interval. This proves (DA3).

## An averaged consequence

**Corollary 2. Conditional, author argument.** Retain (DA1) and suppose also that $v_a(n)\leq C_2 n$ on $I$ for every integer $n\geq1$. Let $E\subseteq I$ be a Borel set and let $\psi$ be a measurable real function bounded in absolute value by one. Let $F$ be one-Lipschitz with $F(0)=0$. For every integer $n\geq1$,
$$
 \operatorname{Var}\left(\int_E\psi(a)F(S^a[0,n))\,da\right)
 \leq C |E| n^{5/6}\log^2(2n)\,,
 \tag{DA5}
$$
where $|E|$ is Lebesgue measure and $C$ also depends on $C_2$.

**Proof, conditional.** Use a jointly measurable version in the integral, for example the point-to-point limsup along rounded targets for the leftmost supporting direction, set equal to zero where the limsup is not finite. The direction choice is monotone in the label and the version agrees with the cocycle almost surely for each fixed label. The uniform second-moment bound justifies Fubini. By Cauchy–Schwarz the absolute covariance in the double integral is at most $C_2 n$. Integrate this bound at $|a-b|\leq h=n^{-1/6}\log^2(2n)$. For $h<1$ the integral in $b$ of (DA3) on the rest is at most $C h^{-5}\log^{12}(2n/h)$, which is bounded by $C' n^{5/6}\log^2(2n)$. For $h\geq1$ the Cauchy–Schwarz bound on the whole interval suffices.

## Scope

The bound concerns an average in a common environment. It gives no bound on the variance trace $\int_E v_a(n)\,da$ beyond its hypothesis. In particular it does not establish the adjacent covariance estimate on a single label. For the uniform law it remains to prove for some strict label $a$ the estimate
$$
 \operatorname{Cov}(S^a[-m,0),S^a[0,n))\geq -A(m+n)^\gamma
 \quad(m,n\geq1,\quad 0\leq\gamma<1/4)
$$
for some finite $A$, or the alternative estimates in the primary instructions.

## Further author records

- [Windows of lengths](windows.md) gives an unconditional lower bound on the variance at almost every label, and improves (DA1) in the case of a uniform linear upper bound.
- [Conditional critical endpoint](critical.md) gives a little-o improvement to the coalescence upper bound of (BA14) whenever the antidiagonal variance obeys a positive power upper bound at a strict supporting direction.
- [Power improvement](power.md) uses the disjoint future tests of the sign report to improve the coalescence estimate at a single length and the conditional power under an all-length variance bound.
- [The full profile under correlated changes of weights](noise.md) gives a power bound for noisy copies under an all-length linear variance upper bound.
- [Almost affine intervals](flat.md) gives a subdiffusive first moment on hypothetical flat edges. Corollary 10 yields a dense open set of labels with quantitative strict support if no eligible negative direction exists.
- [Uniform estimates under two moment bounds](regularity.md) uses $\mathbb E|S_n|\geq c\sqrt n$ and $v(n)\leq Cn$ in place of a quadratic tangent deficit. It improves the conditional exponent in (DA8) at $\beta=1$ past $1/2$ on intervals as in (DF10).
- [Ordinary score growth](growth.md) proves a strict power below one half for $D_m+e_m$ assuming only $\mathbb E|S_n|\asymp\sqrt n$, even at a single label. When the bounds are uniform in a label interval the lower tangent deficit has a finite power and interior point-to-point moments have the same upper exponent. This improves (DF11) under its hypothesis.
- [The width implication](width.md) removes the stationary moment hypothesis for a dichotomy. At each label, either the tangent deficit has a finite power lower bound or the stationary first moments have subpower size along a sequence. On any hypothetical affine interval those first moments have subpower size at every large length.
- [Width from stationary first moments](comparison.md) proves $w_m\geq c A_m^{1/\beta}$ at every height under $\mathbb E|S_n|\leq C n^\beta$. It uses the all-height box extension from the moments report. In combination with (DH1) this removes the lower first moment hypothesis on (DG2) and (DG4).
- [Relative widths by convexity](energy.md) is a shorter finite proof of (DH1), giving the stronger implication (DJ1) on every interval of heights when using the all-height box estimates.
- [Growth via runs of low scores](barriers.md) gives (DK2). Under $\mathbb E|S_n|\asymp n^\beta$ this and (DJ2) control $w_n/w_m$ by two powers of $n/m$ strictly between zero and one. The lower-tail estimate (DK7) gives ordinary variance on the square of the cost scale.
- [Selection of a two-sided quadratic contact](balanced.md) proves local quasisymmetry and existence of a direction with two-sided quadratic tangent deficit under uniform first moment comparability on a label interval. At that point $\beta=1/2$ gives $w_m\asymp m^{2/3}$ and variance of point-to-point passage comparable to $m^{2/3}$ for targets within a fixed multiple of the width from the characteristic line.
- [A slab avoiding an interval](extinction.md) proves a probability bounded below that every terminal optimizer misses a given central interval, simultaneously over top profiles satisfying (DM2). The proof uses only (DL1).
- [Counts of stationary rays](counts.md) proves all moments of the number of distinct rays at transverse distance scale $w_T$ under (DL1). In particular the antidiagonal probability at adjacent starts is comparable to $1/w_T$, which is $T^{-2/3}$ at the selected two-sided quadratic contact for $\beta=1/2$.
- [Prediction from a distant row](predictors.md) proves all finite norm bounds on the conditional first moment of a unit increment's change under replacing all upper rows, at scale $w_T^{\beta-1}$ under (DO1).
- [Covariance decay](decay.md) proves $C k^{2\beta-2}$ for the absolute covariance at lag $k$ under (DO1), also for Lipschitz functions on two sets at distance $k$ with the product of their summed Lipschitz coefficients. At $\beta=1/2$ this gives $C/k$. It does not imply (B4) or (AD1).
- [Spectrum and characteristic variance](spectral.md) proves $s(\theta)\asymp|\theta|^{1-2\beta}$ for the spectral density under (DO1), as well as comparability in (DO3) for one centered coordinate at the second norm and a bound on the characteristic height residual covariance.
- [All linear combinations](linear.md) proves two-sided finite moment estimates by the Euclidean norm of the coefficients at $\beta=1/2$ under (DO1).
- [Two horizontal means](mixed.md) proves rapid decay of the mixed covariance in the diverging order beyond natural label separation. It couples the two normalized paths in a common environment to independent paths when the label separation is larger than $n^{\beta-1}$.
- [A quantitative angular average](angular.md) gives an integrated absolute covariance bound $C n^{-1/2}$ for two standardized smoothly weighted sums at $\beta=1/2$ under (DO1). The same estimate holds with the first mean fixed at the selected two-sided quadratic contact.
- [The current after subtracting its linear response](current.md) proves a nondegenerate Brownian functional limit for $J_i+\rho X_i$ indexed by horizontal position under (DO1) at $\beta=1/2$, jointly independent of every subsequential limit of the target $P_n(X)$. The proof gives summable covariance bounds for that current and for its mixed covariance with $X$. It leaves the distribution of the target limit open.
- [Local finiteness of directional jumps](jumps.md) gives, under (DO1), a finite step function of the mean for every fixed horizontal profile vector. Its jump count on a label interval $B$ has $q$th norm bounded by $C_q(1+|B| n^{1-\beta})$ for $q<1/(1-\beta)$. [An independent first-merge proof](../moments/finite-angles.md) gives the same estimate.
- [The corrected current on shrinking intervals of means](current-window.md) proves a joint functional limit for a continuous Gaussian field, Brownian in spatial position for each mean. The result includes the uniform estimate (DW1) and asymptotic independence (DW20) from tests of the entire field of uncorrected paths over the interval. The hypothesis is (DO1) at $\beta=1/2$.
- [Marked directional changes](palm.md) builds the stationary law of an infinitesimal change as a mark transported through the queue, including (DX3) for derivatives of the stationary law and (DX4) for its velocity. [Linear response](response.md) gives small predictors (DY3), cancellation (DY4), and approximation by lower rows (DY6) for observables satisfying (DY2) and where indicated (DY5), integrated over the mean. The hypothesis (DY2) tests every translation-invariant bounded function on the random graph of jump labels. Its status beyond the verified observables is open.
- [Information about the mean](information.md) proves (DZ1)–(DZ5) for a uniform prior under (DO1). The [quota handoff](QUOTA.md) preserves the unverified overlap construction intended to establish ergodicity on the graph of jump labels, with its precise remaining scope.
