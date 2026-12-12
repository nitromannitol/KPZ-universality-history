# A finite observation window for the natural predictors

All results in this note are author claims. Take the selected $[0,1]$ uniform cocycle and horizontal increments $I_i$ of [the projective report](REPORT.md). Let $\mathcal I_J=\sigma(I_i:i\in J)$, with intervals denoting sets of integers, and use $\mathsf I$ for mutual information in natural logarithms. The geometric inputs are [01](../../results/01-moments/proof.md), [11, (BA14)](../../results/11-basins/occupancy.md), [15, (AT4)](../../results/15-all-lengths/proof.md), and [20, (PF2)–(PF3)](../../results/20-profile/proof.md), [(PF16)](../../results/20-profile/exits.md). At the stated conditional scope we also use [21, (WC7)](../../results/21-counts/counts.md).

## Theorem 41. Entropy across a cut

There are $C<\infty$ and $0<\kappa<5/9$ such that for all $n\ge1$,
$$
 \mathsf I(\mathcal I_{[-n,0)}\,;\,\mathcal I_{[0,\infty)})\le C n^\kappa.
 \tag{D41.1}
$$
If at this direction, for some $0<\alpha<1$, $c_0,C_0>0$,
$$
 c_0 n^\alpha\le\mathbb E|S_n|\le C_0 n^\alpha
 \qquad(n\ge1),
 \tag{WC1}
$$
then
$$
 \mathsf I(\mathcal I_{[-n,0)}\,;\,\mathcal I_{[0,\infty)})\le C\log^2(2n).
 \tag{D41.2}
$$
In particular the conditional bound uses only one direction.

### Step 1. Two independent parts of the environment

It suffices to prove the bounds for a right block of any finite length $m\ge1$, by approximation of the right sigma algebra by increasing finite-coordinate sigma algebras. Equivalently, mutual information is the supremum over finite partitions on both sides. Partitions can be approximated in probability by finite-coordinate partitions and their finite entropies then converge.

Use the row recursion in (J7)–(J8), with $A_i$ the horizontal increments on row one, $W_i$ the weights on row zero and $J_i$ the currents. Write $X=(I_i)_{-n\le i<0}$ and $Y=(I_i)_{0\le i<m}$. Fix a deterministic integer $T_*\ge1$, specified below, and write $\rho=t_*/(1-t_*)$. Put into a variable $L$ all weights at $(x,1+r)$ with $0\le r<T_*$ and $x<\rho r$. Put into a variable $R$ all other weights at rows at least one together with all $W_i$ for $i\ge m$. Thus $L,R$ are independent and the missing fresh uniforms $W_i$, $-n\le i<m$, are independent of both. Given $L,R$ the data $A,J_m$ are fixed, and
$$
 I_i=W_i+(A_i-J_{i+1})^+,\qquad J_i=I_i+J_{i+1}-A_i.
 \tag{D41.3}
$$
Consequently the conditional law of $(X,Y)$ has density one on a set of volume one. Indeed, conditional on all coordinates strictly to its right a coordinate is uniform on a translated interval of length one. Its joint conditional differential entropy $h(X,Y\mid L,R)$ is zero.

Let $N_*=n+1+\lceil(1+\rho)T_*\rceil$. All $A_i$ with $i\ge N_*$ are known to $R$. Every up-right path from such a column avoids $L$ deterministically. Put $\epsilon=(2+n+N_*)^{-4}$. We will construct a countable-valued message $M$ consisting of the following information.
1. From $L,M$ one can recover $A_i$ for $-n\le i<0$ to absolute error $2\epsilon$.
2. From $R,M$ one can recover $A_i$ for $0\le i<N_*$ to absolute error $2\epsilon$.
3. Include $J_0$ rounded down on the grid of mesh $\epsilon$ and, when $m<N_*$, $J_m$ rounded on the same grid.

In both constructions $N_*\le C(2+n)^3$, and $H(M)$, the discrete entropy, has the bound claimed on the appropriate right side of (D41.1) or (D41.2). The content of the message may depend on the entire upper field and on fresh weights.

### Step 2. Entropy cost of a message

For such a message, given $L,M$ the support of $X$ has volume at most
$$
 (1+C(n+1)\epsilon)^n.
