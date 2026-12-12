# Transport to a decreasing event and a bound for two clock classes

Use the uniform law and selected direction $t_*$ and assume the single-mean estimate [(WC1)](../../results/21-counts/growth.md) at that direction for some $0<\alpha<1$. Use [Theorem 24](uniform.md), [Theorem 33](along.md), [Theorem 34](late.md) and [Theorem 26](synchronization.md) for notation. In particular $\mathcal K_s(L)$ is the set on antidiagonal level $s$ reached from zero by paths with sum of integer parts of the $B_a$ increments at most $L$. The clock at $y$ for the lower set $S_T=\{z:|z|\le T\}$ selects the first coordinate $\kappa_T(y)$ of the least-weight terminal at level $T$ accessible from $y$ by a path with zero integer loss. Write $\tau_T$ for this clock at zero and $A_d,w_d$ for the ordinary cost and width at height $d$. All statements here are author proofs pending checks.

**Theorem 35.** For each fixed integer $L\ge0$ and all integers $0\le s<T$,
$$
 \begin{split}
 \mathbb P\{\#\{\kappa_T(y):y\in\mathcal K_s(L)\}>1\}
   &\le C_L(\log(2d))^C/A_d,\qquad d=T-s,\\
 0\le \operatorname{Cov}(\tau_s,\tau_T)
   &\le C(\log(2d))^C/A_d .
 \end{split}\tag{ITR1}
$$
In particular $A_d\asymp w_d^\alpha$ by (WC2). This strengthens (INS1)–(INS2) given (WC1).

The marked recursion of [Theorem 18](clock-basins.md) has two genuine maximizing fields. The first records the marked paths with the tested terminal weight equal to one. The second records the unmarked paths with that weight equal to zero. Decreasing the inputs of the unmarked paths can only shrink their allowed graph. This permits transport of a middle slab to a low-score event for all paths, with interpolation on the surviving paths. The density bound is relative to the probability of the marked winner, so one can sum over possible terminal locations.

![Two recursions on the common cone, and the slab where the unmarked scores are lowered](transport.svg)

## A transport fact

**Lemma 36.** Let $V$ have the uniform product law on $[0,1]^n$, and let $D$ be a measurable decreasing subset of probability $p>0$. There exists a measurable map $T$ with $T(V)\le V$ coordinatewise and with $T(V)$ uniform on $D$. For $0\le\theta\le1$, put $S_\theta(V)=(1-\theta)V+\theta T(V)$. Its density relative to the uniform product is at most $p^{-\theta}$. In particular, for any decreasing event $G$,
$$
 \mathbb P\{S_\theta(V)\in G,\ V\notin G\}
    \le(p^{-\theta}-1)\mathbb P(G).
 \tag{ITR2}
$$
The assertion also holds conditionally on independent data used to choose $G$.

**Proof.** Generate the uniform law on $D$ by successive conditional quantiles, taking $V_i$ as the quantile in coordinate $i$. At almost every prefix under this law the next conditional density $f_i$ is proportional to the remaining section volume. It is nonincreasing in the next coordinate by the decreasing property. Thus the quantile $T_i$ is at most $V_i$. Each conditional CDF is continuous and strictly increasing up to the end of its interval of positive density. Its inverse has derivative $t'_i=1/f_i(T_i)$ at almost every input, holding the preceding coordinates fixed. For example, the inverse is locally Lipschitz before the endpoint and one may use the derivative formula there. By the product of conditional densities $\prod_i t'_i=p$ almost surely.

For $\theta<1$ the interpolated map is triangular and strictly increasing in each last coordinate, with inverse Lipschitz constant at most $(1-\theta)^{-1}$ in that coordinate for each admissible prefix. Its output prefix determines its input prefix. Conditional change of variables in each coordinate thus gives density bounded by the product of $1/(1-\theta+\theta t'_i)$ along the inputs. By the weighted arithmetic-geometric mean inequality this is at most $p^{-\theta}$, with no differentiability in preceding coordinates required. For $\theta=1$ the bound is the defining law. As $S_\theta(V)\le V$, a point of $G$ stays in $G$. This proves (ITR2).

## Two heights for one mark

**Step 1. The coupled fields.** Fix $0\le k\le T$ and $v_k=(k,T-k)$. As in the second experiment of [Theorem 26](synchronization.md), use heights relative to a fixed vertex above level $T$. Take the original terminal data with $W_{v_k}$ replaced by one. Mark $v_k$ alone. Call these heights $h^+$, define $\chi=1$ on marked sites and $0$ otherwise, and set $h^-=h^+-\chi$ at level $T$. Use independent uniforms $U_z$ from level $T-1$ down to $s$, and $V_z=1-U_z$. At a parent $z$ let $a_0$ and $b_0$ be the highest $h^+$ among its marked and unmarked children respectively, with an empty maximum $-\infty$. Use the update (IBS4),
$$
 \begin{cases}
 \chi_z=1,\quad h_z^+=a_0+U_z, & a_0+U_z>b_0+1,\\
 \chi_z=0,\quad h_z^+=b_0+V_z, & a_0+U_z\le b_0+1,
 \end{cases}
 \qquad h_z^-=h_z^+-\chi_z .
 \tag{ITR3}
$$
Each of the two height systems separately has the law of a maximum recursion with fresh iid uniforms in the slab $[s,T)$ and the specified boundary at level $T$. To check this at one parent, subtract the maximum height of its own children from each parent height. For $a_0\le b_0$ both weights are $V_z$. For $a_0\ge b_0+1$ they are both $U_z$ up to null events. In the remaining case $c=a_0-b_0\in(0,1)$ and the weights are
$$
 \begin{array}{c|cc}
 & W_z^+& W_z^-\\ \hline
 U_z>1-c & U_z & U_z-(1-c)\\
 U_z\le1-c & 1-U_z-c & 1-U_z .
 \end{array}
 \tag{ITR4}
$$
Both marginals are uniform conditionally on all child states. Applying this independently across each level proves the assertion.

In the plus field a marked parent follows a genuine maximizing marked child with weight $U_z$. In the minus field an unmarked parent follows a genuine maximizing unmarked child with weight $V_z$, since $a_0-1<b_0$ there up to null events. Moreover a marked parent can reach $v_k$ by **admissible** steps in the minus field. Indeed the difference of minus heights on the path through the maximizing marked child is exactly $U_z<1$. Finally, at an unmarked parent its height is the maximum over paths continuing through unmarked vertices to unmarked terminals, using $V_z$ at every vertex before level $T$. This follows by induction from (ITR3).

Use the same independent original weights below $s$ in both fields. Write $P_y^\pm=L(0,y)+h_y^\pm$ for reachable sites on level $s$ and $M^\pm=\max_y P_y^\pm$. Let $M_A$ and $M_B$ be the maxima of $P_y^+$ over marked and unmarked sites respectively. In the rest of the proof put
$$
 E_k(u)=\{M_A,M_B\ge M^+-u\},\qquad G_k(u)=\{M_A>M_B+u\}.
$$
As $V$ decreases, the marked set can only grow, with heights on previously marked sites nondecreasing and heights on sites that stay unmarked nonincreasing. This holds by (ITR3) and induction, equivalently by the state order in [Theorem 18, Step 3](clock-basins.md). Thus $G_k(u)$ is decreasing in $V$. If it occurs, the optimum in the plus field reaches $v_k$ at level $T$. Replacing $W^+_{v_k}=1$ by an independent uniform with all lower weights unchanged gives an original field in which $v_k$ has real deficit at most one. Consequently
$$
 \sum_{k=0}^T \mathbb P(G_k(u))\le \mathbb E\#\mathcal A_T(1)\le C
 \tag{ITR5}
$$
by (INU1). These are summed probabilities for separate experiments.

## Localizing the unmarked paths

**Step 2. Their true exits in the minus field.** Fix $u\ge0$ and set $v=2u+1$. On $E_k(u)$ choose a marked $y$ with $P_y^+\ge M^+-u$. Consider all unmarked $y'$ with $P_{y'}^+\ge M^+-v$. Each such $y'$ has a true maximizing path to level $T$ through unmarked sites in the minus field. Denote its terminal index by $j(y')$. We claim that the sum over $k$ of the probabilities of $E_k(u)$ with some such $y'$ satisfying $|j(y')-k|>w_d$ is at most
$$
 C_u(\log(2d))^C/A_d.
 \tag{ITR6}
