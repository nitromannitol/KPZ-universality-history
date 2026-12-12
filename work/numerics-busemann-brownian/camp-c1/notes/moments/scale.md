# What the mean speeds estimate in the signed count

Use the notation and hypotheses of [Theorem 6](tails.md). In statements involving $N$ put $L=\lfloor N/\lambda+1/2\rfloor$ as in [Theorem 5](palm.md), so $M-K=N+O(1)$. Denote $W_L=\operatorname{Var}u_M+\operatorname{Var}v_K$. Write $X\simeq Y$ if, for every $\epsilon,\delta>0$, a constant $C_{\epsilon,\delta}$ independent of the lengths gives
$$
 |X-Y|\le \epsilon W_L+C_{\epsilon,\delta}(1+L)^\delta\,.
$$

**Theorem 7.** Author proof pending the lead's check. For all the fixed directions as above,
$$
 \begin{aligned}
 d_U^2\operatorname{Var}_{Q_U}X_L&\simeq\operatorname{Var}u_M,\qquad
 d_V^2\operatorname{Var}_{Q_V}Y_L\simeq\operatorname{Var}v_K,\\
 R_U&\simeq(d_V/d_U)\operatorname{Var}u_M,\qquad
 R_V\simeq(d_U/d_V)\operatorname{Var}v_K\,.
 \end{aligned}
 \tag{MC20}
$$
In each of the first and third estimates $W_L$ can be replaced by $\operatorname{Var}u_M$, and in the other two by $\operatorname{Var}v_K$. Moreover
$$
 F E_N\simeq
 \operatorname{Var}\left(\sqrt{d_V/d_U}\,u_M-\sqrt{d_U/d_V}\,v_K\right)\,.
 \tag{MC21}
$$
The relation includes the covariance of the middle cocycle in two different directions. In particular a use of (MC21) retaining both terms of that covariance just recovers the polarization identity at the original slope. The estimate itself gives no sign for the adjacent covariance.

## Proof of Theorem 7

**Step 1. A local law of large numbers with a fixed tolerance, author proof.** Fix $0<\delta<1$ and $q=\lceil L^{\delta/4}\rceil$. For fixed $0<\eta<\min(1,d_U/2,d_V/2)$, consider horizontal intervals on rows $0,L$ with endpoints from $[-2q,C_0 L+2q]$, for a sufficiently large fixed integer $C_0$. Outside a set of probability $O_{\eta,A}(L^{-A})$ for each $A>0$, the sums of either $U$ or $V$ over all these intervals of lengths $l\ge q$ differ from $d_U l$ or $d_V l$ by at most $\eta l$. This follows from [09, (L1)](../../results/09-labels/proof.md) by a union bound, increasing the exponent there. For $l<q$ nonnegativity and extension to length $q$ give a bound $C q$ for the absolute error. Also on this event require $|u_M|+|v_K|\le c_0 L$ for a fixed sufficiently small $c_0>0$. This costs a further probability of the same order by (L1) on the two axes and the bounded means of $u_M,v_K$. Take $C_0$ large so that tails in the sums of Theorem 6 for $i>C_0 L$ cost $O_A(L^{-A})$ by the argument in Step 2 there. Contributions to expectations from the exceptional sets in the finite sums, including the products below, have this same bound with $\eta$ permitted in the constants. Indeed all the relevant moments are bounded by a fixed power of $L$ by [01, (M1)](../../results/01-moments/proof.md) and the triangle inequality.

**Step 2. Two weighted area estimates, author proof.** On the event above let $x=u_M$ and $D=|x|+q$. Unless a dependence is indicated, constants below are uniform in $\eta$ in the indicated range. On $1\le i\le C_0 L$, $e_i$ vanishes for $|i-M|>C D$ and is bounded by $C D$ elsewhere. This follows from the lower bound $(d_U-\eta)l-Cq$ for horizontal sums of $U$. It also holds for the translated quantity $e_i^{(j)}$ with $u_i$ replaced by $u(i+j,L)-u(j,0)$ for $0\le j<q$. Indeed the change in $u_i$ is at most $Cq$, and the map defining $e_i$ at each index is one-Lipschitz.

Compare $e_i$ with the same positive part using $x+d_U(i-M)$ in place of $u_i$. The pointwise error is at most $\eta|i-M|+Cq$, and both vanish outside $|i-M|\le C D$. The deterministic linear profile gives a single triangle to the left if $x\ge0$ and to the right if $x<0$. It fits in the summation range for all sufficiently large $L$ by the choice of $c_0,C_0$. Its sum differs from its integral $x^2/(2d_U)$ by $O(D)$ by monotonicity on each side. Consequently
$$
 \left|\sum_{i=1}^{C_0L}e_i-\frac{x^2}{2d_U}\right|
 \le C\eta D^2+CqD\,.
