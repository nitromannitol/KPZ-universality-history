# A projective criterion for horizontal increments

Let $B$ be the Busemann cocycle of i.i.d. uniform vertex weights on $[0,1]$ at $\xi=(t_*,1-t_*)$, where $t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Put $I_j=B(je_1,(j+1)e_1)$, $X_j=I_j-\mu_1$ with $\mu_1=\mathbb E I_0$, $S_n=\sum_{j=0}^{n-1}X_j$, and $v(n)=\mathbb E S_n^2$. Use the existence, direction and moments at the scope of [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md). For $n\geq1$ define the two predictor norms by
$$
 b_n^+=\left\|\mathbb E[S_n\mid\sigma(I_j:j<0)]\right\|_2,\qquad
 b_n^-=\left\|\mathbb E\left[\sum_{j=-n}^{-1}X_j\,\middle|\,\sigma(I_j:j\geq0)\right]\right\|_2\,.
$$

## Proposition 1. Conditional Brownian limit

Author proof, conditional on the specified estimate and the author claims 01 and 04. Fix one of the two choices $b_n=b_n^+$ or $b_n=b_n^-$. Suppose there are constants $0\leq a<1/3$ and $C<\infty$ such that
$$
 b_{2^k}\leq C 2^{ka}\qquad\text{for every integer }k\geq0\,. \tag{J1}
$$
Then $v(n)/n$ converges to a finite positive limit $\sigma_B^2$, and
$$
 n^{-1/2} S_{\lfloor n\cdot\rfloor}\ \Longrightarrow\ \sigma_B W\quad\text{in }D[0,1]
$$
for standard Brownian motion $W$.

