# A coupling criterion on spatial heights

Use the notation and the scope of [Theorem 3](rings.md). The stationary law on the line in that theorem has an additional property. The rest of this note proves a sufficient condition for the functional limit. The condition is open.

**Lemma 4.** Each $\pi_\lambda$ is a spatial factor of the independent geometric driving variables in the strictly preceding time layers. In particular it is spatially mixing.

**Proof.** In a two-sided stationary construction, use at each transition a fresh layer of independent variables. Such joint laws on finite time intervals are consistent by stationarity. Start a second copy with an independent $\pi_\lambda$ state at time $-T$ and use the same subsequent layers up to zero. The expected sum of absolute discrepancies at site zero at time zero tends to zero as $T\to\infty$. Indeed as a function of $T$ this is the discrepancy after $T$ steps from a product start. It is nonincreasing by Step 3 of [Theorem 3](rings.md). The Cesàro averages of these pair laws have stationary, shift-invariant limit points, all concentrated on the diagonal by that step because both limiting marginals are $\pi_\lambda$. The discrepancies are uniformly integrable by the fixed marginal first moments. Thus their Cesàro means tend to zero, proving the assertion.

Conditionally on the last $T$ layers the two states at zero are independently and identically distributed. For any bounded test of one site's pair, the conditional variance, averaged over those layers, tends to zero by the discrepancy assertion and integrality. Hence the state is measurable in the entire past of the driving variables. The joint construction is invariant under spatial translation. Take a measurable version for the pair at site zero and use its translates. This gives the factor assertion. Mixing follows by approximating by functions of finitely many driving variables. $\square$

## General criterion

Let $(X_j)_{j\in\mathbb Z}$ be stationary, ergodic, nonnegative, with mean $0<\lambda<\infty$ and finite second moment. Write
$$
 S_m=\sum_{0\le j<m} (X_j-\lambda).
$$
Let $X^*$ have the law on sequences given by
$$
 \mathbb E f(X^*)=\lambda^{-1}\mathbb E[X_0 f(X)].
$$
Consider any coupling of $X$ and $X^*$. Define $D_0=0$, $D_{j+1}-D_j=X^*_j-X_j$ for all $j\in\mathbb Z$, and set
$$
 D=\sup_{i,j\in\mathbb Z}|D_i-D_j|.
$$

**Theorem 5.** If $\mathbb E D<\infty$, then
$$
 \left\{\frac1n\max_{0\le m\le n}|S_m|^2:n\ge1\right\}
 \quad\text{is uniformly integrable},
 \tag{ST1}
$$
and $S_{\lfloor nt\rfloor}/\sqrt n$ is tight with continuous subsequential limits.

Suppose in addition that for each sign there is an integrable function $d_\pm(X)$ such that
$$
 \frac1n\sum_{k=1}^n\mathbb E[D_{\pm k}\mid X]
       \longrightarrow d_\pm(X) \quad \text{in }L^1 .
 \tag{ST2}
$$
Then
$$
 \frac{\operatorname{Var}S_n}{n}\ \longrightarrow \tau^2=\lambda\mathbb E(d_+-d_-)\ge0,
 \qquad
 n^{-1/2}S_{\lfloor nt\rfloor}\Longrightarrow \tau W(t)
 \quad\text{in }D[0,1].
 \tag{ST3}
$$
In particular a coupling with $\mathbb E\sum_j|X_j^*-X_j|<\infty$ suffices for both hypotheses. In that case the covariance series is absolutely summable, with sum $\tau^2$. A strictly positive value is needed for a positive Brownian limit.

**Proof.** At any site $i$ use the translated coupling, denoting its second member by $X^{*,i}$. In particular the first member always has the original law and
$$
 \mathbb E[(X_i-\lambda) f(X)]=
 \lambda\mathbb E[f(X^{*,i})-f(X)].
 \tag{ST4}
$$
The couplings at different $i$ need not be jointly chosen.

**1. Maxima.** For $0\le i\le n$, $s\in\{-1,1\}$, put
$$
 M_i=\max_{i\le j\le n}s(S_j-S_i).
$$
Then $M_n=0$ and $M_i=(s(X_i-\lambda)+M_{i+1})^+$. Apply the tangent inequality from above at $s(X_i-\lambda)+M_{i+1}$ to the difference of the two values of the convex function $x\mapsto ((x-r)^+)^2$ there and at $M_{i+1}$, $r\ge0$. This gives
$$
 ((M_i-r)^+)^2-((M_{i+1}-r)^+)^2
 \le2s(X_i-\lambda)(M_i-r)^+.
