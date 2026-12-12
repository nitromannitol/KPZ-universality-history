# Variance and the spread of the minimizing paths of the count process

Let $P(W=0)=p\in(1/2,1)$, $P(W=1)=m=1-p$ for i.i.d. vertex weights. Write $f(s)=g(s,1-s)$ for the last-passage shape restricted to the unit simplex. Use an interior direction $(t,1-t)$ satisfying the hypotheses of [CQ](clock.md), with $f$ differentiable at $t$ and
$$
 f(t)+f'(t)(s-t)-f(s)\geq\kappa (s-t)^2\quad(0\leq s\leq1),\qquad
 \rho:=\frac{1-t}{f(t)}<\frac p m
 \tag{CS1}
$$
for some $\kappa>0$. Let $\mu=\nabla g(t,1-t)$, $\beta=\mu_2/\mu_1$ and $\gamma=1/\mu_1$. The stationary count law $\nu_\beta$ in [CL](limit.md) gives queue lengths $L_i$ of mean $\beta$. Define
$$
 V(n)=\operatorname{Var}_{\nu_\beta}\left(\sum_{i=1}^n L_i\right)\qquad(n\geq1).
$$

**Theorem CS, proved.** Under these hypotheses,
$$
 \limsup_{n\to\infty} V(n)/n^\alpha=\infty
 \quad\text{for every }0\leq\alpha<2/3 .
 \tag{CS2}
$$
One choice is $p=3/4$ and
$$
 t=\max\operatorname*{arg\,max}_{s\in[0,1]}\{f(s)+(s-1/2)^2\}.
 \tag{CS3}
$$

Indeed the near-axis expansion in [01, (M5)](../../main/results/01-moments/proof.md) gives interior maximizers. Differentiability and the supporting parabola give the first part of (CS1) with $\kappa=1$, and symmetry gives $t\geq1/2$. Since $f(t)\geq m$, we have $\rho\leq 1/(2m)<p/m$. The moment and point-to-point inputs are those specified after (CQ4) for the Bernoulli law. The same inputs apply to the greatest maximizer by reflection. This choice differs from the convention in the example of CQ if there are multiple maximizers.

The argument for the spread of exits and the improvement of the maximal bound follows the strategy of [04, Theorem 1](../../main/results/04-spread/proof.md) for uniform vertex weights. Its theorem about the uniform law does not assert (CS2). Here we work with the integer-time minimum recursion, obtain the relevant curvature from the current, and use discrete changes of measure on geometric capacities in place of differentiation of unique optimal paths. Reversal of the costs has an error of at most one, which is enough for the crossing argument. All estimates below are under the ordinary stationary count law, without a prediction assumption.

## Step 1, proved. Cost of a displacement

For a slab of $T$ ticks, use coordinates $x$ corresponding to station $-x$, increasing in the direction of a backward search. At depth $j=1,\ldots,T$ record the geometric capacities at tick $1-j$ as $G_{i,j}$ for station $-i$. They are independent with probability $m p^k$ at $k\geq0$. The profile at tick $-T$ is independent of this slab by CQ. Write $N_x^s$ for the completion height at station $-x$ and tick $s$, using the evolution in [CL, (CL2)](limit.md) with the normalization $N_0^{-T}=0$. Conditioning on the initial profile always means conditioning on its increments. Then $N_{x+1}^s-N_x^s=L_{-x}(s)$.

For a start $x$ and a displacement $k\geq0$ let
$$
 R_x(k)=\beta k-\gamma T+
 \min_{x\leq i_1\leq\cdots\leq i_T\leq x+k}
 \sum_{j=1}^T\left(G_{i_j,j}+\mathbf1_{\{i_j=i_{j+1}\}}\right),
 \qquad i_{T+1}=x+k .
 \tag{CS4}
