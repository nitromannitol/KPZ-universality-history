# The mean of the ordinary maximum at every height

Take independent uniform $[0,1]$ weights. Let $g$ be the last-passage shape with $L$ omitting the last vertex, and write $f(t)=g(t,1-t)$. At a fixed interior differentiability point $t$ let $\mu=\nabla g(t,1-t)$. For integers $m\geq1$, $x\in\mathbb Z$ and $j\geq0$ put
$$
 R_{m,x}(j)=L((x,0),(x+j,m-1))+\omega_{(x+j,m-1)}-\mu_1 j-\mu_2m,
 \qquad U_{m,x}=\max_{j\geq0}R_{m,x}(j).
$$
Write $J_{m,x}$ for the maximizing displacement $j$, and omit $x$ when $x=0$. Let $b_m=-\mathbb E U_m$, $D_m=\mathbb E|U_m|$.

**Theorem 1.** Proved at author level, pending check. For every such $t$ there is $c=c(t)>0$ with
$$
 b_m\geq c D_m\qquad(m\geq1).
\tag{ME1}
$$
If also $f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2$ for every $u\in[0,1]$ and some $\kappa>0$, then there are $c,\eta>0$ depending only on $t,\kappa$ such that
$$
 b_m\geq c m^{1/5+\eta}\qquad(m\geq1).
\tag{ME2}
$$

The second estimate uses the ordinary lower bound [17, (OT3)](../../results/17-variance-power/ordinary.md). This includes the direction of [01, Corollary 2](../../results/01-moments/proof.md) with $\kappa=1$. The first estimate uses neither a rate of departure from the supporting line nor the conclusions of 17. Its inputs are the ordinary shape approximation [01, (M3)](../../results/01-moments/proof.md), the ordinary strategy bound in [03, Step 1](../../results/03-exits/proof.md), the decreasing conditioning on the complement of a maximizing path as in [12, proof of (PM6)](../../results/12-period/proof.md), and the log-concavity of distribution functions as in [15, proof of (AT5)](../../results/15-all-lengths/proof.md).

Consider successive independent slabs of the same height. The path taking the ordinary maximum separately in each slab has independent scores. As in [the comparison of separated paths](separation.md), a second path can first separate from this one and then collect higher scores in several later slabs. To obtain separation we take quantiles of the optimizing displacement. The cost of reaching either tail of the displacement distribution can be bounded in terms of score quantiles. On later slabs the needed near-independence follows by conditioning on the maximizing path and using planarity. Thus a fixed gap between two central score quantiles forces a gain from combining a fixed number of slabs.

The mean absolute score may in principle be large because of a small probability of very large positive scores. We compare the maximum to sums of independent copies at several dyadic lengths. For a symmetric variable the expected absolute value of a sum of two copies is twice its first absolute moment minus the expectation of the smaller absolute value. This loss involves the square of a tail probability. We bound it by the gains just obtained at later lengths with summable weights. The sum of all the gains per slab is bounded by $b_m$.

## Proof

**Step 1. Basic bounds, proved.** The horizontal supporting coefficient satisfies $\mu_1>1/2$ as in [01, Step 1](../../results/01-moments/proof.md) by the near-axis expansion and concavity. Thus the supporting plane exceeds the shape by at least a fixed positive multiple of $j$ for $j>Cm$, by continuity and homogeneity. By [01, (M3)](../../results/01-moments/proof.md), the optimizing displacement has exponential tail above a large multiple of $m$. Indeed the score at displacement zero is at least $-\mu_2 m$ and one can sum the upper tails for all larger displacements. The scores have finite second moments and the maximizing paths exist and are unique almost surely. The same properties hold for maximization over each fixed nonempty subset of displacements, with the tail threshold allowed to depend on one displacement in that set. Distinct candidate paths have different sets of counted vertices and the weights are continuous.

