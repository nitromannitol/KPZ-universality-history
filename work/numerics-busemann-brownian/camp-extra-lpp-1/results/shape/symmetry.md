# The two time directions in the crossing formula

Take the i.i.d. uniform model, the horizontal covariance $C(m,n)$ and three fixed strictly supported labels $u<t<s$ of [Theorem 4](occupation.md), where $t$ is the smallest maximizer of $f(z)+(z-1/2)^2$. Recall the nonnegative horizontal discrepancies
$$
 U_i^r=(B^t-B^s)((i,r),(i+1,r)),\qquad
 V_i^r=(B^u-B^t)((i,r),(i+1,r)).
$$
Use $a=\mathbb E U_0^0$, $b=\mathbb E V_0^0$, $\Delta=c_A-c_D>0$, $q=ab\Delta$ of [Theorem 1](proof.md). Under the crossing law $\mathbb P^\times$ of [Theorem 3](occupation.md), extend $g_r=x_r(\lambda)-y_r(\beta)$ to every integer $r$. It is positive for $r\geq1$ and nonpositive for $r\leq0$ by the crossing rule there. For positive integers $m,n$ set $N=m+n$ and $w_{m,n}(d)=\max(0,\min(d,m,n,N-d))$. Write $v(l)=\operatorname{Var} B^t(0,l e_1)$ for integers $l\geq1$.

**Theorem 6.** Proved at author level. For every $\epsilon>0$ and every $m,n,l\geq1$,
$$
\begin{aligned}
 \mathbb E^\times\sum_{r\geq1} w_{m,n}(g_r)-
 \mathbb E^\times\sum_{r\leq0} w_{m,n}(-g_r)&=O_\epsilon(N^\epsilon),\\
 C(m,n)&=mnab-\tfrac q2\,\mathbb E^\times\sum_{r\in\mathbb Z}w_{m,n}(|g_r|)+O_\epsilon(N^\epsilon),\\
 q\,\mathbb E^\times\sum_{r\in\mathbb Z}(l-|g_r|)^+&=l^2 ab-v(l)+O_\epsilon(l^\epsilon).
\end{aligned}
\tag{SH13}
$$
Constants depend only on the fixed labels and $\epsilon$. In particular [05, (B4)](../../main/results/05-slab/proof.md) at any exponent $0<\gamma<1/4$ is equivalent to
$$
 \mathbb E^\times\sum_{r\in\mathbb Z}w_{m,n}(|g_r|)
 \leq 2mn/\Delta + K_\gamma (m+n)^\gamma
 \quad(m,n\geq1)
\tag{SH14}
$$
for some finite $K_\gamma$. There is no proof of (SH14) here.

The earlier formula (SH8) controls only the forward ages with bounded error. For the reversed order of two discrepancies, two labels at separated sites may point towards one another. In this case the geodesics can intersect and a separating line does not apply. We use the following observation.