$$
In fact use the last identity of (D41.3) successively from the right, using the actual later coordinates of $X$ and approximating $A_i,J_0$ by the data. Each new $J_{i+1}$ has error at most $(1+2n)\epsilon$, so the allowable interval for $I_i$ has length at most $1+C(n+1)\epsilon$. For $Y$ given $R,M$ the corresponding volume bound is $(1+C(N_*+1)\epsilon)^{N_*}$, even when $m>N_*$. In that case $J_m$ is known exactly by (J8), and the coordinates at and beyond $N_*$ cost intervals of length exactly one before starting the approximation. The two volume bounds imply $h(X\mid L,M)+h(Y\mid R,M)\le C$ by comparison with the uniform laws on those supports.

For completeness the chain rule and data processing give
$$
 \begin{aligned}
 \mathsf I(X;Y)
 &\le H(M)+\mathsf I(X,L;Y,R\mid M)\\
 &= H(M)+\mathsf I(L;R\mid M)
     +h(X\mid L,M)+h(Y\mid R,M)-h(X,Y\mid L,R,M)\\
 &\le 3H(M)+C .
 \end{aligned}
 \tag{D41.4}
$$
Here $\mathsf I(L;R\mid M)\le H(M)$ by independence, and $h(X,Y\mid L,R,M)\ge-H(M)$ since conditioning on a discrete variable costs at most its entropy. These uses of differential entropy are finite. Before conditioning on $M$ the full conditional density is bounded by one, as are its marginals and their mixtures. The marginal first absolute moments bound ordinary entropies from above by comparison with products of exponential densities. The possible loss from conditioning on $M$ is finite by the assumed entropy bound.

### Step 3. Coding a block of upper increments

Use dyadic blocks of starting sites in row one with columns $[-2D,-D]$ on the left and $[D,2D]$ on the right, for $D=1,2,4,\ldots$, trimming to the needed ranges. Each block encodes the increments between consecutive columns of the closed interval. Send $A_{-1}$ and $A_0$ separately rounded down to the grid. The right receiver has the weights in its half $x\ge\rho r$ at all heights $r\ge0$ relative to row one. The left receiver has its half $x<\rho r$ up to height $T_*$ exclusive.

For a block choose a height $T$, with $0\le T\le T_*$ on the left. We can use this height whenever the recovering paths from the two endpoint starts, up to their first entrances at height $T$, deviate from their respective lines $i+\rho r$ by at most $D/2$. For $T=0$ take the starting sites themselves. By order of the recovering paths, all the paths from the block lie in the strip from the leftmost starting line minus $D/2$ to the rightmost starting line plus $D/2$. That strip stays in the assigned half.

Let $E$ be the finite set of actual entrance columns of these paths. Send $T$, the sorted list $E$, and for each $k\in E$ the rounded height $B((k,1+T),(k_0,1+T))$ with $k_0=\min E$. Each starting height relative to the same reference is the maximum over $k\in E$ of the best passage weight to $(k,1+T)$ staying in the assigned strip and first entering at that site, plus the corresponding upper height. Omit the last vertex in the passage. Use only feasible paths, or for $T=0$ use the starting site directly. Domination gives the upper bound by the actual Busemann height and the recovering path gives equality. With rounded heights this reconstructs each starting height to error at most $\epsilon$ and the desired increments to error at most $2\epsilon$.

The cost of this message, including all blocks, can be estimated by the expected length of a prefix code. Each signed integer $l$ can be sent in at most $C\log(2+|l|)$ bits, using its sign and its binary length in unary before its digits. The lengths, number of entrances and columns involved are bounded by a fixed polynomial in $2+n$ in both constructions, including the right blocks up to $N_*$. Send the counts before each list. A uniform bound on expected total bits for the height entries is
$$
 C\log(2+n)\,\mathbb E[\text{number of entries}]+C .
 \tag{D41.5}
$$
Indeed the absolute heights are bounded by a polynomial times the maximum of unit increments in a deterministic polynomial-sized box, together with $J_0,J_m$ for the two rounded currents. All these random variables have every finite moment by 01. The total number of entries is deterministically at most polynomial. On the event that the maximum exceeds $(2+n)^B$ its contribution to the expected length is bounded by a constant by a union bound and a sufficiently high moment, for fixed large $B$. On the rest, the precision $\epsilon$ only costs an additional constant multiple of $\log(2+n)$ per entry. The same argument applies to any separately rounded horizontal increments.

### Step 4. Unconditional message bound