$$
All indices in the minimum are integers. For each tick scan to an index $i_j$ at or beyond the current position. Pay $G_{i_j,j}$ and either advance by one or stay at $i_j$ and pay an extra unit. This is (CL2) unrolled within the tick. At the terminal profile allow a free last scan forward in $x$. Such a scan cannot lower the value since the terminal profile is nondecreasing, so it can be omitted by a minimizing rule. With that convention, if $i_{j+1}>i_j$, then advancing by one is permitted and saves a unit, proving (CS4) including the case $j=T$. Put $k_0=\lfloor\rho T\rfloor$ and
$$
 \begin{aligned}
 F_x(k)&=N_{x+k}^{-T}-N_{x+k_0}^{-T}-\beta(k-k_0),\\
 H_x&=N_x^0-N_{x+k_0}^{-T}+\beta k_0-\gamma T
     =\min_{k\geq0}\{R_x(k)+F_x(k)\},\\
 U_x&=\min_{k\geq0}R_x(k).
 \end{aligned}
 \tag{CS5}
$$
Use the subscript zero by default. The expectation of $H$ is zero by (CQ3) and the means in CQ. Let $K_T$ be a minimizing displacement for $H$ and $J_T$ one for $U$. We use the first minimizing scan index at each tick and choose the stay option first at a tie after the scan. This rule is local in the remaining problem following the scan. In particular two optimizers for the same line profile that use the same capacity have the same endpoint. For $H$ the position reached just after the $j$th backward step is $K_j$ for every $j\leq T$, since the remaining cost is the actual stationary height there. The capacity index at step $j$ is $K_j$ or $K_j-1$. Write $K=K_T$ and $J=J_T$ at fixed $T$.

These minima exist. Both profiles used at the last tick of the search, the stationary and the deterministic linear one, are nondecreasing in $x$. Each step of (CL2) preserves this property, including for a real-valued profile. The scan can stop at the first zero capacity since any later option costs at least the preceding height one index beyond this zero. The displacement of the leftmost station in the original station order needed for the search is bounded as in [CP, Step 1](predict.md) by a sum of $T$ independent copies of $1+G$. Thus for constants $C,c>0$ depending only on $p$,
$$
 P(K\vee J>l)\leq C e^{-cl}\quad(l\geq C T).
 \tag{CS6}
$$
We also have $\|U\|_2\leq C T$ by $U\geq-\gamma T$ and the path staying at zero. In this proof $C,c$ can change with the fixed law, direction, curvature, and parameters of assumed bounds.

For any rule $Q$ choosing a nonnegative integer displacement from the slab and independent additional randomness, with $E Q<\infty$, we claim
$$
 E R(Q)\geq0,\qquad
 |E Q-\rho T|\leq C\big(\sqrt{T E R(Q)}+E R(Q)\big).
 \tag{CS7}
$$
The cost is integrable by using $i_j=0$ in (CS4). For every $r>0$ let $J(r)$ be the current function of (CL1), using parentheses to distinguish it from the minimizing displacement. For a profile initially $\lfloor r x\rfloor$, its height at zero after $qT$ ticks divided by $qT$ tends in probability and in mean to $J(r)$ by the deterministic-profile argument of [CL, Step 2](limit.md). Indeed that proof uses only the limiting density for the conditional convergence and the increment bound $1+G$ for uniform integrability. Search backwards in $q$ independent slabs, using the rule $Q$ translated to the end of the preceding search, with fresh independent additional randomness. The cost to the final profile is an upper bound on the minimum. The floor in the terminal profile only lowers that cost. Dividing the resulting expectation inequality by $q$ and taking $q\to\infty$ gives
$$
 T J(r)\leq E R(Q)+\gamma T+(r-\beta) E Q .
$$
By (CL1) and (CS1), $J(\beta)=\gamma$ and, for $|s|\leq\beta/2$,
$$
 J(\beta+s)\geq\gamma+\rho s-C s^2 .
$$
Indeed at $u\in[0,1]$ the ratio defining $J(\beta)$ exceeds $\gamma$ by at least $\kappa(u-t)^2/(\mu_1 f(u))$. The coefficient $(1-u)/f(u)$ of $s$ differs from $\rho$ by at most $C|u-t|$, by local Lipschitz continuity near $t$ and $f\geq m$. Completing the square proves the bound. Taking $s=0$ and then optimizing over the two signs and magnitudes up to $\beta/2$ proves (CS7).

