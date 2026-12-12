# The number of competing terminal columns

Take independent uniform weights on $\mathbb Z^2$. A step of an up-right path increases one coordinate by one. A level means the sum of coordinates. For a positive integer $T$, each terminal $y=(j,T-j)$ has index $j$. Put
$$
 P(j)=\max_{x}\bigl(H(x,j)+L(x,(j,T-j))\bigr),\qquad
 N(u)=\#\{j:P(j)\geq\max_l P(l)-u\}.
$$
Here $x$ ranges over a nonempty finite set of starts at level zero, and $j$ over a nonempty finite set $J$ of indices at level $T$. The rewards $H(x,j)$ are deterministic real numbers or $-\infty$, with each $j\in J$ reachable from some $x$ with finite reward. The score $L$ is the maximum of the sum of vertex weights over the path with its final vertex omitted, and is $-\infty$ for inaccessible pairs. Let $M=\#J$. Independence of the field from $H$ and the two sets is enough by conditioning.

**Theorem 22. Author proof pending checks.** There is a universal constant $C$ such that if $M\leq T+1$, then for all integers $k\geq1$ and all real $u\geq0$,
$$
 \|N(u)\|_k\leq (2k)^C \log(3M)^{C(1+u)}.
 \tag{INE1}
$$
If $M>T+1$, then replace the right side by $(1+M/(T+1))$ times that bound.

In the first bound we assume $M\leq T+1$. For a single start this restriction is automatic. The proof uses boosts of independent weights like the marking argument of [15, (AT29)](../../results/15-all-lengths/proof.md) but here the score of each tested path is increased by a finite amount.

The idea is to test a separated tuple of terminal sites within $u$ of the maximum. At each target we raise the weights in a backwards cone, increasing a path to this target by between $u+1$ and $u+2$. All the targeted terminals then beat every terminal outside a small neighborhood of this tuple. The image of this event therefore determines the tuple up to local choices. The cost of changing the measure is controlled by Cauchy–Schwarz. Its second factor uses the change of variables in the opposite direction and returns to the same count with threshold $2u+3$. Distributing the change over successive annuli ensures that this cost grows at most exponentially in $u$.

## Proof

First suppose that $M\leq T+1$. Constants below are numerical, except where dependence is explicitly indicated.

**Step 1. The change of variables, proved.** Write $r=4^l$ with
$$
 l=\left\lceil C_0(1+u+\log(2k)+\log\log(3M))\right\rceil ,
$$
where $C_0$ is a sufficiently large universal constant. If $r>T$, then $N(u)\leq M\leq r+1$. In what follows suppose $r\leq T$. Set $\phi(t)=t(1-t)$ for $0\leq t\leq1$. For each $j\in J$ choose one maximizing path in $P(j)$ by a fixed ordering. Write $\omega_{j,s}$ for its weight $s$ steps before the terminal. With probability at least $1-M^{-k}$, simultaneously for all $j$,
$$
 c_0\leq S_j=\sum_{\sqrt r\leq s<r}
       \frac{\phi(\omega_{j,s})}{s\log r}\leq1
 \tag{INE2}
$$
for some universal $c_0>0$.

Indeed for every dyadic $d$ from $\sqrt r$ through $r/2$, there are at most $2^{2d}$ path segments of $2d$ steps backwards from a fixed terminal. On each, the weights at distances $d\leq s<2d$ are independent. For each fixed small $\delta>0$, the probability at least half of those sites have $\phi(\omega)<\delta$ is at most $2^d(4\delta)^{d/2}$. Take $\delta$ so that multiplying this bound by $2^{2d}$ gives at most $e^{-d}$. Sum over $j$ and $d$, using $\sqrt r\geq C(k+1)\log(3M)$ for large $C_0$. On the complementary event each dyadic interval contributes at least $\delta/(4\log r)$ and there are $l$ intervals. The upper bound follows by the harmonic sum since $\phi\leq1/4$.

