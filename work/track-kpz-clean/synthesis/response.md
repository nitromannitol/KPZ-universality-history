# An equilibrium test using only two-point functions

Let $\eta_i$ be the increments of a translation invariant row of slope $q$, with mean $q$. In continuous space take increments on unit intervals. Write $\xi_i=\eta_i-q$ and $X_m=\sum_{i=1}^m \xi_i$. In a block of $m$ sites multiply the equilibrium law by $\exp(\sum_i h_i \xi_i)$ and normalize. Denote covariance for this law by $C_{ij}(h)$. This is a change of the initial measure only. It makes sense without a Gibbs description and without any response of the dynamics to a change of density.

## The result

**Proved under the stated static hypotheses.** Suppose that for some $a>0$ the normalization is finite when $\max_i |h_i|\leq 2a/\sqrt m$. In an open interval of slopes containing $d$, suppose that for all $m\geq1$ and constant fields $|h|\leq a/\sqrt m$,
$$
 \operatorname{Var}_{h} X_m\leq C m\,.
 \tag{SR1}
$$
At slope $d$ alone assume
$$
 \liminf_{m\to\infty} m^{-1}\operatorname{Var}_0 X_m>0,\qquad
 \frac1m\sum_{1\leq i,j\leq m,\,|i-j|\geq R}|C_{ij}(h)|\leq e(R)
 \quad\text{for }\max_i|h_i|\leq a/\sqrt m\,,
 \tag{SR2}
$$
where $e(0)<\infty$ and $e(R)\to0$. For (SR2) one can allow a separate bound $e_n(R)$, still tending to zero, for fields constant on each of $n$ consecutive intervals, for every fixed $n$. Then
$$
 D=\sum_{j\in\mathbb Z} C_{0j}(0)\in(0,\infty),\qquad
 \|X_m\|_k\leq C_k\sqrt m,\qquad
 \frac{X_{\lfloor mt\rfloor}}{\sqrt m}\ \Longrightarrow\sqrt D B(t)\,,
 \tag{SR3}
$$
where the sum and convergence refer to slope $d$. Use signed sums on the negative axis and interpolate. The convergence holds locally uniformly in law and $B$ is standard two-sided Brownian motion. The moment bound holds uniformly on the given interval for every real $k\geq1$.

**Conditional consequence.** In [Theorem 1.1 of the common draft](../manuscript/unified/unified.pdf) these tests give both spatial estimates on equilibrium rows. Retain the unit space-time oscillation bounds, existence and stationarity, the local dynamics, the growth rate and the estimate on maxima. The static tests do not assert these properties. With continuous space the unit oscillation bound controls interpolation, since the maximum over $O(m)$ unit intervals divided by $\sqrt m$ tends to zero in probability by a moment above two.