Let
$$
 Z=E|F(K)|,\qquad D=1+Z+E|U|,\qquad
 Y=1+E|K-\rho T|+E|J-\rho T| .
$$
The quantities are finite by (CS6) and the queue moments from [CN, Step 1](noise.md). Since $E U\geq0$ and $H=R(K)+F(K)$ has mean zero, we get
$$
 0\leq E U\leq E R(K)\leq Z,\qquad
 E|U-H|\leq 2 Z,\qquad E|R(K)|\leq D .
 \tag{CS8}
$$

## Step 2, proved. Fluctuations of the minimum with linear data

Assume towards a contradiction that $V(n)\leq C_* n^\alpha$ for all $n\geq1$, for some $3/5<\alpha<2/3$ and finite $C_*$. It suffices to treat this range by increasing $\alpha$ if needed. We prove
$$
 D\leq C\big((1+Z)\log(2T)+Y^{\alpha/2}\big).
 \tag{CS9}
$$
Introduce independent uniforms $\eta_x$ on $[0,1]$, independent of the slab, and put $B_x=-U_x+\eta_x$. These variables have continuous distributions. For integers $d\geq1$ and reals $s$,
$$
 P(B_0>s,B_d>s)\leq P(B_0>s)^2+2Y/d.
 \tag{CS10}
$$
Indeed the probability of equal absolute endpoints of the two chosen paths is at most $2Y/d$ by Markov's inequality. Otherwise their capacity sets are disjoint by the consistent choice in Step 1, and they witness both events using disjoint sets of independent variables.

For clarity, the product bound on such witnesses can be obtained from fair bits. For increasing events $A,B$ of finitely many fair bits let $A\square B$ mean that disjoint sets of ones suffice to certify them. Denote sections in the last bit by subscripts 0 and 1. The zero section of $A\square B$ is $A_0\square B_0$, and its one section is contained in the union of $A_1\square B_0$ and $A_0\square B_1$, whose intersection includes the zero section. Thus induction gives
$$
 P(A\square B)\leq\tfrac12(P(A_1)P(B_0)+P(A_0)P(B_1))\leq P(A)P(B).
$$
Realize each $-G$ as an increasing quantile function of a uniform variable and truncate the binary expansion of that uniform from below, allowing $-G=-\infty$ at zero. Approximate $\eta_x$ from below as well, and first restrict displacements to a finite set. With probability one every strict path witness is captured by sufficiently many bits and a sufficiently large displacement range. This proves (CS10) by increasing limits.

Let $Q(s)$ now denote the lower quantile at probability $s$ of $B_0$ and set $w(s)=Q(1-s)-Q(s)$. For $0<r\leq1/2$ put $q=3r/4$ and $d=\lceil32 Y/r\rceil$. By (CS10),
$$
 P(B_0>Q(1-q),\,B_d\leq Q(1-r))\geq r/16 .
$$
In fact at the common level $Q(1-q)$ the disagreement has probability at least $q(1-q)-r/16\geq 5r/16$, and the restriction on the second variable removes at most $r/4$. At the common lower level $Q(q)$ the disagreement in the opposite order has the same lower bound. Requiring $B_d>Q(r)$ there gives
$$
 P(B_0\leq Q(q),\,B_d>Q(r))\geq r/16 .
$$
Each restricted event has probability at most $r$. On either, the integral of $|B_0-B_d|$ is at most $r+4Z+2\sqrt{r V(d)}$ by (CS8), since $H-H_d$ is a difference of two centered spatial sums of length $d$. Thus
$$
 r\{w(q)-w(r)\}\leq C(1+Z)+C r^{(1-\alpha)/2}Y^{\alpha/2}.