$$

The event implies that $y$ and $y'$ have deficits in the minus problem at level $s$ of at most $v+1$, since $h_y^+-h_y^-\in\{0,1\}$ and $M^-\le M^+$. Condition on the full upper construction from level $s$ on. The lower field is independent with original product law. By the simultaneous forward construction [(IP3)](labels.md) and [Corollary 23](competitors.md), one can couple the real score deficits in this lower problem with integer losses to level $s$ in a field having the same given upper minus data. In this coupling both tested sites have integer loss at most $L_*=\lceil v+2\rceil$. A marked site can reach $v_k$ with zero further integer loss by Step 1, and an unmarked site reaches $v_{j(y')}$ with zero further loss along its genuine maximizing suffix. Therefore the probability in question for each $k$ is bounded by
$$
 \mathbb P_{W_{v_k}=0}
   \{v_k\in\mathcal K_T(L_*),\
           \operatorname{diam}\mathcal K_T(L_*)> w_d\}.
$$
The lower coupling is needed only for this probability bound, and it uses both sites on a **single** cut.

For an event of this last form with $W_{v_k}=0$, its probability is at most the corresponding original probability with $L_*$ enlarged to $L_*+1$. To see this first condition on $W_{v_k}<\epsilon$ and perform a uniform rotation of $S_T$. The result has the original unconditional law. Indeed each fixed rotation preserves the law, and an inverse rotation by $r$ replaces $W_{v_k}$ by $\{W_{v_k}-r\}$, which integrated over $r$ satisfies the conditioning with probability $\epsilon$. Every integer loss changes by at most one by telescoping. Then let $\epsilon\downarrow0$ with $W_{v_k}=\epsilon U$ and fresh uniform $U$. Below the terminal level all relevant increments are noninteger almost surely at this limit, by the independent uniform weight at each start, so the finite integer comparisons stabilize.

