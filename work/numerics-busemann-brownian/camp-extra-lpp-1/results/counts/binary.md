# Binary occupations and the Busemann limit

Use the Bernoulli law with probability $p=1/2$ or $p=3/4$ of weight zero and take the greatest maximizing direction in [CS, (CS3)](spread.md) for the corresponding shape. Write $\nu_\beta$ for the law of the queue lengths $x_i=L_i(0)$ of [CQ](clock.md), $\beta=E x_0=\mu_2/\mu_1$ and $\alpha_0=1+\beta$. To form a stationary binary process on the line, first concatenate in order the words $1^{x_i}0$, with the zero for station zero at the origin. Denote this sequence by $\eta(x)$, and let $\theta$ denote the shift $(\theta\eta)_j=\eta_{j+1}$. The law $\widehat\nu$ used below gives the origin to a typical symbol,
$$
 \widehat E F(\eta)=\frac{1}{\alpha_0}
 E_{\nu_\beta}\sum_{u=-x_0}^0 F(\theta^u\eta(x)).
 \tag{BI1}
$$
Put $X_j=\eta_j-\beta/\alpha_0$, with $S_j,S_m^-,V(j),D(m,j)$ as in [BL](blocks.md). The integer $j$ counts symbols, not stations.

**Theorem BI.** In this setting the following statements hold.

1. Proved. The law (BI1) is stationary and ergodic. The binary variance satisfies
$$
 \limsup_{n\to\infty} n^{-\alpha} V(n)=\infty
 \qquad (0\le\alpha<2/3).
 \tag{BI2}
$$
2. Conditional only on (BL1). With $b=\inf_{n\ge1}V(n)/n$, for $v=(1-t)/(t+\beta(1-t))$,
$$
 n^{-1/2}\big(B(0,\lfloor nr\rfloor e_1)-\mu_1\lfloor nr\rfloor\big)_{0\le r\le1}
 \ \Longrightarrow\ \mu_1\sqrt{v\,\alpha_0^3 b}\,W
 \quad\text{in }D[0,1].
 \tag{BI3}
$$
3. Conditional on (BL1) and the existence of $C<\infty$, $0\le\alpha<2/3$ with
$$
 D(n,n)\le C n^\alpha\quad\text{for dyadic } n\ge1 .
 \tag{BI4}
$$
Then $b>0$.

Part 1 uses the spatial variance in CS and the exact inverse relation between the number of zeros and their positions. Part 2 combines that relation with the block argument BL and the horizontal transfer in CQ. Part 3 uses subadditivity and (BI2). The gap encoding itself is illustrated in [SI](signed.md).

## Step 1, proved. The two parameter choices

The $p=3/4$ inputs are [CS, (CS1)–(CS3)](spread.md) and [CL](limit.md). For $p=1/2$ the same assertions apply by the following extension of their proofs. The subcritical top mass, strict support with quadratic deficit, moments and clock dynamics are verified at this endpoint in [SI, Step 2](signed.md). The limiting density and ergodicity in [CN, Step 1](noise.md) use only the same clock construction and moments. The geometric pass on the ring is [CR](ring.md), valid for $0<p<1$. The argument of CL uses an almost sure reset, an exponential moment of the capacities, strict contact and differentiability for the current, and strictly positive probability of sending every unit in a fixed finite interval to its last site in the geometric pass. All hold with $p=1/2$. In particular the stationary queues are spatially ergodic by the factor construction there.

Write $f(s)=g(s,1-s)$. At $p=1/2$, $\rho=(1-t)/f(t)<1=p/(1-p)$, since $t\geq1/2$ and $f(t)>1/2$. The strict inequality for $f$ follows, for instance, from the supporting-parabola gap at the two endpoints, by taking their convex combination with mean $t$. Thus (CS1) holds. In the proof of CS the mean $p/(1-p)$ is used in Step 4 for the strict comparison with a value between it and $\rho$. The other geometric estimates there and in the other steps use an exponential tail for $G$, fixed positive mass at zero, and the finite likelihood ratios for a single decrement. The current comparison, sorting, perturbation estimates, moment bounds and exponents of that proof are unchanged. This proves (CS2) also here.

## Step 2, proved. Rooting and the variance