$$
Sum at $r_j=(3/4)^j/2$ up to the first $r_j\leq (2T)^{-4}$. Since $w(1/2)=0$, the integral of $w$ over the covered quantiles is bounded by the sum of $r_j(w(r_{j+1})-w(r_j))$. The omitted part is bounded by $C T\sqrt{r_j}$ at the stopping index by Cauchy–Schwarz. The full integral over $(0,1/2)$ equals $E|B_0-Q(1/2)|$. Using $|E U|\leq Z$ and $|\eta_0|\leq1$ proves (CS9).

## Step 3, proved. A maximal bound implies an exit bound

Write $F^*(y)=N_y^{-T}-N_0^{-T}-\beta y$, $M_l=\max_{|y|\leq l}(-F^*(y))$, and set $\nu=4/3$, $a=7/16$. By stationarity their spatial increment laws do not depend on $T$. We have
$$
 \left\|\max_{|y|\leq l}|F^*(y)|\right\|_2\leq C l^a\qquad(l\geq1).
 \tag{CS11}
$$
On a dyadic extension of $[0,l]$ each prefix uses at most one dyadic interval at each length $r$. The second norm of the largest absolute centered interval sum among the aligned intervals of length $r$ is at most $C\sqrt{l r^{\alpha-1}}$ by summing variances. It is also bounded by $C_\delta r l^\delta$ for every $\delta>0$ by the unit moments. Split the sum of these estimates at $r=l^{1/(3-\alpha)}$. Since $1/(3-\alpha)<7/16$, a small $\delta$ suffices. The negative side uses the same bounds.

Suppose $\alpha/2\leq h<1/2$ and
$$
 \|M_l\|_\nu\leq C_h l^h\qquad(l\geq1).
 \tag{CS12}
$$
For every $\epsilon>0$ we will prove
$$
 D\leq C_\epsilon T^{h/(2-h)+\epsilon},\qquad
 Y+\sqrt{TD}\leq C_\epsilon T^{1/(2-h)+\epsilon}.
 \tag{CS13}
$$
First $D=o(T)$. Indeed $Y\leq C T$ by (CS6), and (CS11) up to $C T$ gives $Z\leq C T^a$ by bounding the rest with (CS6) and Cauchy–Schwarz on dyadic annuli about $k_0$. Now use (CS9).

We claim $Y\leq C\sqrt{TD}\log(2T)$. For $I=K$ or $J$ let $b$ be a median and $s=P(I>b+u)>0$ for $u>0$. Each of the ranges $[0,b]$ and $(b+u,\infty)$ has a displacement of ordinary cost $R$ at most $4D/s$ with probability at least $1/4$ and $3s/4$, respectively, by (CS8). These two events are decreasing in independent capacities, so their intersection has probability at least $3s/16$. This product bound follows by conditioning on one coordinate at a time for finite products and taking increasing limits of the displacement ranges. Requiring $U\geq-16D/s$ and thinning by an independent coin leaves an event of probability $s/8$. On it choose the least witness in each range, and otherwise use $I$ in both choices. Each rule has expected cost at most $4D$ since the cost increment on the event is at most $20D/s$. The witnesses are integrable since $R(k)\geq\beta k-\gamma T$. The two means differ by at least $su/8$, so (CS7) gives $su\leq C\sqrt{TD}$ for large $T$. The lower tail follows by using $[0,b-u)$ and $[b,\infty)$ instead. Integrate up to $C T$ and use (CS6) above that range. With (CS7) for $I$ this proves the claim.

Condition on the initial profile, using $P_s,E_s$ for the remaining slab law. Put $z=E_s[R(K)-U]$ and $q_l=P_s(|K-\rho T|\geq l)$. Then $z\geq0$ and $E z\leq Z$. Use $K$ on the upper tail event $K\geq\rho T+l$ and $J$ elsewhere. Its conditional expected cost is at most $D+z$, and its conditional mean displacement minus $\rho T$ is at least $l P_s(K\geq\rho T+l)-Y$. Apply (CS7) and use the analogous lower tail rule to get
$$
 l q_l\leq C\big(Y+\sqrt{T(D+z)}+D+z\big).
