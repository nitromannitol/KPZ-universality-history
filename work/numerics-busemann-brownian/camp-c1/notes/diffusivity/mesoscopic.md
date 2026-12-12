# Characteristic increments on every shorter time scale

Take i.i.d. uniform weights, one horizontal mean $a$, a contact ratio $\rho$, and the following hypothesis at this mean only.
$$
 c \sqrt n\le\mathbb E|S_n|\le C\sqrt n\quad(n\ge1).
 \tag{DMe1}
$$
Use $X_i=B_a((i,0),(i+1,0))-a$, $J_i=B_a((i,0),(i,1))-\mathfrak b(a)$ and $S_n=\sum_{i=0}^{n-1}X_i$. Write $w_h$ for the width of [19](../../results/19-tilts/basic.md), $d_h(x)=\lfloor\rho h+x\rfloor$, and define the centered characteristic increment, averaged to remove the rounding drift,
$$
 H_h(i)=\int_0^1\big\{ B_a((i,0),(i+d_h(x),h))-a d_h(x)-h\mathfrak b(a)\big\}\,dx .
$$
Let $P_n(G)$ denote the linear interpolation of the partial sums of a field $G_i$, starting at zero and divided by $\sqrt n$, with the usual signed sums to the left. Put $U_r G=\mathbb E[G\mid\mathcal F_r]$ for the weights at and above row $r$. Write $L_r G$ for conditional expectation given the weights in rows $0,\ldots,r-1$.

## Results

**Theorem 1. Conditional author claim pending review.** There are $c,C,\eta>0$ such that for every integer $h\ge1$, with $w=w_h$,
$$
 \sum_{j\in\mathbb Z}(1+|j|/w)^\eta
 \left(\frac{|\mathbb E[H_h(0)H_h(j)]|}{w^2}
             +\frac{|\mathbb E[H_h(0)X_j]|}{w}\right)\le C .
 \tag{DMe2}
$$
Moreover
$$
 \begin{split}
 \Gamma(h)&=\sum_{j\in\mathbb Z}\mathbb E[H_h(0)H_h(j)]\in[c w^2,C w^2],\\
 &\sum_{j\in\mathbb Z}\mathbb E[H_h(0)X_j]=0 .
 \end{split}
 \tag{DMe3}
$$
For every finite $q\ge1$ and all integer intervals $I$ one has
$$
 \left\|\sum_{i\in I} b_i H_h(i)\right\|_q
 \le C_q w\sqrt{|I|}\max_{i\in I}|b_i| .
 \tag{DMe4}
$$
For $T=2^k h$ with $k\ge1$, the approximation using just rows $0,\ldots,T-1$ satisfies
$$
 \sum_{j\in\mathbb Z}
 |\mathbb E[(H_h(0)-L_T H_h(0))(H_h(j)-L_T H_h(j))]|
 \le C w^2 (w/w_T)^\eta .
 \tag{DMe5}
$$

**Theorem 2. Conditional author claim pending review.** Take any integers $h=h(n)$ with $w_h/n\to0$. Along every subsequence with $P_n(X)\Rightarrow Z$ on compact intervals one has
$$
 \left(P_n(X),\frac{P_n(H_h)}{\sqrt{\Gamma(h)}}\right)
 \quad\Longrightarrow\quad (Z,B)
 \tag{DMe6}
