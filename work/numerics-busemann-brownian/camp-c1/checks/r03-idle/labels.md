# Integer optimal paths and conditional dependence at one label

Take the uniform law and the deterministic direction of [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md). Fix an integer height $T\geq1$ and put
$$
 a_k=B((k,T),(0,T))\qquad(k\in\mathbb Z)\,.
$$
Conditional on this top profile let $h_x$ be the height $B(x,(0,T))$ below it. By additivity and recovery $h_x=\omega_x+\max(h_{x+e_1},h_{x+e_2})$. The weights on rows below $T$ are independent of the profile. For each start $x=(i,0)$ write
$$
 P_i(k)=L((i,0),(k,T-1))+\omega_{(k,T-1)}+a_k\qquad(k\geq i)\,.
$$
The last step into the top is vertical. The maximum of $P_i$ equals $h_{(i,0)}$ by [05, Step 2](../../results/05-slab/proof.md). We use the integer labels from [the uniform phase observation](../../log.md) at 21:44 UTC, with the top reference fixed at zero. Write
$$
 \ell_x=\lfloor h_x\rfloor,\qquad U_x=\{h_x\},\qquad
 c_{xy}=\mathbf1_{\{U_x<U_y\}}\quad(y=x+e_s,\ s=1,2)\,.
$$
An **integer optimal path** from $x$ attains the maximum of the sum of its $c$ costs and the terminal integer height, among paths to their first entry to row $T$. Let $K_i$ be the set of top columns of all such paths from $(i,0)$. Write $Y_i=\ell_{(i,0)}-\ell_{(i+1,0)}$.

**Proposition 1.** Proved at author level. Conditional on almost every top profile the labels $U_x$ on rows $0,\ldots,T-1$ are independent uniform variables. For each $i\in\mathbb Z$, the conditional law of $K_i$ is the law of
$$
 \left\{k\geq i:\max_{l\geq i}P_i(l)-P_i(k)<V\right\},\tag{IP1}
$$
where $V$ is one independent uniform variable on $[0,1]$ for all the $k$ in the set. This assertion is in law for a single start.

**Proposition 2.** Proved at author level. Fix a vertex $v$ on rows $0,\ldots,T-1$. Given the top profile and all the labels of these rows except $U_v$, every finite vector of the $Y_i$ has the law of a constant vector plus or minus a random vector taking values in zero and the coordinate unit vectors. The sign is fixed under the conditioning. Consequently all disjoint block sums of these increments are negatively associated under this conditioning. In particular, for every $a<b\leq c<d$ the conditional covariance of $\ell_{(a,0)}-\ell_{(b,0)}$ and $\ell_{(c,0)}-\ell_{(d,0)}$ belongs to $[-1/4,0]$.

The first proposition uses the change of a terminal reward by a single integer. The second uses the ordered sets of starts where either predecessor of a varied label can be optimal. The distinction from tests in [RO-16](../../inputs/RULED-OUT.md) is the choice of the independent phase coordinates and the rounded increments.

## Proof of Proposition 1

**Step 1. The phase recursion, proved.** For every vertex below the top, the successor heights are measurable with respect to the top and weights in strictly later antidiagonals below it. This follows by stopping at first entry to row $T$ as in [05, Step 2](../../results/05-slab/proof.md). Thus the uniform at the vertex translates the fractional part independently of these data. Proceeding in decreasing antidiagonal order on each finite test of labels proves conditional independence. Since the height is less than one above the larger successor almost surely, we have
$$
 \ell_x=\max_{y=x+e_s,\ s=1,2}(\ell_y+c_{xy})\,.
 \tag{IP2}
$$
Indeed $\ell_x+U_x$ is the least real number with fractional part $U_x$ dominating the two successor heights. Conversely (IP2) followed by $h_x=\ell_x+U_x$ with independent labels gives the real uniform growth law on every finite directed region when the terminal heights are fixed. This follows in decreasing antidiagonal order since $h_x-\max_y h_y$ is then a uniform translation modulo one of $U_x$.