$$
Every positive level set of $e_i$ is a union of at most two intervals, by monotonicity on each side of $M$. Integrating the interval estimates of Step 1 over heights from zero to $CD$ gives
$$
 \left|\sum_{i=1}^{C_0L}e_i(V'_{i-1}-d_V)\right|\le C\eta D^2+CqD\,.
$$
For the weight $V^-$, horizontal stationarity gives
$$
 \mathbb E\left[V^-\sum_{i=1}^{C_0L} e_i\right]
 =\mathbb E\left[\frac1q\sum_{j=0}^{q-1}V_{(j-1,0)}\sum_{i=1}^{C_0L}e_i^{(j)}\right].
$$
On the good event replacing each translated sum by the untranslated one costs $O(qD)$ since $|e_i^{(j)}-e_i|\le Cq$ on their common support range and the average weight is bounded. Replacing the average weight by $d_V$ costs $O(\eta D^2)$. Using $qD\le \eta D^2+q^2/(4\eta)$ and $\mathbb E x^2=\operatorname{Var}u_M+O(1)$ proves the estimates for $U$ in (MC20), via (MC16) for the first one. For $V$ exchange the roles of $u,v$ and use $U'_i,U$ as the weights. The identical interval and translation estimates apply, proving (MC20).

**Step 3. The two effects at the mean speeds, author proof.** Put $H_i=B^1(0,z_i)$. By [09, (L2)](../../results/09-labels/proof.md),
$$
 \operatorname{Var}H_M+\operatorname{Var}H_K\le W_L+O_\delta(L^\delta),\qquad
 \operatorname{Cov}(u_M,v_K)=-\operatorname{Cov}(H_M,H_K)+O_\delta(L^\delta)\,.
$$
Changing either index by a bounded amount changes a variance or covariance in these formulas by $O(1+\sqrt{W_L+O_\delta(L^\delta)})$ by Cauchy–Schwarz with (M1). Such errors can be absorbed in $\simeq$ by the elementary inequality $2ab\le\epsilon a^2+b^2/\epsilon$. The same applies to replacing $v_{t_*}(N)$ by $\operatorname{Var}(H_M-H_K)$ by stationarity and $|M-K-N|=O(1)$. It follows from (MC13), (MC17) and (MC18) that
$$
 \begin{aligned}
 F E_N
 &\simeq \operatorname{Var}H_M+\operatorname{Var}H_K
       -\operatorname{Var}(H_M-H_K)+R_U+R_V\\
 &\simeq -2\operatorname{Cov}(u_M,v_K)
       +(d_V/d_U)\operatorname{Var}u_M+(d_U/d_V)\operatorname{Var}v_K\,.
 \end{aligned}
$$
This proves (MC21).

## A lower bound on the size of separate terms

**Theorem 9.** Author proof pending the lead's check, using [10, (CR2)](../../results/10-endpoint/critical.md). Keep $t_1=t_*$ fixed. Choose two strict supporting directions $s_1,s_2>t_1$ in place of $t_0$, giving distinct secant speeds $a_1>a_2>\rho+1$ with $\rho=t_1/(1-t_1)$ and $a_i=d_A^{(i)}/d_U^{(i)}$. Take a common strict supporting direction $t_2<t_1$ sufficiently close to zero. Let $E_N^{(i)}$ be the nonnegative sum in [Theorem 5](palm.md) for the triple $s_i,t_1,t_2$. There is a fixed $C$ such that for each $\delta>0$ some $C_\delta<\infty$ satisfies
$$
 \max_{1\le n\le R} v_{t_*}(n)
 \le C\max_{i=1,2}\max_{1\le N\le CR} E_N^{(i)}+C_\delta R^\delta
 \qquad(R\ge1)\,.
 \tag{MC22}
$$
In particular at least one of these two fixed triples satisfies
$$
 \limsup_{N\to\infty}\frac{E_N^{(i)}}{N^{2/3}}=\infty\,.
 \tag{MC23}
$$
For either triple the term $D_L$ of (MC13) also has infinite limit superior after division by $L^{2/3}$, by (MC13), nonnegativity of $E_N$ and (CR2). Thus estimating the terms separately to order $N^{2/3}$ cannot establish a bound on the cancellation. Theorem 9 does not require Theorem 8.

**Proof, author argument.** To see that the directions can be chosen, maximize $f(s)+s^2-qs$ on $[0,1]$ as $q\to-\infty$ or $q\to+\infty$. Each maximizer is interior and has (MT1) with $\kappa=1$ by [01, Corollary 2 and its supporting parabola argument](../../results/01-moments/proof.md). They approach $1$ or $0$ respectively. The divergence of $|f'|$ at the two endpoints follows from the boundary asymptotics and concavity. Since $\mu_1(s)=f(s)+(1-s)f'(s)$ and $\mu_2(s)=f(s)-sf'(s)$, $\mu_2(s)$ tends to infinity as $s\to1$ and $\mu_1(s)$ tends to infinity as $s\to0$. For $s\to1$, $d_U$ is bounded above by $\mu_1(t_1)$ by nonnegativity, so the secant speeds become arbitrarily large. For the common $t_2\to0$, $d_V$ becomes arbitrarily large whereas $b=c_V$ stays between zero and $\rho$.

Fix the upper directions and let $\Delta=a_1-a_2>0$, $r_i=d_V/d_U^{(i)}$. For each integer $L\ge1$ put $M_i=\lfloor a_i L\rfloor$, $K=\lfloor bL\rfloor$, $N_i=\lfloor(a_i-b)L+1/2\rfloor$. Since $a_i-b>1$, these $N_i$ give the intended $L$ in (MC21). Write $z_j=(j,L)$ and set
$$
 X_i=\overline B^1(0,z_{M_i}),\qquad Y=\overline B^1(0,z_K),\qquad
 Z_i=\overline B^{s_i}(0,z_{M_i}),\qquad Z=\overline B^2(0,z_K)\,,
$$
where each bar subtracts the mean at its own label. Put $x_i=\|X_i\|_2$, $y=\|Y\|_2$. In (MC21), expand the variance and use [09, (L2)](../../results/09-labels/proof.md) on all products of different labels. Dividing by $r_i$ gives, for every $\epsilon,\delta>0$,
$$
 \|X_i+Y/r_i\|_2^2+\|Z_i\|_2^2+r_i^{-2}\|Z\|_2^2
 \le (F_i/r_i) E_{N_i}^{(i)}
 +\epsilon(x_i^2+y^2+\|Z_i\|_2^2+\|Z\|_2^2)+C_{\epsilon,\delta} L^\delta\,.
$$
Here $F_i$ denotes the mean area for this triple. For $r_i\ge 4$ choose $\epsilon\le (100r_i^2)^{-1}$. Since $\|X_i+Y/r_i\|_2^2\ge x_i^2/2-y^2/r_i^2$, absorption yields
$$
 x_i\le 2y/r_i+C\sqrt{E_{N_i}^{(i)}}+C_\delta L^{\delta/2}\,.
 \tag{MC24}
$$
The constant $C$ in front of the square root may depend on all three chosen directions. The coefficient $2/r_i$ is explicit.

For integer $J\ge2/\Delta$ put
$$
 Z_J^*=\max_{1\le n\le\lfloor\Delta J\rfloor}\sqrt{v_{t_*}(n)},\qquad
 T_J=\max_{i=1,2}\max_{1\le N\le(a_1+1)J}\sqrt{E_N^{(i)}}\,.
$$
For each $1\le L\le J$, divide the horizontal displacement $M_i-K$ into at most $H=\lceil2(a_1+1)/\Delta\rceil$ parts of length at most $\lfloor\Delta J\rfloor$. This $H$ is independent of $t_2$. Stationarity and the triangle inequality give $y\le x_i+H Z_J^*$, whence (MC24) implies
$$
 y\le 2H Z_J^*+C T_J+C_\delta J^{\delta/2}\,.
$$
For $r_{\min}=\min_i r_i$ the difference of the two upper endpoints therefore gives
$$
 \sqrt{v_{t_*}(M_1-M_2)}
 \le x_1+x_2\le (8H/r_{\min}) Z_J^*+C T_J+C_\delta J^{\delta/2}\,.
$$
Each integer between one and $\lfloor\Delta J\rfloor$ differs by at most $\Delta+2$ from such a difference, by rounding $n/\Delta$ to $[1,J]\cap\mathbb Z$. The cost of the bounded remainder in norm is uniformly bounded by (M1). Choose $t_2$ so that $r_{\min}>16H$, take the maximum, and absorb. With $J=\lceil\max(R,2)/\Delta\rceil$ and a final squaring this proves (MC22). If both sums in (MC23) were bounded after normalization, then (MC22) with $\delta<2/3$ would contradict (CR2).
