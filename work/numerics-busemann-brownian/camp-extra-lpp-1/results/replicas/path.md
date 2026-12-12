# Conditioning on the middle path

Use independent uniform vertex weights on $[0,1]$ for last passage on $\mathbb Z^2$, omitting the final vertex. Let $B$ be the point-to-point Busemann limit at $(t_*,1-t_*)$, where $t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ for the shape $g$. Put $a=-me_1$, $b=0$, $c=ne_1$ for integers $m,n\geq1$. Set
$$
 Y=B(a,b),\quad Z=B(c,b),\qquad C(m,n)=-\operatorname{Cov}(Y,Z)\,.
$$
The sign in $Z$ is chosen so that both variables are heights relative to the middle start.

Let $\Gamma=(\Gamma_i)_{i\geq0}$ be the recovering path from zero, with $\Gamma_0=0$ and $B(\Gamma_i,\Gamma_{i+1})=\omega_{\Gamma_i}$. For $T\geq n$ write
$$
 P_i=B(\Gamma_i,0)=-\sum_{0\leq j<i}\omega_{\Gamma_j}\quad(0\leq i\leq T),\qquad
 \mathcal U_T=\sigma(\omega_x:x_1+x_2\geq T)\,.
$$
Define
$$
 \mathcal D_T=\sigma(\Gamma_0,\dots,\Gamma_T,\mathcal U_T),\qquad
 \mathcal S_T=\sigma(\mathcal D_T,P_0,\dots,P_T)\,.
$$
All sigma fields are completed. Conditional on $\mathcal D_T$ let $f_T(P)=\mathbb E[Y\mid\mathcal S_T]$ and $h_T(P)=\mathbb E[Z\mid\mathcal S_T]$. The dependence of both functions on the data in $\mathcal D_T$ is suppressed. Put $F_T=\mathbb E[Y\mid\mathcal D_T]$ and $H_T=\mathbb E[Z\mid\mathcal D_T]$.

A nonnegative function $R$ on a finite product of real lines is **log-supermodular** if
$$
 R(u)R(v)\leq R(u\wedge v)R(u\vee v)
 \quad\text{for every }u,v\,,
$$
where the minimum and maximum are coordinatewise. The terminology includes functions that vanish.

**Theorem 1.** Proved at author level. For all $m,n\geq1$ and all $T\geq n$ the following assertions hold.

1. The variables $Y,Z$ are conditionally independent given $\mathcal S_T$. The sigma fields $\mathcal S_T$ decrease with $T$ and this conditional independence holds also given $\bigcap_{T\geq n}\mathcal S_T$.
2. Conditional on $\mathcal D_T$, the law of $(P_1,\dots,P_T)$ has a log-supermodular density. For all $p,q$ where the constructed density is positive, using $p_0=q_0=0$,
$$
 \min_{0\leq i\leq T}(p_i-q_i)
 \leq f_T(p)-f_T(q)
 \leq \max_{0\leq i\leq T}(p_i-q_i)\,,
 \tag{RG1}
$$
and both bounds hold for $h_T$.
3. Put $\mathcal D_{T,i}=\sigma(\mathcal D_T,P_j:0\leq j\leq i)$ for $0\leq i\leq T$. There is an identity with a signed correction
$$
 \begin{aligned}
 C(m,n)&=-\operatorname{Cov}(F_T,H_T)-A_T\,,\\
 A_T&=\mathbb E\operatorname{Cov}(f_T(P),h_T(P)\mid\mathcal D_T)\,,\\
 0\leq A_T&\leq
 \sum_{i=1}^T\mathbb E\operatorname{Var}(P_i\mid\mathcal D_{T,i-1})
 \leq T/4\,.
 \end{aligned}
 \tag{RG2}
$$