The summed bound is thus $\mathbb E[K\mathbf1_{\{\operatorname{diam}\mathcal K_T(L_*+1)>w_d\}}]$ with $K=\#\mathcal K_T(L_*+1)$. By (INU1) and (IP3), $\|K\|_p\le C_u(1+p)^C$. Its contribution above a suitable $C_u'(\log(2d))^{C'}$ is at most $C_u d^{-2}$, by taking an integer moment of order $\log(2d)$ and increasing the constants. On the remaining part use (ILA2) for the integer set at $m=d$. This proves (ITR6).

**Step 3. The middle slab and its scores.** It suffices to consider $d$ large for fixed $u$. Put $R=C'_u\log(2d)$ and $h=\lfloor d/(6(1+\rho))\rfloor$. Use the deterministic tube depending on $k$,
$$
 \left|x_1-k-\rho(x_2-(T-k))\right|\le C_1 R w_d
 \tag{ITR7}
$$
in counted rows $[T-k-3h,T-k-2h)$ and on the upper entrance row. By the bound $w_d\le C d^{3/4}\log(2d)^{1/4}$ of [Theorem 34](late.md), the tube lies wholly in levels $s+1,\ldots,T-1$ for large $d$.

For a path from zero to level $T$ with all its vertices at levels $s$ through $T$ unmarked, take its ordinary score below $s$, its sum of $V_z$ from $s$ through $T-1$, and the reward $h^-_{\pi_T}=h^+_{\pi_T}$. Call this sum its unmarked score. The maximum is $M_B$ by Step 1. On $E_k(u)$ outside the exception in Step 2 and an additional event of summed probability $\le C_u d^{-2}$, every such path of unmarked score at least $M^+-v$ crosses the slab in (ITR7) within the tube and has centered middle score at least $-C_2 R A_d$. The middle runs from first entrance in its bottom row to first entrance in the upper entrance row, omitting the latter weight. Its centered score subtracts $a$ times its horizontal displacement and $h\mathfrak b(a)$.

Here are the details of this assertion. For each $k$, resample the one terminal weight $W^-_{v_k}=0$ by an independent uniform, keeping all other recovered minus weights. The resulting field is an original stationary field, by Step 1. An unmarked path under consideration has actual minus score at least $M^+-v\ge M^--v$, and raising that one terminal weight costs at most one relative to the maximum. Likewise the ordinary maximizing prefix to its level-$s$ start $y'$, continued by the genuine unmarked suffix to $j(y')$, has deficit at most $v+1$ in this original field. Apply (IAL2) to the latter suffix from $y'$, appended by a recovering path up to first entrance $2d$ rows higher. Its endpoint at level $T$ is within $w_d$ columns of $k$ by Step 2. The deviation estimate therefore places $y'$ within $O(Rw_d)$ transverse distance of the line through $v_k$ in (ITR7). Apply (IAL2) in the same way to the original unmarked path under consideration, also starting at $y'$. It stays within that tube with sufficiently large $C_1$. Since the level difference is $d$, the start and end of this path straddle the slab as in [Theorem 34, Step 1](late.md). Apply (IAL2) at height $h$ from the first entrance to the bottom row to get the centered score bound, using (WC2). All applications use slack $v+1$ since subpath deficits are nonnegative.