The strategy bound in [03, Step 1](../../results/03-exits/proof.md) gives $\mathbb E U_m\leq0$ using just support by the plane. Alternatively this follows by concatenating independent maximizing paths in many slabs of height $m$, applying the law of large numbers to the scores and displacements and the shape bound (M3) uniformly at displacements up to a large fixed multiple of the total height. Testing $j=\lfloor mt/(1-t)\rfloor$ gives $D_m\leq2\mathbb E U_m^-\leq C\sqrt{m\log(2m)}$ by (M3) and the local Lipschitz bound on $g$ at the chosen interior direction. In particular $D_m=o(m)$.

For every integer $k\geq1$, let $S$ be the score of the path from zero taking the ordinary maximum separately in each of $k$ successive slabs of $m$ rows. The first column in the next slab is the last column in the previous one. The last vertical step in every slab is charged by $\mu_2$ and its destination weight is counted in the next slab if present. Conditional on preceding slabs, the next score has the original law of $U_m$ by translation, so $S$ is a sum of $k$ independent copies. We have
$$
 U_{km}\geq S,\qquad \mathbb E(U_{km}-S)=k b_m-b_{km}.
\tag{ME3}
$$

**Step 2. A gain from separated score quantiles, proved.** Fix $0<p<1/4$, $\delta>0$, $\eta=p^2/100$ and $M\geq1$. We claim that there are $c_0>0$ and an integer $K\geq1$ depending only on these parameters and the direction with the following property. Let $s\geq1$ be an integer, $H\geq1/4$ and $a\in\mathbb R$. Suppose
$$
 \mathbb P(U_s\leq a-\delta H)\geq p,\qquad
 \mathbb P(U_s\geq a+\delta H)\geq p,\qquad
 \mathbb P(|U_s-a|>M H)\leq\eta/8.
\tag{ME4}
$$
Then
$$
 2^K b_s-b_{2^K s}\geq c_0 H .
\tag{ME5}
$$

For the proof let $l,u$ be the lower quantiles of $J_s$ of ranks $\eta,1-\eta$. Thus $\mathbb P(J_s\leq l)\geq\eta$, $\mathbb P(J_s\geq u)\geq\eta$ and $\mathbb P(J_s\notin[l,u])\leq2\eta$. Write $d=u-l$. For either set of displacements $[0,l]$, $[u,\infty)$ let $W$ denote its restricted maximum from zero. We have
$$
 \mathbb P(W\geq a-MH)\geq 7\eta/8,\qquad
 \mathbb P(W>a+MH)\leq\eta/8.
$$
Indeed the unrestricted winner belongs to the indicated set with probability at least $\eta$, and $W\leq U_s$. As in [15, Step 1](../../results/15-all-lengths/proof.md), the distribution function of $W$ is log-concave. For a finite maximum its sublevel sets are intersections of half-spaces with a cube and the claim follows by Brunn–Minkowski. Exhaust the infinite set by increasing finite subsets. The law is continuous by the additive initial uniform. Applying the secant bound to the logarithm of the distribution function at $a-MH$ and $a+MH$ gives
$$
 \mathbb P(W<a-C_1 H)\leq\eta/4
\tag{ME6}
$$
for a fixed $C_1=C_1(M,\eta)$. In fact the secant slope is at least $\log((1-\eta/8)/(1-7\eta/8))/(2 M H)$ when the first value of the distribution function is positive.

Choose a sign $\sigma$ and a displacement $j_*$ with
$$
 \mathbb P(U_s\leq a-\delta H,\ \sigma(J_s-j_*)\leq0)\geq p/2,\qquad
 \mathbb P(U_s\geq a+\delta H,\ \sigma(J_s-j_*)\geq0)\geq p/2.
\tag{ME7}
$$
Take a median of $J_s$ conditional on the low score, then take the sign retaining at least half of the high scores. If $d=0$, instead take $\sigma=1$ and $j_*=l=u$. In that case the probability of a different displacement is at most $2\eta$, which gives both inequalities.

