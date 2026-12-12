# Failure of the natural Gordin condition for Pareto vertex weights

Let the vertex weights be i.i.d. on $[1,\infty)$ with
$$
\mathbb P(\omega_0>u)=u^{-21/4}\qquad(u\ge1).
$$
The law has zero top mass and a finite moment of order $26/5>5$. Use the horizontal mean label $b$ and cocycle $B^b$ of [Lemma 12](slopeslab.md). In particular $b$ runs over the interval of possible interior horizontal means via the continuous, strictly monotone change from the tangent label $f'(t)$. Define
$$
I_i^b=B^b(ie_1,(i+1)e_1),\qquad X_i^b=I_i^b-b
$$
and the natural predictor norms
$$
\begin{aligned}
P_b^+(n)&=\left\|\mathbb E\left[\sum_{i=0}^{n-1}X_i^b\,\middle|\,\sigma(I_j^b:j<0)\right]\right\|_2,\\
P_b^-(n)&=\left\|\mathbb E\left[\sum_{i=-n}^{-1}X_i^b\,\middle|\,\sigma(I_j^b:j\ge0)\right]\right\|_2 .
\end{aligned}
$$

**Theorem 13. Proved, author claim pending review.** There is a dense countable intersection of open subsets of the interval of horizontal mean labels on which the supporting direction is a singleton outside every closed nontrivial flat edge and, in both orientations, for every $0\le a<3/8$,
$$
\limsup_{j\to\infty}2^{-aj}P_b^\pm(2^j)=\infty . \tag{LC50}
$$
In particular neither version of the natural Gordin condition [R37, (HL5) and Remark 3.1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) holds, and [the predictor estimate (J1)](../projective/REPORT.md) fails even at exponent $1/3$ for these labels. This is an obstruction for the stated heavy-tailed law. It does not decide the Brownian limit or imply failure of the Maxwell-Woodroofe summability condition. The proof does not use the conditional theorems of R37.

## Proof

**Step 1. Consequences of a uniform predictor estimate, proved.** Fix an orientation and $0<a<3/8$. Suppose there were a closed interval $J$ of horizontal means with positive length and a constant $C_0$ for which
$$
P_b^\pm(2^j)\le C_0 2^{aj}\qquad(b\in J,\ j\ge0) \tag{LC51}
$$
in this orientation. Use the sequence $(X_i^b)_i$ in the forward case and $(X_{-1-i}^b)_i$ in the reverse case. The hypotheses of [Lemma 11](stopping.md) hold uniformly in $J$, since $I_i^b\ge\omega_{ie_1}\ge1$ by recovery and the second moments are bounded by [Theorem 1](moments.md) on the corresponding compact set of slopes. The lemma gives (LC43), so all estimates of [Lemma 12](slopeslab.md) apply.

For each sufficiently large integer $m$ let $\delta=|J|/m$. Partition $J$ into $m$ cells of length $\delta$. The mass of a cell $[b,b+\delta]$ will mean $\rho_b-\rho_{b+\delta}$. Each mass is at least $(\delta/2)^3$ by (LC46). Their sum is at most a constant independent of $m$. We can find a central cell and its neighbors, writing the labels as $b_j=b_0+j\delta$ for $-5\le j\le3$, such that with $\rho_j=\rho_{b_j}$,
$$
w=\rho_0-\rho_1\le\delta\log^2 m,\qquad
\rho_{-5}-\rho_3\le 16w . \tag{LC52}
$$
To see this, exclude all cells of mass above $\delta\log^2 m$ and all cells within $\lceil 40\log_2 m\rceil$ indices of any excluded heavy cell or of an endpoint. This removes only $O(m/\log m)$ cells. Start at one of the remaining cells. If any of its five neighbors on either side has more than twice its mass, move to that neighbor. There can be no more than $4\log_2 m$ such moves for large $m$, by the lower bound on the starting mass and the common upper bound on all masses. Consequently the procedure stops at a light cell with all needed neighbors and with each neighboring mass at most twice its own. Summing over the eight cells from index $-5$ through 2 gives (LC52).

Choose $\epsilon>0$ small enough that
$$
\nu-5+(\nu-2)\epsilon < 1-2a+(2-2a)\epsilon,
\qquad \nu=21/4.
\tag{LC53}
$$
Such a choice exists since $1-2a>1/4$. Define
$$
N=\lfloor\delta^{-2-\epsilon}\rfloor,\qquad M=\delta N .
$$
For each integer height $T$ with $N/w\le T\le2N/w$ we have $\log(2T)=O(\log m)$ by the lower bound on $w$. For $-4\le j\le2$, (LC44) and (LC52) give, uniformly in the chosen cells and heights,
$$
Y_{b_j}\le C N,\qquad D_{b_j}\le C\sqrt N\log^{5/2}m=o(M). \tag{LC54}
$$
In particular for any $-4\le i<j\le2$, (LC45) gives
$$
\mathbb P(K_{b_i}<\rho_j T-N/12)
+\mathbb P(K_{b_j}>\rho_i T+N/12)=o(1).
\tag{LC55}
$$

