# One station over several ticks

Use $p,m,r,\lambda,s,C,b$ and the independent initial counts of [FP](first-pass.md). At each tick apply (FP1) with fresh capacities. For a station $i$ let $D_i(u)$ now denote the **cumulative** number of departures at ticks $1,\ldots,u$, with $D_i(0)=0$. Write $X_i$ for the initial count and $Y_i$ for the count after $t\ge1$ ticks. For the station at zero set $X=X_0$, $Y=Y_0$, $D=D_0$, $A=D_{-1}$. Write $X^*$ for an independent copy of $X$ and $\chi=\operatorname{Var}X$. For each nonincreasing vector $c_0\ge\dots\ge c_t=0$ with entries in $\mathbb Z_{\ge0}\cup\{+\infty\}$, define
$$
 L_c(D)=\min_{0\le u\le t}(D(u)+c_u),\qquad
 f_c(D)=D(t)-L_c(D).
$$
Thus $f_c$ is the largest excess in a suffix of the departure history over the corresponding allowance. The following tests use only the law at one station, together with the independent variable $X^*$:
$$
 \begin{aligned}
 U_t(c,v)&=E\left[(X^*+f_c(D)-v)^+-(Y+f_c(D)-v)^+\right],\
 B_t(c)&=\operatorname{Cov}(Y,L_c(D)).
 \end{aligned}
 \tag{MT1}
$$
Let $S_i(V)=\sum_{j=1}^i V_j$, $S_0(V)=0$ and $V_t(n)=\operatorname{Var}(S_n(Y))$. The spatial coordinate on $Y_j$ distinguishes it from the single variable $Y$.

**Theorem MT.** The following identities and reductions are proved. The sign hypotheses for general $t$ are open.

1. The finite-history law in (MT1) is specified uniquely by the countable station transition (MT4) below. For each $c$,
$$
 B_t(c)=\sum_{v\ge1} U_t(c,v).
 \tag{MT2}
$$
2. For deterministic integer offsets $w_0,\ldots,w_n$, the difference of the right and left sides of (FP2) with this time-$t$ output, using $w$ in place of $c$ there, is a sum of $n$ averages of $U_t(c,v)$ at the random choices of the test arguments in Step 2. The choices for a given term are independent of the one-station pair in that term. For interval variances, there are choices $c^{(k)}$ depending only on a downstream interval of length $k$ such that
$$
 n\chi-V_t(n)=2\sum_{k=0}^{n-1} E B_t(c^{(k)}).
 \tag{MT3}
$$
3. Take $p=1/2$ or $3/4$ and the corresponding direction of [BI](binary.md). Choose $b=\beta$ as there. If along some $t\to\infty$ the negative parts of $U_t(c,v)$ tend uniformly to zero over $c$ and $v\ge1$, then the stationary counts satisfy (FP2) against the independent input, and in particular (SJ4) is nonnegative for every finite minimum. They have a tight family of centered partial-sum paths on diffusive scales. If one assumes only that along some $t\to\infty$ the negative parts of $B_t(c)$ tend uniformly to zero, then the stationary count variance of every interval of length $n$ is at most $n\chi$.

For $t=1$, FP, Step 3 proves both nonnegative signs. The general reduction uses the causal count recursion (CQ3) and the prefix replacement of FP. Passage to the stationary Busemann law uses the convergence from product inputs in [CU, Step 4](cubic.md) at the scope in [SRJ, Step 3](record-current.md).

## Step 1, proved. The path transition and conservation

Condition on the incoming cumulative history $A$ through tick $t$ and the independent initial input $X=x$. For an integer path $d(0)=0\le d(1)\le\cdots\le d(t)$ write $d_u'=d(u)-d(u-1)$ and $y_u=x+A(u)-d(u)$. The conditional probability of $D=d$ vanishes unless $y_u\ge0$ and $d'_u\ge\mathbf1_{\{y_{u-1}>0\}}$ at every tick $u=1,\dots,t$. For the allowed paths it is
$$
 p^{d(t)-\mathbf1_{\{x>0\}}}
 m^{\mathbf1_{\{y_t>0\}}}
 \prod_{u=1}^{t-1} r^{\mathbf1_{\{y_u>0\}}}.
 \tag{MT4}
$$
In fact each fresh capacity must be at least $d'_u-\mathbf1_{\{y_{u-1}>0\}}$, with equality required if a positive count remains. Multiplying the probabilities gives the formula. In particular the interior positive-count factors are one at $p=1/2$.

The incoming path is a function only of the initial counts and capacities at sites to the left, by the one-tick resets applied successively. Hence $A$ is independent of $X$ and this station's capacities. By spatial stationarity the law of $A$ equals that of $D$. It is the unique invariant probability for the transition (MT4) averaged in $x$. To see uniqueness, couple any two incoming histories by common initial counts and future station arrays. In a stretch of $t$ consecutive stations require every capacity at every one of the $t$ ticks to be zero. Within that stretch, departures at the first station agree at tick one. Inductively, at tick $u$ all departures from the $u$th station through the end of the stretch agree. The old counts needed for this equality use only the previous incoming and outgoing batches, and fresh incoming discrepancies cannot affect the departure at a zero capacity. The output histories at the last station agree and remain coupled to its right. Disjoint stretches give independent chances $m^{t^2}>0$ of this event, proving the assertion.

All the variables for a fixed $t$ have finite second moment, since a batch is at most one plus the capacity. Conservation gives $Y+D(t)=X+A(t)$, with independent terms on the right. Consequently
$$
 \chi-\operatorname{Var}Y=2\operatorname{Cov}(Y,D(t)).