We use the point-to-point limit, additivity, recovery and moment bounds in [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at their stated scope, including the differentiability input from JRS, version 1. The separation uses the same ordering by levels as the path exchange in [07, Step 1](../../main/results/07-variation/proof.md). The integration and comparison arguments are included below. The estimate in (RG2) concerns a level $T$ above both starts. This differs from the horizontal slab of [05](../../main/results/05-slab/proof.md).

Once the path and its passage values are specified, each unused successor has an upper bound on its height. The two sets of constraints use disjoint weights. Their probabilities are log-supermodular functions of the path heights. This will give a monotone comparison for each of the two conditional means, including when the earlier path heights have been revealed but the later ones are averaged.

![Conditioning on a path from the middle start](middle.svg)

The solid line is the middle path up to level $T$. Every off-path vertex has successors either on its own side or on the path. Each dashed edge imposes an upper bound on the unused successor at its end.

## A distribution function on an acyclic graph

**Lemma 2.** Proved. Take a finite directed acyclic graph with real values $q_v$ at its terminal vertices. At every other vertex let
$$
 K_v=W_v+\max_{v\to w}K_w,\qquad K_v=q_v\quad\text{at the terminals},
$$
where the $W_v$ are independent uniforms on $[0,1]$. For every list of vertices $v_1,\dots,v_k$, repetitions allowed, the function
$$
 R(q,u)=\mathbb P\{K_{v_i}\leq u_i\text{ for all }1\leq i\leq k\}
 \tag{RG3}
$$
is log-supermodular in the terminal values and upper bounds jointly.

**Step 1. Integration in one variable, proved.** Suppose four nonnegative functions on the line satisfy
$$
 \alpha(r)\beta(s)\leq\chi(r\wedge s)\delta(r\vee s)
 \quad\text{for every } r,s\,.
$$
Assume they are measurable with finite integrals. Then
$$
 \left(\int\alpha\right)\left(\int\beta\right)
 \leq \left(\int\chi\right)\left(\int\delta\right).
$$
Indeed for $r<s$ let $A=\alpha(r)\beta(s)$, $B=\alpha(s)\beta(r)$, $E=\chi(r)\delta(s)$ and $D=\chi(s)\delta(r)$. Then $A,B\leq E$ and $AB\leq ED$, the latter by the inequalities at equal arguments. Thus $A+B\leq E+D$, since for $E>0$ this follows from $(E-A)(E-B)\geq0$ and $AB/E\leq D$. Integrate on $r<s$. In particular integrating out one variable of a log-supermodular function preserves log-supermodularity when each such integral is finite. Use the four slices at $u,v,u\wedge v,u\vee v$.

**Step 2. Elimination of the heights, proved.** The joint density in the nonterminal heights is the product over nonterminal $v$ of
$$
 \mathbf1_{\{0\leq K_v-\max_{v\to w}K_w\leq1\}}\,,
$$
by generation in reverse topological order. Integrate out vertices in topological order, before their successors. Apart from the remaining density factors, keep a function of the remaining heights, the terminal values and the thresholds. It starts as the product of the constraint indicators in (RG3). It is log-supermodular and nonincreasing in every remaining height. Indeed each inequality between two coordinates defines a set closed under simultaneous coordinatewise minima and maxima.

For the next vertex $v$, write $x=K_v$ and introduce an extra real variable $r$. Multiply the kept function by $\mathbf1_{\{0\leq x-r\leq1\}}$ and integrate out $x$. This indicator is log-supermodular since both difference inequalities have that property. The result is log-supermodular by Step 1. It is nonincreasing in $r$ by averaging the old function at $x=r+w$ over $0\leq w\leq1$, and it stays nonincreasing in every remaining height. All kept functions are bounded by one.

Substitute $r=\max_{v\to w}K_w$. At the join of two arguments this maximum is the join of the two maxima. At their meet it is at most the meet of the two maxima. Since the integrated function is nonincreasing in $r$, the substitution preserves log-supermodularity, and it preserves the monotonicity in remaining heights. No other remaining density factor depends on $x$ because all predecessors have already been eliminated. Induction gives (RG3).

## Proof of Theorem 1

**Step 1. The two regions, proved.** Let a vertex have level $i$ if its coordinate sum is $i$. Take the vertices reachable from $a$ through level $T$, so at level $i$ the first coordinate runs from $-m$ through $i$ for $-m\leq i\leq T$. The path from zero is unique almost surely. At every level two different vertices have unequal heights relative to a common higher vertex almost surely, since their own independent continuous weights enter additively given all weights strictly above the level. This follows from the point-to-point construction and recovery. Apply this argument at countably many pairs.

Fix the upper data $\mathcal U_T$ and a proposed path $\pi$ from zero to level $T$. For real numbers $p_0,\dots,p_T$ with $p_0=0$ and $0\leq p_i-p_{i+1}\leq1$, assign the path vertices heights $p_i$. Give a vertex $v$ at level $T$ height
$$
 p_T+B(v,\pi_T)\,.
$$
These terminal differences are fixed by $\mathcal U_T$ by the point-to-point construction. Separate the nonpath vertices into those to the left of the path and those to the right by comparison of first coordinates at the same level. All vertices at negative levels belong to the left. Every off-path edge ending off the path stays on its side, since both first coordinates can increase only by zero or one at the next level. In each region generate heights by the recursion of Lemma 2, taking path vertices and vertices at level $T$ as terminals. The independent weights on the two sides below $T$ give independent recursions.

For every $i<T$ impose the constraint that the unused successor of $\pi_i$ has height at most $p_{i+1}$. Each constraint involves only its own side. The chosen path weights are $p_i-p_{i+1}$. With these weights the constraints ensure that the entire height array satisfies the recursion including the path, with origin height zero. By additivity, recovery and uniqueness of the recursion from the terminal heights, the resulting heights equal $B(v,0)$. Conversely the actual heights on the event $\Gamma_{0:T}=\pi$ satisfy these constraints, with $p_i=P_i$. Ties in the actual recursion have probability zero by the unequal-height argument.

In the original independent weights, the change from the $T$ path weights to $p_1,\dots,p_T$ has absolute Jacobian one. For fixed $\pi$ integration against this Lebesgue measure on the allowed differences and against the two independent sets of off-path weights, inserting the constraints just described, gives the joint law restricted to $\Gamma_{0:T}=\pi$. Hence, given $\mathcal S_T$, the off-path weights on the two sides are independent, each under its own constraints. The vertex $a$ is on the left and $c$ is on the right or the path. Thus $Y,Z$ are conditionally independent. If $c$ is on the path then $Z=p_n$ is already given.

**Step 2. Decreasing conditioning, proved.** Given $\mathcal S_T$, the successor of $\Gamma_T$ is determined by the upper weights since the terminal differences are measurable there. Its height relative to zero is $P_T-\omega_{\Gamma_T}$. Thus $\mathcal S_{T+1}\subseteq\mathcal S_T$. For two bounded Borel tests of $Y,Z$, the conditional expectation of their product given $\mathcal S_T$ is the product of the two conditional expectations. Reverse martingale convergence proves the same identity at the intersection. This makes no assertion identifying the intersection with the path and its weights alone.

**Step 3. The path density and the two means, proved.** Let $R_L(p),R_R(p)$ be the probabilities of the respective side constraints in Step 1. Let $R_L(p,x)$ impose also $Y\leq x$ on the left and $R_R(p,z)$ impose also $Z\leq z$ on the right. Here the extra tests refer to the generated heights of $a,c$. If $c$ is a path vertex then its constraint is a terminal constraint. For these four functions allow every $p\in\mathbb R^{T+1}$, now including $p_0$ as a free coordinate, using the proposed terminal heights and the off-path recursions even without constraints on the path differences.

All four functions are log-supermodular by Lemma 2. Indeed every terminal value or upper threshold substituted there is a single coordinate plus a constant, so the substitution, including repetitions of a coordinate, preserves meets and joins. By the integration in Step 1 the conditional density given $\mathcal D_T$, at $p_0=0$, is proportional to
$$
 \rho(p)=R_L(p)R_R(p)\prod_{i=0}^{T-1}
               \mathbf1_{\{0\leq p_i-p_{i+1}\leq1\}}\,.
 \tag{RG4}
$$
The normalizer is positive for almost every observed $\mathcal D_T$. Each factor in (RG4) is log-supermodular even with $p_0$ free. In these free coordinates $\rho(p)$ is unchanged under common translation of all coordinates, since the generated heights shift by the same constant as their upper bounds.

For all $p$ where $\rho(p)>0$, let $f_T(p)$ be the expectation under the distribution function $R_L(p,x)/R_L(p)$, and define $h_T(p)$ using $R_R(p,z)/R_R(p)$. The distributions have bounded supports at fixed upper data and bounded $p$ by finiteness of the graph and bounded weights. For $p\leq q$ with positive density,
$$
 R_L(p,x)R_L(q)\geq R_L(p)R_L(q,x)\,.
$$
Use log-supermodularity at $(p,u),(q,x)$ and send $u$ to infinity. The conditional distribution at $q$ is thus stochastically larger. The two means are nondecreasing, and adding a common constant to the path heights adds it to each mean. Comparing $p$ to the translates of $q$ by the two extremes in (RG1) proves the inequalities. The conditional means at $p_0=0$ agree with the ones in the statement by Step 1.

**Step 4. Averaging later heights, proved.** The mean of either function after integrating $p_{i+1},\dots,p_T$ under (RG4), for each fixed prefix $(p_0,\dots,p_i)$ of positive marginal density, is again nondecreasing in the prefix and increases by a common constant under translation. To prove this it suffices to eliminate the last coordinate repeatedly. At ordered prefixes $u\leq v$ compare the two conditional densities of the next coordinate, $d_u(r)$ and $d_v(r)$. The current density is log-supermodular by Step 1 of Lemma 2, even with $p_0$ free. All integrations are over bounded ranges at fixed prefix. Thus
$$
 d_u(r)d_v(s)\geq d_u(s)d_v(r)\qquad(r\leq s)\,.
$$
Integrating over $r\leq x<s$ gives stochastic ordering. Couple the two coordinates by applying their quantile functions to one uniform. They are ordered and almost surely give two longer prefixes of positive density. Monotonicity before averaging gives monotonicity after averaging. Translation covariance follows by translating the integral and using the translation invariance of the current density. This proves the claim by induction and gives (RG1) also for the averaged functions with the extrema restricted to prefix indices.

**Step 5. The covariance of the two means, proved.** Conditional independence in Step 1 and the law of total covariance give the first two lines of (RG2). The variables are square integrable by 01. Expand the conditional covariance of the two means given $\mathcal D_T$ into the sum of the products of their martingale differences for the filtration $\mathcal D_{T,i}$, with conditional expectations. Cross terms vanish by successive conditioning. At step $i$, condition on $\mathcal D_{T,i-1}$. The two new conditional means are nondecreasing $1$-Lipschitz functions of $P_i$ on the conditional support of positive density by Step 4. For an independent pair $r,s$ with this conditional law, the product of their two function differences lies in $[0,(r-s)^2]$. Dividing its expectation by two bounds the conditional covariance between zero and the conditional variance of $P_i$. The latter is at most $1/4$ since $P_{i-1}-P_i\in[0,1]$.

## Exact remaining estimate

Open. In terms of (RG2) the desired estimate is
$$
 \operatorname{Cov}(F_T,H_T)+A_T\leq A(m+n)^\gamma
 \quad(m,n\geq1,\ T\geq n)
$$
for one finite $A$ and $0\leq\gamma<1/4$. The dependence through the path heights at fixed geometry and upper weights has the adverse sign. The cost $T/4$ and conditional independence given $\mathcal S_T$ give no control on the compensating term through the path geometry and the upper weights. The restriction $T\geq n$ here comes from requiring a separating path up to both starts. At the horizontal slab height of [05, Corollary 2](../../main/results/05-slab/proof.md), (B3) transfers a bound on the full signed expression to the conditional means and conversely. The association in [08, Theorem 1](../../main/results/08-sign/proof.md) concerns idle times after fixing the upper profile, and the bound for its residual term is used there only after averaging.