$$
Under the translated coupling every tested sum changes by at most the corresponding copy $D^{(i)}$ of $D$. Thus (ST4) and summation give
$$
 \mathbb E[((M_0-r)^+)^2]
 \le 2\lambda\sum_{i=0}^{n-1}
 \mathbb E\big[D^{(i)}\mathbf1_{\{M_i+D^{(i)}> r\}}\big].
 \tag{ST5}
$$
All the individual tests are justified by second moments on the untilted side and (ST4). At $r=0$ this bounds $\mathbb E M_0^2$ by $2\lambda n\mathbb E D$. The same bound applies to all $M_i$ by stationarity and shortening. At $r=K\sqrt n$ the probabilities in the indicators are bounded uniformly by $8\lambda\mathbb E D/K^2+\mathbb P(D>K/2)$. By integrability and the common law of $D^{(i)}$, each expectation is uniformly $o(1)$ as $K\to\infty$. On $M_0>2r$, $M_0^2\le4((M_0-r)^+)^2$. This proves (ST1) using both signs.

Partition into consecutive blocks of length $m=\lceil\delta n\rceil$. Each pair of indices at distance at most $m$ belongs to two successive blocks. By (ST1) the probability that any of the at most $n/m+1$ block maxima of the absolute sum relative to the block start exceeds $\epsilon\sqrt n/4$ is $o(1)$ in the order $n\to\infty$, $\delta\downarrow0$. Indeed each probability is bounded by $16m/(\epsilon^2 n)$ times the uniform second-moment tail at cutoff $\epsilon\sqrt{n/m}/4$. An incomplete block can be extended. This gives the asserted tightness and continuity.

**2. Linear tests.** For a real continuously differentiable $a$ of compact support within $(0,1)$, extend $a$ by zero to the line and set
$$
 Y_n=\frac1{\sqrt n}\sum_{i=0}^{n-1} a(i/n)(X_i-\lambda).
$$
For the translated coupling put $C_{n,i}=\sqrt n(Y_n(X^{*,i})-Y_n(X))$. With $\theta_i$ the left shift of a sequence by $i$, summation by parts yields
$$
 \mathbb E[C_{n,i}\mid X]=
 \sum_{k\in\mathbb Z}
 \left(a((i+k-1)/n)-a((i+k)/n)\right)
     \mathbb E[D_k\mid X]\circ\theta_i.
 \tag{ST6}
$$
Here $\mathbb E[D_k\mid X]$ denotes a function of the original sequence. We have $|C_{n,i}|\le\|a'\|_1D^{(i)}$. Also, uniformly for $0\le i<n$,
$$
 \mathbb E[C_{n,i}\mid X]
 =a(i/n)(d_+-d_-)\circ\theta_i+o_{L^1}(1).
 \tag{ST7}
$$
To see this, approximate $a'$ uniformly by a compactly supported step function. Replacing $a'$ in the integral for each coefficient in (ST6) costs at most the $L^1$ error of this deterministic approximation times $\mathbb E D$ after summation. For any fixed step function the coefficients reduce to finitely many constant multiples of $1/n$ on integer intervals with endpoints in $[-Cn,Cn]$ and $O(1)$ endpoint errors of size $O(1/n)$. By (ST2) all prefix sums of $\mathbb E[D_{\pm k}\mid X]-d_\pm$ through any length up to $Cn$ have $L^1$ norm $o(n)$ uniformly. Use differences for the required intervals. On replacing by $d_\pm$, the exact coefficients for $k\ge1$ sum to $a(i/n)$ and those for $k\le-1$ sum to $-a((i-1)/n)$. The missing $k=0$ term has $D_0=0$, proving (ST7).

Using (ST4) for $Y_n$ and (ST7) gives $\mathbb E Y_n^2\to\lambda\mathbb E(d_+-d_-)\int_0^1 a^2$. In particular the constant called $\tau^2$ is nonnegative. For $\phi_n(u)=\mathbb E\exp(iuY_n)$, where the imaginary unit in exponentials is denoted by $i$, the same calculation with the exponential gives
$$
 \phi_n'(u)=
 -\frac{u\lambda}{n}\sum_{j=0}^{n-1} a(j/n)
     \mathbb E\big[e^{iuY_n} C_{n,j}\big]+o(1).
 \tag{ST8}