Split $[c_0,1]$ into at most $C(1+u)$ intervals of width at most $c_0/(1+u)$, with ties assigned deterministically. Given the interval of $S_j$, let $b$ be its lower endpoint and $\lambda=(1+u)/b$. Change all weights in the backwards cone of $j$, at distances $\sqrt r\leq s<r$, by the map
$$
 f_\gamma(t)=t+\gamma\phi(t),\qquad \gamma=\frac{\lambda}{s\log r}.
 \tag{INE3}
$$
Then $\gamma\leq1/2$ by increasing $C_0$. The maps are increasing differentiable bijections of $[0,1]$. The old maximizing path gains $\lambda S_j\in[u+1,u+2]$. Applying the inverse maps instead, to the original configuration, lowers the score of this path by at most $u+3$. Indeed
$$
 0\leq t-f_\gamma^{-1}(t)
   \leq\gamma\phi(t)+\gamma^2/4 ,
$$
since $\phi$ has Lipschitz constant one and is at most $1/4$. The sum of the squared coefficients along this path is at most $C(1+u)^2/(\sqrt r\log^2 r)\leq1$. For the cost of changing all weights in the cone, the $s+1$ possible columns at distance $s$ give
$$
 \sum_{\text{cone}}\gamma^2\leq C \frac{(1+u)^2}{\log r}.
 \tag{INE4}
$$

**Step 2. A moment inequality, proved.** Consider an ordered $k$-tuple $\mathbf j$ of indices with pairwise distances at least $4r$ and a vector $\mathbf b$ of $k$ interval labels as in Step 1. Let $E_{\mathbf j,\mathbf b}$ denote the event that all these terminals are counted by $N(u)$ and their path sums $S_j$ have the given labels. Use $F$ for the simultaneous map of (INE3) on the $k$ disjoint cones. It is a deterministic bijection for this tuple and these interval labels. Take the finite product of all weight coordinates in the paths and all cones, and let $\mathbb P$ denote its uniform probability. For $E=E_{\mathbf j,\mathbf b}$, with $D(x)$ the Jacobian determinant of $F$ at the weight field $x$,
$$
 \begin{aligned}
 \mathbb P(E)^2&\leq\mathbb P(F(E))\int_E D(x)^{-1}dx\\
 &\leq \exp\{C k(1+u)^2/\log r\}
            \mathbb P(F(E))\mathbb P(F^{-1}(E)).
 \end{aligned}\tag{INE5}
$$
The first line uses Cauchy–Schwarz on $E$ with factors $D(x)^{1/2}$ and $D(x)^{-1/2}$. For the second line compare $D(x)$ to $D(F^{-1}(x))$.
 At each changed site the function $\log f_\gamma'$ has Lipschitz constant at most $4\gamma$ and the inverse map moves the site by at most $\gamma/4$. Hence the log determinants differ by at most the sum in (INE4) over all cones. Integrating $D(F^{-1}(x))^{-1}$ on $E$ gives $\mathbb P(F^{-1}(E))$.

For fixed $\mathbf b$, the two sums over ordered tuples satisfy
$$
 \sum_{\mathbf j}\mathbb P(F(E_{\mathbf j,\mathbf b}))\leq k!(2r+1)^k,
 \qquad
 \sum_{\mathbf j}\mathbb P(F^{-1}(E_{\mathbf j,\mathbf b}))
               \leq\mathbb E N(2u+3)^k .
 \tag{INE6}
$$
For the first sum, take a field in a forward image. Each targeted terminal has score strictly higher than the old maximum. Every terminal at distance at least $r$ from all targets has unchanged score, since a path touching a changed coordinate would have to end at distance less than $r$ from some target. Select the new highest scoring terminal, breaking ties by increasing index, and then remove all terminals within $2r$ of it. There is a unique target within distance $r$ of the selected one. All terminals within distance $r$ of this target have been removed, and none of the other targets has been removed, by their separation. Repeat. After $k$ selections each target is within $r$ of a different selected site. These sites depend only on the field in the image, proving the first count. For the second sum the inverse maps decrease every coordinate. Each targeted path loses at most $u+3$, since in the last $r$ levels it avoids the other cones. The global maximum cannot increase, proving the second count.