$$
For $l\leq C_2 T$ with fixed $C_2$ the final $D+z$ is absorbed by the square root if $D+z\leq T$, and otherwise the bound $q_l\leq1$ suffices. Thus for $W_T=\sqrt{TD}\log(2T)$ we obtain $\|q_l\|_2\leq C(C_2) W_T/l$ and $\|q_l\|_4\leq C(C_2)(W_T/l)^{1/2}$.

Since $E F(K)\leq0$, one has $Z\leq2 E(-F(K))^+$. Up to distance $W_T$ from $\rho T$ use (CS12) around $k_0$. On each dyadic annulus of inner radius $l\geq W_T$ with $l\leq C_2 T$, Hölder with the conditional probability just estimated bounds the contribution by $C l^h(W_T/l)^{1/2}$. The rest costs at most a constant by (CS6) and (CS11) for sufficiently large $C_2$. Summing since $h<1/2$ gives $Z\leq C W_T^h$ for large $T$. Equation (CS9) and $h\geq\alpha/2$ yield $D\leq C(TD)^{h/2}\log^{1+h}(2T)$, proving (CS13).

## Step 4, proved. A spread estimate by decreasing capacities

There are $c_1,c_2>0$ such that, for every sufficiently large $T$, some integer $s\in[T,2T]$ and integers $0\leq b_-<b_+$ satisfy
$$
 b_+-b_-\geq c_1 T^{1/(1+\alpha)},\qquad
 P(K_s\leq b_-)\geq c_2,\qquad P(K_s\geq b_+)\geq c_2 .
 \tag{CS14}
$$
We use a single stationary search of depth $2T$. Recall that $K_j$ is its position after $j$ steps. First, for some $c_3>0$, with probability tending to one at least $c_3 T$ of the capacities used in steps $T+1,\ldots,2T$ are positive.

To see this, choose $\rho<r<p/m$. By (CS13), $K_{2T}-K_T\leq rT$ and $0\leq K_T\leq C T$ with probability tending to one for a fixed large $C$. For a fixed start in this range and a prescribed subset of at least $(1-\delta)T$ steps on which a zero must be used, the least possible displacement to those zeros is at least the sum of that many independent variables with law $P(G=k)=mp^k$. Indeed wait in place on the other steps and take the first available zero at each prescribed step, staying there. This gives the smallest displacement by induction, since the first zero at or to the right is a nondecreasing function of the starting position. The array is fresh at each step. The probability that this sum is at most $rT$ is bounded by $e^{-cT}$ for some $c>0$ uniform for all small $\delta$, by the negative exponential moment and $E G=p/m>r$. The number of possible subsets is at most $\sum_{j\leq\delta T}\binom{T}{j}\leq (T+1)(e/\delta)^{\delta T}$. Take $\delta>0$ small enough and sum also over the $O(T)$ starts. This proves the assertion without conditioning on the random search.

For each $j=T+1,\ldots,2T$ choose an integer median $a_j$ of $K_j$. Fix an integer $N\geq1$. Suppose for all these $j$ that
$$
 P(|K_j-a_j|\geq N)\leq\eta ,
 \tag{CS15}
$$
where $\eta>0$ is sufficiently small, independently of $N,T$. Put $\mathcal B=\{(i,j):T<j\leq2T,\ |i-a_j|\leq N\}$. By (CS15) and the preceding assertion, for large $T$ the expected number of positive capacities on the minimizing path from zero inside $\mathcal B$ is at least $c_3 T/2$. The one-index difference between a scan index and $K_j$ is covered by using the strict inequality in the complementary event.

![The perturbed strip and the two minimizing paths](strip.svg)

At the tested depths the band is centered on the median endpoint. The path from the shifted start is unlikely to use this band under (CS15).

At each site of $\mathcal B$ independently, change $G$ to $G'=(G-I)^+$ with $I$ an independent Bernoulli variable of mean $\delta_T=(4\sqrt{TN})^{-1}$. Outside $\mathcal B$ do nothing. Keep the initial profile fixed. The single-site likelihood ratio of the changed law to the original is $1+p\delta_T$ at zero and $1-m\delta_T$ at positive counts. Consequently the full likelihood ratio $\Lambda$ has
$$
 E\Lambda^2=(1+mp\delta_T^2)^{(2N+1)T}\leq e .
