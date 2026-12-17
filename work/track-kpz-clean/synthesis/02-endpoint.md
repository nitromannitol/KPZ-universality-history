# Brownian comparison by moving the last endpoint

Let $H=(H_i)_{i\in\mathbb Z}$ be a random height profile, possibly depending on a large even integer $n$. Assume stationary increments $J_i=H_{i+1}-H_i$ of mean $e$ with $\|J_0\|_2\leq C$. Put $Y_i=H_i-H_0-ei$ and
$$
 P(h)_i=(h_i-h_0-ei)/\sqrt n\qquad (|i|\leq n).
$$
At the translation of site $j$, let $Q^{j,t}_l$ equal $H_{l+1}$ for $l<j$, $H_j+tJ_j$ for $l=j$, and $H_l$ for $l>j$. For finite signed measures $A_{lj}$ on profiles, with $l<j$, assume the translation identity
$$
 \mathbb E\left[J_j\int_0^1 T(Q^{j,t})\,dt\right]
 =e\mathbb E T(H)-\sum_{l<j} A_{lj}(\partial_l T)+r_j(T),
 \qquad |r_j(T)|\leq Cn^{-2}\operatorname{Lip}_\infty(T).
 \tag{E1}
$$
Only tests on $[-n,j]$ with $-n<j<n$ are required. They are $C^1$, invariant under constant additions and have bounded first partials. For $0<\delta<1/4$ assume there is a number $q_n$ and there are nonnegative errors $\eta_{lj}$ such that
$$
 \left|A_{lj}(g\circ P)-q_n\mathbb E g(P(H))\right|
 \leq\eta_{lj}(\|g\|_\infty+\operatorname{Lip}_\infty g),
 \qquad
 \max_{-n\leq l<n}\sum_{l<j<n}\eta_{lj}\leq Cn^{1-\delta}.
 \tag{E2}
$$
The test $g$ may vary with the pair. For signed measures this hypothesis controls the sum of errors before cancellation across pairs.

**Proposition, proved under (E1) and (E2).** Write $D_n=e^2+2q_n$. If $\sup_n|q_n|<\infty$, $D\geq0$ and $|D_n-D|\leq Cn^{-\delta}$, then on every grid of $m+1$ ordered sites of $[-n+1,n]$ the vector of consecutive increments of $Y/\sqrt n$ differs from that of $\sqrt{D/n}\,W$ by at most
$$
 C\left(\sigma\sqrt m+n^{-\delta}m\sigma^{-2}\right)
 \tag{E3}
$$
in expectations of all functions that are one-Lipschitz in the supremum norm of the partial sums, for $0<\sigma\leq1$. Here $W$ is standard two-sided Brownian motion pinned at zero. Constants depend only on the constants in the assumptions and the bound on $|q_n|$. The variance estimate below precedes any bound on $q_n$.

The lattice inputs are the ordered translation identities of released LPP (4.8) and FPP (10.10). In the test at $j$ put every earlier observation one station to its left. During the translation these observations are exactly at the desired sites. Before the translation stationarity shifts the whole vector one step, giving exactly the same earlier observations and the new last endpoint. Thus the mean slope contributes a scalar Taylor remainder. Only consecutive differences and their Gaussian counterparts are needed.

## The endpoint identity

**Proved under (E1).** Fix distinct $-n<a_0<\cdots<a_{k-1}\leq j<n$. Let $X_j=(Y_{a_0},\ldots,Y_{a_{k-1}},Y_j)/\sqrt n$ and write $u$ for the last unit vector. Let $f$ be invariant under adding a constant to all arguments, with bounded second and third partials. Number the arguments from $0$ to $k$ and put $h=e/\sqrt n$. Define
$$
 z(Q)=(P(Q)_{a_0-1}-h,\ldots,P(Q)_{a_{k-1}-1}-h,P(Q)_j).
$$
Then
$$
\begin{aligned}
 \mathbb E[f(X_{j+1})-f(X_j)]
  ={}&\frac{e^2}{n}\int_0^1 t\,\mathbb E f_{kk}(X_{j+1}+th u)\,dt\\
     &-\frac1n\sum_{i<k}A_{a_i-1,j}(f_{ik}\circ z)
     +\frac{r_j(f_k\circ z)}{\sqrt n}.
\end{aligned}
\tag{E4}
$$
For nonintegrable absolute levels the formula uses differences only. In applications all differences have second moments.