![Three disjoint cones and neighborhoods for removal](competitors.svg)

The cones end on a common level. The first selection in the middle cone's range removes its whole target interval while leaving the other two targets available.

**Step 3. Iteration, proved.** When $N(u)\geq16kr$, the number of ordered $k$-tuples of counted indices separated by at least $4r$ is at least $(N(u)/2)^k$. After each choice, fewer than $8r$ indices are forbidden by that choice. The contribution of the failure of (INE2) to the $k$th moment is at most one. Thus
$$
 \mathbb E N(u)^k\leq(16kr)^k+1+
               2^k\sum_{\mathbf b}\sum_{\mathbf j}\mathbb P(E_{\mathbf j,\mathbf b}).
$$
For each $\mathbf b$ use Cauchy–Schwarz on the sum of the square roots from (INE5), with (INE6). The number of choices of $\mathbf b$ is at most $(C(1+u))^k$. Using $k!\leq k^k$, $\log r\geq1+u$ and $N(2u+3)\geq1$, we obtain, with $Q(u)=\log\|N(u)\|_k$,
$$
 Q(u)\leq C\big(1+u+\log(2k)+\log\log(3M)\big)+\tfrac12 Q(2u+3).
 \tag{INE7}
$$
This estimate holds also in the case $r>T$ by the initial trivial bound. Iterate $n=\lceil\log_2\log(3M)\rceil$ times, using the thresholds $u_j=2^j(u+3)-3$. The final term is at most $2^{-n}\log M\leq1$. Each contribution $2^{-j}(1+u_j)$ is at most $u+3$, and the other terms are summed by a geometric series. Thus
$$
 Q(u)\leq C\big(\log(2k)+(1+u)\log\log(3M)\big)
$$
with adjusted constant, since $\log\log(3M)\geq\log\log3>0$.

If $M>T+1$, subdivide $J$ into $\lceil M/(T+1)\rceil$ groups of size at most $T+1$. An index counted globally must be counted within its group. Apply the bound just obtained to each group and sum in $L^k$.

## An application to the admissible paths

**Corollary 23. Author proof pending checks.** At each direction and cut considered in [the clock construction](clock-basins.md), write $\mathcal K_T$ for the set of terminal vertices at level $T$ accessible from zero by steps with Busemann increment less than one. Conditional on the field on and above level $T$, for every integer $k\geq1$ we have almost surely
$$
 \|\#\mathcal K_T\|_k\leq (2k)^C\log(3T+3)^C.
 \tag{INE8}
$$
Here the norm on the left uses the conditional law.

**Proof.** Set the reference at $(0,T)$ and use the terminal heights as rewards. Below level $T$ the fractional labels are independent uniforms given the terminal data, by the descending recursion [in (IP2)](labels.md). A step to a child is optimal in the integer recursion precisely when its increment lies in $[0,1)$. Indeed the integer difference between the heights minus the ascent indicator is exactly the integer part of this nonnegative increment. Thus $\mathcal K_T$ consists of all integer maximizing terminals. The [forward construction (IP3)–(IP4)](labels.md) applies with a last step to a terminal on the common level. Specifically for a terminal of real height $h_j$ the integer score from zero is
$$
 \left\lfloor h_j+\max_{z\to j}F^0_z\right\rfloor,
$$
where the maximum ranges over reachable predecessors, and the field $F^0$ below the terminal level is generated by independent uniforms with both endpoints included. The scores before taking floors have exactly the conditional law of $(P(j))_{j\in J}$ with these terminal rewards. A maximizing floor forces a score within one of the largest unrounded value. Apply (INE1) at $u=1$ and $M=T+1$.

## Scope

A membership count does not control the diameter of this terminal set. Even two competing terminals can be far apart. The count also leaves open the dependence between the conditional means of successive blocks in [06, (I3)](../../results/06-idle/proof.md).
