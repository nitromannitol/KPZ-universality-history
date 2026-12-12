# Different clocks above near winners

Use the selected iid uniform process of [Theorem 24](uniform.md) with the same pending checks, and the phase realization of [Theorem 18](clock-basins.md). Denote the level of a vertex $x$ by $|x|$. Each real step has nonnegative $B$ increment. Call a path's integer loss the sum of the integer parts of its increments. For integers $s,L\ge0$ put
$$
 \mathcal K_s(L)=
 \{y:|y|=s,\ y\text{ is reachable from zero by a path of integer loss at most }L\}.
$$
Thus $\mathcal K_s(0)=\mathcal K_s$. Let $\kappa_T(y)$ be the selected index at level $T$ of the clock at $y$ for the lower set $S_T=\{|z|\le T\}$. It is the index with smallest recovered weight among the terminals accessible by paths of loss zero from $y$. Write $\tau_T=T_{0,S_T}$ for the clock at zero. The notation $W_v$ denotes the recovered iid uniform weight at $v$.

**Theorem 26. Author proof pending checks.** There is $\theta>0$ such that, for every integer $L\ge0$ and $0\le s<T$,
$$
 \mathbb P\big\{\#\{\kappa_T(y):y\in\mathcal K_s(L)\}\ge2\big\}
 \le C_L(1+T-s)^{-\theta}.
 \tag{INS1}
$$
One may take any $\theta<b/2$ where $b$ is as in (INU8). In particular
$$
 0\le\operatorname{Cov}(\tau_s,\tau_T)
       \le C(1+T-s)^{-\theta}.
 \tag{INS2}
$$
The constants depend on $\theta$. For the true geodesics let $J_T(y)$ be the terminal reached at level $T$ by the recovering path from $y$. Let $A_s(u)$ denote the sites within real slack $u$ at level $s$, as in [Theorem 25](diameter.md), identifying indices with sites. For each fixed $u\ge0$,
$$
 \mathbb P\big\{\#\{J_T(y):y\in A_s(u)\}\ge2\big\}
       \le C_u(1+T-s)^{-\theta}.
 \tag{INS3}
$$

The estimates are uniform in the earlier level. The argument charges the derivative over a portion of the winning path near the later level. A restriction to the event of two distant competing sites at either cut would miss paths that run close to one another without agreeing.

![A pair of competing sites and the later marked path](synchronization.svg)

## Two marked laws

For $k\in\{0,\ldots,T\}$ use the terminal $v_k=(k,T-k)$. On the reachable cone to level $T$, use heights relative to a fixed vertex above $T$, so that $h_z=\max_{w:z\to w}h_w+W_z$ below and at level $T$. The choice of reference has no effect on score differences. We study two experiments.

* In the first experiment keep the field in its original law. A site $y$ at level $s$ is marked when $J_T(y)=k$.
* In the second experiment replace $W_{v_k}$ by one and keep all other weights with the original independent laws. A site at level $s$ is marked if **all** its accessible terminals by paths of loss zero at level $T$ equal $v_k$. Only steps below $T$ are tested for accessibility.

Extend the marks to levels $s,\ldots,T$ by the same rules. In both experiments only $v_k$ is marked at level $T$. Use $P(y)=L(0,y)+h_y$, $M=h_0=\max_{|y|=s}P(y)$ on reachable sites. Put
$$
 M_A=\max_{y\ {\rm marked},\ |y|=s}P(y),\qquad
 M_B=\max_{y\ {\rm unmarked},\ |y|=s}P(y).
$$
An empty maximum is $-\infty$. For each experiment let $E_k(u)$ be the event $M_A,M_B\ge M-u$.

**Step 1. Ordered updates.** The following construction uses independent uniforms $U_z$ at $s\le |z|<T$, with the level $T$ heights fixed. In both experiments the heights alone have the law of the max recursion with fresh iid uniforms. The weights below $s$ are taken independently. Order states by putting every marked state above every unmarked one, using increasing height on marked states and decreasing height on unmarked ones. For each parent let $a$ be the largest height of a marked child and $d$ the largest height of an unmarked child, allowing $-\infty$ for an empty class.

In the first experiment use a marked parent of height $a+U_z$ if $a\ge d$ and an unmarked parent of height $d+1-U_z$ otherwise. This works since the real maximizing child determines the mark, and ties have probability zero by independent continuous weights. In the second use [the update (IBS4)](clock-basins.md), choosing the marked state of height $a+U_z$ if $a+U_z>d+1$, and the unmarked state of height $d+1-U_z$ otherwise. Indeed if $a\le d$ the parent always has an admissible unmarked child, while for $a\ge d+1$ all its admissible children are marked. For $d<a<d+1$, the true parent height has density one on $[a,a+1]$ and is marked exactly above $d+1$. The update gives these same two restricted densities. This proves both laws by recursion through the levels.

Both updates are nondecreasing in $U_z$ and in the child states with this ordering. Thus $M_A$ is nondecreasing, $M_B$ is nonincreasing, and both monotonicities include changes of class. On an open region of fixed comparisons, each marked height follows a maximizing marked child using weight $U_z$ and every unmarked height follows an unmarked child using $1-U_z$. In particular a marked path is a real maximizing path up to $v_k$, and on it $W_z=U_z$. The derivative of $M_A$ in a coordinate visited by its maximizing marked path is one, while that of $M_B$ is nonpositive. These claims follow directly from the recursions, also in the mixed case of the second experiment where the unmarked child need not be the real highest child. The finite recursions are piecewise affine on finitely many pieces. Ties between distinct real maximizing paths have probability zero, since the reconstructed weights below $T$ are iid uniforms, and a terminal height difference at level $T$ has at least one independent continuous summand. The same holds when the terminal $k$ alone has weight fixed to one.

## The estimate for the marked events

**Step 2. The tube and the exceptional paths.** Couple the weights in either experiment to original iid weights by resampling the one fixed weight independently in the second case. Keep the same reconstructed weights below the cut. For either experiment, $M_A\ge M-v$ implies that $v_k$ is within real slack $v+1$ in the original field at level $T$. In fact the maximizing marked path has a real suffix to $v_k$. Its full score is within $v$ of $M$ in the experiment, and reducing the terminal weight costs at most one. Its prefix to $v_k$ need not be optimal among all prefixes to that terminal. What we use below is that this prefix, continued optimally at $v_k$, has total deficit at most $v+1$ in the original field.

Let $r$ be dyadic in $[(T-s)/8,(T-s)/4]$ and take $T-s$ sufficiently large in terms of the fixed $u$. Define a deterministic strip $D_k$ at distances $j\in[r/2,r)$ before level $T$ by
$$
 |i-k+jt|\le C r^{1-b},\qquad t=t_*,
$$
where $i$ is the first coordinate at that level. Use the intersection with the reachable cone. Define $\mathcal B_k$ on the original field by the failures in Step 2 of [Theorem 24](uniform.md) for this $r$ and terminal $v_k$. In the original stationary field,
$$
 \sum_{k=0}^T\mathbb P\{v_k\in A_T(u+2),\ \mathcal B_k\}
       \le C_u e^{-c\sqrt r}.
 \tag{INS4}
$$
Indeed for the finite problem the same bound at enlarged slack $u+3$ follows from (INU2), (INU7) and the first moment estimate of Theorem 24 after deleting the slab of width $16d+1$ at each dyadic $d\ge r/2$. Use Fatou's lemma as in Step 7 there.

On the complementary good event, any prefix through $v_k$ with total deficit at most $u+2$ stays in $D_k$ throughout the tested distances and satisfies (INU6). This follows for the finite problem exactly as in Step 3 of Theorem 24, which uses only that every subpath can be improved by at most the slack. For the stationary problem append a maximizing suffix from $v_k$ to the finite distant target and use the point-to-point limit, with slack enlarged to $u+3$. There are finitely many prefixes to test for fixed $T$. Thus in either experiment, except for events whose probabilities sum to at most (INS4), whenever $E_k(u)$ holds the path defining $M_A$ collects
$$
 \frac1r\sum_{z\in D_k\ {\rm on\ that\ path}}\phi(U_z)\ge c_0
 \qquad\text{for }\phi(v)=v(1-v).
 \tag{INS5}
$$

**Step 3. The monotone test.** Take
$$
 \Psi_k=\max\left(0,\min\left(1,\frac12+
          \frac{M_A-M_B}{4(1+u)}\right)\right),
 \qquad Z_k=\frac1r\sum_{z\in D_k}\phi'(U_z).
$$
Use the endpoint values of $\Psi_k$ in the cases of empty maxima. This is nondecreasing in each $U_z$ by Step 1. By integrating in one coordinate at a time, the classical derivative inside affine pieces satisfies
$$
 \mathbb E\left[\frac1r\sum_{z\in D_k}
      \phi(U_z)\,\partial_{U_z}\Psi_k\right]\le -\mathbb E[\Psi_k Z_k].
 \tag{INS6}
$$
Indeed the omitted jumps are nonnegative and the endpoint terms vanish. On $E_k(u)$ the ramp is in its linear region, so (INS5) bounds the derivative expression from below by $c_0/(4(1+u))$ except for the summed error. Everywhere the derivatives are nonnegative. It remains to bound $\sum_k\mathbb E[\Psi_k |Z_k|]$.

For fixed $k$, the random variables $U_z$ in the strip are iid and the number of sites is at most $C r^{2-b}$. In particular
$$
 \mathbb P\{|Z_k|>v\}\le2\exp(-c v^2 r^b).
 \tag{INS7}
$$
The estimate holds conditionally on all reconstructed weights at levels outside $[T-r,T-1]$, including the upper heights, and also on the independently resampled weight in the second experiment. To see this, first condition above that slab. The iid input uniforms of the slab have their product distribution under this conditioning. The reconstructed weights strictly below that slab are independent of the input uniforms in the slab and above it, by the conditional law in Step 1 at each subsequent level. This proves the asserted conditional bound.

Whenever $\Psi_k>0$, the original terminal $v_k$ is within slack $v_*=2(1+u)+1$ by Step 2. Thus the sum of the probabilities of this event is bounded by $\mathbb E N_T(v_*)\le C_u$ from Theorem 24, although the experiments may use different couplings for each $k$. For $v_0=A r^{-b/2}\sqrt{\log(2r)}$, the contribution from $|Z_k|\le v_0$ to the sum is at most $C_u v_0$. For the rest, delete the original weights of the slab in (INS7) by setting them to zero, retaining the original terminal rewards. The event $v_k\in A_T(v_*)$ implies that the deleted problem has $v_k$ within slack $v_*+r$. This depends only on the reconstructed original field outside the slab. At most $r$ sites per path have been changed, so the deleted count at this slack is at most the original $N_T(v_*+2r)$. Its expectation is polynomial in $r$ by Theorem 24. Therefore (INS7), integrated on $|Z_k|>v_0$ and summed using these deleted events, bounds the remaining cost by
$$
 C_u r^{C} r^{-b/2}\exp(-c A^2\log(2r)).
$$
Taking $A$ sufficiently large, (INS4) and (INS6) prove, for both experiments,
$$
 \sum_k \mathbb P(E_k(u))\le C_u r^{-b/2}\sqrt{\log(2r)}.
 \tag{INS8}
$$
The first experiment immediately gives (INS3), since any pair in $A_s(u)$ with distinct real exits supplies one marked and one unmarked candidate for at least one tested terminal $k$.


## The earlier integer choices

**Step 4. Moving a clock.** For a fixed $k$ let $F_k(L)$ be the event that among $y\in\mathcal K_s(L)$ one has $\kappa_T(y)=k$ and another has $\kappa_T(y)\ne k$. Perform the rotation of $S_T$ by an independent uniform amount. By [Theorem 18, Step 1](clock-basins.md), all the selected indices stay the same almost surely and the new terminal weight at $v_k$ is uniform given the original field. On every path from zero to level $s$ the change in integer loss is at most one in absolute value, by telescoping the integer changes of edge increments. Thus for every $\epsilon\in(0,1)$
$$
 \mathbb P(F_k(L))\le
 \mathbb P\{F_k(L+1)\mid W_{v_k}>1-\epsilon\}.
 \tag{INS9}
$$
Indeed in the rotated field $F_k(L+1)$ holds whenever the original $F_k(L)$ holds. Intersect with the new terminal weight lying in $(1-\epsilon,1)$ and use preservation of the law.

Let $\epsilon\downarrow0$ as in [Theorem 18, Step 2](clock-basins.md), using $W_{v_k}=1-\epsilon U$ with an independent uniform $U$. Eventually $v_k$ has greater weight than any other terminal in the finite cone, so that it is selected exactly when it is the only accessible terminal. All tested integer parts below level $T$ stabilize almost surely. Indeed heights are continuous under this change and each edge below $T$ has nonatomic increment even in the limit by the independent fresh weight at its start. Thus the right side of (INS9) tends to the probability, in the second experiment, that $\mathcal K_s(L+1)$ contains both marks.

**Step 5. Passing from integer to real deficits.** Condition on the field at and above $s$ in the second experiment. All marks at level $s$ are fixed by these data. For a single start at zero the conditional forward construction in [Corollary 23](competitors.md) applies with the terminal heights at level $s$, since the weights below it are independent uniforms. The minimum integer loss to $y$ is the largest integer score minus its integer score at $y$. In the construction these scores are the floors of simultaneous real scores $P(y)$ with the same conditional law as in Step 1. A difference of floors at most $L+1$ means a real deficit less than $L+2$. The conditional probability of both marks in $\mathcal K_s(L+1)$ is therefore bounded by the conditional probability of $E_k(L+2)$. Summing over $k$ and using (INS8) proves (INS1). For $s=0$ the event is empty.

**Step 6. Overlap of the two projections.** Suppose $s+1<T$. For paths from zero through level $s+1$ with integer loss zero, the minimum of the fractional increments on their last step equals $\tau_s$. In fact, for each accessible site at $s$ the smallest allowed last increment is its recovered weight, and then one minimizes over these sites. Under a rotation of $S_T$ all last-step fractional increments stay unchanged. The new integer losses differ by at most one, so only paths of old loss at most one can become loss zero. If all sites in $\mathcal K_{s+1}(1)$ have the same selected terminal at $T$, the change of loss on these paths is the same, by telescoping. That common change must be zero since a loss-zero path exists both before and after the rotation. Hence $\tau_s$ does not change on this event. For an independent rotation $R$ of $S_T$ we conclude from [the projection formula (IC2)](cuts.md) that
$$
 0\le\operatorname{Cov}(\tau_s,\tau_T)
 =\tfrac12\mathbb E(\tau_s-\tau_s\circ R)^2
 \le \tfrac12\,\mathbb P\{\#\{\kappa_T(y):y\in\mathcal K_{s+1}(1)\}\ge2\}.
$$
Apply (INS1). The remaining case $s+1=T$ follows by boundedness, proving (INS2).

**First gap.** The exponent obtained for (INS2) is strictly less than one. For $n$ successive separating cuts this gives a bound $C n^{2-\theta}$ for the variance of the sum of the clocks. It does not resolve the large overlap obstruction of [Proposition 7](obstruction.md). The estimates do not provide the sign of the unprojected adjacent covariance.

