# Exit fluctuations from a hypothetical small Busemann variance

Let the vertex weights on $\mathbb Z^2$ be independent and uniform on $[0,1]$. Let $L(x,y)$ be last passage omitting the final weight, $g$ the shape and $f(u)=g(u,1-u)$ for $0\leq u\leq1$. Fix $t\in(0,1)$ where $f$ is differentiable and fix $\kappa>0$ such that
$$
f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)\,.
\tag{E1}
$$
Write $\rho=t/(1-t)$, $\mu=\nabla g(t,1-t)$, and let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$ with sign $B(x,y)=\lim_z[L(x,z)-L(y,z)]$. For $n\geq0$ write $S_n=B(0,ne_1)-n\mu_1$ and $v(n)=\mathbb E S_n^2$. For a positive integer $T$ let $K_T$ be the first column on row $T$ of the recovering geodesic from $0$. Ties can be settled by choosing $e_2$ first. Throughout, $\log$ denotes the natural logarithm.

**Theorem 1.** Proved, author claim. For every $t,\kappa$ satisfying (E1),
$$
\limsup_{n\to\infty}\frac{v(n)}{n^\beta}=\infty\qquad\text{for every }0\leq\beta<2-\sqrt 2\,.
\tag{E2}
$$
One such $t$ is the smallest maximizer of $f(u)+(u-1/2)^2$, with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint](https://arxiv.org/pdf/2611.33433v1) for differentiability.

**Corollary 2.** Conditional on the indicated covariance bound. If $t,\kappa$ satisfy (E1) and there are $A\geq0$ and $0\leq\gamma<2-\sqrt2$ such that
$$
\operatorname{Cov}(S_m,S_{m+n}-S_m)\geq-A(m+n)^\gamma
\qquad\text{for every pair of integers }m,n\geq1\,,
\tag{E3}
$$
then $\inf_{n\geq1}v(n)/n>0$.

The first inputs are the cocycle and moment estimates of [01-moments, Theorem 1 and Corollary 2](../01-moments/proof.md), and the ordinary passage bound (M3) there from [R19, (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md). The slab maximization is related to [R17, Lemma 2.1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/brownian-limit/REPORT.md) and the exit comparison in R19, Lemma 3.1. The final test of two translated paths is from [02-variance, Steps 2 and 3](../02-variance/proof.md). The iteration in the corollary follows [R37, Theorem 1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) and is proved in 02-variance. The latter report R37 has only a partial independent check. The estimate (E2) is a bound on a subsequence. The all-length bound of 02-variance has a smaller exponent.

Here is the argument. In a slab of height $T$, consider the maximum of the ordinary passage value minus its supporting linear function, over all possible exits. Its expectation is nonpositive because independent copies of an exit rule can be concatenated. The maximum with a stationary boundary has mean zero. If the row sums have small variance, then the stationary boundary has a small expected effect at the selected exit. Moreover the ordinary maximum can be compared with a spatial translate that uses disjoint weights up to small errors. The corresponding stationary maxima differ by two row sums. This bounds fluctuations of the ordinary maximum.

If two separated ranges of exit columns are probable for the stationary path, then each range has a positive probability of containing a path of high ordinary value. Both events are increasing in the slab weights. Positive association gives a probability of having both choices at once. Two selection rules can then have different mean exit positions at small cost. Condition (E1) bounds their separation. This estimate improves the exit bound that came from the row variances, and the new exit bound forces a variance larger than the one assumed.

## Proof of Theorem 1

**Step 1. Ordinary rewards and independent slabs, proved.** For a horizontal shift $x\in\mathbb Z$ and $k\in\mathbb Z_+$ define
$$
\begin{aligned}
G_x(k)&= L((x,0),(x+k,T-1))+\omega_{(x+k,T-1)},\\
R_x(k)&=G_x(k)-\mu_1 k-\mu_2 T,\qquad U_x=\sup_{k\geq0}R_x(k)\,.
\end{aligned}
$$
The path in $G_x(k)$ takes its last step vertically to row $T$ and uses only rows $0,\ldots,T-1$. Write $R=R_0$, $U=U_0$. Homogeneity and (E1) give
$$
\Delta_T(k):=\mu_1 k+\mu_2 T-g(k,T)
\geq c_0\frac{(k-\rho T)^2}{k+T},\qquad c_0=\kappa(1-t)^2\,.
\tag{E4}
$$
For $k\geq(4\rho+4)T$ the lower bound is at least $c_0(k+T)/9$. Since $G_0(k)\leq L(0,(k,T))$, the inequality $\mathbb E L(0,(k,T))\leq g(k,T)$ and the concentration in [01-moments, (M3)](../01-moments/proof.md) give
$$
\mathbb P\{R(k)>-c_0(k+T)/18\}\leq 2\exp(-c_4(k+T))
$$
there with $c_4>0$ depending on $c_0$. Thus $U$ is attained almost surely. A maximizing column has an exponential tail beyond $C T$, since $R(0)\geq-\mu_2 T$. In particular $\mathbb E U^2\leq C T^2$ by bounded weights.

Let $J$ be any nonnegative integer exit chosen using the weights on rows $0,\ldots,T-1$ and independent additional randomness, with $\mathbb E J<\infty$. Then
$$
\mathbb E R(J)\leq-\Delta_T(\mathbb E J)\,.
\tag{E5}
$$
Indeed, concatenate maximizing paths to the successive chosen columns in fresh slabs of height $T$, translating the rule to start at the preceding exit and using independent additional randomness each time. The pairs of displacements and rewards are i.i.d. because each slab is independent and translation invariant. The resulting path to $(J_1+\cdots+J_l,lT)$ has uncentered weight $\sum_{i=1}^l G^{(i)}(J_i)$. Divide by $l$ and apply the strong law and the shape upper bound. For the random endpoints this upper bound follows by summing (M3) over all quadrant vertices at each level with deviation $\epsilon$ times the level, using Borel–Cantelli and then continuity of $g$. Integrability follows from $0\leq G_0(k)\leq k+T$. This proves (E5), including $\mathbb E U\leq0$ by taking a maximizing exit.

**Step 2. A stationary comparison in mean, proved.** Set $k_0=\lfloor\rho T\rfloor$ and
$$
F_x(k)=B((x+k_0,T),(x+k,T))-\mu_1(k-k_0),\qquad
H_x=B((x,0),(x+k_0,T))-\mu_1 k_0-\mu_2T\,.
$$
The boundary profiles $F_x$ are independent of the slab by the point-to-point limit. By recovery and domination,
$$
H_x=\max_{k\geq0}\{R_x(k)-F_x(k)\}\,.
\tag{E6}
$$
Indeed domination gives the upper bound on each expression in braces. The recovering path reaches row $T$ almost surely by [01-moments, (M1)](../01-moments/proof.md), which excludes infinite horizontal runs from every vertex. Its first entrance gives equality. For $x=0$ put $K=K_T$, $F=F_0$ and $H=H_0$. The exit is measurable using the slab and independent boundary. For example, the optimal prefixes to a fixed terminal row with boundary values as in (E6) recover the cocycle on each step, so the fixed preference for ties can be applied among maximizers.

For integers $u\geq T^2$ some horizontal run from a vertex of $[0,u]\times[0,T-1]$ has length at least $\lfloor u/T\rfloor$ on $\{K\geq u\}$. This follows by stopping at the first $u$ horizontal steps and grouping them by row. Thus (M1) with exponent $1/6$ gives
$$
\mathbb P(K\geq u)\leq CT(u+1)\exp(-c\lfloor u/T\rfloor^{1/6})\,.
\tag{E7}
$$
In particular $\mathbb E K\leq C T^2$ and $\mathbb E[K\mathbf1_{\{K>T^2\}}]=o(1)$, by summing the bound. The variable $H$ has mean zero and is integrable. Hence $Z:=\mathbb E|F(K)|$ is finite by $R(K)=H+F(K)$ and bounded weights. Since $\mathbb E U\leq0$, we have
$$
0\leq\mathbb E[U-R(K)]\leq Z,\qquad
\mathbb E|U-H|\leq2Z,\qquad |\mathbb E U|\leq Z\,.
\tag{E8}
$$
These statements hold at every shift with the same constants.

**Step 3. A bound on the fluctuations of the ordinary maximum, proved.** We first produce a localized version of $U_x$. For $T$ sufficiently large there is an integer
$$
b=\left\lceil C_5 T^{3/4}(\log(2T))^{1/4}\right\rceil
$$
with $C_5=C_5(t,\kappa)$ such that restricting the paths in $U_x$ to $|z_1-x-\rho z_2|\leq b$ at every vertex gives $U_x^b$ with $\mathbb E|U_x^b-U_x|\leq 1$.

Here are details at $x=0$. With probability at least $1-C e^{-cT}$ every maximizing endpoint has $k\leq C_6 T$ for a fixed $C_6(t,\kappa)$ by Step 1. For all pairs of comparable vertices in $[0,C_6T]\times[0,T]$, deviations of $L$ from $g$ of the displacement are bounded by $C_7\sqrt{T\log(2T)}$ outside probability $O(T^{-8})$, by (M3) and a union bound over $O(T^4)$ pairs. Zero displacements have no error. The benchmark $R(k_0)$ is then at least $-C_8\sqrt{T\log(2T)}$ since $G_0(k_0)\geq L(0,(k_0,T-1))$ and $g(k_0,T-1)$ differs from $\mu_1 k_0+\mu_2 T$ by $O(1)$. The latter bound uses homogeneity and local Lipschitz continuity of the finite concave function $g$ near $(\rho,1)$. If the path with $k\leq C_6T$ visits $z$ outside the tube, then split it at $z$. The two pieces have combined uncentered weight at most
$$
g(z)+g((k,T)-z)+2 C_7\sqrt{T\log(2T)}
\leq \mu_1 k+\mu_2 T-\frac{c_0 b^2}{(C_6+1)T}+2 C_7\sqrt{T\log(2T)}
$$
by (E4) for the first displacement, including axis displacements by continuity, and the supporting plane for the second. Taking $c_0 C_5^2/(C_6+1)>2C_7+C_8$ excludes all such paths from maximizing. A staircase to $(k_0,T)$ ending vertically stays within a fixed distance $2+\rho$ of the ray, by taking the horizontal steps on row $j$ up to column $\lfloor\rho(j+1)\rfloor$. Thus $U_0^b\geq-C T$. Cauchy–Schwarz on the exceptional event using $\mathbb E U^2\leq C T^2$ proves the claimed estimate.

Set $d=2b+1$. The two restricted maxima $U_0^b,U_d^b$ have identical laws and use disjoint sets of weights, so Jensen's inequality and (E8) imply
$$
\begin{aligned}
\mathbb E|U-\mathbb E U|
&\leq 2+\mathbb E|U_0^b-U_d^b|
\leq 4+\mathbb E|U_0-U_d|\\
&\leq 4+4Z+\mathbb E|H_0-H_d|\leq 4+4Z+2\sqrt{v(d)}\,.
\end{aligned}
$$
The last difference is the difference between centered row sums of length $d$ at the top and bottom, by additivity. Consequently
$$
\mathbb E|U|\leq D,\qquad \mathbb E|R(K)|\leq D,\qquad
D:=8(1+Z+\sqrt{v(d)})\,.
\tag{E9}
$$
All constants through this step depend only on $t,\kappa$ unless marked as numerical.


**Step 4. Separated choices bound the exit, proved.** Suppose $D\leq T$. We claim that
$$
Y:=1+\sup_{u>0} u\,\mathbb P(|K-\rho T|>u)\leq C(t,\kappa)\sqrt{TD}\log(2T)\,.
\tag{E10}
$$
First, (E4) and (E5) imply that every rule $J$ with $\mathbb E R(J)\geq-4D$ satisfies
$$
|\mathbb E J-\rho T|\leq C_9(t,\kappa)\sqrt{TD}\,.
\tag{E11}
$$
Indeed for $\mathbb E J\leq(4\rho+4)T$ use the quadratic estimate in (E4). Above that range the linear estimate in Step 1 gives $\mathbb E J+T\leq36D/c_0$ and $D\leq\sqrt{TD}$. In particular (E11) holds for $K$ by (E8).

Take an integer median $m$ of $K$. Fix $u>0$ and let $p=\mathbb P(K>m+u)$. We may assume $p>0$. Consider the two sets of nonnegative integer exits
$$
\mathcal I_-=[0,m]\cap\mathbb Z,\qquad
\mathcal I_+=(m+u,\infty)\cap\mathbb Z\,.
$$
For each sign, let $A_\pm$ be the event that there is some $k\in\mathcal I_\pm$ with $R(k)\geq-4D/p$. By (E9) and Markov's inequality we have $\mathbb P(A_+)\geq3p/4$ and $\mathbb P(A_-)\geq1/2-p/4\geq1/4$. These are increasing events of the independent slab weights alone. Hence $\mathbb P(A_+\cap A_-)\geq3p/16$. This is Harris's inequality, which follows for finite products by conditioning one coordinate at a time and using the nonnegative covariance of two increasing functions of one random variable. For these events take increasing limits over finite sets of exits.

By (E9), the further requirement $U\leq16D/p$ leaves probability at least $p/8$. Use an independent coin to thin the resulting event to an event $A$ of probability exactly $p/8$. On $A$, let $J_+$ and $J_-$ be the least columns witnessing the two events. On $A^c$, take $J_+=J_-=K$. The choices are integrable by (E7) and the exponential tail in Step 1 for large $k$ where $c_0(k+T)/18>4D/p$. Both rules meet the assumptions of (E5) since the full stationary boundary is independent of the slab. On $A$ the loss relative to $R(K)$ is at most $20D/p$ for each rule. Thus
$$
\mathbb E R(J_\pm)\geq-Z-\frac{p}{8}\frac{20D}{p}\geq-4D,\qquad
\frac{pu}{8}\leq\mathbb E J_+-\mathbb E J_-\leq 2C_9\sqrt{TD}\,.
$$
For the event $K<m-u$ take the low range $[0,m-u)$ and the high range $[m,\infty)$, intersected with the nonnegative integers, and interchange the roles of the median event and the tail event. This proves $\mathbb P(|K-m|>u)\leq C\sqrt{TD}/u$ for every $u>0$.

By (E7) we may take $m\leq T^2$ for all large $T$. Integrating the last tail from $1$ to $2T^2$, using the bound one below $1$ and (E7) above $2T^2$, gives $\mathbb E|K-m|\leq C\sqrt{TD}\log(2T)$. By (E11) for $K$, we get $|m-\rho T|\leq C'\sqrt{TD}\log(2T)$. The triangle inequality and Markov's inequality prove (E10).

**Step 5. The bound on the stationary boundary, proved by contradiction.** Suppose for some $\beta\in[0,2-\sqrt2)$ and finite $C_{10}$ that $v(n)\leq C_{10}n^\beta$ for all $n\geq1$. Fix $a$ with
$$
\frac{1}{3-\beta}<a<\min(1/2,1-\beta)\,.
\tag{E12}
$$
Such $a$ exists since $(3-\beta)(1-\beta)>1$. Constants below may also depend on $\beta,a,C_{10}$. We will use
$$
\left\|\max_{0\leq k\leq l}|S_k|\right\|_2\leq C l^a\qquad(l\geq1)\,.
\tag{E13}
$$
To prove this, take $l=2^j$ first. Each initial interval is a disjoint union of dyadic intervals with at most one of each length. Let $M_r$ be the largest absolute centered sum over the $l/r$ aligned intervals of length $r$ for $r$ a power of two dividing $l$. By summing second moments we have $\|M_r\|_2\leq C l^{1/2} r^{(\beta-1)/2}$. By [01-moments, Theorem 1](../01-moments/proof.md) and the triangle inequality, for every fixed $q>2$ we also have $\|M_r\|_2\leq\|M_r\|_q\leq C_q l^{1/q}r^{1-1/q}$. Sum the second estimate for $r\leq l^{1/(3-\beta)}$ and the first above that threshold. Both sums are geometric, with total at most $C_q l^{1/(3-\beta)+1/q}$. Choose $1/q<a-1/(3-\beta)$. Enlargement to the next power of two proves (E13).

By stationarity the maximum over the two sides of the boundary anchor out to distance $l$ obeys the same estimate up to a constant factor. For the left side, express a terminal interval as a whole interval minus a prefix. For $|K-\rho T|\leq Y$ use (E13) up to distance $\lceil Y\rceil+1$. On the sets $2^j Y<|K-\rho T|\leq2^{j+1}Y$ for $j\geq0$, use (E13) up to $\lceil2^{j+1}Y\rceil+1$ and Cauchy–Schwarz with probability at most $2^{-j}$. Since $a<1/2$, the series converges and
$$
Z\leq C Y^a\,.
\tag{E14}
$$
This needs no independence between $F$ and the selected exit.

The crude estimate $Y\leq C T^2$ from (E7) and $2a<1$ show that $D=o(T)$ in (E9), since $\sqrt{v(d)}\leq C T^{3\beta/8}(\log(2T))^{\beta/8}$. We may now use (E10), which with (E14) yields
$$
Y^2\leq C T(\log(2T))^2
\left(Y^a+T^{3\beta/8}(\log(2T))^{\beta/8}\right)\,.
$$
The inequality $3\beta/8<a/(2-a)$ follows from $3\beta(5-2\beta)<8$ on the range in (E12). Considering the larger term in parentheses gives, for every $\epsilon>0$,
$$
Y\leq C_\epsilon T^{1/(2-a)+\epsilon}\,.
\tag{E15}
$$

**Step 6. Testing the variance, proved.** Fix $b_1$ with $1+\beta<b_1<2-a$ and put $T_N=\lfloor N^{b_1}\rfloor$. Take $\epsilon>0$ so small that $b_1(1/(2-a)+\epsilon)<1$. Estimate (E15) at heights $m$ in $[(1-t)T_N/2,2T_N]$ gives
$$
\sup_m\mathbb P(|K_m-\rho m|>N)=o(1)\,.
$$
For $T_N\leq r\leq2T_N$ take $m=\lfloor(1-t)r\rfloor$. If $|K_m-\rho m|\leq N$, then the level $K_m+m$ of the entrance is within $N+(1-t)^{-1}$ of $r$. The transverse displacement from the ray changes by at most one per step, so at level $r$ it is at most $5N$ for large $N$ on this event. This gives exactly [02-variance, (V8)](../02-variance/proof.md) with $T_N$ in place of $T$. Steps 2 and 3 there, from (V9) through (V11), need only this probability estimate, uniform weights and $N=o(T_N)$. They give
$$
v(N)\geq c(t)\frac{T_N}{N}\geq c'(t) N^{b_1-1}
$$
for all large $N$, contradicting $b_1-1>\beta$. Failure of (E2) would supply the assumed global upper bound after increasing $C_{10}$ for finitely many terms, since all variances are finite.

## Proof of Corollary 2

Conditional on (E3). The iteration in [02-variance, proof of Corollary 2](../02-variance/proof.md) gives for positive integers $q,L$,
$$
v(qL)\geq q\left(v(L)-4AL^\gamma\sum_{j\geq1}2^{-j(1-\gamma)}\right)\,.
$$
The iteration used only $\gamma<1$ before choosing $L$. In the present range (E2) supplies $L$ making the expression in parentheses positive. The same remainder estimate and positivity at finite lengths give the claim.

## What remains

The bound (E3) is missing for every exponent in its stated range. This includes the exact target $\gamma<1/4$ in [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md). Step 5 uses an upper bound for all lengths in (E13), so (E2) does not exclude variance troughs between large scales. The argument neither gives a linear upper bound nor establishes the functional limit.