**Step 3. The comparison in a single slab, proved under (ME4).** For fixed starts $x,x'$ with $\sigma(x'-x)>d$, consider the unrestricted maximizing path $P$ from $x$ and the unrestricted maximizing path $P'$ from $x'$. All optimizing displacements in the next comparison are relative to their own starts. The event $A$ is the low event on the left of (ME7) at $x$. Let $B$ be the existence at $x'$ of a path with score at least $a+\delta H$ and displacement $j$ satisfying $\sigma(j-j_*)\geq0$. We claim
$$
 \mathbb P(A\cap B)\geq\mathbb P(A)\mathbb P(B)-4\eta\geq p^2/8 .
\tag{ME8}
$$

The probability that $P$ and $P'$ meet is at most $4\eta$. Indeed after meeting they have the same optimal suffix since the remaining objective differs only by an additive constant. Their endpoints differ if both displacements are in $[l,u]$. The maximizing path from $x'$ subject to the displacement constraint of $B$ is weakly to the right of $P'$ for $\sigma=1$, and weakly to its left for $\sigma=-1$. If the unconstrained displacement satisfies the constraint, then there is no change. Otherwise the terminal point moves in the indicated direction. For paths from a common start the order follows from uniqueness of the optimal prefix to every vertex, since two paths cannot meet after splitting. In particular if $P,P'$ are disjoint, then this constrained optimizer avoids $P$.