$$
The random variables $Z^*=X^*+f_c(D)$ and $Z=Y+f_c(D)$ have the same mean and
$$
 E[(Z^*)^2-Z^2]=
 \chi-\operatorname{Var}Y-2\operatorname{Cov}(Y,f_c(D))=2B_t(c).
$$
Apply $2\sum_{v\ge1}(z-v)^+=z(z-1)$ for nonnegative integers $z$, separately to both variables. This proves (MT2), including absolute convergence.

## Step 2, proved. What a downstream interval can test

Anchor the completion height at the tested station $i$ at zero initially, so its height at tick $u$ is $D_i(u)$. Conditional on all fresh data strictly to the right of $i$, the height at station $i+l$ after $t$ ticks, for $l\ge1$, is
$$
 \min\big(k_l,\min_{0\le u\le t}(D_i(u)+e_{l,u})\big)
 \tag{MT5}
$$
where $k_l$ is an integer and the $e_{l,u}$ are nonnegative integers or $+\infty$, with $e_{l,t}=0$. Indeed the initial heights on that side are minus the corresponding sums of initial counts. Each later height is the minimum of the current height at the preceding station, the preceding station's old height plus capacity, and its own old height plus one and capacity, by (CL2). Expanding this finite recursion gives (MT5). The path through the same tick has zero cost. The term from the station's own initial height has finite cost. Since $D_i(u)$ increases in $u$, replacing $e_{l,u}$ by $\min_{0\le v\le u}e_{l,v}$ leaves the minimum unchanged. Infinite entries can be removed by taking the minimum also with $\max(0,k_l)$, since this adds only terms at least $k_l$. We then have an admissible allowance vector $e_l$.

Let $S_l^{\rm right}$ be the sum of the $l$ output counts strictly after $i$. Subtracting (MT5) from $D_i(t)$ gives
$$
 S_l^{\rm right}=\max(D_i(t)-k_l, f_{e_l}(D_i)).
 \tag{MT6}
$$
Given integer offsets $w$ for the whole test, take $0=w_0\le\cdots\le w_n$ by the suffix-minimum replacement of FP. As in that proof use the independent product prefix through $i-1$ and the true output suffix from $i$. Let $B$ be the prefix total and $C_0$ the maximum of $S_j-w_j$ over $0\le j<i$. In the true suffix use the pair $(Y_i,D_i)$ and the independent data on its right. In the replaced suffix keep $D_i$ and those data and substitute the independent input copy $X^*$ for $Y_i$. This gives exactly the required two laws since station $i$ communicates with the right only by $D_i$.

Put $\delta_l=w_{i+l}-w_i\ge0$. The maximum of zero and all terms $S_l^{\rm right}-\delta_l$, $1\le l\le n-i$, has the form
$$
 h+f_c(D_i)
$$
for a nonnegative integer $h$ and an admissible $c$. In detail, (MT6) and the zero term give $D_i(t)-\min_u(D_i(u)+a_u)$, with $a_t=0$ and the other candidates $e_{l,u}+\delta_l$, also $k_l+\delta_l$ at $u=0$. Take the minimum of all candidates at each index. When there is no downstream site the expression is zero, so one may take $h=0$ and use only $a_t=0$ with earlier entries infinite. In that empty case $f_c\equiv0$ need not have finite allowances, and is understood as the monotone limit when $c_u\to\infty$ for $u<t$. Otherwise the candidates are finite. Take $h=-\min(0,a_0)$, add $h$ to all entries, then take running minima from the left to obtain $c$. The resulting array is nonnegative and has last entry zero. This proves the representation.

The full maximum when the site count is $V$ is now
$$
 C_0+\big(V+f_c(D_i)-v\big)^+,\qquad v=C_0-B+w_i-h .
$$
Since $c,v$ are chosen using only the independent prefix and the independent right data, its expected change under the replacement is $E U_t(c,v)$. The case $v\le0$ gives zero by the mean. The empty downstream interval uses the limiting convention just given, valid by $0\le f_c(D)\le D(t)$ and dominated convergence. This proves the assertion about maxima.

For the interval total itself use (MT6) with $l=n-i$ only, or zero for the empty right part. Its representation is $h+f_{c^{(l)}}(D_i)$ by the same argument with $\delta_l=0$. Conditional on the prefix and the right data, the change in expected square of the total is $2B_t(c^{(l)})$ by Step 1, since the added constants cancel by equality of means. Summing and using the common mean $nb$ gives (MT3).

## Step 3, conditional. The stationary limit

All finite-minimum expectations converge by SRJ, Step 3. Thus the first hypothesis of part 3 and the $n$ replacements imply the desired comparison, for each fixed $n$. An interval positive-part test follows by taking $w_i=v$ for $i>0$ with $v$ a positive integer, and $w_0=0$. The interval sums therefore satisfy convex domination by the product input as in (FP3), allowing equality. In particular their centered fourth moments are at most $C(p,\lambda)n^2$ by the fourth moment expansion for independent centered summands. For the polygonal interpolation scaled by $\sqrt n$, a subinterval in one mesh cell has fourth moment bounded by a constant times its length squared by linearity and the unit fourth moment. Splitting a general interval at mesh points into at most two such pieces and the grid part gives the same bound on the whole interval. The fourth moment tightness criterion yields the stated tightness. Under just the second hypothesis use (MT3), then convergence on fixed windows and lower semicontinuity of the second moment to get the variance bound.

## What remains

The time-$t$ transition acts on the full departure history, even though the individual test in (MT1) uses one scalar minimum. The signs for $t>1$ are not proved. The test with only the last batch and the one with every batch may give different restrictions. The [experiments](status.md) cover a few cases. Tightness and an upper variance bound alone would leave the Brownian identification and nondegeneracy to be shown.