By (PF3) of 20 there is $0<\beta<1$ with $v(n)\le C n^{2\beta}$. Enlarge $\beta$ to at least $1/2$ if needed. Hence by (BA14) of 11 the failure probability of adjacent antidiagonal paths at time $T$ is at most $C T^{-1/(1+2\beta)}$. The same bound holds for distinct first entrances to row $T$ from horizontally adjacent starts in row zero. Indeed the first path either goes immediately to the other start or gives an adjacent pair on the next antidiagonal. Failure of the entrance match then implies that the latter pair has not met by time $T-1$. Adjust constants at small $T$. By planarity the expected count of distinct entrances over $D+1$ consecutive starts is at most
$$
 1+C D T^{-1/(1+2\beta)} .
 \tag{D41.6}
$$

Choose $1<b<4/3$ sufficiently close to $4/3$ that $s=1-b/(1+2\beta)<5/9$. Put $T_*=\lfloor n^b\rfloor$. For dyadic blocks on each side restricted to the interval $[-n,n]$, take $T=\lfloor D^b\rfloor$, switching to $T=0$ if the two endpoint tests in Step 3 fail. By (AT4) in 15, $w_T\le C T^{3/4}\log^{1/4}(2T)$. Thus by (PF16) in 20 the switch probability is at most $C_p D^{-p}$ for any fixed $p$. On a switch at most $D+1$ entries suffice, so the expected count per block is bounded by $C D^s$ by (D41.6).

The remaining right increments at columns $n,\ldots,N_*-1$ are known to $R$ except on an event of probability at most $C_p n^{-p}$ for each $p$. In fact test the path from $(n,1)$ for the indicated tube up to height $T_*$. If it passes, this path and every path from any larger column stay to the right of the dividing line up to that height by order. All heights from these starts are then recovered relative to a common top reference by the same restricted maximum formula, using the entire top row of increments known to $R$. The countable maximum is attained since a recovering path is admissible. Send a success bit, and on failure send all those increments rounded. Their expected number is bounded. Summing the dyadic counts and using (D41.5) gives $H(M)\le C(n^s+\log(2+n))\log(2+n)$. Choosing any $s<\kappa<5/9$ gives (D41.1) by (D41.4).

### Step 5. Conditional message bound

Assume (WC1). Use $T_*=m(n,a)$ of (PF1) in 20 with the selected horizontal mean $a$. We use $m(d,a)$ at positive integers $d$. It is nondecreasing, $d\le w_{m(d,a)}\le C d$ by 20, Step 1, and $m(d,a)\le C d^3$ since $w_T^3\ge c T$ by (AT4).

Use all blocks through $N_*$ on the right. For a block with parameter $D$, test in order $r=1,2,4,\ldots,D$, with $T=m(D/r,a)$, and use the first successful endpoint test as in Step 3. On total failure take $T=0$. Reaching any test $r\ge2$ requires failure at $r/2$, of probability at most $C_p r^{-p}$ for every $p$ by (PF16) and $w_{m(2D/r,a)}\le C D/r$. At a fixed $r$, the unconditional second norm of the number of entrances is at most $C(1+r)$ by covering the starts by $O(1+r)$ intervals of width $w_T$ and applying (WC7). Thus the expected number of transmitted sites at this test is at most $C_p(1+r)r^{-p/2}$ by Cauchy–Schwarz. The contribution of the switch to height zero is bounded by $C_p(D+1)D^{-p}$. The entire expected count per block is bounded uniformly. The left blocks obey $T\le T_*$ by monotonicity. The right blocks may use greater heights, as the right receiver already has the whole field there.

There are $O(\log(2+n))$ blocks and each costs at most $C\log(2+n)$ in expectation by the preceding code estimate. This proves (D41.2) by (D41.4). $\square$

## Theorem 42. Window approximation

For either orientation of the row, let $X$ be the next centered block sum of length $n$, $\mathcal F_m$ the preceding $m$ observations and $\mathcal F_\infty$ the whole observed half-line. For example in the reverse orientation $X=\sum_{i=-n}^{-1}(I_i-\mu_1)$ and $\mathcal F_m=\mathcal I_{[0,m)}$. Write
$$
 b_n(m)=\|\mathbb E[X\mid\mathcal F_m]\|_2,
 \quad b_n=\|\mathbb E[X\mid\mathcal F_\infty]\|_2,
 \quad E(m)=\mathsf I(\mathcal I_{[-m,0)};\mathcal I_{[0,\infty)}).