$$
Indeed the error in expanding the exponential to first order is bounded by a constant times $|uC_{n,j}| n^{-1/2}\min(1,|uC_{n,j}|n^{-1/2})$. The bound by $\|a'\|_1D^{(j)}$ makes the summed error $o(1)$ uniformly on compact $u$-intervals by integrability. Since the exponential in (ST8) uses $X$, insert (ST7). Ergodicity, first for step functions and then by uniform approximation, gives in $L^1$
$$
 \frac1n\sum_{j=0}^{n-1}a(j/n)^2(d_+-d_-)\circ\theta_j\to
   \mathbb E(d_+-d_-)\int_0^1 a^2.
$$
Consequently $\phi_n'(u)+u\tau^2(\int_0^1 a^2)\phi_n(u)\to0$ uniformly on compact intervals. Integrate with the Gaussian integrating factor and use $\phi_n(0)=1$. This gives the centered Gaussian limit for these linear tests.

**3. The path.** For a fixed interval $[b,c]\subset[0,1]$ approximate its indicator by such smooth tests, equal to one away from endpoints, with the discrepancies confined to at most two intervals of length $O(\delta)$ and with bounded total variation independent of $\delta$. Summation by parts on those intervals and the second-moment bound from (ST5) show a difference of $O(\sqrt{\delta+1/n})$ in second norm of the normalized tests, also covering any rounding of endpoints. The same holds for fixed linear combinations. Thus the Gaussian limits with the Brownian covariance and the second-moment limit for $S_n/\sqrt n$ follow. Tightness gives (ST3).

Finally, integrable total absolute gap difference gives limits of $D_k$ in $L^1$ at both ends by dominated convergence, so (ST2) holds by conditional contraction. By (ST4) each covariance equals $\lambda\mathbb E(X_j^*-X_j)$, giving the last assertions. $\square$

## Application at Bernoulli density and finite tests

Take $X_i=G_i(0)$ at density $\gamma$, using [Theorem 1](process.md) for the moments and Lemma 4 for ergodicity. Under (ST2) and $\mathbb E D<\infty$, Theorem 5 implies (CR6) and [Theorem 2](transfer.md) gives (CR7) including the case $\tau=0$. The criterion does not by itself decide strict positivity. One can also apply Theorem 5 directly to the horizontal Busemann gaps with their usual spatial law.

For a finite-volume sufficient condition take rings of size $N$ and total $M_N$ with $M_N/N\to\gamma$. Use the $G$ coordinates, and tilt by $G_0/(M_N/N)$. If on any subsequence tending to infinity the two ring laws admit couplings with
$$
 \sup_N\mathbb E\sum_{i\bmod N}|G_i^*-G_i|<\infty ,
 \tag{ST9}
$$
then the integrable-total-difference version of Theorem 5 applies. Indeed the local limits in [Theorem 3](rings.md) include convergence of the first moment, so $G_0$ is uniformly integrable and the tilted laws have the desired local limits too. Extract a weak limit of the coupled periodic configurations by tightness of both marginals. Apply the lower bound on the liminf of expectations of nonnegative continuous functions to the sum over any fixed finite interval, then take increasing intervals exhausting the line. The same argument for the maximum of absolute changes of interval sums over any fixed window shows that a bound just on the expected supremum of these changes over cyclic intervals gives $\mathbb E D<\infty$, hence (ST1), without (ST2). With (ST9), strict positivity would follow for instance from
$$
 \liminf_{r\to\infty}\liminf_{N\to\infty}
  \sum_{|j|\le r}\operatorname{Cov}_N(G_0,G_j)>0
$$
if the local second moments converge. On each ring the sum over the whole ring is zero by conservation, so the order of limits matters.

**Whole-proof check.** In Lemma 4 convergence of the discrepancy uses only fixed marginal first moments and the global ordering of stationary couplings, not a mixing rate. In Theorem 5 the tilted sequence need not be stationary. All sites use separate translates of one coupling with the original first marginal. In (ST5) the tangent bound uses the larger of zero and the signed one-step continuation, including the case the continuation is negative. The indicator estimate uses uniform absolute continuity of the common law of the displacement bound and no independence with the maximum. Only an $L^1$ estimate is needed. In (ST6) the sign is that for the increment $D_{k+1}-D_k$ and no limits of the unconditioned random displacements are used in (ST7). The ergodic average uses the original law and a function of that law. The ring reduction uses first moments to identify tilted local limits and needs no second moment convergence except in the separate positivity test. The bounds (ST2) and (ST9) remain unverified for the LPP models.
