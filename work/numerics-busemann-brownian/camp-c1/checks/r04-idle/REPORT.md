# Integer idle times for the uniform law

Let $B$ be the Busemann cocycle in [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md) with uniform weights on $[0,1]$, in direction $(t_*,1-t_*)$ of (M2). Use the notation $W_i,J_i,I_i,D_i,N_i,E_i,A_i$ of [06](../../results/06-idle/proof.md). The estimate sought is (I3) of that result, which remains open. Claims here are author statements pending review.

## Preliminary check of 06

Proved at the scope of the stated input 01. The derivative in (I6) is the negative indicator of positive idle time at zero followed by $l-1$ busy positions. In (I5), the dependence on $W_l$ stops at $J_l$ with derivative one. The probability of a tie is zero by conditioning on the uniform at the immediate successor. The integral against $W_l-1/2$ gives precisely half the integral of the derivative against $W_l(1-W_l)$. This verifies the sign and coefficients of the variance correction to $v_D$. The conditioning in Step 2 gives independence of a single $q_i$ from the entire pair $(A,E)$ for every fixed $i$. This is enough for (I8) and the conditional variance of the grid counts. The shifted uniforms $W'_j=E_{j-1}$ in (I7) give $J'_{i+1}=E_i+R_{i+1}$ and identify $T$ with the old idle times in law given $A$. The difference of the terminal service sums is $E_{-1}-E_{n-1}$, with covariance against $Y$ equal to $(b_0-b_n)/2$ by (I6). The second variance correction follows. For (I4), vanishing of the endpoint error in probability in the uniform metric follows by the fourth moment from 01. The converse uses tightness of the sum via joint tightness and continuity in each limit. The characteristic function division uses the independence of $A$ and $F$ along every subsequence. These arguments also cover the zero variance coefficient $s=0$.

## Integer recursion

Proved at author level. Set $q_i=\{J_i\}$, $L_i=\lfloor J_i\rfloor$ and $M_i=\lfloor A_i+q_i-q_{i+1}\rfloor$. Conditional on the entire row $A$, the $q_i$ are independent uniforms. Indeed, given $A$ and the $W_j$ for $j>i$, the quantity $J_i-W_i$ is fixed by (I5) and (I7), and $W_i$ remains uniform. Descending through a finite interval yields the assertion. For every $i$,
$$
 M_i\geq -1,\qquad L_i=(L_{i+1}-M_i)^+,\qquad N_i=(M_i-L_{i+1})^+\,.
 \tag{IL1}
$$
Indeed $I_i=A_i+J_i-J_{i+1}$ by (I5), and $L_i N_i=0$ by recovery since $W_i<1$ almost surely. The lower bound follows from $A_i\geq0$ and $q_i-q_{i+1}>-1$.

## Conditional rounding at one level

Proved at author level. With $u_i,T_i$ of [06, (I8)](../../results/06-idle/proof.md), set
$$
 h_{ab}=\mathbb E[W_b(1-W_b)\mathbf1_{\{D_a=\dots=D_{b-1}=0\}}\mid A]\qquad (a\leq b)\,.
$$
Then for all such pairs,
$$
 \mathbb E[\phi(\{\textstyle\sum_{a\leq i<b}T_i\})\mid A]=\tfrac16-h_{ab},\qquad
 \operatorname{Cov}(u_a,u_b\mid A)=\tfrac12 h_{ab}\,.
 \tag{IL2}
$$
Indeed the conditional law of $A$ is not changed in the shifted fresh service representation in 06, Step 3. Write $Y=\sum_{i=a}^{b-1}T_i$. Repeating (I9) conditionally on $A$ gives the left side of the first identity as the difference of the conditional block variances for $N$ and $D$. Since $E$ is independent of $A$, and the $E$ sums for the two representations differ by the endpoints $E_{a-1}-E_{b-1}$, the argument of 06, Step 4 gives this difference as $2\operatorname{Cov}(E_{a-1}-E_{b-1},Y\mid A)$. The first term is zero. The second term with its minus sign and factor two is $-2\sum_{i=a}^{b-1}\operatorname{Cov}(W_b,D_i\mid A)$ by the shift. Integrating in $W_b$ as in (I6) conditional on $A$ gives
$$
 -2\operatorname{Cov}(W_b,D_i\mid A)=h_{i+1,b}-h_{i,b}\,.
$$
Hence the sum is $1/6-h_{ab}$. Finally $\mathbb E[(u_a-u_b)^2\mid A]$ equals the same conditional rounding variance, and each of $u_a,u_b$ given $A$ is uniform.

## Integer recursion over several levels