**Step 2. Choice of a distant site and crossings, proved.** Take any candidate site $y=(u,T)$ with $T$ as above and integer $u$ satisfying
$$
\rho_1 T+wT/3\le u\le\rho_0 T-wT/3.
\tag{LC56}
$$
There are at least $cN^2/w$ such sites. Set $l=\lfloor N/100\rfloor$. Write $x_i=ie_1$ for $0\le i\le l$. For the moment use an ordinary i.i.d. reference environment. Use also the backward cocycle $\bar B^b(v,z)$ obtained by reflecting the field by $x\mapsto-x$ and taking the same deterministic label at the reflected sites $-v,-z$. Thus its recovering paths take down or left steps. If such a path runs from $v$ to $z$, then $\bar B^b(v,z)=G(z,v)-\omega_z$.

The following conditions hold together with probability $1-o(1)$, uniformly over the candidates.

1. The first row-$T$ entrance $z_i=(q_i,T)$ of the $b_{-3}$ path from $x_i$ lies to the right of $y$ and satisfies $0\le q_i-u\le40 N$ for every $0\le i\le l$.
2. For every $0\le i\le l$ the $b_{-1}$ path from $x_i$ first enters row $T$ to the right of $y$.
3. The backward $b_2$ path from $y$ first reaches row zero in a column at least $l$.
4. For $0\le j\le40 N$, putting $z=(u+j,T)$, we have
$$
|B^{b_{-3}}(z,y)+b_{-3}j|\le M,\qquad
|\bar B^{b_2}(z,y)-b_2 j|\le M,
\qquad \omega_y\le M .
\tag{LC57}
$$

For 1 use (LC55) from $x_0$ with the labels $b_{-3},b_0$ for the lower bound on $q_0$, and from $x_l$ with labels $b_{-4},b_{-3}$ for the upper bound on $q_l-l$. The first-entrance columns are nondecreasing in the start by planarity and uniqueness of continuation. The arithmetic uses $wT\ge N$, $(\rho_{-4}-\rho_1)T\le32N$ and $l\le N/100$. For 2 use the lower bound from $x_0$ with labels $b_{-1},b_0$. For 3 use the reflected version of (LC55) from $y$ with labels $b_1,b_2$, giving the lower bound $u-\rho_1 T-N/12\ge N/4$ on the terminal column. For 4, (LC47) in the two orientations and Chebyshev's inequality suffice since $\sqrt N\log(2N)=o(M)$. The single weight bound holds with probability tending to one. No independence between these four conditions is required.

For each $i$ the $b_{-3}$ path from $x_i$ to $z_i$ crosses the backward $b_2$ path from $y$ to row zero. Indeed their horizontal order at row zero is reversed on row $T$. Equivalently on the first common antidiagonal the first path has first coordinate at most that of the other path, and on the last common antidiagonal it has first coordinate at least that of the other. Let $v$ be a crossing vertex. Maximality of the first path and recovery of the second give
$$
G(x_i,z_i)-G(x_i,y)
\le G(v,z_i)-G(v,y)
\le \bar B^{b_2}(z_i,y).
$$
The second inequality follows by subtracting the backward cocycle from $y$ to $v$, equal to $G(v,y)-\omega_v$, from the one from $z_i$ to $v$, at least $G(v,z_i)-\omega_v$. Therefore
$$
\begin{aligned}
B^{b_{-3}}(x_i,y)-L(x_i,y)
&=G(x_i,z_i)-G(x_i,y)+\omega_y-\omega_{z_i}+B^{b_{-3}}(z_i,y)\\
&\le (b_2-b_{-3})(q_i-u)+3M
\le 203M .
\end{aligned}
\tag{LC58}
$$
Here the first equality uses recovery up to $z_i$ and the inequality uses (LC57) and $\omega_{z_i}\ge0$.

Condition 2 also gives, for each $0\le i<l$,
$$
L(x_i,y)-L(x_{i+1},y)\ge I_i^{b_{-1}} .
\tag{LC59}
$$
The $b_{-1}$ path from $x_i$ crosses a maximizing path from $x_{i+1}$ to $y$. At a crossing point concatenate the prefix of the recovering path with the suffix of the ordinary path and use domination for the other prefix, as in (LC32).

**Step 3. Insertion and positive drift on consecutive blocks, proved.** For a specific candidate $y$ take as reference field the original field with $\omega_y$ replaced by an independent copy. Mark reference quantities with hats. The conditions in Step 2 hold in this field independently of the original $\omega_y$. If $\omega_y>210 M$, then returning to the original field gives
$$
I_i^{b_{-3}}\ge \widehat I_i^{b_{-1}}\qquad(0\le i<l).
\tag{LC60}
$$
Indeed for the cocycle $B^{b_{-3}}(x_i,y)$ take the maximum over endpoints on the antidiagonal of $y$, exactly as in [Theorem 9, Step 2](slope.md). The candidate through $y$ stays at $\widehat L(x_i,y)$. Every other candidate decreases by $\omega_y-\widehat\omega_y>209 M$, strictly more than its possible excess by (LC58). Thus all these cocycles equal $\widehat L(x_i,y)$. Subtraction and (LC59) prove (LC60).

