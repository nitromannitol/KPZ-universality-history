# Horizontal-sum tests of the characteristic current

Use all notation and the single-mean hypothesis (AC1) of [the current proof](current.md), for the independent uniform law at the selected slope. In particular $S_i=\sum_{j=0}^{i-1}X_j$, $S_0=0$, $Y_i=J_{i,0}+\rho X_i$, and $\tau>0$ is from (AC2). Put $J_i=J_{i,0}$ here. The two constants
$$
 \kappa=\sum_{j\ge1}\mathbb E[Y_0 X_{-j}],
 \qquad
 \widetilde\kappa=\sum_{j\ge0}\mathbb E[Y_0 X_j]
$$
are well defined by (AC2).

**Theorem 1. Conditional author claim pending review.** One has
$$
 \kappa=-\widetilde\kappa
     =-\tfrac12(\mathbb E J_0^2+\rho\mathbb E X_0^2).
 \tag{WY1}
$$
If $f:\mathbb R\to\mathbb R$ has two continuous bounded derivatives and is bounded, then
$$
 \begin{aligned}
 \sqrt n\,\mathbb E[Y_n f(S_n/\sqrt n)]-\kappa\,\mathbb E f'(S_n/\sqrt n)&\to0,\\
 \sqrt n\,\mathbb E[Y_0 f(S_n/\sqrt n)]-\widetilde\kappa\,\mathbb E f'(S_n/\sqrt n)&\to0.
 \end{aligned}
 \tag{WY2}