Indeed use $T=f_k\circ z$. The pin does not affect $T$ or its derivatives. Along the segment its arguments modulo constants are $X_j+tJ_j u/\sqrt n$. Divide (E1) by $\sqrt n$ and integrate this derivative, obtaining the difference between $f(X_{j+1}+hu)$ and $f(X_j)$. By stationarity $z(H)$ has the law of $X_{j+1}+hu$ modulo constants. To see this, use $H_{a_i-1}-ea_i$ and $H_j-ej$ as the unpinned numerators and shift all indices up one. Subtract the difference between $f(X_{j+1}+hu)$ and $f(X_{j+1})$. For $w(t)=f(X_{j+1}+th u)$ the scalar remainder is $w'(1)-w(1)+w(0)=\int_0^1t w''(t)\,dt$, for either sign of $e$.

**Variance, proved under (E1)–(E2) and finite second moments.** Take $k=1$, $a_0=0$ and $f(x)=(x_1-x_0)^2$. The two second derivatives are constant. Summing (E4) from $j=0$ to $b-1$ gives
$$
 \left|\frac{\mathbb E Y_b^2}{n}-\frac{b}{n}D_n\right|\leq Cn^{-\delta}
 \qquad(1\leq b\leq n).
 \tag{E5}
$$
There is no error term proportional to $|q_n|$.

## Comparison with one Gaussian step

**Proved under the hypotheses of the proposition.** Let $M_2$ bound the second partials, $M_3$ their Lipschitz constants in the supremum norm and $M_1$ the Lipschitz constants of the first partials. Replace the signed measures in (E4) using (E2). Their ordinary terms combine since $\sum_{i<k} f_{ik}=-f_{kk}$, and their arguments have the law of $X_{j+1}+hu$ modulo constants. Replacing this vector and the arguments of the scalar remainder by $X_j$ costs at most $CM_3 n^{-3/2}$ in total because only the final coordinate moves. The function of the normalized profile in (E2) has Lipschitz constant at most $M_3$. A centered Gaussian increment $\zeta$ of variance $D/n$, independent of the profile, gives the same second derivative term by Taylor expansion. Consequently
$$
\begin{aligned}
 &\left|\mathbb E f(X_{j+1})-\mathbb E f(X_j+\zeta u)\right|\\
 &\quad\leq C\left[M_3n^{-3/2}+M_2 n^{-1-\delta}
       +\frac{M_2+M_3}{n}\sum_{i<k}\eta_{a_i-1,j}
       +M_1 n^{-3}\right].
\end{aligned}
\tag{E6}
$$

To prove (E3), enumerate the sites $a_0<\cdots<a_m$. Smooth the given function of the $m$ successive differences by adding independent $N(0,\sigma^2)$ variables to these differences. In both laws the error is at most $2\sigma\sqrt m$ by the maximal inequality for Gaussian partial sums. The unsmoothed test is Lipschitz with constant two in the supremum norm of the site values, since partial sums subtract the first value. A change in any one observed site changes at most two differences with coefficients of modulus one. The same holds at an intermediate step, with all later completed sites moving by the same amount as the current endpoint. Move each derivative onto the Gaussian density of the differences. The first and second directional derivatives of that density along these vectors have first norms at most $C/\sigma$ and $C/\sigma^2$, respectively, by the one- and two-coordinate Gaussian integrals. Taking a finite difference in all the site values at once inside each integral uses the original Lipschitz bound two. This gives $M_1+M_2\leq C/\sigma$ and $M_3\leq C/\sigma^2$, independently of $m$. Averaging over independent future Gaussian gaps preserves the estimates.

For $a_{k-1}\leq j\leq a_k$ take the consecutive differences through $a_{k-1}$, use $Y_j/\sqrt n$ as the current last value and complete that gap with independent Gaussian increments over $a_k-j$ steps. All subsequent gaps are Gaussian and independent. Average the smoothed test over this remaining Gaussian randomness. Comparing $j$ to $j+1$ uses (E6) with the common future from $j+1$ onward. At the start of a new gap the moving coordinate duplicates the preceding one, so the two constructions agree exactly at the join. Over the entire telescoping sum there are at most $2n$ steps. For each earlier site the indices $j$ are distinct, so the sum of its errors is at most $Cn^{1-\delta}$ by (E2). Hence (E6) sums to at most $Cn^{-\delta}m\sigma^{-2}$. This proves (E3).

## From a grid to the whole profile

