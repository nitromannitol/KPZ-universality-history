# Removing the exponential moment assumption in Theorem 8 for the LPP model

Assume the i.i.d. vertex law of [Theorem 1](moments.md) with $\mathbb E|\omega_0|^p<\infty$ for some $p>4$. Take the diagonal direction and $x_i=(i,-i)$. Set $H_i=B_{1/2}(x_i,0)$ and $D_i=H_i-H_{i+1}$. There is no sign or tail assumption beyond the given moment.

**Theorem 10. Proved, author claim pending review.** If the antidiagonal gradients satisfy [the rank identity (LC24)](pair.md), then the vertex law is a positive affine transform of a rate-one exponential or a geometric law. In particular this holds if $(D_i)$ has the law of $(A_i-C_{i+1})$ for any i.i.d. pairs of marks $(A_i,C_i)$.

At $t=0$ in the transform parameter of (LC24), the identity gives one-dependence as in Step 1 of Theorem 8. Consequently [Theorem 9, (LC31)](slope.md) gives $\mathbb E e^{\lambda\omega_0}<\infty$ for some $\lambda>0$. Its proof did not use Theorem 8.

The analytic argument of Step 1 of Theorem 8 now works on the lower strip $-\lambda<\operatorname{Im}z<0$, with positive exponential moments instead of negative. This proves the rank identity for $E$ in the notation of Theorem 8. Steps 2 and 3 of Theorem 8 apply verbatim, producing the exclusive pair $(U_i,V_i)$ and representation (LC26). The issue in Step 4 is that the observations $Y^-,Y^+$ need not have negative exponential moments. We prove below that they have positive exponential moments.

## Step 1. A persistent drop in height, proved

There are constants $K>1$, $\epsilon,\delta,c>0$ and $C<\infty$ depending on the law such that for all large integers $n$ and $k=\lfloor\delta n\rfloor$,
$$
\mathbb P\left(
 H_{-j}-H_0\le\epsilon n\ \ (1\le j\le n),\
 H_j-H_0\le-Kn\ \ (1\le j\le k)
\right)\le C e^{-c n}. \tag{LC37}
$$
We use only the positive exponential moment of the raw weights, finite second moments, their nonconstancy, and the cocycle identities. Subtract the mean $m$ from all weights for this step, which leaves all height differences on the antidiagonal unchanged. Use the corresponding centered cocycle $B(x,y)-m|y-x|_1$ on comparable pairs. Write $W$ for the centered weight in this step.

Take a recovering path $\Gamma$ from $x_0$ and let $S_r$ be its sum of weights through step $r$, omitting its vertex at level $r$. We use the following deterministic comparison. If a path from $x_j$ meets $\Gamma$ at step $r$ and has weight $T_r$ up to this meeting, omitting the meeting vertex, then
$$
H_j-H_0\ge T_r-S_r . \tag{LC38}
$$
This follows by domination from $x_j$, equality on the recovering path and subtraction.

Choose a constant $K_0>0$ so large that except with probability $C e^{-cn}$ all up-right paths from zero through any $r\le n$ have weights at most $K_0 n$. Indeed with a positive $\lambda$ at which the moment exists, a union bound costs at most
$$
e^{-\lambda K_0 n}\sum_{r=0}^n\big(2\mathbb E e^{\lambda W}\big)^r .
$$
Set $K=K_0+2$. For each $1\le j\le k$ take the vertical path from $x_j$. The paths use disjoint columns. For each of them all omitted-endpoint sums through $n$ steps are at least $-n$ with probability at least $1/2$ for large $n$, by the strong law or the maximal inequality for independent centered sums. With failure probability at most $2^{-k}$ at least one such path has this property. If $\Gamma$ makes at least $k$ horizontal steps by time $n$, it meets every one of these vertical paths by that time. For the good column (LC38) contradicts the right-hand inequalities in (LC37).