The variance and scaling parameters in [Spohn, Section 2](https://arxiv.org/pdf/1201.0645) motivate the test. The proof below uses only differentiation and independence of limiting increments.

## Proof

**Proved.** Integrate (SR1) twice from zero. The log moment generating function of $X_m/\sqrt m$ is bounded by $C z^2/2$ for $|z|\leq a$. Thus one can take $C_k=a^{-1}(2\Gamma(k+1)\exp(Ca^2/2))^{1/k}$. The same estimate on all intervals gives tightness of the interpolations by any moment above two. In fact the $L^k$ norm of an interpolated increment over length $u$ in scaled units is bounded by $3C_k\sqrt{u}$, by splitting at the two extreme mesh points in that interval. By stationarity at zero field, the left side of the covariance bound is the sum of $|C_{0j}(0)|(1-|j|/m)_+$ over $|j|\geq R$. Monotone convergence gives absolute summability. Consequently $m^{-1}\operatorname{Var}_0 X_m$ tends to $D$.

**Proved.** Take finitely many disjoint subintervals of the block with mutual gaps at least $\delta m$ for fixed $\delta>0$. Let $F(z)$ be the log moment generating function of their respective centered sums divided by $\sqrt m$. If $\max |z_i|\leq a$, then each mixed second derivative for a distinct pair has absolute value at most $e(\lfloor\delta m\rfloor)$ by (SR2). Integrating along coordinate segments gives
$$
 \left| F(z)-\sum_i F(z_i{\bf e}_i)\right|
 \leq e(\lfloor\delta m\rfloor)\sum_{i<j}|z_i z_j|\,.
 \tag{SR4}
$$
For $n$ intervals and $\max|z_i|< a/(2n)$, Hölder's inequality and the scalar bound give uniform integrability of the exponential. Along a subsequence with a continuous limit, the moment generating function factors near zero. This proves independence. Translating and rescaling the containing block gives independence for any disjoint intervals with positive gaps. Let the gaps decrease to zero to include adjacent intervals.

**Proved.** Each limit has stationary centered increments, variance $D u$ on intervals of length $u$, and third absolute moment at most $(3C_3)^3 u^{3/2}$. Divide such an interval into $n$ equal intervals. Independence and Taylor expansion of the characteristic functions give the Gaussian characteristic function in the limit, with total third-order error $O_z(u^{3/2}n^{-1/2})$. The laws on both sides of zero follow by repinning.

## Checks and variants

**Proved.** Only the sum of the covariances between two separated intervals under the fields in (SR4), divided by $m$, has to vanish. With that signed condition, also assume $\operatorname{Var}_0 X_m/m\to D>0$. No decay rate in $m$ is needed. A rate uniform over arbitrarily many steps in (SR2) is unnecessary. If the finite dimensional laws are given without exponential moments, another sufficient condition is summability of the ordinary covariances at slope $d$, with positive sum, and the following bounds on the joint cumulants $c_j$ at zero field. For each integer $j\geq3$ assume
$$
 \sum_{|i_2|,\ldots,|i_j|\leq m}|c_j(0,i_2,\ldots,i_j)|=o(m^{j/2-1})\,.
 \tag{SR5}
$$
Use bounded ratios in place of little $o$ uniformly at nearby slopes, and a uniform bound on $\operatorname{Var} X_m/m$. Indeed the cumulant of order $j$ of every step-weighted sum divided by $\sqrt m$ is bounded by the left side of (SR5) times $m^{1-j/2}$ and the $j$th power of the largest step weight in modulus. Expanding moments by partitions gives bounded even moments. At $d$ only pairings survive, with Brownian covariance by polarization. Gaussian moments determine the law. The same interpolation argument gives process convergence. This version assumes existence of each of the indicated moments.

**Proved.** The row assumptions can be checked on finite rings before taking a limit. For each fixed $m$, take a sequence of translation invariant laws on larger rings with mean $q_N\to q$ and a common subsequential local limit. Use the bounds (SR1) and (SR2) uniformly for $m\leq m_N$ where $m_N\to\infty$, and the variance lower bound for $m$ large within this range. Then the limit satisfies the tests, with $a$ decreased, provided the tilted moments on fixed blocks converge. For bounded spins this passage is immediate. For unbounded spins a uniform exponential moment of $\sum_{i=1}^m|\xi_i|$ at parameter $2a/\sqrt m$ for each fixed $m$ suffices. It also follows if (SR2) with $R=0$ holds for all fields at twice the radius and all required slopes, by bounding each of the $2^m$ exponentials of signed sums separately. An estimate $|C_{ij}(h)|\leq K(\exp(-c|i-j|)+1/N)$ in these blocks gives the required covariance tails when $m_N=\lfloor\sqrt N\rfloor$. For $R>0$ the second term contributes at most $K/R$ since the sum vanishes for $R\geq m$. This permits a conservation constraint on a ring. Passage of stationarity to the infinite dynamics requires local convergence of those dynamics as well.

**Proved.** Suppose the increments are bounded functions $f$ of a stationary Markov chain on a finite set, with transition probabilities in $[\epsilon,1]$, uniformly in the slope. After multiplication by the field, its conditional transition matrices in a block are of the form
$$
 P_i(x,y)=\frac{P(x,y) w_i(y)}{\sum_z P(x,z)w_i(z)}
 \geq\epsilon\frac{w_i(y)}{\sum_z w_i(z)}\,,
 \tag{SR6}
$$
where $w_i>0$ includes the weights from later sites. The common mass at each step contracts the range of a bounded function by a factor at most $1-\epsilon$. Conditioning on the earlier state therefore bounds the absolute covariance by $\operatorname{osc}(f)^2(1-\epsilon)^{|i-j|}$. This proves both upper bounds. If $f$ is nonconstant then the zero-field variance grows at least linearly. Condition on all odd sites and the exterior of the block. The interior even sites are independent and each state at one such site has conditional probability at least $\epsilon^2$, by the formula for a two-step bridge. Each contributes at least $\epsilon^4\operatorname{osc}(f)^2$ to the conditional variance. The same computation applies to uniformly positive transfer matrices by absorbing the same future weights.

**Proved obstruction.** Using only zero-field covariances in (SR2) would not suffice. Indeed let $\eta_i=A G_i$ with independent standard normal $G_i$ and an independent shared variable $A$ equal to $1$ or $2$ with equal probabilities. Then every off-diagonal covariance vanishes and (SR1) holds for all $m$ with one constant. Every normalized block sum has the same non-Gaussian mixture law. Under a uniform field $z/\sqrt m$ the weights of the two values of $A$ are proportional to $\exp(z^2 A^2/2)$, so for distinct indices the covariance is $z^2\operatorname{Var}_{h}(A^2)/m$. Thus (SR2) detects the failure at any nonzero $z$. This example concerns spatial tests only and makes no assertion about a stationary growth model.

**Proved obstruction with an ergodic row.** Even a bounded, stationary, ergodic sequence of pairwise independent increments can satisfy (SR1) and have no Brownian limit. We use the Rudin–Shapiro construction. [Grimm and Baake, Section 3.1](https://arxiv.org/pdf/0808.0094) compare its two-point function with the Bernoulli chain. Here is a direct proof of all the properties we need.

Start with $P_0=Q_0=1$ and form polynomials
$$
 P_{k+1}=P_k+z^{2^k}Q_k,\qquad Q_{k+1}=P_k-z^{2^k}Q_k\,.
 \tag{SR7}
$$
Consider the four words of coefficients of $\pm P_k,\pm Q_k$ of length $2^k$. At the next level the word types $P,Q,-P,-Q$ are concatenations of types $(P,Q),(P,-Q),(-P,-Q),(-P,Q)$ respectively. For each fixed binary pattern of length $l$, its frequencies, given by internal counts divided by $2^k$, form a vector on the four types. Each new vector equals the average over the two children in each type plus an error at most $(l-1)2^{-k-1}$. The matrix of this averaging is doubly stochastic and its third power has every entry at least $1/8$. Hence the mean converges by summability and the range tends to zero by contraction every three steps. The limiting frequencies determine a stationary law, for instance by taking the local limit from uniformly chosen origins in the words. The law is ergodic. Indeed in any long window in the support, throw away at most $2^{k+1}$ sites at the ends to tile the remainder by words of level $k$. The frequency of a fixed pattern differs from a convex combination of the four frequencies by at most $O(l2^{-k}+2^k/\text{length})$. Let first the window length and then $k$ tend to infinity. Uniform convergence of the spatial averages of all cylinder indicators implies ergodicity by approximation.

The symmetry between words and their negatives gives mean zero. On the unit circle $|P_k|^2+|Q_k|^2=2^{k+1}$ by the recursion. The coefficient of every nonzero lag vanishes in the sum of their autocorrelations. Passing to limiting frequencies gives zero correlation at every nonzero lag, hence pairwise independence for the binary variables. At $z=1$ the same identity bounds the sum on each aligned block of length $2^k$ by $\sqrt{2^{k+1}}$. An interval of length $m$ in a word is a union of maximal aligned dyadic blocks with at most two of each length. Thus $|X_m|\leq 2\sqrt{2m}/(1-2^{-1/2})$ on the support. The bound gives (SR1) even under arbitrary fields. It also precludes convergence of $X_m/\sqrt m$ to a nondegenerate Gaussian. This refutes the static inference with zero-field two-point information, leaving open what the dynamics by themselves might force.