$$
For $p>2$,
$$
 0\le b_n-b_n(m)
 \le \|\mathbb E[X\mid\mathcal F_\infty]-\mathbb E[X\mid\mathcal F_m]\|_2
 \le C_p\|S_n\|_p\left(\frac{n E(m)}m\right)^{1/2-1/p}.
 \tag{D42.1}
$$
In particular a finite observation of $m=n^7$ gives error $O(n^{-c})$ for some $c>0$ unconditionally. Under (WC1) a window $m\ge n^{1+\delta}$ for $\delta>0$ gives error $O(n^{\alpha-\gamma})$ for every $\gamma<\delta/2$.

**Proof.** Let $h_l$ be the differential entropy of $l$ consecutive increments with $h_0=0$, and $a_l=h_{l+1}-h_l$. The values are finite by the argument in Step 2 of Theorem 41. The sequence $a_l$ is nonincreasing by conditioning, with a limit $a_\infty\ge0$ since $h_l\ge0$. Both orientations have the same sequence by stationarity and the chain rule. Taking the other block arbitrarily long gives
$$
 E(m)=h_m-ma_\infty=\sum_{j=0}^{m-1}(a_j-a_\infty).
$$
For $M\ge m$, the expected relative entropy of the conditional law of the target block given $\mathcal F_M$ with respect to that given $\mathcal F_m$ is therefore
$$
 (h_{m+n}-h_m)-(h_{M+n}-h_M)
 \le n(a_m-a_\infty)\le n E(m)/m .
$$
Write $P,Q$ for these two conditional laws and $d=\int|dP-dQ|$. We have $d^2\le4 D(P\|Q)$ by Cauchy–Schwarz with square roots and $D(P\|Q)\ge-2\log\int\sqrt{dP\,dQ}$ from Jensen. At each realization
$$
 |PX-QX|\le d^{1-1/p}(P|X|^p+Q|X|^p)^{1/p}.
$$
Squaring, integrating and applying Hölder with exponents $p/(p-2),p/2$ gives the square of the last bound in (D42.1), since $d\le2$ and $2(p-1)/(p-2)>2$. Martingale convergence as $M\to\infty$ proves the estimate. For $m=n^7$ use (D41.1), $\|S_n\|_p\le C_p n$ and $p=100$, since $1-(19/9)(1/2-1/100)<0$. Under (WC1), use (D41.2), (PF3) and a sufficiently large fixed $p$. $\square$

## Lemma 43. Predicting a distant block from a whole half-line

Assume (WC1) at this direction. In either orientation place a block of $n$ increments at distance $d\ge n$ from the observed half-line. If $X$ is its centered sum and $\mathcal F$ is the whole observed half-line, then
$$
 \|\mathbb E[X\mid\mathcal F]\|_2\le C n^\alpha (n/d)^{(1-\alpha)/6}.
 \tag{D43.1}
$$
The observation can be an arbitrary function of the entire half-line. We use the same cut as in [(WC8)](../../results/21-counts/counts.md) and only change the target block's upper field.

**Proof.** For instance take target sites from $-d-n$ to $-d$ including both endpoints and observations on the right ray from zero. Choose $T=m(\lceil\sqrt{nd}\rceil,a)$ as in (PF1), so $W=w_T\asymp\sqrt{nd}$. Split the first $T$ rows at the line $x=-d/2+\rho r$. Use three independent copies of the product field, labeled 0, 1 and 2. The original variables $X,Y$ use copy 0, with $Y$ the observed ray. Define $X'$ using the left part of copy 0 below height $T$, the right part of copy 1 there and the entire upper field of copy 1. Define $Y'$ using the right part of copy 0 below height $T$, the left part of copy 2 there and the upper field of copy 0. Then $X',Y'$ are independent.

Replacing just the upper field of $X$ by copy 1 has first norm cost at most $C n W^{\alpha-1}$ by (WC7) and the triangle inequality. Changing the remaining right part makes no difference whenever the two endpoint paths in both coupled fields stay in the left part to first entrance. Indeed the heights can then be compared using the restricted maximum with common upper profile. Failure costs probability $C_p(n/d)^p$ for every $p$ by (PF16) and $d/W\ge c\sqrt{d/n}$. Likewise $Y=Y'$ outside an event of the same probability. Here it suffices that the path at zero in both fields stays in the right part, by order of the recovering paths from all the other starts. The same construction works with left and right interchanged, using the rightmost starting site of a left ray for the order comparison.