**Step 2. Reduction to finitely many columns, proved.** For almost every top profile we have $a_N/N\to-\mu_1<-1/2$ by the ergodic theorem and 01. For fixed $T,i$ the ordinary path maximum in $P_i(N)$ before adding $a_N$ is at most $(1/2+\epsilon)N$ eventually almost surely for each fixed $\epsilon>0$. There are at most $(N-i+T)^T$ paths for large $N$, each with $N-i+T$ bounded independent uniforms. For $N$ large enough that $(1/2+\epsilon)N-(N-i+T)/2\geq\epsilon N/2$, Hoeffding's inequality bounds the probability by $(N-i+T)^T\exp(-\epsilon^2 N/4)$, which is summable. Taking $\epsilon<\mu_1-1/2$ proves $P_i(N)\to-\infty$.

For the integer score restricted to a single terminal $N$, add back $U_{(i,0)}$. The result has the law of $P_i(N)$ given the top. To see this use (IP2) and its converse on the finite rectangle ending at $(N,T-1)$ followed by the forced step, retaining only edges on paths to that terminal. The same summable probabilities prove that the integer scores tend to minus infinity as $N\to\infty$. Their maximum is therefore attained and the set of all maximizing columns is finite. It equals $\ell_{(i,0)}$ in value, since (IP2) gives domination and every path realizing the original height by recovery also realizes its integer height. All these arguments apply to starts on each row below $T$.

For a prescribed subset $S\subseteq\{k:k\geq i\}$, add one to each $a_k$ for $k\in S$. The labels on the top are unchanged. The new integer maximum plus $U_{(i,0)}$ has the law of $\max_k(P_i(k)+\mathbf1_{\{k\in S\}})$ by the finite recursion and passage to increasing finite column ranges. In each finite range simply omit edges to its right and retain every first entry to row $T$ in the range. Taking the limit is valid since the unrestricted maxima are finite. These assertions hold separately for each set of terminal rewards. No equality in law of the two coupled pairs of maxima is needed.

**Step 3. Identifying the random set, proved.** Since all the integer scores are integers, the increase of their maximum under the perturbation in Step 2 is $\mathbf1_{\{K_i\cap S\ne\varnothing\}}$. On the real side the corresponding increase lies in $[0,1]$ and equals
$$
 \left(1-\max_kP_i(k)+\sup_{k\in S}P_i(k)\right)^+
$$
for nonempty $S$. The two expected increases agree by Step 2 since the original height is integrable by 01, so for almost every top profile its conditional expectation is finite. The last expression is the conditional probability given the real scores of a hit of $S$ by the set in (IP1). Taking all finite $S$ simultaneously and applying inclusion and exclusion identifies the set law.

## Proof of Proposition 2

**Step 1. The varied vertex, proved.** Fix the top and the other labels, omitting null sets by Fubini. Heights at vertices on strictly later antidiagonals than $v$ are fixed. Let $u$ be the fractional part of the larger successor height at $v$, and use the uniform parameter $r=\{u-U_v\}$. Write $m$ for the integer part of that larger height. Then
$$
 \ell_v=m+\mathbf1_{\{U_v<u\}}=m+\mathbf1_{\{r<u\}}
$$
outside finitely many endpoint values. For either immediate predecessor $z$ of $v$ in the slab the contribution through $v$ to $\ell_z$ is
$$
 m+\mathbf1_{\{U_v<u\}}+\mathbf1_{\{U_z<U_v\}}\,.
$$
For $U_z<u$ this is $m+1$ plus the indicator of the arc $U_z<U_v<u$. For $U_z>u$ it is $m$ plus the indicator of the arc from $U_z$ to $u$ passing through zero. In both cases the arc is an initial interval of $r$, up to endpoints. The case $U_z=u$ gives a constant almost everywhere. Taking the maximum with the other, fixed successor contribution gives
$$
 \ell_z(r)=C_z+\mathbf1_{\{r<p_z\}},\qquad 0\leq p_z<1\,.
$$
A constant uses $p_z=0$. On the entire antidiagonal just below $v$ every other vertex has constant integer height.