$$
For each subsequence on which $P_n(X)\Rightarrow Z$, one has joint convergence
$$
 \left(P_n(X),P_n(Y),
       n^{-1/2}\sum_{i=0}^{n-1} f(S_i/\sqrt n)Y_i\right)
 \ \Longrightarrow\
 \left(Z,\tau B_0,\,
       \tau\int_0^1 f(Z(x))\,dB_0(x)+\kappa\int_0^1 f'(Z(x))\,dx\right).
 \tag{WY3}
$$
Here $B_0$ is a standard Brownian motion independent of $Z$. The stochastic integral is the Gaussian integral conditional on $Z$, defined by left step approximations. Assertion (WY3) also holds for an arbitrary $C^2$ function, by truncating outside a compact interval and using tightness. In particular one may take $f(x)=x$ for the iterated sum. These formulas show that replacing the current by an independent noise in a weighted sum can miss a nonzero term.

## Proof

**Step 1. The constant.** By (AC2), $\widetilde\kappa=-\kappa$. By stationarity of the next row and additivity its sum has the law of $S_n$ and equals $S_n-J_0+J_n$. Thus
$$
 \mathbb E[S_n (J_n-J_0)]=-\tfrac12\mathbb E(J_n-J_0)^2 .
$$
Take limits using $J_i=Y_i-\rho X_i$ and $\mathbb E[S_n(X_n-X_0)]=\mathbb E X_0 X_n-\mathbb E X_0^2$. The correlations at separation $n$ vanish by mixing of the horizontal product shift. The left hand side tends to $2\kappa+\rho\mathbb E X_0^2$ by absolute convergence of the two series. This proves (WY1).

**Step 2. A uniform estimate for discarded row ranges.** Use $U_T,V_T,D_{T,i}$ as in [the current proof](current.md), so $D_{T,i}=V_T Y_i$ and $U_{T'}D_{T,i}=0$. Write $R_l(i)$ for the height residual $D_l(i)$ in [20, Theorem 2](../../results/20-profile/exits.md). Its notation differs from that of $D_{T,i}$. We have
$$
 S(i,k)-U_l S(i,k)=R_l(i)-R_l(i+k),\qquad
 S(i,k)=\sum_{j=i}^{i+k-1}X_j.
 \tag{WY4}
$$
For $l=T'$ and any interval $I$ of at most $K W$ sites, with $W=w_T$ as before, one has
$$
 \left\|\max_{i\in I}|R_l(i)|\right\|_q\le C_{q,K}\sqrt W.
 \tag{WY5}
$$
Indeed at one site use (PF16) and (WC2). For the differences use (WY4), (PF3) with (AC1) and conditional Jensen for their maximum.

For $j=0,n$, $n\ge1$,
$$
 \sqrt n\,\big|\mathbb E[D_{T,j} f(S_n/\sqrt n)]\big|
 \le C_\epsilon\|f'\|_\infty W^{-1/4+\epsilon}.
 \tag{WY6}
$$
Subtract the test with $S_n$ projected onto $\mathcal F_{T'}$, whose product expectation is zero. After taking absolute values the remaining upper bound is
$$
 \|f'\|_\infty\mathbb E\big[
 |D_{T,j}|(|R_{T'}(0)|+|R_{T'}(n)|)\big].
$$
Average translates of this expression over $0,\ldots,W-1$ and use Cauchy–Schwarz on the two maxima in (WY5) and the sum in (AC10). Division by $W$ gives (WY6).

One also has
$$
 \mathbb E\left|n^{-1/2}\sum_{i=0}^{n-1} f(S_i/\sqrt n)D_{T,i}\right|
 \le C_{\epsilon,f} W^{-1/4+\epsilon}.
 \tag{WY7}
$$
For $n\le W$ use $\mathbb E|D_{T,0}|\le C W^{-3/4+\epsilon}$ from (AC10) and stationarity. For $n>W$ replace $S_i$ by $U_{T'} S_i$ in the test. The total first norm error is bounded by
$$
 \frac{\|f'\|_\infty}{n}
 \sum_{i=0}^{n-1}\mathbb E\big[
 |D_{T,i}|(|R_{T'}(0)|+|R_{T'}(i)|)\big].
$$
Divide the sum into consecutive intervals of at most $W$ sites, use the maximum of the residuals and the sum of absolute current predictors on each interval, and apply (WY5), (AC10) and Cauchy–Schwarz. This gives $C_f W^{-1/4+\epsilon}$.

For later use, for any random coefficients $b_i$ measurable in $\mathcal F_{T'}$ with $|b_i|\le B$ for a deterministic $B$, and $n\ge W$,
$$
 \left\|n^{-1/2}\sum_{i=0}^{n-1} b_i D_{T,i}\right\|_2
 \le C_\epsilon B W^{-1/4+\epsilon}.
 \tag{WY8}
$$
Use the same intervals of $W$ sites with at most one incomplete interval. On one such interval the second norm before normalization is at most $C_\epsilon B W^{1/4+\epsilon}$ by (AC10), and the projected error at radius $R$ is at most $C_\epsilon B W^{1/4+\epsilon}R^{-2}$ by (AC11). The projected sums on disjoint retained regions are conditionally centered and independent given $\mathcal F_{T'}$ since the coefficients are known there. Group intervals by residues modulo $\lceil8R+8\rceil$ as in the proof of (AC13). Summing projection differences at dyadic radii, starting at 16, costs at most a constant times $B W^{1/4+\epsilon}\sqrt{n/W}$ before division by $\sqrt n$. This proves (WY8). Use it at $b_i=f(U_{T'} S_i/\sqrt n)$ to finish (WY7).

For each $0<\epsilon<1/4$ the right sides in (WY6)–(WY8) are summable over $T$ by (WC2). Reverse martingale differences sum to $Y_i$ in second norm. Thus it suffices to keep finitely many row ranges in both (WY2) and (WY3), then send the upper cutoff to infinity.

**Step 3. The endpoint tests.** Fix a positive dyadic $M$ and put $Y_i^{<M}=Y_i-U_M Y_i$. The two endpoint tests with $Y^{<M}$ have zero product expectation if $S_n$ is replaced by $U_M S_n$. Taylor expansion at the latter value, (WY4), the fourth moment of the residuals and the second moment of $Y$ show that, for $j=0,n$,
$$
 \sqrt n\,\mathbb E[Y_j^{<M} f(S_n/\sqrt n)]
 = \mathbb E\left[Y_j^{<M}(R_M(0)-R_M(n)) f'(U_M S_n/\sqrt n)\right]
      +O_{M,f}(n^{-1/2}).
 \tag{WY9}
$$
For either endpoint the product with the residual at the opposite endpoint has vanishing expectation in the limit even with this extra $\mathcal F_M$-measurable factor. In fact $Y_j^{<M}$ and $R_M(j)$ are centered given $\mathcal F_M$. They may each be approximated in second norm by their projections onto $\mathcal F_M$ augmented by weights of the lower slab in a finite horizontal interval about $j$, by increasing the radius. These projections remain conditionally centered. When the centers are far apart their lower sets are disjoint and the conditional product expectation is zero. The approximation error is uniform in horizontal translations by stationarity and Cauchy–Schwarz.

For the same endpoint write $G_j=Y_j^{<M}R_M(j)$. Then
$$
 \mathbb E[G_j f'(U_M S_n/\sqrt n)]
   -\mathbb E G_0\,\mathbb E f'(S_n/\sqrt n)\to0 .
$$
Indeed first shift both arguments by each of $0,\ldots,l-1$ for fixed $l$ and average the equal expectations. The change from any of the translated tests to the unshifted test with $S_n$ costs $O_{M,l,f}(n^{-1/2})$ by (WY4), bounded derivatives, the fixed-length second moments of sums and the second norm of $G_j$. The average of the translated $G_j$ tends in second norm to its mean as $l\to\infty$ by mixing of the product shift, uniformly over translations of the averaging interval. This proves the claim.

Consequently (WY9) has coefficient $-\mathbb E G_0$ for $j=n$ and $\mathbb E G_0$ for $j=0$. For the first coefficient, (WY4), conditional centering and mixing give
$$
 -\mathbb E G_0=\lim_{l\to\infty}\mathbb E[Y_0^{<M} S(-l,l)]
              =\sum_{k\ge1}\mathbb E[Y_0^{<M}X_{-k}].
 \tag{WY10}
$$
By (AC12) and orthogonality this sum tends to $\kappa$ as $M\to\infty$. Use (WY6) to prove (WY2).

**Step 4. The weighted sum at fixed cutoff.** Use the same $M$. Denote $Z_{n,i}=U_M S_i/\sqrt n$. As in (WY9), Taylor expansion gives
$$
 \begin{split}
 n^{-1/2}\sum_{i<n} f(S_i/\sqrt n)Y_i^{<M}
  &=n^{-1/2}\sum_{i<n} f(Z_{n,i})Y_i^{<M}\\
  &\quad+n^{-1}\sum_{i<n} f'(Z_{n,i})Y_i^{<M}(R_M(0)-R_M(i))
       +o_{L^1}(1),
 \end{split}
 \tag{WY11}
$$
where all sums begin at zero. In fact the second-order remainder in first norm costs $O_{M,f}(n^{-1/2})$ after summation, by the fixed fourth moments and Hölder. Also
$$
 \max_{0\le i\le n}|Z_{n,i}-S_i/\sqrt n|\longrightarrow0
 \quad\text{in probability}
 \tag{WY12}
$$
by a union bound on fourth moments of the residuals. Thus the interpolated $Z_{n,i}$ converge in law to the same continuous limit $Z$ along the indicated sequence.

By averaging the stationary sequence $Y_i^{<M}$ on each of finitely many equal subintervals of $[0,1]$, its normalized averages tend to zero in second norm. With weights $f'(Z_{n,i})$ the same statement in probability follows by approximating the weights on each interval by their values at the first mesh point. Indeed the maximum change in the weights tends to zero in probability in the successive limits $n\to\infty$ then mesh size to zero by tightness and continuity. The unweighted average absolute values are tight by first moments. Multiplication by the fixed random variable $R_M(0)$ preserves convergence to zero in probability. With $G_i=Y_i^{<M}R_M(i)$ use the same averaging argument on $G_i-\mathbb E G_0$. The second term in (WY11) therefore differs by $o_{\mathbb P}(1)$ from $-\mathbb E G_0\,n^{-1}\sum_{i<n} f'(Z_{n,i})$.

For the first term in (WY11), use the left step approximation to $f(Z_{n,i})$ on a fixed partition. By (AC15) and the last step of [the joint limit proof](current.md), the unweighted partial-sum increments of $Y^{<M}$ over this partition converge jointly with the upper predictor process to the corresponding increments of $\tau_{<M} B_0$ independent of $Z$, where $\tau_{<M}^2=\sum_{T<M}\tau_T^2$. The weighted sum with step coefficients therefore converges jointly to the corresponding left sum. To control the coefficient error, the event that the maximum oscillation in the step approximation is at most $\epsilon$ is $\mathcal F_M$-measurable. Multiply every coefficient error by its indicator. The result is bounded by $\epsilon$ and measurable in $\mathcal F_{T'}$ for each $T<M$. By (WY8) the second norm of this modified normalized error is at most $C\epsilon$. The exceptional probability is arbitrarily small in the successive limits by tightness as in (WY12). The corresponding left sums in the limiting independent Brownian motion converge in second norm to the conditional Gaussian integral by the Brownian isometry, boundedness of $f$, and continuity of $Z$.

This proves (WY3) at fixed $M$ with $P_n(Y)$ replaced by $P_n(Y^{<M})$, $\tau$ by $\tau_{<M}$ and $\kappa$ by $-\mathbb E G_0$. We used tightness of the retained current process, which follows from (AC13) at exponent four and the interpolation estimate of [Step 6 there](current.md). Finally (WY7) removes the cutoff in the weighted sum, (AC13) gives the uniform tail for the unweighted current in finite-dimensional distributions, and (AC2), (WY10) give convergence of the constants. Together with tightness of the full unweighted processes this proves (WY3). For an arbitrary $C^2$ function agree with it on $[-R,R]$ using a smooth compact cutoff, and send $R\to\infty$ using tightness of $P_n(X)$ and continuity of the limit.

**Scope.** Both tests in (WY2) are on the current. Taking the difference of the two endpoint tests and using the identity $J_i=Y_i-\rho X_i$ in the one-row stationarity equation yields the constant in (WY1). It does not identify the regression of $X_i$ itself against $S_n$. That regression is needed to infer a Gaussian law for the horizontal process by this method.