For stationarity of (BI1), shifting the origin one symbol changes the sum by the test at the first symbol of the next station minus that at the first symbol of the current one. The expectations agree by stationarity in the index of the station. A shift-invariant event for the binary process is independent of where in the word we root. Evaluated at the zero of station zero it is invariant under station shifts and hence has probability zero or one. These observations apply up to null sets by taking a version invariant under all integer shifts of a given invariant event. Thus (BI1) is ergodic and $\widehat E\eta_0=\beta/\alpha_0$. Conditional on $\eta_0=0$, which has probability $1/\alpha_0$, the law is exactly the law of $\eta(x)$ in the definition. Use $E_0,P_0$ for this conditional law.

For $j\geq1$ under this conditioning let $H_j$ be the position of the $j$th subsequent zero, and put $H_0=0$. The number of zeros in $1,\ldots,l$ is $l/\alpha_0-S_l$. Therefore
$$
 H_j=j+\sum_{i=1}^j x_i,\qquad H_j-\alpha_0 j=\alpha_0 S_{H_j}.
 \tag{BI5}
$$
Suppose $V(n)\le C n^\alpha$ for all $n$ and some $0\le\alpha<2/3$. Then for $r\geq2$ and $n\geq1$,
$$
 P_0(|H_n-\alpha_0 n|>r)\le C' (n+r)^\alpha r^{-2}.
 \tag{BI6}
$$
Indeed a positive deviation requires fewer than $n$ zeros through $\lfloor\alpha_0 n+r\rfloor$, hence a centered sum greater than $(r-1)/\alpha_0$. A negative deviation, if possible, requires at least $n$ zeros through $\lceil\alpha_0 n-r\rceil$, giving the opposite bound. Apply the second moment hypothesis at these two deterministic lengths and use $P_0\leq\alpha_0\widehat\nu$.

Choose $\epsilon>0$ with $(1+\epsilon)\alpha<2/3$. Integrating (BI6) against $2r$ from $2$ through $n^{1+\epsilon}$ costs at most $C'' n^{(1+\epsilon)\alpha}\log(2n)$. Beyond that threshold, for any fixed $q>2$, $E_0|H_n-\alpha_0 n|^q\le C_q n^q$ by (BI5) and the unit count moments in CN. The remaining integral is at most $C_q' n^{2-\epsilon(q-2)}$, bounded by choosing $q$ large enough. This contradicts (CS2) at any exponent between $(1+\epsilon)\alpha$ and $2/3$, since $H_n-\alpha_0 n$ has the law of the centered sum of $n$ queues. Increasing a putative finite limsup bound to cover the first finitely many lengths proves (BI2).

## Step 3, conditional on (BL1). Path inversion

The functional limit BL applies under $\widehat\nu$. It also holds under $P_0$. In fact a fixed shift by $l$ changes the path in uniform norm by at most $2|l|/\sqrt n$, since $|X_i|\leq1$. In a bounded Lipschitz test against $\mathbf1_{\{\eta_0=0\}}$ we may therefore replace this indicator by the average of its first $H$ translates at a cost tending to zero for fixed $H$. The average converges in first norm to $1/\alpha_0$ by ergodicity. This proves the assertion after division by $1/\alpha_0$.

Under $P_0$ the station ergodic theorem gives $H_j/j\to\alpha_0$ almost surely. Consequently $\max_{j\leq n}|H_j-\alpha_0 j|/n\to0$ almost surely. The binary path limit extends to compact intervals of arbitrary fixed length by deterministic rescaling. Its tight modulus of continuity and (BI5) now show that the interpolated centered queue sums converge after division by $\sqrt n$ to $\alpha_0\sqrt b\,W(\alpha_0\,\cdot)$ in law. Explicitly one may evaluate the binary path at $H_j/n$ and $\alpha_0 j/n$ on the same compact interval with probability tending to one. The uniform difference vanishes in probability, and interpolation at $j/n$ preserves this conclusion. Brownian scaling gives the variance parameter $\alpha_0^3 b$. The transfer (CQ4) proves (BI3).

## Step 4, conditional on (BL1) and (BI4). Positivity

If $b=0$, (BL3) at dyadic $n$ and (BI4) give $V(n)\le C' n^\alpha$. For arbitrary $N$, split $N$ into its distinct binary powers. By subadditivity the bound becomes $V(N)\le C'' N^\alpha\log(2N)$, contradicting (BI2) at a slightly larger exponent. Thus $b>0$ under these two conditions.

## Open conditions

The linear block inequality (BL1) and the upper bound (BI4) have not been proved. In the binary formulation each finite test in (BL1) can be reduced to comparing the signed mass of an upper set in the prefix order with zero, by decomposing an increasing function into level sets. Negative correlation of pairs of nonlinear functions is unnecessary in BL.