**Proved under (E1)–(E2) and the following moment and approximation assumptions.** Suppose a single process $Z$ has stationary centered increments, $Z_0=0$ and $V(k)=\mathbb E Z_k^2\geq k^{1-o(1)}$ uniformly in the fixed label range. For each $n$ assume a coupling with
$$
 \max_{|i|\leq n}\|Y_i-Z_i\|_2\leq Cn^{1/8},
 \qquad
 \left\|\max_{|i|\leq n}(|Y_i|+|Z_i|)\right\|_4\leq Cn.
 \tag{E7}
$$
A fixed overall sign of $Z$ is immaterial. Then for $p=2+\delta/4$, $D=\lim_k V(k)/k$ exists, $0<c\leq D\leq C$, and
$$
 |D_n-D|+|V(n)/n-D|\leq Cn^{-\delta},\qquad
 \|Z_k\|_p\leq C\sqrt{|k|}\quad(k\in\mathbb Z).
 \tag{E8}
$$
The first estimate for $V(n)$ also holds for odd $n$. On $[-N,N]$ the first Wasserstein distance in the supremum norm between the laws of $Z$ and $\sqrt D W$ on integer sites is at most $C N^{1/2-\gamma}$ with $\gamma=\delta(1/2-1/p)/4$.

**Variance limit.** For $n/2\leq b\leq n$ the estimates (E5) and (E7) imply
$$
 \left|\sqrt{1+(D_n)_+}-\sqrt{1+V(b)/b}\right|\leq C n^{-\delta}.
$$
Indeed the first square root is within $Cn^{-\delta}$ of $\sqrt{1+\mathbb E Y_b^2/b}$ by (E5), and the Euclidean norm inequality gives $Cn^{-3/8}$ for the remaining difference. The intervals for $n$ and any even $n'\in[n,2n]$ overlap at $b=n$. Compare successive doublings and one final factor of at most two. Summing the geometric errors gives a uniformly bounded limit with error $O(n^{-\delta})$ using a fixed initial radius and (E7). Squaring back gives (E8) for the variances since $D_n\geq-Cn^{-\delta}$ by (E5). Take $n=2b$ for arbitrary $b$. The lower bound on $V(b)$ at a single sufficiently large fixed $b$ gives a uniform positive lower bound on $D$.

**An exponent above two.** Put $\rho=\delta/4$. For $k=1$, $a_0=0$, move the endpoint to $n$. Use the one-variable test of the difference whose even convex function $u$ satisfies
$$
 u(0)=u'(0)=0,\qquad u''(x)=(1+x^2)^{\rho/2}\chi(x/n^2),
$$
where $\chi$ is smooth, even, between zero and one, equal to one on $[-1,1]$ and zero outside $[-2,2]$. In (E6) the Gaussian completion of each remaining gap preserves $M_1+M_2\leq Cn^{2\rho}$ and $M_3\leq C$. Thus the sum of errors is $O(n^{2\rho-\delta})$. The Gaussian expectation is bounded since $u(x)\leq C(x^2+|x|^{2+\rho})$. For $|x|\leq n^2$, $u(x)\geq |x|^{2+\rho}/((1+\rho)(2+\rho))$. For $X=Y_n/\sqrt n$, (E7) gives $\mathbb E[|X|^p\mathbf1_{|X|>n^2}]\leq Cn^{-2+2\rho}$. This proves $\|Y_n\|_p\leq C\sqrt n$. The same proof at every $n/2\leq b\leq n$ uses a Gaussian of variance $bD/n$. Interpolate the error in (E7) with its fourth norm bound using second-norm weight $(2-\rho)/(2+\rho)>4/7$ to obtain $\|Y_b-Z_b\|_p\leq C\sqrt n$. Stationarity covers negative $b$.

**Interpolation of the spatial grid.** Take $n=2N$ and a rounded uniform grid on $[-N,N]$ containing zero and both endpoints with $m\asymp n^{\delta/4}$ gaps. A one-Lipschitz function on the full normalized profile evaluated by extending the nearest left grid value has Lipschitz constant at most two in partial sums, since pinning subtracts their value at zero. Use (E3) at $\sigma=1/m$ and (E7) at the grid sites. The error is bounded by
$$
 C(m^{-1/2}+n^{-\delta}m^3+mn^{-3/8}).
$$
On each interval of $l$ consecutive stations the maximum from its left endpoint has $p$-norm at most $C\sqrt l$ in either original process. Indeed at dyadic depth $j$ on an enclosing interval whose length is the next power of two, the maximum of the $2^j$ increments has $p$-norm at most $C\sqrt l\,2^{-j(1/2-1/p)}$ by (E8). Sum in $j$. Taking the maximum over the grid gaps by summing $p$th moments costs $C m^{1/p-1/2}$ in normalized units. This proves the assertion for Lipschitz tests. Equality with the infimum over couplings follows by the finite transportation duality and rounding argument of released FPP §10.7, paragraph on coupling at selected sites.