The invariance principle under summability is Peligrad and Utev, arXiv:math/0406606v2, Theorem 1.1, as used in [R17, after (BL16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/brownian-limit/REPORT.md). The positive limit follows by dividing the variance comparison by the sum of standard deviations and using [04, Theorem 1, (P2)](../../results/04-spread/proof.md). Compare [R38, Theorem 1(2)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization/REPORT.md), an unrefereed reduction using a separate lower covariance hypothesis. Here the exponent in (J1) excludes the fractional Gaussian examples of R38 compatible with (P2).

Proof. Step 1, proved under (J1), gives a limit with nonnegative variance. Write $Y_j=X_j$ for the first choice and $Y_j=X_{-1-j}$ for the second. Put $\mathcal F_k=\sigma(Y_j:j\leq k)$ and $A_n=\sum_{j=0}^{n-1}Y_j$. The sequence is stationary and ergodic since it is a factor of the product weights under the horizontal shift or its inverse. The tower property, the triangle inequality and stationarity give $b_{m+n}\leq b_m+b_n$. Choose $a<a'<1/3$. Decomposing $n$ in binary gives
$$
 b_n\leq C \sum_{k=0}^{\lfloor\log_2 n\rfloor}2^{ka'}\leq C' n^{a'},\qquad C'=C/(1-2^{-a'})\,.
$$
Thus $\sum_n n^{-3/2}b_n<\infty$. Peligrad and Utev, Theorem 1.1, applied to $Y_{i-1}$ at indices $i\geq1$, yields the functional limit for $A$ and convergence of $\mathbb E A_n^2/n=v(n)/n$ to $\sigma_B^2\in[0,\infty)$. The invariant sigma field is trivial by ergodicity.

Step 2, proved under (J1), excludes zero. Write $w_n=\sqrt{v(n)/n}$. Since $A_n$ is $\mathcal F_{n-1}$-measurable,
$$
 |w_{2n}^2-w_n^2|=\frac{|\mathbb E[A_n(A_{2n}-A_n)]|}{n}
 \leq w_n\,b_n/\sqrt n\,.
$$
If $w_n=0$, then $w_{2n}=0$. Otherwise divide by $w_n+w_{2n}$ to obtain
$$
 |w_{2n}-w_n|\leq b_n/\sqrt n\,. \tag{J2}
$$
If $\sigma_B=0$, then summing (J2) at $n,2n,4n,\ldots$ gives $w_n\leq C'n^{a'-1/2}/(1-2^{a'-1/2})$ for every $n$. This contradicts (P2) at $\beta=2a'<2/3$.

Step 3, proved, transfers the reversed functional limit. By stationarity the vector $(S_j)_{j=0}^n$ has the law of $(A_n-A_{n-j})_{j=0}^n$ under reversal. For polygonal interpolation, reversing the increments takes the path $u$ to $u(1)-u(1-\cdot)$, continuous in the uniform norm and preserving Brownian law. The distance between a scaled step path and its interpolation tends to zero in probability since
$$
 \mathbb P\left(\max_{0\leq j<n}|Y_j|>\varepsilon\sqrt n\right)
 \leq \varepsilon^{-2}\mathbb E\left[Y_0^2\mathbf1_{\{|Y_0|>\varepsilon\sqrt n\}}\right]\longrightarrow0
$$
for every $\varepsilon>0$. Convergence in the Skorokhod topology to a continuous path allows this uniform-norm mapping. $\square$

## Proposition 2. A criterion for reversed Gordin convergence

Author proof using 01. The following are equivalent.

1. The predictors $\mathbb E[\sum_{j=-n}^{-1}X_j\mid\sigma(I_i:i\geq0)]$ converge in $L^2$.
2. The sequence $b_n^-$ is bounded.
3. The limit inferior of $b_n^-$ is finite.

Compare [R37, (HL5) and Remark 3.1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), partially checked at [T1, claim 3](../../inputs/checks/2026-12-07-homogenization-lower-referee.md). This uses the natural filtration in reverse and the trivial tail in the product environment.

Proof. The first item implies the second, which implies the third. To prove the other implication, use the reversed $Y$ and $\mathcal F$ of Proposition 1. Let $U$ be the shift on functions satisfying $UY_j=Y_{j+1}$, so that $U$ is the pullback by translation of weights by $-e_1$. On $L^2_0(\mathcal F_{-1})$, the centered square-integrable functions, let $P h=\mathbb E[U h\mid\mathcal F_{-1}]$. By the tower property $P^m h=\mathbb E[U^m h\mid\mathcal F_{-1}]$ for each $m\geq1$. In particular
$$
 \|P^m h\|_2=\|\mathbb E[h\mid\mathcal F_{-1-m}]\|_2\longrightarrow0\,.
$$
Indeed $\mathcal F_{-1-m}=\sigma(I_i:i\geq m)$ is contained in the sigma field of the weights in columns at least $m$ since each increment is an almost sure point-to-point limit. The decreasing column tail is trivial by independence. The displayed limit follows from reverse martingale convergence.

Put $f=\mathbb E[Y_0\mid\mathcal F_{-1}]$. The predictor in item 1 is $h_n=\sum_{i=0}^{n-1}P^i f$, again by the tower property. Under item 3 some subsequence with $n\to\infty$ is bounded in the Hilbert space, and after further extraction converges weakly to a centered $h$. Since $(1-P)h_n=f-P^n f$ converges strongly to $f$, bounded linearity gives $(1-P)h=f$. Thus $h_n=h-P^n h$ converges strongly to $h$. $\square$

## Proposition 3. A lower bound for the spectral density

Author proof using 01. Define $w$ by
$$
 \mathbb E[X_0 X_k]=\int_{-\pi}^{\pi}e^{ik\theta} w(\theta)\,\frac{d\theta}{2\pi},\qquad k\in\mathbb Z\,.
$$
This density exists. For a constant $c>0$ depending on the selected law and direction it satisfies
$$
 w(\theta)\geq c |1-e^{i\theta}|^2\quad\text{almost everywhere},\qquad
 \underset{\theta\longrightarrow0}{\operatorname{ess\,lim\,inf}}\frac{w(\theta)}{|\theta|}=+\infty\,.\tag{J3}
$$
The second assertion means that for every finite $M>0$ there is a $\delta>0$ such that $w(\theta)\geq M|\theta|$ almost everywhere on $0<|\theta|<\delta$.

The method is to test all translates of a horizontal increment against centered site weights simultaneously. Their scalar products are differences of nonnegative responses. The response calculation is the one in [02, (V9) to (V11)](../../results/02-variance/proof.md). Here the test varies with frequency and with the row of the site. The estimate uses the run and auxiliary-direction bounds of [01, (M1), (M3) and (M4)](../../results/01-moments/proof.md).

Proof. Step 1, proved, records the shift decomposition. Let $\nu$ be the law of the outward ray $(I_i)_{i\geq0}$, let $\mathcal H=L^2_0(\nu)$ be its centered complex Hilbert space, and let $S$ drop the first coordinate in the argument of a function. This is an isometry by stationarity. The intersection of the ranges $S^m\mathcal H$ is zero by the column tail argument of Proposition 2. Thus with $\mathcal K=\mathcal H\ominus S\mathcal H$ and $\Pi=1-SS^*$ every $u\in\mathcal H$ has an orthogonal expansion
$$
 u=\sum_{j\geq0}S^j u_j,\qquad u_j=\Pi(S^*)^j u\in\mathcal K\,.
$$
Indeed the partial sum up to $m-1$ equals $u-S^m(S^*)^m u$, and the last term is the projection onto $S^m\mathcal H$. Define $F_u(z)=\sum_{j\geq0}u_j z^j$ for $|z|<1$, with boundary function given by $L^2$ convergence of the series on the unit circle. For $h$ the centered first coordinate $I_0-\mu_1$, Parseval's identity gives $w(\theta)=\|F_h(e^{i\theta})\|_{\mathcal K}^2$. All scalar variables in the original field are real, so this choice is even.

Step 2, proved, gives a nonnegative family of responses. Choose the path $\Gamma_0$ from zero that takes the recovering outgoing step at each vertex. Ties have probability zero because the difference of the two candidate successor heights uses independent continuous weights at the successors conditional on later levels. Let $\psi(s)=s(1-s)$ for $s\in[0,1]$. For every integer $r\geq0$ and $k\geq0$ let
$$
 q_r(k)=\mathbb E\left[\psi(\omega_{(k,r)})\mathbf1_{\{(k,r)\in\Gamma_0\}}\right],
 \qquad q_r(k)=0\quad\text{for }k<0\,.
$$
Then
$$
 \mathbb E\left[(2\omega_{(k,r)}-1)X_0\right]=q_r(k)-q_r(k-1)\,.\tag{J4}
$$
For completeness, fix a level $l>k+r+1$ and write the height at either start $0,e_1$ relative to a common vertex on level $l$ as the maximum of the passage to each reachable point on that level, omitting the final weight, plus its cocycle height relative to the reference. This follows by additivity, domination and one recovering path. The terminal differences depend only on levels at least $l$. Conditional on them the maximizing prefix is unique almost surely, since different paths to level $l$ differ on vertices below it except when only the last step differs. For the latter possibility the terminal heights of two distinct endpoints differ almost surely, by conditioning on levels strictly above $l$ and using the endpoint weights. Thus the derivative in the chosen weight is the indicator of use of that vertex, almost surely. The maxima are Lipschitz in the weight, so integration by parts against $\psi$ and translation of the second start give (J4). At $k<0$ the independence of all sites to the left gives the same formula.

Step 3, proved, bounds the number of sites on the first $T$ rows, where $T$ is a positive integer. Write $K_T$ for the first arrival column of $\Gamma_0$ at row $T$. It is finite by (M1) at all the countably many starts. For each fixed $p\geq1$ there is a finite constant $C_p$ with
$$
 \mathbb E K_T^p\leq C_p T^p\,.\tag{J5}
$$
Let $t=t_*$. Fix an auxiliary $s>t$ as in 01, Step 1, with the axes interchanged, and choose $\eta>0$ so that $\mu_1(s)>1/2+2\eta$. By the horizontal version of (M4) and monotonicity in the direction,
$$
 \mathbb P\left(B(0,ue_1)<(1/2+\eta)u\right)
 \leq C u^{-1/3}\sqrt{\log(2u)}\qquad(u\geq1)\,.
$$
On $K_T\geq u$, the path first reaches column $u$ at some $y<T$, giving $L(0,(u,y))=B(0,(u,y))\geq B(0,ue_1)$ by nonnegativity. Here $L$ omits the endpoint. For $u\geq C_0 T$, continuity at the axis makes $g(u,y)\leq (1/2+\eta/2)u$ if $C_0$ is sufficiently large. By (M3), a union over these $T$ heights therefore gives
$$
 \mathbb P(K_T\geq u)\leq C u^{-1/3}\sqrt{\log(2u)}+2T e^{-c u}\qquad(u\geq C_0 T)\,.
$$
There is a second bound at $u\geq T^{1+\epsilon}$ for each $\epsilon>0$. Before and including the $u$th horizontal step, some row must contain at least $\lfloor u/T\rfloor$ consecutive recovering horizontal steps. Applying (M1) with $\alpha=1/10$ at the at most $(u+1)T$ possible starts gives $\mathbb P(K_T\geq u)\leq C_\epsilon\exp(-c_\epsilon u^{\alpha\epsilon/(1+\epsilon)})$. Summing the first bound against $p u^{p-1}$ between $C_0 T$ and $T^{1+\epsilon}$ costs at most $C_p T^{(p-1/3)(1+\epsilon)}\sqrt{\log(2T)}+C_p$. Choose $0<\epsilon<1/(3p)$ and use the second bound above this range to obtain (J5). In particular each $q_r$ is summable.

Step 4, proved, turns the responses into a spectral bound. Let $Q_r(z)=\sum_{k\geq0}q_r(k)z^k$. The variables $\sqrt3(2\omega_{(k,r)}-1)$ over all sites are orthonormal. Bessel's inequality applied to $p(S)h$ for a polynomial $p$, (J4) and Parseval give, for every integer $T\geq1$,
$$
 \int |p(z)|^2 w(\theta)\,\frac{d\theta}{2\pi}
 \geq 3\int |p(z)|^2 |1-z|^2\sum_{r<T}|Q_r(z)|^2\,\frac{d\theta}{2\pi},\qquad z=e^{i\theta}\,.
$$
The integrals here and below are over $[-\pi,\pi]$. Testing with $p(z)=m^{-1/2}\sum_{j=0}^{m-1}e^{-ijx}z^j$ and applying Fejér convergence at Lebesgue points gives
$$
 w(\theta)\geq3 |1-z|^2\sum_{r<T}|Q_r(z)|^2\quad\text{for all }T\geq1\text{ simultaneously almost everywhere}.\tag{J6}
$$

Step 5, proved, gives the first inequality in (J3). Put $A_i=B((i,1),(i+1,1))$, $J_i=B((i,0),(i,1))$ and $W_i=\omega_{(i,0)}$. Recovery and additivity give
$$
 J_i=W_i+(J_{i+1}-A_i)^+,\qquad I_i=W_i+(A_i-J_{i+1})^+\,.\tag{J7}
$$
The input $A$ is independent of $W$. Iterating the first formula to the first recovering vertical step along row zero gives
$$
 J_i=\max_{k\geq i}\left(\sum_{j=i}^k W_j-\sum_{j=i}^{k-1} A_j\right)\,.\tag{J8}
$$
Indeed domination gives the lower bound on $J_i$ for each $k$, and (M1) makes the exit finite. Thus $I_0$ is nonincreasing in each $W_k$ for $k\geq1$. For $k=1$ the derivative in $W_1$ is $-\mathbf1_{\{A_0>J_1\}}$ almost surely, since $J_1-W_1$ is independent of $W_1$. This event has positive probability because $\mathbb E I_0>1/2$. Consequently $a_k=q_0(k)-q_0(k-1)$ is nonpositive for $k\geq1$ with $a_1<0$, by (J4) and integration by parts. Since $q_0$ is summable, $\sum a_k=0$. For $0<|\theta|\leq\pi$ this gives
$$
 \operatorname{Re}[(1-z)Q_0(z)]=\sum_{k\geq1}(-a_k)(1-\cos(k\theta))\geq (-a_1)(1-\cos\theta)>0\,.
$$
Also $Q_0(1)\geq q_0(0)=1/6$. By continuity $\inf_{|z|=1}|Q_0(z)|>0$, proving the first statement by (J6).

Step 6, proved, gives the second inequality in (J3). Put $\rho=t/(1-t)$. For every $b>0$,
$$
 \sum_{r<T}\sum_{|k-\rho r|>bT}q_r(k)=o_b(T)\,.\tag{J9}
$$
To see this, first restrict to $0\leq k\leq CT$. For integer sites in this box the maximum of $|B(0,(k,r))-\mu_1 k-\mu_2 r|/T$ tends in probability to zero. At a fixed mesh point rounded to integers this follows by splitting first along the horizontal axis and then vertically, using the ergodic theorem and stationarity for the translated sum. A fixed mesh of sufficiently small spacing suffices by monotonicity of $B$ in both coordinates. The maximum of $(L(0,(k,r))-g(k,r))/T$ tends to zero in probability by (M3) and a union bound. At every site counted by (J9) in the box the tangent deficit is at least $(1-t)^2 b^2 T/(C+1)$ by 01, Corollary 2. Hence the probability of any visit there tends to zero, since $L=B$ on the path. The total number of vertices on rows $0,\ldots,T-1$ is $K_T+T$, with second moment at most a constant times $T^2$ by (J5). Cauchy–Schwarz handles visits in the box. The omitted mean divided by $T$ is at most $C'/C$ by (J5) with $p=2$, so letting $C$ increase proves (J9).

For some $c_0>0$ and all sufficiently large $T$ we have $\sum_{r<T}\sum_k q_r(k)\geq c_0 T$. Indeed choose $\delta>0$ such that $p=\mathbb P(\psi(W_0)<\delta)<1/64$. The probability of a path of $T$ vertices from zero with at least half of them having $\psi<\delta$ is at most $(4\sqrt p)^T$ by counting both paths and subsets. The first $T$ path vertices are on the chosen rows. This proves the bound, for example with $c_0=\delta/4$.

Fix $A\geq1$ and take $T=\lfloor A/|\theta|\rfloor$. On $|k-\rho r|\leq T/(2A)$ one has $\cos(\theta(k-\rho r))\geq1/2$. By (J9) the sum of $\operatorname{Re}[e^{-i\theta\rho r}Q_r(z)]$ over $r<T$ is at least $c_0 T/4$ for all sufficiently small nonzero $|\theta|$, with threshold depending on $A$. Cauchy–Schwarz gives $\sum_{r<T}|Q_r(z)|^2\geq c_0^2 T/16$. Since $|1-e^{i\theta}|\geq2|\theta|/\pi$ and $T\geq A/(2|\theta|)$, (J6) gives $w(\theta)\geq c_1 A|\theta|$ almost everywhere near zero, with $c_1=3c_0^2/(8\pi^2)$ independent of $A$. $\square$

## What remains open

The conditional estimate (J1) has not been proved here. The first missing step for reversed Gordin convergence is even one unbounded sequence of lengths for which the norms $b_n^-$ are bounded above by a common finite constant. Conditioning on all weights in the supporting quadrant cannot justify that step by a distribution-independent estimate. [R34, Theorem 2(1)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/h1-testbed/REPORT.md) shows that in the exponential model the quadrant predictors have norm of order $\sqrt n$, while the natural reversed predictors vanish.