**Lemma 7.** Proved at author level. Let $z\neq z'$ be fixed strictly supported labels in $(0,1)$. For all integers $i,j,k,l$ in a common interval of length $H\geq1$ and every $\epsilon>0$,
$$
 \left|\operatorname{Cov}\big(B^z(i e_1,j e_1),B^{z'}(k e_1,l e_1)\big)\right|
 \leq C_{z,z',\epsilon} H^\epsilon.
\tag{SH15}
$$

The estimate is restricted to distinct fixed labels. The direction and moment inputs are those of [01](../../main/results/01-moments/proof.md), using the differentiability theorem [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). The intersection argument uses [the fixed-cone estimate in Theorem 4, Step 1](occupation.md), from [the corner report (DC12)](../../main/notes/corner/REPORT.md). The coordinate interpolation below uses the same single-site structure as [02, (V9)](../../main/results/02-variance/proof.md). It samples coupled fields, so an estimate for paths only in the same field would not suffice.

## Proof of Lemma 7

**Step 1. A uniform weight.** Proved. For a start $x$ and a label $z$ write $\pi_x^z$ for its recovering path, unique almost surely as in [Theorem 1, Step 3](proof.md). Fix two starts $x,y$ and one coordinate $b\in\mathbb Z^2$. For almost every exterior of this coordinate the function
$$
 F(v)=B^z(x,y)\big|_{\omega_b=v}
$$
is a difference of two maxima of affine functions of $v$ with slopes zero and one, agreeing for Lebesgue-almost every $v$ with a version of the cocycle. To see this, choose an integer level higher than $x,y,b$ and a fixed reference vertex $o$ there. For each start take the maximum of ordinary passage to that level, excluding the last weight, plus $B^z(\cdot,o)$ on that level. This gives $B^z(x,o)$ or $B^z(y,o)$ by recovery and domination. The boundary values use only weights at the chosen level and above by the point-to-point representation. The path sets are finite. At almost every $v$ the derivative of each maximum is the indicator that the respective path uses $b$, by uniqueness of the maximizing counted vertex set. Indeed distinct sets have differences containing an independent continuous weight with nonzero coefficient conditional on the boundary.

Each maximum is nondecreasing, and its range as $v$ varies in $[0,1]$ equals the conditional probability that its path uses $b$. This follows by integrating the derivative. The oscillation of $F$ is at most the sum of those two probabilities. In two exteriors, the second for label $z'$ and starts $x',y'$, let $G$ denote the second corresponding cocycle as a function of $v$. Then
$$
 |\operatorname{Cov}_{v}(F,G)|
 \leq\sum_{\alpha\in\{x,y\}}\sum_{\alpha'\in\{x',y'\}}
 p_b(\alpha,z)\,p_b'(\alpha',z'),
\tag{SH16}
$$
where the $p$'s are the respective conditional visit probabilities. This is the elementary covariance bound by the product of oscillations. We can assume both pairs of starts distinct within each pair since otherwise the covariance is zero.

**Step 2. Interpolation.** Proved. Fix $\rho\in[0,1]$. Take two fields $\omega,\omega'$ whose coordinate pairs are independent across sites and at each site are equal fresh uniforms with probability $\rho$ and independent fresh uniforms otherwise. Denote expectation by $\mathbb E_\rho$. For every square-integrable $F,G$ of one field, with $\operatorname{Cov}_v$ computed using a common independent uniform at $b$ and the respective exteriors of the two fields,
$$
 \operatorname{Cov}(F,G)
 =\int_0^1\sum_b \mathbb E_\rho\operatorname{Cov}_{v}
           (F(\omega^{b,v}),G((\omega')^{b,v}))\,d\rho\,,
\tag{SH17}
$$
where a superscript $b,v$ replaces the coordinate at $b$ by $v$.

For completeness, expand in products of real orthonormal functions of the uniform coordinates, with first basis element the constant one. Products with finitely many nonconstant factors are an orthonormal basis by approximation by cylinder functions. If a basis product has $j$ nonconstant factors, its contribution to the expected conditional covariance at $b$ is zero unless $b$ is one of them, in which case the contribution is the product of the two coefficients times $\rho^{j-1}$. Distinct products have zero contribution by orthogonality of the one-site functions. These statements extend by $L^2$ approximation at fixed $b$ and $\rho$, using Cauchy–Schwarz. For every nonconstant product, summation in $b$ and integration of the factor gives $\int_0^1 j\rho^{j-1}d\rho=1$. The sum of absolute coefficient products is finite by Cauchy–Schwarz, justifying summation and integration and proving (SH17) with the integrand taken almost everywhere.

For fixed exteriors, the two respective path visit events at $b$ are increasing in their own weight almost everywhere, being slope-one events for the maxima of Step 1. Thus their joint probability under a common uniform is at least the product of their marginal probabilities. The same lower bound holds under the mixture with parameter $\rho$. Combined with (SH16) and (SH17) this gives
$$
 |\operatorname{Cov}(F,G)|\leq
 \sum_{\alpha,\alpha'}\int_0^1
 \mathbb E_\rho \#(\pi_\alpha^z(\omega)\cap \pi_{\alpha'}^{z'}(\omega'))\,d\rho
\tag{SH18}
$$
for the two cocycles of Step 1. All estimates of the nonnegative visit sums use Tonelli's theorem.

**Step 3. Intersections.** Proved. We give the bound for every coupling of the two marginal fields. Translate all starts into the horizontal interval $[0,H]$ and assume $0<\epsilon<1$. Put $\eta=|z-z'|/4$. At an absolute level $h\geq C_0 H$ a common vertex forces at least one path to have horizontal fraction differing from its own label by at least $\eta$, relative to its start. Indeed the two predicted horizontal coordinates are $z h+(1-z)i$ and $z'h+(1-z')k$ for starting columns $i,k$. Their difference in absolute value is at least $4\eta h-2H$, which exceeds $2\eta h$ for $C_0$ sufficiently large. Since each path visits one vertex at each sufficiently high level, [Theorem 4, Step 1](occupation.md) bounds the expected number of intersections in this range by a constant, by summing a power larger than one over $h$.

There are $O_{C_0}(H^2)$ possible common sites below level $C_0 H$ in the quadrant. If two intersections there differ in level by $h\geq H^\epsilon$, at the first site the two recovering paths from that site to the second have the same displacement. One path therefore violates the angle estimate with aperture $\eta$ at that length. Apply [Theorem 4, Step 1](occupation.md) at each possible first site, for each of the $O(H)$ lengths and either label. The union costs at most $C_A H^{3-\epsilon A}$ for every $A>0$. Off this event there are at most $1+H^\epsilon$ intersections in the tested range. Even on the event there are at most $1+C_0H$. Choose $\epsilon A>4$, then combine the two ranges in (SH18). Larger $\epsilon$ follow by decreasing it.

## Proof of Theorem 6

**Step 1. Counting on the other side.** Proved. We claim that for every $d\in\mathbb Z$,
$$
 \mathbb E[U_d^0 V_0^0]=q\,\mathbb E^\times\sum_{r\in\mathbb Z}\mathbf1_{\{g_r=d\}}.
\tag{SH19}
$$
For $d>0$ this is (SH7). For $d\leq0$ consider all levels with $x_0=d$, $y_0=0$. Almost surely, simultaneously for all real levels $\lambda,\beta$, the inverse positions satisfy $x_r/r\to c_A$, $y_r/r\to c_D$ as $r\to\infty$. Indeed [Theorem 4, Step 3, (SH12)](occupation.md) and Borel–Cantelli give on the original field
$$
 \mathcal U(\lfloor cr\rfloor,r)/r\to a(c-c_A),\qquad
 \mathcal V(\lfloor cr\rfloor,r)/r\to b(c-c_D)
$$
simultaneously for every fixed positive rational $c$ by countability. Testing rationals just above and below each speed and using monotonicity proves the assertion for all finite levels. Thus eventually $x_r>y_r$. By the crossing rule (SH11) the levels belong to exactly one rectangle $\Gamma_{j,h}$ with $h\geq0$. Their total area has expectation $\mathbb E[U_d^0 V_0^0]$. Translating each rectangle to the origin as in [Theorem 3, Step 2](occupation.md) gives
$$
 \mathbb E[U_d^0 V_0^0]=q\sum_{h\geq0}\sum_{j\in\mathbb Z}
 \mathbb P^\times(x_{-h}=d-j,\ y_{-h}=-j)
 =q\,\mathbb E^\times\sum_{r\leq0}\mathbf1_{\{g_r=d\}}.
$$
This proves (SH19).

**Step 2. The three signed formulas.** Proved. Let $I,J$ be two integer intervals in an interval of length $H\geq1$ and write $H_z(I)$ for the sum of horizontal label-$z$ increments in $I$. Put $n_{I,J}(d)=\#\{(i,j)\in I\times J:i-j=d\}$. We take intervals of sites half open here. Expanding the product and using Lemma 7 on the three distinct-label terms yields
$$
\begin{aligned}
 q\,\mathbb E^\times\sum_{r\in\mathbb Z} n_{I,J}(g_r)
 &=\mathbb E\left[\sum_{i\in I}U_i^0\sum_{j\in J}V_j^0\right]\\
 &=ab\,|I|\,|J|-\operatorname{Cov}(H_t(I),H_t(J))+O_\epsilon(H^\epsilon).
\end{aligned}
\tag{SH20}
$$
Here stationarity and (SH19) give the first identity. Apply (SH20) with $I=[0,n)$ and $J=[-m,0)$, then with the two interchanged. Subtraction and averaging give the first two statements of (SH13). Taking $I=J=[0,l)$ yields the third one. Since $\epsilon$ can be chosen smaller than $\gamma$, the second line of (SH13) gives the equivalence with (SH14).

## What remains

The estimates for distinct fixed directions allow the signed occupation bound to be tested on either side of a crossing. They are not uniform as two labels merge. Setting the labels equal in Step 3 of Lemma 7 would remove the positive aperture used at both the initial points and the common vertex. The missing estimate is (SH14) for one exponent strictly below $1/4$.