**Regularity in the slope.** If the uncentered increments for slopes $e<e'$ admit a coupling ordered at each pair of stations, then $\mathbb E|Y_n(e)-Y_n(e')|\leq2n|e-e'|$. The fourth bound in (E7) gives a second norm at most $Cn|e-e'|^{1/3}$. Factoring the squares in (E5) and applying (E8) gives $|D(e)-D(e')|\leq C(n^{-\delta}+\sqrt n|e-e'|^{1/3})$. For small differences take even $n\asymp|e-e'|^{-1/3}$. This gives exponent $\delta/3$.

## Lattice applications

**Conditional on released LPP (4.3), (4.8), (11.1) and the variance lower bound by insertion.** Use $e=d$, $Y=Z$ and $A_{lj}=D_{lj}$ in the LPP notation. The omitted right-hand indices in (E1) have zero derivative and the remainder vanishes. By (11.1) take $\eta_{lj}=C((j-l)^{-\rho}+n^{-7/16})$ with $\delta=\rho$. The ordered coupling is the two-direction comparison in released §11.2. The moment bound (4.3) already gives (E8) with $p=8$, so one can skip the proof of a moment above two and take $\gamma=3\rho/32$. The supremum of a profile plus deterministic offsets is one-Lipschitz in that profile, giving (11.4). For strict excess $D(d)>d^2$ a separate bound on the mass is needed.

**Conditional on released FPP (9.7), (10.2), (A1)–(A2) in §10.3, and (22.1).** Use $e=-d$ and take $Z$ here to be the negative of the centered original profile in FPP §10. The strip profile gives (E7) by (A1), and (A2) gives (E1). In (E2) use (22.1) for $j-l\geq\lceil\sqrt{2n}\rceil$ with error $Cn^{-\delta'}$. For smaller separations (9.7) and the bound on the two reference masses in §22 give $Cn^{1/8}$. Their sum is $O(n^{5/8})$. Take $0<\delta<\min(1/4,\delta')$. The ordering comes from the two-launch switching inequality at the end of FPP §10.4. Thus the same proof gives the coupling in FPP (10.13). This application uses the individual comparison proved in §22. The abstract implication of the original theorem from just the symmetric sums (10.11) is stronger as regards its hypotheses.

## The last endpoint in continuous space

**Conditional on released Burgers Theorem 13.5 and Lemmas 17.2–17.4.** Let $X$ be any subsequential limit of the centered stationary profile at time zero. It is continuous and pinned at zero. For $m\geq2$, $x_1<\cdots<x_m$ and $\sum_i\lambda_i=0$ set
$$
 \Phi(x)=\mathbb E\exp\left(\mathrm i\sum_i\lambda_iX(x_i)\right).
$$
Only the derivative at the final site in (17.4) is needed. Test it against a smooth function supported in a compact subset of the open chamber. Replacing the modified exponential by the ordinary one costs at most $R^{-1/2}\sum_i|\lambda_i|$ times a fixed multiple of the integrated pair masses, bounded for each fixed $L$ by Lemma 17.4. Use (17.5) and (17.8), taking $R$ to infinity along the subsequence first and $L$ to infinity second. In distributions,
$$
 \partial_{x_m}\Phi=c_*\lambda_m\sum_{i<m}\lambda_i\Phi
     =-c_*\lambda_m^2\Phi .
$$
On every open box in the chamber, $e^{c_*\lambda_m^2 x_m}\Phi$ is constant in the last coordinate. Indeed its local smooth convolutions have zero last derivative and converge locally uniformly by continuity. Patching boxes and taking $x_m$ down to $x_{m-1}$ gives the factor $e^{-c_*\lambda_m^2(x_m-x_{m-1})}$ times the characteristic function with the last two frequencies merged. Iteration gives
$$
 \Phi(x)=\exp\left(-c_*\sum_{j=2}^m
       (x_j-x_{j-1})\left(\sum_{i=j}^m\lambda_i\right)^2\right).
$$
Insert a site at zero with the frequency needed to make any given sum vanish, or adjust the frequency there if already present. This identifies $X$ as two-sided Brownian motion with variance rate $2c_*$. The lower variance bound in Theorem 13.5(e) makes the rate positive. This calculation uses the same last-coordinate second derivative as the lattice argument. No rate of Brownian approximation is inferred from these continuum hypotheses.