For any Borel $|f|\le1$, compare $\mathbb E[X f(Y)]$ with $\mathbb E[X'f(Y')]=0$. By the preceding estimates and Cauchy–Schwarz on the exceptional events using (PF3),
$$
 |\mathbb E[X f(Y)]|\le C n^\alpha (n/d)^{(1-\alpha)/2}.
$$
Taking the supremum bounds the first norm of the predictor. Its fourth norm is at most $C n^\alpha$ by (PF3) and Jensen. Interpolating gives (D43.1). $\square$

## Theorem 44. Equal-length finite predictors suffice

Keep the selected uniform direction. Suppose in one of the two orientations that for a constant $0\le a<1/2$,
$$
 b_{2^k}(2^k)\le C 2^{ka}\qquad(k\ge0).
 \tag{D44.1}
$$
Only the immediately preceding block of the **same** length is observed. Then $v(2^k)/2^k$ has a finite limit $\sigma^2$.
* If $\sigma^2=0$, then $v(n)/n\to0$ and $v(n)\le C_{a'} n^{2a'}$ for every $a<a'<1/2$.
* If $\sigma^2>0$, then $b_n\le C' n^{a'}$ at every length for some $a'<1/2$ with the whole half-line observed. Moreover $v(n)/n\to\sigma^2$ and the positive Brownian functional limit holds.

In particular $a\le1/3$ in (D44.1) suffices for the positive Brownian limit by [17, (PA2)](../../results/17-variance-power/proof.md). This is a reduction. The finite-window estimate itself is open.

**Step 1. Dyadic variance.** Put $w_n=\sqrt{v(n)/n}$. The proof of (J2) in [the projective report](REPORT.md) only needs the preceding block to be observed, since it pairs the predictor with that block's centered sum. Thus
$$
 |w_{2n}-w_n|\le b_n(n)/\sqrt n .
$$
The right side is summable on the dyadics by (D44.1). This proves the convergence there, and gives $w_{2^k}\le C 2^{k(a-1/2)}$ if the limit vanishes. In that case binary decomposition and the triangle inequality bound $\sqrt{v(n)}$ by $C_{a'}n^{a'}$ for any $a'>a$. This case is impossible when $a\le1/3$ by the variance lower bound at exponent strictly above $2/3$ in 17.

In the positive case the dyadic upper bound gives $\sqrt{v(n)}\le C\sqrt n$ for all lengths by binary decomposition. There is also a uniform lower bound $c\sqrt n$. Indeed choose a large fixed integer $K$ and a dyadic $N$ in $[Kn,2Kn]$. Write $N=jn+r$ with $r<n$, so
$$
 c_0\sqrt{Kn}\le\sqrt{v(N)}\le 2K\sqrt{v(n)}+C\sqrt n
$$
when $K$ is sufficiently large. Choose $K$ with $c_0\sqrt K>2C$. The upper bound on first moments now gives $\|S_n\|_4\le C\sqrt n$ by (PF3), and interpolation with the second moment lower bound gives $\mathbb E|S_n|\ge c\sqrt n$. Thus (WC1) holds at $\alpha=1/2$.

**Step 2. Restoring the entire observation.** Choose $\delta>0$ with $(1+\delta)a<1/2$. In the orientation used for (D44.1) label the target increments from zero to $n-1$, and write $S[i,j)$ for the centered sum between two indices in that orientation. Observe the preceding $m=\lceil n^{1+\delta}\rceil$ increments. Take the first dyadic $L\ge m+n$. The identity
$$
 S[0,n)=S[0,L)-S[n,n+L)+S[L,L+n)
$$
bounds the norm of the predictor of the target. The first two terms each cost at most $C L^a$ by (D44.1), since all the observed increments are among the $L$ observations preceding each of those two blocks. The last term costs at most $C\sqrt n(n/L)^{1/12}$ by Lemma 43. Consequently
$$
 b_n(m)\le C\big(n^{(1+\delta)a}+n^{1/2-\delta/12}\big).
$$
Theorem 42 with $\gamma=\delta/4$ shows that the same upper bound holds for the whole predictor. Both exponents are strictly below $1/2$, so (J1) at that scope holds. The functional limit and variance convergence now follow by Peligrad–Utev and the reversal argument in [Proposition 1, Steps 1 and 3](REPORT.md). The variance in that limit agrees with the positive dyadic limit. $\square$