Put
$$
r=\lceil10\log(1/\delta)\rceil,\qquad
k=\lfloor N/(100r)\rfloor,\qquad B=\delta k.
$$
We use the first $rk\le l$ horizontal increments. For the reference process centered at $b_{-1}$, in each of the $r$ blocks of length $k$, all prefix and suffix sums have absolute value at most $B/4$ with probability tending to one simultaneously. In fact (LC47) for stationary horizontal sums and a union bound cost at most
$$
C r k \log^2(2k)/B^2=O(\delta^\epsilon\log^4(1/\delta)).
$$
This event and the geometric comparisons have joint probability $1-o(1)$, uniformly in the candidate site. Since $b_{-1}-b_{-3}=2\delta$, (LC60) implies in the original field, centered at $b_{-3}$, that each of the $r$ blocks has total sum at least $2\delta k-B/4\ge B$ and every prefix and suffix has sum at least $-B/4$. Denote this event of the original increments by $A$.

Write $p_M=\mathbb P(\omega_0>210M)=(210M)^{-\nu}$. For each candidate site,
$\mathbb P(A,\omega_y>210M)\ge p_M/2$ for large $m$. Intersections for distinct sites cost at most $p_M^2$ by independence of the original weights. Use inclusion-exclusion through pairs on any subfamily of size the smaller of the total count and $\lfloor1/(2p_M)\rfloor$. Then
$$
\begin{aligned}
\mathbb P(A)
&\ge c\min\{1,N^2 M^{-\nu}/w\}\\
&\ge c'\,\delta^{\nu-5+(\nu-2)\epsilon}/\log^2 m .
\end{aligned}
\tag{LC61}
$$
The last step uses the upper bound on $w$ from (LC52).

By stationarity the probability of $A$ is unchanged when one reads the blocks in the other spatial orientation with all increments reordered from last to first and takes the probability under the reversed process. In detail, the event itself is invariant under reversal of the vector of length $rk$, since both prefix and suffix bounds are required in each block. Thus in either orientation of (LC51) the intersection of all the block events required in (LC40) holds on $A$, after choosing the corresponding order. Applying (LC40) gives
$$
\mathbb P(A)\le 2^{-r}+C k B^{2a-3}
\le 2^{-r}+C' r^{2-2a}\delta^{1-2a+(2-2a)\epsilon}.
\tag{LC62}
$$
Here $B\to\infty$ and $B\le k$. By (LC53), choosing $\epsilon$ also below $1/10$, (LC62) contradicts (LC61) for large $m$. This excludes (LC51) in either orientation on every nontrivial label interval.

**Step 4. Fixed directions, proved.** For each $n$ the two functions $b\mapsto P_b^\pm(n)$ are lower semicontinuous. For fixed finite collections of horizontal increments we have $L^2$ continuity under the common-field coupling. Indeed by monotonicity the $L^1$ norm of the difference of two unit increments equals the difference of means in absolute value, and [Theorem 1](moments.md) supplies uniform higher moments on compact label intervals. A conditional $L^2$ norm of a given sum is the supremum over bounded continuous cylinder tests $g$ of the conditioning ray of
$$
\frac{|\mathbb E[S\,g]|}{\|g\|_2}
$$
with terms of zero denominator set to zero. These tests are dense by approximation on finite-dimensional marginals and increasing the finite coordinate sets. Each ratio is continuous where its denominator is positive by the finite-dimensional coupling and boundedness of $g$. Giving it value zero elsewhere makes it lower semicontinuous. The supremum has the same property.

Consequently for every integer $C_0\ge1$ and rational $a\in(0,3/8)$ the set of labels where the dyadic bounds in (LC51) hold for this fixed constant and chosen orientation is closed and has empty interior. The labels having a nontrivial supporting interval form a countable set, since each such interval contains two distinct rational points and different labels cannot share a common interior point. Exclude these labels as well as the countable union of closed sets just obtained for both orientations. The remaining dense countable intersection of open sets gives (LC50), using a larger rational exponent if necessary. Every fixed norm is finite, so unbounded ratios force infinite limit superior.

One deterministic choice uses a fixed enumeration of the excluded closed sets and of the closed intervals with rational endpoints. Begin in a compact nontrivial subinterval of the horizontal mean labels. At stage $j$ take the first rational closed interval with positive length at most $2^{-j}$ in the interior of the preceding interval and disjoint from the $j$th excluded closed set. The nested intersection yields one label in the claimed set. Its direction is the unique point of contact.

Finally, $L^2$ convergence of the conditional sums in (HL5) would make their norms bounded. By stationarity these are precisely $P_b^+(n)$. Reversal gives the other choice. This proves the claimed failures.