**Step 2. Ordered intervals of starts, proved.** First suppose $v$ has row at least one. Set $s=v_1+v_2-1$, $z_L=v-e_1$ and $z_R=v-e_2$. For each start $(i,0)$ with $i\leq v_1$ split the maximum at first entry to antidiagonal $s$ or to row $T$, whichever occurs first. This leaves a finite problem, including a possible start on the splitting antidiagonal itself. Put the constant parts from Step 1 on that antidiagonal and the fixed integer heights at the top. All edge costs up to the split are independent of $r$. Denote by $A_L,A_R$ the sets of these starts which admit an optimal path to $z_L,z_R$, respectively, in this problem with the constant boundary values.

The following argument applies on every finite interval of starts. Both sets are intervals, possibly empty. When both are nonempty their left endpoints and their right endpoints are ordered with those of $A_L$ first. Indeed, if a smaller start reaches a terminal farther right than a larger start, the two paths meet. On each common antidiagonal the horizontal positions cannot change order without equality. At the level of the larger start the smaller start's path is weakly to its left, and if the smaller start has reached the top before that level, its terminal is to the left of the larger start. For a terminal on the top and one on level $s$, the top terminal is to the left along the ordered boundary, unless it is the common corner. If the larger start ends first on the top, the other path at that level is weakly to its right. Thus reversed terminal order forces a meeting also for this pair. Exchanging optimal tails gives optimal paths to the exchanged terminals with each starting value unchanged. This applies even to paths meeting at a starting vertex. If two starts admit a given terminal, then any intermediate start has an optimal path, and exchanging if its terminal differs shows it too admits the given terminal. If a smaller start admits $z_R$ and a larger one admits $z_L$, then both admit both. This proves the endpoint order.

For a particular start, raising either or both boundary values by one raises its integer maximum by one precisely when at least one of the raised terminals was optimal. Hence, suppressing the row index,
$$
 \ell_i(r)=C_i+\mathbf1_{\{r<p_i\}},\qquad
 p_i=\max(p_{z_L}\mathbf1_{\{i\in A_L\}},p_{z_R}\mathbf1_{\{i\in A_R\}})\,.
$$
There is a further point needed for the claim. The intervals $A_L,A_R$ need not meet, since some starts can admit neither terminal. When both intervals are nonempty they are contiguous or overlap. Indeed, choose one start reaching $z_L$ and a larger one reaching $z_R$ when such a pair exists. Every start between them admits one of these adjacent terminals, since a terminal outside their interval allows the exchange just proved. When there is no such ordered pair, reversed pairs admit both by the same exchange. Starts $i>v_1$ are unaffected. Thus after suppressing repetitions the sequence of nonzero thresholds has at most two consecutive values.

If $v$ has row zero, the starts strictly to its left can be affected only through $z=v-e_1$. The starts admitting $z$ at the split form an interval ending with the start $z$ itself by the same order argument. Only they can receive threshold $p_z$. They are followed by $v$ with threshold $u$ and then zeros. This proves the same consecutive-value assertion.

![The two active intervals and the changing endpoint](intervals.svg)

The two intervals on the left have ordered endpoints. For the larger threshold on the right, the sets $p_i>r$ are either the full union, the right interval or empty.

**Step 3. Increments, proved.** Extend a finite interval of tested starts by artificial thresholds zero at either end. By Step 2, the set of starts with $p_i>r$ is either empty or an interval with one fixed endpoint, since the thresholds are constant or have just one jump within their nonzero interval. Taking first differences in the increasing start order gives a fixed unit vector minus a variable unit vector, or its negative. When the interval is empty, choose the variable unit vector equal to the fixed one. Restricting to the tested increments proves the assertion on the conditional law.

For completeness a random vector which is zero or a coordinate unit vector is negatively associated. For increasing functions on disjoint coordinates, subtract their values at zero. The resulting functions are nonnegative and their product vanishes, so their covariance is nonpositive. The same proof applies with a fixed minus sign by reversing both monotonicities. Translation by a constant does not affect the assertion, and increasing functions of disjoint block sums are increasing functions on disjoint sets of coordinates. Each block sum has conditional variance at most $1/4$, giving the stated lower bound by Cauchy–Schwarz.

## What remains