$$
Given the changed field and the initial profile, the probability that a specified changed-field site differs from its old value is at most $2\delta_T$. Indeed inside the band this probability is $p\delta_T/(1+p\delta_T)$ at zero and $p\delta_T/(1-m\delta_T)$ at a positive value. The bound holds also at sites selected as functions of the changed field and initial profile.

Write $H_x'$ for the new value in (CS5) at depth $2T$. Evaluating the old chosen path in the new environment gives
$$
 E(H_0-H_0')\geq c_3 T\delta_T/2 .
$$
Take $d=4N+4$. Under the original law the expected number of sites in $\mathcal B$ visited by the chosen path from $d$ is at most $\eta T$ by translation and (CS15). Under the changed law it is at most $\sqrt{e\eta}\,T$ by Cauchy–Schwarz and the deterministic bound $T$ on the number. Evaluate the new path in the old field and condition as above to obtain
$$
 0\leq E(H_d-H'_d)\leq 2\delta_T\sqrt{e\eta}\,T .
$$
Choose $\eta$ so small that their decrements differ in expectation by at least $c_3 T\delta_T/4$. This implies
$$
 c_3 T\delta_T/4\leq |E[(1-\Lambda)(H_0-H_d)]|
 \leq 2\sqrt{e V(d)}.
$$
Here $H_0-H_d$ again consists of two centered sums of length $d$. Hence $V(4N+4)\geq cT/N$. Taking $N=\lfloor c_4 T^{1/(1+\alpha)}\rfloor$ for a sufficiently small constant $c_4>0$ contradicts the assumed upper bound. Thus (CS15) fails for some $s$, and one tail at distance at least $N$ from its median has probability greater than $\eta/2$. This proves (CS14) with the two thresholds given by the median and that tail.

## Step 5, proved. Low costs for a whole interval

At the depth $s$ from (CS14), use the notation of (CS4)–(CS8) with $s$ in place of $T$. By (CS13) and (CS14),
$$
 |b_\pm-\rho s|\leq C_\epsilon T^{1/(2-h)+\epsilon}.
 \tag{CS16}
$$
We claim that for every small $\epsilon>0$ and every integer $y\in[b_-,b_+]$,
$$
 P\{R_0(y)\leq C_\epsilon T^{h/(2-h)+\epsilon}\}\geq c_5
 \tag{CS17}
$$
with $c_5>0$ independent of $T,y,\epsilon$. Fix a smaller $\epsilon_1>0$ and take $w=C_{\epsilon_1} T^{1/(2-h)+\epsilon_1}$ and $d_0=C_{\epsilon_1} T^{h/(2-h)+\epsilon_1}$ with sufficiently large constants. The two ranges
$$
 \mathcal I_+=[b_+,\infty)\cap[\rho s-w,\rho s+w],\qquad
 \mathcal I_-=[0,b_-]\cap[\rho s-w,\rho s+w]
$$
each have probability at least $c_2/2$ of containing an integer $k$ with $R_0(k)\leq d_0$, by (CS8), (CS13) and (CS14).

Reverse the order of the $s$ capacity arrays and reflect indices $i\mapsto y-i$. A path in (CS4) from zero to $l$ corresponds after reversal to one from $y-l$ to $y$. The costs agree except for the last indicator, which changes from $\mathbf1_{\{i_s=l\}}$ to $\mathbf1_{\{i_1=0\}}$. Hence with probability at least $c_2/2$ some $l\in\mathcal I_-$ satisfies $R_{y-l}(l)\leq d_0+1$. This event and the ordinary event for $\mathcal I_+$ are decreasing, so they occur together with probability at least $c_2^2/4$.

![Sorting the two sequences at each tick](sort.svg)

The lower path starts at zero and ends at $y$. The higher path starts at $y-l$ and ends at $k$. Sorting at every step does not increase the sum of the two costs.

Choose the least witnesses $k,l$ on this joint event. Sort their two minimizing sequences coordinatewise, including the starts and endpoints. The resulting sequences are nondecreasing, with the smaller one joining 0 to $y$ and the larger one joining $y-l$ to $k$. The sum of the indicators of equality at each step does not increase. Indeed if strict order reverses, then $a<b\leq d<c$ for the two moves $a\to c$, $b\to d$ after naming the smaller start $a$. The sorted moves are both strict. Ties at either end keep the sum of the indicators unchanged. Thus
$$
 R_0(y)+R_{y-l}(k-y+l)\leq R_0(k)+R_{y-l}(l)\leq2d_0+1 .
$$
To bound the second summand from below, use the minimum representation (CS5):
$$
 R_{y-l}(k-y+l)\geq H_0+
 (N_{y-l}^0-N_0^0-\beta(y-l))-F_0(k) .
$$
The integral of $|H_0|$ is at most $3D$. The negative part of the middle term is bounded by the maximum of the negative of a current profile over $2w$, with expectation at most $C(2w)^h$ by (CS12). The choice of $k$ on the event uses only the slab, so the integral of $|F_0(k)|$ there is at most $C(w+1)^{\alpha/2}$ by independence and the assumed variance bound. Markov's inequality on this event retains probability at least $c_2^2/8$ with $R_0(y)\leq C(d_0+(w+1)^h)$. Taking $\epsilon_1$ small enough proves (CS17).

## Step 6, proved. A conditional reference for a high boundary fluctuation

Still use depth $s$. Set
$$
 V_x=N_x^0-N_0^{-s}-\beta x-\gamma s
     =\min_{k\geq0}\{R_x(k)+F^*(x+k)\},\qquad x_*=-\lfloor\rho s\rfloor .
$$
Thus $V_{x_*}=H_{x_*}$. Write $D_s,Y_s$ for $D,Y$ at depth $s$. Let $u\geq1$ and $R=\max(\sqrt{su},u)$. Use $P_{\rm slab}$ for probability given the initial profile. If
$$
 D_s/u+(Y_s+\sqrt{s D_s})/R\leq 1/C_6
 \tag{CS18}
$$
for a large enough constant $C_6$, then
$$
 P\{P_{\rm slab}(V_{x_*}<-u/2)\geq c_5/2\}\leq
 \begin{cases}
 C R^{h\nu}u^{-\nu}&u\leq s,\\
 C u^{-2(1-a)}&u>s .
 \end{cases}
 \tag{CS19}
$$
Indeed take an initial profile with $M_{2l}\leq\delta u l/R$ for every $l=2^j R$, $j\geq0$. The conditional probability of $U_{x_*}<-u/4$ is at most $4 D_s/u$. Otherwise $V_{x_*}<-u/2$ requires an optimal terminal index $y$ with $|y|>R$ when $\delta<1/4$. On a fixed annulus $l<|y|\leq 2l$ and a fixed side of zero, let $r$ be the conditional probability of this last event with the stated restriction on $U_{x_*}$. Use its minimizing displacement on the event and the linear-profile optimizer elsewhere. The conditional expected ordinary cost is at most $2D_s+r\delta u l/R$ since on the event $R_{x_*}(y-x_*)\leq\delta u l/R$. The absolute deviation of the mean displacement from $\rho s$ is at least $r(l-1)-Y_s$. By (CS7),
$$
 r l\leq C\big(Y_s+\sqrt{s D_s}+D_s+\sqrt{s r\delta u l/R}+r\delta u l/R\big).
$$
Since $u\leq R$ and $su\leq R^2$, the last term with its coefficient can be absorbed for small $\delta$, and the preceding one is at most $rl/4+C'\delta R$. Sum the bound on $r$ over the dyadic annuli and both sides. First choose $\delta$ small, then $C_6$ large. With (CS18), the sum plus $4D_s/u$ is then less than $c_5/2$. The probability that the assumed profile bounds fail is at most $C(R^h/u)^\nu$ by (CS12) and dyadic summation when $u\leq s$. For $u>s$ use (CS11) and $R=u$ instead. This proves (CS19).

## Step 7, proved. Improving the maximal exponent

Let $h_*$ be the infimum of the exponents $h\in[\alpha/2,1/2)$ satisfying (CS12) with a finite constant. We have $h_*\leq a$ by (CS11). If $h_*<1-\alpha$, then some such $h<1-\alpha$ gives $1/(2-h)<1/(1+\alpha)$, contradicting (CS14) and (CS16) for small $\epsilon$. Suppose now $h_*\geq1-\alpha>\alpha/2$. Choose
$$
 (2+3\alpha)/4<d<1,\qquad h\ \text{satisfying (CS12) with }d h<h_*,
 \qquad \max(dh,\alpha/2)<\tau<h_* .
$$
Such a choice is possible by $\alpha<2/3$ and the infimum definition. In particular $d>19/20$ and
$$
 \frac{(1+\alpha)^2-2d}{1+2\alpha}<\alpha/2<\tau .
 \tag{CS20}
$$
We prove (CS12) with exponent $\tau$, giving a contradiction.

For large integers $L$ and $L^\tau\leq u\leq L^{11/10}$ set $T=\lfloor L^{2d}/u\rfloor$, and use $s\in[T,2T]$ from Step 4. Then $T$ tends uniformly to infinity. Since $\tau>dh$, we have $(2d-\tau)/(2-h)<d$ and $(2d-\tau)h/(2-h)<\tau$. Thus for small fixed $\epsilon$, (CS13), (CS16) and (CS17) give $D_s=o(u)$ and threshold $o(u)$ in (CS17), and $Y_s+\sqrt{sD_s}+|b_\pm-\rho s|=o(L^d)$. As $R\geq L^d/2$ this gives (CS18).

On $\{M_L\geq u\}$ select the least $y\in[-L,L]$ with $F^*(y)\leq-u$. For each integer $x\in[y-b_+,y-b_-]$ the bound (CS17) gives $P_{\rm slab}(V_x\leq-3u/4)\geq c_5$. Outside the exceptional profiles of (CS19) this implies $P_{\rm slab}(V_{x_*}-V_x\geq u/4)\geq c_5/2$. There are at least $c_1 T^{1/(1+\alpha)}$ such $x$, all within $2L$ of $x_*$ by (CS16). The identity
$$
 \sum_{|x-x_*|\leq 2L} E|V_{x_*}-V_x|^2
 = 2\sum_{j=1}^{2L} V(j)\leq C L^{1+\alpha}
$$
then gives, using (CS19) and $R\leq 2 L^d$ when $u\leq s$,
$$
 P(M_L\geq u)\leq C\left(
 \frac{L^{1+\alpha-2d/(1+\alpha)}}{u^{2-1/(1+\alpha)}}
 +\frac{L^{dh\nu}}{u^\nu}+u^{-2(1-a)}\right).
$$
Integrate against $\nu u^{\nu-1}$. The first power of $u$ in the denominator exceeds $\nu=4/3$ since $\alpha>1/2$. By (CS20), $1+\alpha-2d/(1+\alpha)<\tau(2-1/(1+\alpha))$, so the first integral is at most $C L^{\tau\nu}$. The second is at most $C L^{dh\nu}\log L\leq C' L^{\tau\nu}$. The last costs at most $C L^{(11/10)(\nu-2+2a)}=C L^{11/48}\leq C L^{\tau\nu}$. Below $L^\tau$ use the bound one. Above $L^{11/10}$ use $E M_L^{20}\leq C L^{20}$ from the unit moments. That integral costs at most $C L^{20+(11/10)(\nu-20)}\leq C$. This contradicts the definition of $h_*$ and proves (CS2).

## Scope

This is a lower bound along a subsequence for counts under the clock law. It gives no linear lower bound on its own, and it uses the speed restriction in (CS1). In particular (CS2) is not invoked for the least maximizer unless that speed restriction has separately been verified.