For the other case let $W'$ be an independent copy of $W$ and put
$$
a=\tfrac12\mathbb E\max(W,W')>0.
$$
By the positive exponential moment and centering there exists $b>0$ such that the probability that a fixed path of length $r$ has weight above $ar/4$ is at most $e^{-b r}$. Choose $0<\delta<1/32$ so small that $h(8\delta)<b/2$ for $h(v)=-v\log v-(1-v)\log(1-v)$. There are at most $e^{h(8\delta)r}$ paths of length $r$ from zero with at most $8\delta r$ horizontal steps, by the binomial bound. Thus outside an event of probability $C e^{-cn}$ all such paths at every integer $n/8\le r\le n$ have weight at most $a r/4$. In particular this applies to the prefixes of $\Gamma$ if it takes fewer than $k$ horizontal steps by time $n$.

For integers $j$ divisible by 3 in the interval $[n/6,n/4]$, start at $x_{-j}$ and use successive pairs of steps, each pair consisting of one step in each direction. Choose the intermediate vertex of each pair to have the larger of the two available weights, settling ties deterministically. For a single path the two-step sums are i.i.d. of law $W+\max(W',W'')$ for independent copies and have mean $2a$. The sums omitted at odd prefix lengths differ from the preceding even-length sums by one weight at a deterministic vertex. These single weights divided by the prefix length tend to zero almost surely by integrability and Borel-Cantelli. The strong law gives probability at least $1/2$ for all large $n$ that all prefix sums for $n/8\le r\le n$ are at least $ar/2$. Different starts in this family use disjoint strips, since at level $r$ the inspected vertices have first coordinates in $\{-j+\lfloor r/2\rfloor,-j+\lceil r/2\rceil\}$. The probability that no such path has the prefix bound is at most $C e^{-cn}$.

Any of these paths has negative first coordinate through level $\lceil n/8\rceil$, and first coordinate at least $n/4-1$ at level $n$. If $\Gamma$ takes fewer than $k$ horizontal steps, each path therefore crosses $\Gamma$ at some $n/8\le r\le n$. A path with the prefix bound gives by (LC38) a height difference at least $a r/4\ge a n/32$. Choose $\epsilon<a/32$. This contradicts the left-hand inequalities of (LC37). The union of exceptional probabilities from both cases proves (LC37).

## Step 2. Large hidden marks, proved

Return to the original weights and representation (LC26). The mean of $D_i$ is zero by reflection. In the representation replace $U_0,V_0$ by zero, keeping all weights and all other marks. Denote the resulting gradients by $\widetilde D_i$. All other indexed pairs are unchanged, so only the two gradients at indices $-1,0$ can change. Consequently
$$
\frac1n\max_{1\le j\le n}
\left(\left|\sum_{i=-j}^{-1}\widetilde D_i\right|
      +\left|\sum_{i=0}^{j-1}\widetilde D_i\right|\right)
\ \longrightarrow\ 0\quad\text{almost surely}. \tag{LC39}
$$
Indeed the original gradients are an ergodic factor of the i.i.d. pairs and are integrable. The almost sure sublinearity of each partial sum implies the same for the maximum, and a change of two finite terms has no effect.

The entire process $\widetilde D$ is independent of the original pair $(U_0,V_0)$, because $W_0$ is independent of it. When $U_0>2K n$ we have $V_0=0$, so $D_i=\widetilde D_i+U_0\mathbf1_{\{i=0\}}$. The sums on the left of (LC39) then show that both sets of height inequalities in (LC37) hold whenever its displayed maximum divided by $n$ is smaller than $\min(\epsilon,K)$. Here $H_{-j}-H_0=\sum_{i=-j}^{-1}D_i$ and $H_j-H_0=-\sum_{i=0}^{j-1}D_i$. For large $n$ the latter event on $\widetilde D$ has probability at least $1/2$. Equality of the represented process law with the LPP gradients and (LC37) imply
$$
\mathbb P(U_0>2K n)\le 2C e^{-c n}.
$$
By exchangeability the same holds for $V_0$.

## Step 3. Completion, proved

In the notation of Step 4 of Theorem 8,
$$
Y^-=\max(C_0,C_1-R_0),\qquad
Y^+=\max(A_2,A_1+R_2).
$$
All positive parts of $A_i,C_i$ have exponential moments by (LC26), Step 2 and Theorem 9. The absolute values of $R_i=U_i-V_i$ have exponential moments by Step 2. Thus both observations have positive exponential moments by Hölder's inequality. Apply the lower-strip interval uniqueness argument to Step 4 of Theorem 8 to get their full independence. Steps 5 and 6 use only the half-line supports of the truncated functions in (LC28) and first moments of the marks. Their original proofs now apply and give the claimed classification.

The argument does not give a Brownian limit or disprove it. Its conclusion is a restriction on the exact rank identity, including heavy-tailed laws where direct cancellation of the weight characteristic function would otherwise require an added hypothesis.