The covariance bound in [06, (I3)](../../results/06-idle/proof.md) is equivalent to the same bound for the rounded horizontal heights up to a constant. Indeed, adding an independent uniform to all real heights before rounding gives independent phase labels on the plane, and each label is independent of the original environment by the common randomization. Thus the rounded variance at positive length exceeds the real one by $1/6$ and the adjacent covariance is smaller by $1/12$. The label argument above can condition on the randomized top as well. The conditional negative dependence of Proposition 2 gives no estimate yet for the cost of integrating all the other labels.

## A simultaneous forward construction

Proved at author level. For a horizontal start $x=(i,0)$ and every reachable $z$ in the slab let $G^x_z$ be the maximum number of ascending edges on a path from $x$ to $z$, counting an ascent when $U_y<U_{y+e_s}$. An empty path has no ascent. Put
$$
 F^x_z=G^x_z+1-U_z\,.
$$
The field $F^x$ is ordinary forward passage including both endpoints for a field of independent uniform weights $W^x$ conditional on the top profile. These fields for different starts share the same labels. The integer terminal score vector for $x$ equals
$$
 \left(\lfloor F^x_{(k,T-1)}+a_k\rfloor:k\geq i\right)\,.
 \tag{IP3}
$$
The summands $a_k$ may all be changed by arbitrary integers without changing any $F^x$.

Proof, proved. At $z=x$ take $W^x_x=1-U_x$. At $z\ne x$ choose a reachable predecessor $p^x(z)$ maximizing $F^x$. The larger real value rounds to an integer height at least as large as every competing predecessor after adding the ascending edge test. Specifically, for each eligible $y$ the integer $G^x_y+\mathbf1_{\{U_y<U_z\}}$ equals $\lfloor F^x_y+U_z\rfloor$ outside ties. Consequently
$$
 F^x_z=\max_y F^x_y+W^x_z,\qquad W^x_z=\{U_{p^x(z)}-U_z\}\,.
 \tag{IP4}
$$
This is a uniform translation modulo one given the top profile and all labels of strictly preceding antidiagonals. The weights for a single start are independent by increasing antidiagonal order. Formula (IP3) follows by including the ascending test on the forced vertical final step. Thus (IP3) also identifies the law of the complete integer score vector with the law of all $\lfloor P_i(k)\rfloor$ jointly. Since the first fresh real weight contributes equally to all $P_i(k)$, the fractional part of the largest score is uniform independently of all differences, recovering (IP1).

Proved at author level. Let $x_r=(i_r,0)$ for $i_0<i_1<\cdots<i_m$ with $m\geq2$. At any common reachable site $z$ after every start, the vector
$$
 (W^{x_0}_z-W^{x_1}_z,\ldots,W^{x_{m-1}}_z-W^{x_m}_z)
$$
has at most one nonzero entry. Each entry has zero mean conditionally on the top and the labels of previous antidiagonals. Thus distinct entries at the same site have zero product. Entries at distinct sites are orthogonal in $L^2$, including when one multiplies each by its own bounded coefficient depending only on the top and labels of earlier antidiagonals.

Proof, proved. The choice of the best predecessor is unique almost surely by the distinct independent continuous labels at the two predecessors. It can switch only from $z-e_1$ to $z-e_2$ in increasing order of starts. Indeed, for two starts $x_r,x_s$ with $r<s$ the integer path maxima obey
$$
 G^{x_r}_{z-e_1}+G^{x_s}_{z-e_2}
 \geq G^{x_r}_{z-e_2}+G^{x_s}_{z-e_1}
$$
when the right pair is reachable. This follows by exchanging tails at a meeting of the paths on the right, whose terminal order is reversed. Adding the terminal quantities $1-U_{z-e_1}$ and $1-U_{z-e_2}$ gives the same inequality for $F$. If only the right predecessor is reachable for the larger start, this also agrees with the order. Formula (IP4) gives the one nonzero entry claim. Conditional centering and independence of fresh labels give the stated orthogonality.

Open. The maximization after a given level can depend on the fresh label and hence does not give predictable coefficients for this last orthogonality. A quantitative estimate after this maximization is needed for (I3).