For summability of the error over $k$, a failure of the first two tests is charged to a site $y'\in\mathcal A_s(v+1)$ with $|y'_1-k|\le d+w_d$ because its genuine exit is within $w_d$ of $k$. A failure of the last test once the tube bound holds is charged to a site in $\mathcal A_i(v+1)$ on a level $s<i<T$ whose first coordinate is within $C d$ of $k$. In each original field the tests at these sites are exactly those in (IAL2) with heights $2d$ and $h$. Summing their probabilities over $k$ is bounded by
$$
 C d\sum_{i=s}^T
 \mathbb E\left[\#\mathcal A_i(v+1)\,
       \mathbf1_{\{\text{some test fails on level }i\}}\right].
$$
Indeed all the resampled fields have the same original law, and for each site there are at most $C d$ possible indices $k$. By Cauchy–Schwarz, (INU1) and (IAL2) this is at most $C_u d^C e^{-cR}$, which gives the claimed bound with sufficiently large $C'_u$.

## Transporting the common middle slab

**Step 4. The gain in marked probability.** In the product of variables $V_z$ in the counted tube of Step 3, let $D$ require that all middle paths staying in the tube have centered score at most $-(C_2 R+1)A_d$, using these $V_z$ as weights. The event is decreasing and
$$
 \mathbb P(D)\ge e^{-C R^P}
 \tag{ITR8}
$$
for fixed finite $P$. This is exactly the argument for the low event in [Theorem 34, Step 2](late.md) with $l=d$, subdividing $h$ rows into $\lceil C_3 R^{1/(1-\alpha)}\rceil$ slabs, applying (WC3) from the allowed starting intervals, and using Harris's inequality. The event only needs weights inside the tube. We may add independent $V$ variables for any sites of the tube outside the reachable cone.

Apply Lemma 36 in the tube with this $D$, with
$$
 \theta=(2u+2)/A_d .
$$
This is less than one for all sufficiently large $d$ by (WC2). Outside the tube keep all input variables unchanged. Write primes for the updated variables and maxima. Every path that is unmarked throughout levels $s$ to $T$ after the change was unmarked there before it. Its score uses the same original prefix weights below $s$ and same terminal reward, and the interpolated $V$'s on the interior. It can only decrease. On $E_k(u)$ away from the exceptions of Steps 2–3, if its original unmarked score was at least $M^+-v$, then its middle score decreases by at least $\theta A_d=2u+2$ by Step 3 and (ITR8). Otherwise its score was already less than $M^+-(2u+1)$. Thus $M_B'<M^+-2u$, while $M_A'\ge M_A\ge M^+-u$. We have entered $G_k(u)$ starting outside it.

By (ITR2), the probability of the good part of $E_k(u)$ is at most
$$
 \{\exp(C R^P\theta)-1\}\,\mathbb P(G_k(u))
 \le C_u(\log(2d))^P A_d^{-1}\mathbb P(G_k(u))
$$
using polynomial growth of $A_d$ from (WC2). This argument bounds the good event by the event of entry, so it does not condition the transport on the localization estimates. Sum over $k$ and use (ITR5), (ITR6) and Step 3. The result is
$$
 \sum_{k=0}^T\mathbb P(E_k(u))\le C_u(\log(2d))^C/A_d.
 \tag{ITR9}
$$
For bounded $d$ the same estimate follows by increasing constants, since $E_k(u)$ implies $v_k$ is within real slack $u+1$ after resampling the one plus terminal weight as in (ITR5).

**Step 5. The clocks.** In [Theorem 26, Steps 4–5](synchronization.md), a rotation moving $W_{v_k}$ to one increases the earlier integer loss by at most one, and (IP3) converts the simultaneous earlier choices to real near winners on that one cut. Thus the probability in the first line of (ITR1) is at most $\sum_k\mathbb P(E_k(L+2))$. The argument of [Theorem 26, Step 6](synchronization.md) bounds the covariance by one half of the first probability with $s+1$ and $L=1$ when $s+1<T$. Use (WC2) to replace $A_{d-1}$ by $A_d$ up to constants. This proves (ITR1).

## Scope

The comparison with real paths at a prescribed late cut enters twice, once for the diameter of the two accessible terminals and once for the middle scores in the minus field. The theorem bounds a single overlap of two clock projections. In the case $\alpha=1/2$ the estimate still does not give a summable upper bound on these overlaps.