Given $P$ and the weights on $P$, the conditional field of remaining weights is product conditioned on a decreasing event. Indeed for fixed weights on a fixed candidate path the constraints that all other paths score no higher are decreasing in the remaining weights. Thus the conditional probability of some path as in $B$ avoiding $P$ is at most $\mathbb P(B)$. Use Harris's inequality for the increasing existence event on the remaining sites, followed by removal of the restriction to avoid the prescribed path. The inequality extends to countably many sites by finite conditioning and convergence in second norm, or by exhausting the candidate families. One can integrate over the fixed path weights and sum over paths, discarding ties of probability zero. Since $A$ is known from $P$ and its weights,
$$
 \mathbb P(A^c\cap B)\leq \mathbb P(A^c)\mathbb P(B)+\mathbb P(P\cap P'\ne\varnothing).
$$
This proves (ME8). In particular on the event $A\cap B$ the comparison path from $x'$ may use the constrained maximizing path. Its signed separation from the path taking the ordinary maximum at $x$ cannot decrease, and it gains at least $2\delta H$ in score.

![The constrained optimizer stays beyond the unrestricted optimizer](mean.svg)

The light path from the right start is unrestricted. Moving its terminal column to the right preserves disjointness from the marked path on the left. The same ordering with all inequalities reversed applies to a left constraint.

**Step 4. Starting the comparison, proved under (ME4).** Run the path taking the ordinary maximum separately in successive slabs of height $s$. Start a comparison path from the same site. If $d>0$ and $\sigma=1$, require on the first slab that the first path has displacement at most $l$ and score at most $a+M H$. Take the second path maximizing over displacements at least $u$ and require its score to be at least $a-C_1 H$. The simultaneous event has probability at least $\eta-\eta/8-\eta/4\geq\eta/2$ by (ME4) and (ME6). The same holds with the displacement constraints exchanged for $\sigma=-1$. Repeat with fresh weights on the second slab from the two new starts. These probability bounds hold conditionally whatever the two starts, by the union bound and translation. Thus with probability at least $(\eta/2)^2$ the signed separation after two slabs is at least $2d$ and the comparison path has lost at most $2(M+C_1)H$ in total.

When $d=0$, extend the first path one horizontal step at the end of its first slab before taking the last vertical step. This gives a comparison path separated by one column and at cost at most $\mu_1\leq4\mu_1 H$, since the extra weight is nonnegative. This case uses only one preliminary slab.

Choose $K$ so large that
$$
 (2^K-2)2\delta \geq 1+2(M+C_1)+4\mu_1.
$$
On each remaining slab up to $2^K$ slabs require the event in (ME8) and take the comparison path specified there. At each step the signed separation remains greater than $d$. The conditional probability of success is at least $p^2/8$ by independence of the next slab. On all the successes the comparison path wins by at least $H$. This event has probability bounded below by a fixed positive number, and the longer maximum always dominates the first path. Applying (ME3) proves (ME5).

**Step 5. A scale for independent sums, proved.** Return to an arbitrary height $m$. Use a prime for an independent copy and set
$$
 Y_m=U_m-U'_m,\qquad F_m=\mathbb E|Y_m|,\qquad
 L_m=\mathbb E\min(|Y_m|,|Y'_m|),\qquad g_m=2b_m-b_{2m}.
$$
In $L_m$ the variable $Y'_m$ uses two more independent copies. The two-copy coupling (ME3) applied independently twice gives
$$
 F_{2m}\geq 2 F_m-L_m-2g_m .
\tag{ME9}
$$
Indeed the difference of two independent sums of two copies has the law of $Y_m+Y'_m$. Conditional on their absolute values the two signs are independent fair signs. Averaging gives $\mathbb E|Y_m+Y'_m|=\mathbb E\max(|Y_m|,|Y'_m|)=2F_m-L_m$.

Define
$$
 p_m(r)=\mathbb E\min(1,Y_m^2/r^2),\qquad
 p_m(H_j)=2^{-j}\quad(j\geq1).
$$
The function on $r>0$ is continuous and decreases from one to zero. It decreases strictly since $\mathbb P(0<|Y_m|<r)>0$ for each $r>0$, by continuity of the law of $U_m$ and positive mass in some interval of length $r$. The density of $Y_m$ is at most one due to the independent initial uniform, so $H_j\geq1/4$. Also $H_j\leq 2^{j/2}\|Y_m\|_2$. Integrating the squared tail of $|Y_m|$ on $[0,H_1)$ and the successive intervals $[H_{j-1},H_j)$ gives
$$
 L_m\leq 4\sum_{j\geq1}4^{-j}H_j.
$$
Let $\mathcal J$ consist of all $l\geq1$ with $H_{l+i}\leq 2^{3i} H_l$ for every $i\geq0$. For each $j\geq1$ choose an $l\geq j$ maximizing $2^{-3l}H_l$ among these indices, possible by the second moment bound. This $l$ belongs to $\mathcal J$, and
$$
 4^{-j}H_j\leq 2^{-(l-j)} 4^{-l} H_l.
$$
Summing over $j$ grouped at their chosen $l$ gives
$$
 L_m\leq8\sum_{j\in\mathcal J}4^{-j}H_j .
\tag{ME10}
$$

Fix $j\in\mathcal J$ and write $H=H_j$, $k=2^j$. Take $S$ as in (ME3) with this $k$, let $S'$ be an independent copy and let $y$ be a median of $S$. For $t_0\geq1$, truncating the independent symmetric summands of $S-S'$ at absolute value $t_0 H$ gives
$$
 \mathbb P(|S-S'|>t_0 H)\leq k p_m(t_0 H)\leq 2 t_0^{-1/3}.
\tag{ME11}
$$
For the first bound sum the probabilities of exceeding the cutoff, then use Chebyshev for the sum of the summands times the indicators of being within the cutoff. For the second take $i=\lfloor(\log_2 t_0)/3\rfloor$ and use $H_{j+i}\leq t_0 H$. By independence and the median property this implies $\mathbb P(|S-y|>t_0 H)\leq4 t_0^{-1/3}$.

There is also a fixed lower bound
$$
 \mathbb P(|S-S'|\geq H/2)\geq1/96 .
\tag{ME12}
$$
Indeed let $Y_1^*,\ldots,Y_k^*$ be the independent copies of $Y_m$ making up $S-S'$ and set $Q=\sum_i \min(1,(Y_i^*/H)^2)$. Then $\mathbb E Q=1$ and $\mathbb E Q^2\leq2$ by independence. Cauchy–Schwarz on $Q\mathbf1_{\{Q\geq1/2\}}$ gives probability at least $1/8$ that $Q\geq1/2$. On this event the sum of squares of the $Y_i^*$ is at least $H^2/2$. Given their absolute values, the sum with independent fair signs has second moment this sum of squares and fourth moment at most three times its square. The same Cauchy–Schwarz bound for its squared value gives conditional probability at least $1/12$ of an absolute value at least $H/2$.

**Step 6. Charging the loss to the gains, proved.** Use the constants of Step 2 with $p=1/1000$, $\delta=1/16$ and a fixed sufficiently large $M$ as below. For every $j\in\mathcal J$ we claim
$$
 H_j\leq C\,2^j\sum_{s=0}^{j+K-1}2^{-s-1}g_{2^s m}.
\tag{ME13}
$$
For $H=H_j$, $k=2^j$ write $G=U_{km}-S\geq0$. The coupling gives
$$
 \mathbb E G=k b_m-b_{km}
     = k\sum_{s=0}^{j-1}2^{-s-1}g_{2^s m}.
$$
Thus if $\mathbb E G\geq 10^{-5} H$, then (ME13) follows. Otherwise $\mathbb P(G>H/8)\leq8\cdot10^{-5}$. By (ME12) at least one of the two probabilities of $S\leq y-H/4$ and $S\geq y+H/4$ is at least $1/384$. Indeed $\mathbb P(|S-y|\geq H/4)\geq1/192$ by a union bound using $S'$. In the first case $U_{km}$ has probability at least $p$ below or at $y-H/8$ and probability at least $1/2$ above or at $y$. In the second case it has probability at least $p$ below or at $y+H/8$ and at least $p$ above or at $y+H/4$. Thus we have the two central bounds in (ME4) using the midpoint $a$ of the corresponding thresholds. In both cases $|a-y|\leq H$. By (ME11) and Markov's inequality for $G$,
$$
 \mathbb P(|U_{km}-a|>MH)\leq
 4((M-1)/2)^{-1/3}+2\cdot10^{-5}/(M-1)
$$
for $M\geq3$. Fix $M$ large enough that this is at most $\eta/8$ for $\eta=p^2/100$. The length $s=km$ then satisfies all of (ME4), so
$$
 c_0 H\leq 2^K b_{km}-b_{2^K km}
      =2^K k\sum_{s=j}^{j+K-1}2^{-s-1}g_{2^s m}.
$$
This proves (ME13) in the remaining case.

Substitution into (ME10) and summation of the geometric tail in $j$ give
$$
 L_m\leq C\sum_{s\geq0}4^{-s}g_{2^s m}.
\tag{ME14}
$$
In fact the coefficient of $2^{-s}g_{2^s m}$ is bounded by a constant times $\sum_{j\geq\max(1,s-K+1)}2^{-j}\leq C(K)2^{-s}$.

**Step 7. The first moment, proved.** Since $F_{2^i m}\leq 2D_{2^i m}=o(2^i)$ for fixed $m$ by Step 1, iteration of (ME9) followed by (ME14) yields
$$
 \begin{aligned}
 F_m
 &\leq \sum_{i\geq0}2^{-i-1}(L_{2^i m}+2g_{2^i m})\\
 &\leq C\sum_{i,s\geq0} 2^{-i}4^{-s}g_{2^{i+s}m}
 \leq C'\sum_{r\geq0}2^{-r}g_{2^r m}
 \leq 2 C' b_m.
 \end{aligned}
$$
The coefficient bound follows by summing $2^{-s}$ for $0\leq s\leq r$. All gains are nonnegative by (ME3), and the final sum telescopes. Conditional Jensen gives $D_m\leq b_m+F_m$, proving (ME1). Apply (OT3) to obtain (ME2).

## What remains

Open. The estimate for $b_m$ does not bound the mean cost to a deterministic terminal column by $b_m$. The one-sided covariance estimate [in (PW2)](power.md) and the Brownian functional limit remain open.