$$
on compact intervals, with $B$ a standard Brownian motion independent of $Z$. In fact for any fixed finite linear combinations of evaluations of the two processes, the error in splitting the joint characteristic function into the characteristic function of the first combination and the target Gaussian characteristic function for the second is $O((w_h/n)^{\eta'})$ for some $\eta'>0$. Here the coefficients and evaluation times are fixed.

Thus an independent Gaussian field occurs at all times whose characteristic width is small compared with the spatial scale. The statement does not assert Gaussianity of $Z$. The selected direction in the main question is an admissible contact. No quadratic deficit is needed in these two theorems.

## Proof of Theorem 1

We use (WC2), (WC7) of [21](../../results/21-counts/STATUS.md), (PF3), (PF16) of [20](../../results/20-profile/STATUS.md), [the relative upper bound (DPr3)](tails.md), [the comparison (DCu6)](double.md), and the interval and localization estimates in [the annulus proof](shell.md). In particular
$$
 A_r\asymp\sqrt{w_r},\qquad
 c(R/r)^{\nu_0}\le w_R/w_r\le C(R/r)^{1-\nu}
 \quad(R\ge r\ge1)
 \tag{DMe7}
$$
for some $0<\nu,\nu_0<1$. Constants in moment inequalities may depend on the moment order. Below, positive exponents denoted by $\eta$ may be decreased a finite number of times.

### 1. An upper predictor at a later time

We first prove for $R\ge h$, $W=w_R$, intervals $I$ of at most $K W$ columns and every $1\le p<\infty$,
$$
 \left\|\sum_{i\in I}|U_R H_h(i)|\right\|_p
 \le C_{p,K} w\sqrt W (w/W)^\eta .
 \tag{DMe8}
$$
If $R/4\le h\le R$, this follows from (DMe7) and $\|H_h(i)\|_p\le C_p\sqrt w$ by (PF16) with a bounded displacement adjustment.

For $h\le R/4$ use the comparison in Steps 1–2 of [the second cancellation proof](double.md) with its $T=R$. That proof compares the two predictors making up $U_R(2H_h-H_{2h})$. Conditional on the common field above row $R$, form two upper profiles on row $R-h$, by prepending $h$ fresh rows or by shifting the original profile respectively. At a specified column their centered difference has $p$th norm at most $C_p\sqrt w$. Put identical fresh lower rows below both profiles. Formula (DCu6) bounds the total absolute change in characteristic increments on $I$ by $4B_* N R_*$, where $N$ counts all distinct terminals on row $R-h$ for the two sets of starts in the two fields, $B_*$ bounds the absolute profile difference there, and $R_*$ bounds the first $h$-row displacement error from the prescribed characteristic plus one.

Here the estimates for $B_*,R_*$ can be sharpened to use only a small power of the **ratio** $W/w$. Indeed partition the starting columns into $O_K(1+W/w)$ intervals of width $w$. Within one interval the entrance positions at height $h$ are between the two extreme entrance positions by planarity, so the $p$th norm of the maximal displacement error there is at most $C_p w$ by (PF16). Thus
$$
 \|R_*\|_p\le C_{\epsilon,p,K} w (W/w)^\epsilon
$$
by first taking a sufficiently high moment on the intervals. The union of terminal columns is in a range of radius $Q W$ about a deterministic column, where $Q\ge1$ has all moments bounded uniformly by the extreme paths and (PF16). On each deterministic interval of width $w$ the maximum absolute profile difference has $p$th norm $\le C_p\sqrt w$ by testing one column and the two centered oscillations there using (PF3). On a deterministic range of radius $l W$ this gives $p'$th norm $\le C_{p',K}(l W/w)^{1/p'}\sqrt w$ by a cover. Sum over dyadic ranges of $Q$ by Hölder with $p'>2p$ and $1/p'<\epsilon$ to get
$$
 \|B_*\|_p\le C_{\epsilon,p,K}\sqrt w(W/w)^\epsilon .
$$
All moments of $N$ are bounded by (WC7) since $w_{R-h},w_{R-2h}\asymp W$. The comparison, Hölder, conditional Jensen and integration over the characteristic displacement now give, for every $\epsilon>0$,
$$
 \left\|\sum_{i\in I}|U_R(2H_h(i)-H_{2h}(i))|\right\|_p
 \le C_{\epsilon,p,K} w^{3/2}(W/w)^\epsilon .
 \tag{DMe9}
$$
This form uses no upper bound on $w^{3/2}/h$.

Telescope over $l=h,2h,\ldots,l_*$, where $R/4<l_*\le R/2$. The final term costs at most $C(h/l_*) W^{3/2}$. Earlier terms cost at most $C(h/l)w_l^{3/2}(W/w_l)^\epsilon$ each. After division by $w\sqrt W$, each of these bounds, including the final one, is at most
$$
 C(w/w_l)^{\nu/(1-\nu)}(w_l/W)^{1/2-\epsilon}
$$
by (DMe7). Choose $\epsilon<1/2$. By the lower power growth in (DMe7) there are boundedly many of these $l$ per dyadic width range. Summing proves (DMe8) with any sufficiently small fixed positive exponent.

### 2. Martingale differences and localization

Partition the nonnegative row indices into contiguous ranges $[r,s)$ beginning with $[0,1)$, then using successive powers of two up to $h$ (truncate the last range at $h$), and then $[h,2h),[2h,4h),\ldots$. Discard empty ranges. Write
$$
 V_{r,s}=U_r-U_s,\qquad W=w_r\ (r>0),\qquad W=1\ (r=0).
$$
Each dyadic width range contains at most a fixed number of the chosen ranges by (DMe7). For $G=H_h,X$ let $G^{r,s}_i=V_{r,s} G_i$, with $G_i=H_h(i)$ or $X_i$. For intervals $I$ of at most $K W$ sites put
$$
 M_H=\begin{cases}
       W^{3/2},&s\le h,\\
       w\sqrt W (w/W)^\eta,&r\ge h,
      \end{cases}
 \qquad M_X=\sqrt W .
$$
Then for $1\le p<\infty$,
$$
 \left\|\sum_{i\in I}|G^{r,s}_i|\right\|_p\le C_{p,K} M_G .
 \tag{DMe10}
$$
Indeed for $s\le h$, $V_{r,s}H_h=V_{r,s}H_s$ since $H_h-H_s$ at each site is measurable in $\mathcal F_s$. Apply (PF16) for the term $H_s$. For $r\ge h$ use (DMe8) at $r$ and conditional contraction. For $X$ use (ASp8) in [the annulus proof](shell.md) for the predictor $U_r X$ and condition further on $\mathcal F_s$. At $r=0$ the unit moments suffice.

For $D\ge16$, retain $\mathcal F_s$ and the sites $(x,t)$ in $r\le t<s$ with $\min_{i\in I}|x-i-\rho t|\le D W$. Write $G^{r,s;I,D}_i$ for conditional expectation of $G^{r,s}_i$ on the retained field. Then
$$
 \left\|\sum_{i\in I}|G^{r,s}_i-G^{r,s;I,D}_i|\right\|_p
 \le C_{p,K,b} M_G D^{-b}\qquad(b>0).
 \tag{DMe11}
$$
For $X$ this is (ASp9), whose proof uses only $s\le2r$ for $r>0$ and $s=1$ for $r=0$. For $H_h$ write $l=\min(h,s)$, use $V_{r,s}H_l$ and replace the nonretained sites of the intermediate rows by independent copies. Use the same fresh weights below row $r$ in both predictors. When the paths through row $s$ from $(i,0)$ and from the tested columns on row $l$ in both fields stay in the retained region in intermediate rows, the two $H_l(i)$ agree. Indeed the common terminal profile and the old and new maximizing paths give equal maxima for the starts, by testing the same paths in both fields. When $l=s$, the upper terms are already common. For each $i$ the exceptional probability is $O_b(D^{-b})$ at every order by (PF16) and $w_s,w_{s-l}\le C W$ when the indices are positive. The paths from row $l$ start at distance at most one from their characteristic columns. By Hölder, (PF16) at $l$ and Jensen this proves (DMe11) with $W\sqrt{w_l}$ in place of $M_H$. For $s\le h$ these are comparable. For $r\ge h$, the quotient of this crude coefficient by $M_H$ is $(W/w)^{1/2+\eta}$. Interpolate the crude estimate, at a sufficiently high power of $D^{-1}$, with (DMe10) for both the field and its projection, decreasing the positive exponent in $M_H$ if necessary. This proves (DMe11). For disjoint retained regions in rows $[r,s)$ the projected collections are conditionally independent and centered given $\mathcal F_s$.

### 3. Summing covariances

For $G,F$ chosen from $X,H_h$, (DMe10)–(DMe11) give for every $b>0$
$$
 \sum_{j\in\mathbb Z}(1+|j|/W)^b
       |\mathbb E[G^{r,s}_0 F^{r,s}_j]|
 \le C_b M_G M_F/W .
 \tag{DMe12}
$$
For the terms with $kW\le j<(k+1)W$ average the covariance over translations by $0\le i<W$. The absolute sum is bounded by $1/W$ times the expected product of the summed absolute fields over $[0,W)$ and $[kW,(k+2)W)$. This gives the bound without distance decay by (DMe10). For $|k|\ge128$ subtract the correlations of the two localized fields with $D=|k|/4$, which vanish by conditional independence and centering. Apply (DMe11) with an arbitrary decay power to the two product differences. Summing gives (DMe12).

The fields are the orthogonal sums of these differences in second norm by independence across rows and approximation by finite coordinates. For $s\le h$, (DMe12) costs $C W^2$ for $H_h,H_h$ and $C W$ for $H_h,X$. For $r\ge h$, the costs are respectively $C w^2(w/W)^{2\eta}$ and $C w(w/W)^\eta$. Take a smaller positive power in the weight $(1+|j|/w)$ and sum by dyadic width ranges. This proves (DMe2).

For each range put $Q_i=V_{r,s}H_s(i)$. Additivity and upper measurability at row $s$ give $V_{r,s} X_i=Q_i-Q_{i+1}$. The sum of mixed covariances with $H_h^{r,s}$ therefore vanishes by telescoping, since the correlations with $Q$ vanish at infinity by mixing of the horizontal shift of the independent field. This proves the last line of (DMe3).

Each range's absolutely convergent sum of autocovariances of the projected height is nonnegative, by averaging the variance of spatial partial sums divided by their length. The sum for all ranges $s\le h$ is $\sum_j k_h(j)$ from (PF16), since $H_h-U_h H_h$ equals the residual used there. This sum is at least $c w^2$ by the lower-bound argument for (ASp6) in [the annulus proof](shell.md). Briefly, (WC7) gives $\|U_h S_l\|_1\le C l/\sqrt w$ by replacing the upper field with an independent copy. The residual is the difference of the height residuals at 0 and $l$. Taking $l=\lfloor\epsilon w\rfloor$ for small fixed $\epsilon$ and using (DMe1) gives $k_h(0)\ge c w$ at large $w$. The initial additive uniform gives $k_h(0)\ge1/12$ for bounded $w$. Since $k_h(0)-k_h(j)\le C|j|$ by (PF3) and $k_h(j)\ge0$ by (PF16), summation gives the claim. Thus (DMe3) holds.


### 4. Interval moments

Write $m=|I|$ and assume $\max|b_i|\le1$. At one range $[r,s)$ the $p$th norm for $p\ge2$ is at most
$$
 C_p (1+m/W)^{1/2} M_H .
 \tag{DMe13}
$$
Indeed partition $I$ into consecutive groups on the mesh of width $W$, and sum the weighted height differences in each group. Project each group as in (DMe11), first at a fixed radius 16, then write the remainder by differences of the projections at successive doubled radii. These converge by (DMe11). For a projection at the initial radius use (DMe10), and for a difference at radii $D,2D$ the group $p$th norm is at most $C_p M_H D^{-3}$. Split the groups into at most $C D$ residue classes so their retained regions are disjoint within each class. Conditional on $\mathcal F_s$, the groups within a class are independent and centered. Their sum has unconditional $p$th norm at most $C_p$ times the Euclidean norm of their separate $p$th norms. To see this, symmetrize with independent conditional copies by Jensen, multiply the independent symmetric differences by independent fair signs, and apply the sign moment inequality and Minkowski at $p/2$. The sign moment inequality follows, for instance, by multiplying the bounds $\cosh u\le e^{u^2/2}$ and integrating the resulting tail. Sum the class bounds by Cauchy–Schwarz, paying at most $C D^{1/2}$. The series in $D$ converges, proving (DMe13).

If $m\le w$, (DMe4) follows from the pointwise $p$th norm bound $C_p\sqrt w$ by summation. For $m>w$, take $r_*$ to be the first $2^k h$ with $w_{r_*}\ge m$, so $w_{r_*}\asymp m$ by (DMe7). Sum (DMe13) first over $s\le h$, where $W\le C m$, costing $C_p\sqrt m\, w$ by (DMe7), then over $h\le r<r_*$, where $W<m$, costing the same by the factor $(w/W)^\eta$. The remainder is the upper predictor $U_{r_*}H_h$. On the entire interval its total absolute value has $p$th norm at most $C_p w\sqrt m\,(w/m)^\eta$ by (DMe8). This proves (DMe4) for every $q\ge2$, hence also for smaller orders by Jensen.

### 5. Approximation by lower rows

Couple two fields sharing all rows below $T=2^k h$, with independent rows from $T$ on. Put $D_i=H_h(i)-H'_h(i)$ in this coupling and $V=w_T$. We first claim
$$
 \|D_i\|_2\le C\sqrt w(w/V)^{\eta_1}
 \tag{DMe14}
$$
for some $\eta_1>0$. At the common boundary take independently sampled stationary profiles, centered at one fixed column. Apply (DCu6) from [the second cancellation proof](double.md) to starts at rows 0 and $h$ on any interval of $V$ columns, with common lower slab of height $T$. Here $T-h\ge T/2$, so (WC7) again bounds all moments of the terminal count. The maximum absolute difference at terminal columns has $p$th norm bounded by $C_p\sqrt V$ by the extreme paths and (PF3) on dyadic intervals about the fixed centering column, chosen at the expected characteristic location of the leftmost start. The displacement factor $R_*$ is bounded as in Step 1. Thus averaging over displacements and dividing the expected absolute sum by $V$ yields
$$
 \mathbb E |D_i|\le C_\epsilon\sqrt w(w/V)^{1/2-\epsilon}.
$$
Interpolate with $\|D_i\|_4\le C\sqrt w$ from (PF16) to obtain (DMe14). This uses the level-set comparison for the two fields. Coalescence in each field separately would not justify equality of the two increments.

For $s\le T$ put $\Delta_i^{r,s}=V_{r,s}H_h(i)-V'_{r,s}H'_h(i)$ with the two predictors applied to their own fields. These are the differences of conditional expectations of $D_i$ given the two upper fields down to $r$ and to $s$ respectively. Indeed the common lower rows are independent of the two upper fields at each such cut. Thus the fields $\Delta^{r,s}$ for different row ranges, and the remaining difference $U_T H_h-U'_T H'_h$, are orthogonal at arbitrary spatial positions. The latter difference has absolute sum of autocovariances at most $C w^2(w/V)^{2\eta}$ by independence and Step 3 for $r\ge T$.

For $\Delta^{r,s}$, (DMe12) still holds for its autocovariances, with a constant factor, since one can localize each of the two fields on their common intermediate rows. The resulting groups with disjoint retained regions are centered and conditionally independent given both upper fields at $s$. Thus the absolute sum is at most $C M_H^2/W$. Another bound for this sum is
$$
 C W w(w/V)^{\eta_1}.
 \tag{DMe15}
$$
To verify it, (DMe14) and conditional contraction give for each $j$ a bound $C w(w/V)^{2\eta_1}$ on the absolute covariance. Localizing each field at its two individual positions as in Step 2, now keeping the crude single-position bound $C_b\sqrt w D^{-b}$ on the error, gives another bound $C_b w(1+|j|/W)^{-b}$. Here $\sqrt{w_{\min(s,h)}}\le C\sqrt w$. Take the geometric mean of the bounds with $b>2$, and sum in $j$. This proves (DMe15).

Over the ranges $s\le h$ sum (DMe15) directly. Over $h\le r<s\le T$ take a small positive weight $\delta$ on (DMe15) and $1-\delta$ on the bound $C w^2(w/W)^{2\eta}$. The result is at most
$$
 C w^2(w/V)^{\delta\eta_1}(w/W)^{2\eta(1-\delta)-\delta} .
$$
Choose $\delta$ small so that the last exponent is positive. Summing by dyadic width ranges gives the required bound for $D$. Conditional independence of the two complete fields above the common lower rows gives exactly
$$
 \mathbb E[D_0 D_j]=2\mathbb E[(H_h(0)-L_T H_h(0))(H_h(j)-L_T H_h(j))].
$$
This proves (DMe5) and Theorem 1. $\square$

## Proof of Theorem 2

Put $w=w_h$, $M=n/w$. We consider $M$ large. By (DMe3)–(DMe4) the normalized interpolated characteristic process has increments of $q$th norm at most $C|x-y|^{1/2}$. First use integer mesh points, then split off the at most two fractional mesh pieces, whose linear interpolation has the same bound. Since $q>2$ this proves tightness on compact intervals; for example apply the continuity criterion to each fixed interval. The horizontal process is tight by (DMe1), (PF3) as in [22](../../results/22-gaussian/proof.md).

Fix $\lambda>0$ small enough that $4\lambda<1$. Take $T$ the first $2^k h$ with $w_T\ge w M^\lambda$, so $k\ge1$ and $V=w_T\asymp w M^\lambda$ by (DMe7). A fixed linear combination of evaluations of $P_n(X)$ can be replaced by its predictor on $\mathcal F_T$ at second norm cost $C\sqrt{V/n}$. Indeed interval residuals are differences of two height residuals of norm at most $C\sqrt V$ by (PF16), and this applies also to each interpolation piece. For any finite combination of evaluations of the second process in (DMe6), write it as
$$
 Z_n=\frac{\sum b_i H_h(i)}{\sqrt{n\Gamma(h)}} ,
$$
where $b_i$ are uniformly bounded, supported on an interval of length $O(n)$, with a bounded number of constant pieces apart from a bounded number of individual endpoints. Write $b(x)$ for the corresponding step function in scaled coordinates, with the sign convention for leftwards sums. Then
$$
 \operatorname{Var}(Z_n)=\int b(x)^2\,dx+O(M^{-\eta}).
 \tag{DMe16}
$$
Indeed $\sum b_i^2=n\int b^2+O(1)$ and $|\sum b_i(b_{i+j}-b_i)|\le C\min(|j|,n)$ for $j\ne0$. Apply (DMe2)–(DMe3), taking $\eta<1$.

Replace $H_h(i)$ by $L_T H_h(i)$ in $Z_n$ at second norm cost $O(M^{-\lambda\eta/2})$ by (DMe5). This new variable is independent of the horizontal predictor. Further replace each of its summands by the conditional expectation of $H_h(i)$ given just rows $0,\ldots,T-1$ with $|x-i-\rho t|\le M^\lambda V$. The single-position second norm cost is $C_b\sqrt w M^{-\lambda b}$ for any $b>0$. To see this replace the nonretained sites in these rows by independent copies, keep the same upper field on $\mathcal F_T$, and use the paths through row $T$ from the two tested rows as in Step 2. Conditional Jensen over the resampled sites and upper field, and (PF16), prove the bound. Summing even in norm costs at most $C_b\sqrt M M^{-\lambda b}$ in the normalized sum. The replacements stay independent of the horizontal predictor and are centered.

Partition the supporting interval into long blocks of length $\lceil w M^{4\lambda}\rceil$, with gaps of length $\lceil4 M^\lambda V\rceil$, trimming the final block or gap to fit. The gap fraction in $O(n)$ sites is $O(M^{-2\lambda})$. Discard the gaps. The second norm cost in $Z_n$ is $O(M^{-\lambda})$ by (DMe2), hence also after $L_T$ by contraction, and localization changes the cost by at most the preceding error. The retained sums after localization are independent.

Choose $q\in(2,3]$ as in (DMe4), decreased if necessary. Each normalized long block after the two replacements has $q$th norm at most $C M^{(4\lambda-1)/2}$. This follows from (DMe4) and conditional contraction for $L_T$, with the further localization error bounded as above in $q$th norm by taking $b$ large. The number of blocks is $O(M^{1-4\lambda})$. The sum of their $q$th moments is therefore $O(M^{-(1-4\lambda)(q-2)/2})$. Replace the independent block sums by independent centered Gaussians of their respective variances. The characteristic-function cost is at most a constant times that sum by the second-order Taylor estimate with $q$th-power remainder, including the Gaussian remainders using the second moments of the block sums. The variance of the resulting Gaussian sum differs from $\int b^2$ by at most a negative power of $M$ by (DMe16), the second norm bounds and boundedness of $\|Z_n\|_2$.

This proves the stated quantitative factorization by independence of the replacements and $|e^{ix}-e^{iy}|\le|x-y|$. The variance $\int b^2$ is precisely that of the same linear combination for a two-sided standard Brownian motion. Tightness and finite-dimensional convergence along the stated subsequence prove (DMe6). $\square$