Proved at author level. Label the rows from top to bottom, $j=0,\ldots,p$, for an integer $p\geq1$. Use prefixes starting at zero and put $H_i^j=\sum_{r=0}^{i-1} I^j_r$, $e_i^j=\sum_{r=0}^{i-1}\{I^j_r\}$ and $Z_i^j=H_i^j-e_i^j$ for $i\geq0$. On row $j\geq1$ put $\theta_j=\{J^j_0\}$ with $J^j_0$ the vertical increment to row $j-1$. Conditional on the top profile $H^0$, all horizontal fractional increments below it and all $\theta_j$ are independent uniforms. This follows by the argument of 06, Step 2 conditioning at each stage on the weights on every preceding row, since the fresh $W$ row is independent of all these weights. For $i\geq0$ set
$$
 V_i=\min_{i\leq k_p\leq \cdots\leq k_1}\left[
 Z_{k_1}^0+\sum_{j=1}^p \lfloor\theta_j+e^{j-1}_{k_j}-e^j_{k_j}\rfloor\right]\,.
 \tag{IL3}
$$
Then $Z_i^p=V_i-V_0$ almost surely. Indeed, at a single step the nondecreasing integer $Z_i^j$ satisfies
$$
 Z_i^j\leq \lfloor J^j_0+H^{j-1}_k-e^j_k\rfloor\qquad(k\geq i)
$$
by $J^j_k=J^j_0+H^{j-1}_k-H^j_k\geq0$. Equality holds at the first $k\geq i$ with $N_k^j>0$ by recovery, since then $J_k^j<1$. Such indices exist since the law of large numbers gives $Z_i^j/i\to\mu-1/2>0$, using the product shift for $I$ and the independence of its fractional parts. Thus $Z_i^j$ equals the minimum over $k\geq i$ of $Z_k^{j-1}+\lfloor\theta_j+e^{j-1}_k-e^j_k\rfloor$ up to a constant independent of $i$. Iteration proves (IL3) with attained minima.

Proved at author level. Given the top profile, all fractional increments below it and all rotations except $\theta_j$, for $0\leq a<b<c$ we have
$$
 -\tfrac14\leq \operatorname{Cov}_{\theta_j}(Z_b^p-Z_a^p,Z_c^p-Z_b^p)\leq0\,.
 \tag{IL4}
$$
Indeed each individual $V_i$ is an integer nondecreasing in $\theta_j$ with range at most one by (IL3). Therefore $V_i$ is the sum of a constant and $\mathbf1_{\{\theta_j\geq s_i\}}$ up to null sets, for $s_i\in[0,1]$. Increments of consecutive indicators are signed indicators of intervals. If their signs agree, the intervals are disjoint up to endpoints. If the signs disagree, one is contained in the other. This gives the sign in both cases. Cauchy–Schwarz gives the size bound.

The effect after integrating all rotations is not recovered by summing (IL4). In particular, conditional means still depend on the other rotations.

## Integer paths

Proved at author level in [labels.md](labels.md). The attainable optimal terminal columns in the integer recursion seen from one start have law (IP1). For every single varied interior label, the entire rounded horizontal increment vector on a finite window varies by the signed location of one unit, giving conditional negative association. The forward representation (IP3) and (IP4) couples different starts by changes in the uniform service at the switch of the preferred predecessor. Distinct adjacent service differences have zero product at each common site. The averaged estimate (I3) remains open.

## Coupling in direction

Proved at author level in [stabilization.md](stabilization.md). For deterministic directions with strict support, the integer ascent problem has an almost surely stable point-to-point difference on a random open angular interval around that direction. The lifted cocycle in (IS2) has the ordinary uniform Busemann law, and different directions can be coupled to have integer differences on every edge. The iid field of real weights can vary with direction. No rate is obtained for the size of the angular interval or its stabilization level.

## Rotation of a lower set

Proved at author level in [cuts.md](cuts.md). The projection of a Busemann height onto the part varying under uniform rotation of all labels in a lower set has variance $1/12$ for every boundary separating its endpoints. Projections for different separating cuts have nonnegative covariance (IC2), while consecutive height differences projected under one common cut have nonpositive covariance (IC3). A Fourier argument gives the antichain variance bound (IC4). Summability of the cut overlaps remains unproved.

## Two-cut response

Proved at author level in [harmonics.md](harmonics.md). Every mixed moment $\mathbb E\exp(2\pi\mathrm i(mT_{x,S}-nT_{x,D}))$ at nonzero integer $m,n$ is real and has the weak sign of $mn$. For nested horizontal boundaries, the nearer clock as a function of rotating the farther lower set is finite valued, with values encountered once each in increasing cyclic order unless constant. Formula (IH2) computes the overlap covariance from this function alone. See [the numerical log](log.md) at P3 for a periodic diagnostic. No summability bound follows yet.

## The variance visible to separating cuts

Proved at author level in [obstruction.md](obstruction.md). The closed span of the oscillatory parts of all separating rotations sees exactly the conditional slab variance, bounded above by $Cn/\log(2n)$ using [the row estimate (SG1)](../sign/REPORT.md) after reflection. For any $n$ separating cuts the sum of their pairwise clock overlaps is at least $c n\log(2n)$ for large $n$. In particular the summability route in the closing sections of [cuts.md](cuts.md) and [harmonics.md](harmonics.md) fails on the actual uniform model. Products of different clocks and rotations meeting the quadrant at the second endpoint remain outside this argument.
