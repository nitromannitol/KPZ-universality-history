# A lower tail at lengths beyond a record of the profile maximum

Use independent uniform weights and the notation of [19, Proposition 1](../../results/19-tilts/basic.md) and [20, Theorem 1](../../results/20-profile/proof.md). At a horizontal mean $a$ in a compact interval $I\subset(1/2,\infty)$ let $S_N=B_a(0,N e_1)-aN$ and
$$
 h(N)=\mathbb E\max_{0\le i\le N}(-S_i).
$$
Write $k_m(d)$ for the expected product of the two residuals after conditioning on rows at heights at least $m$, for starts at distance $d$, as in [20, Theorem 2](../../results/20-profile/exits.md).

**Theorem. Author claim pending check.** For every $\alpha>0$ and $C_0\ge1$ there is $c>0$ depending only on $I,\alpha,C_0$ with the following property. For any integers $N\ge n\ge1$,
$$
 h(r)\le C_0 (r/n)^\alpha h(n)\quad(1\le r\le n)
 \quad\Longrightarrow\quad
 \mathbb P\{|S_N|\ge c h(n)\}\ge c .
 \tag{NL1}
$$
Consequently for every $\epsilon>0$,
$$
 \mathbb P\{|S_N|\ge c_\epsilon N^{-\epsilon} h(N)\}\ge c_\epsilon
 \qquad(N\ge1)
 \tag{NL2}
$$
with uniform constants over this interval of labels. At the selected direction $t_*$ there exists $\delta>0$ such that
$$
 \mathbb P\{|S_N|\ge c N^{1/3+\delta}\}\ge c
 \qquad(N\ge1).
 \tag{NL3}
$$

The proof uses the earlier affordable intervals in [the comparison argument](../direction/comparison.md) and repeated slabs as in [the barrier argument](../direction/barriers.md). Here the initial bound on $h$ is needed at a single length $n$ and shorter lengths. A negative event on one slab transfers to an interval of starts after deleting a few initial rows. Independent copies after conditioning on future rows give a comparison at an arbitrarily larger distance.

## Proof

**Step 1. Earlier widths.** Impose the hypothesis of (NL1). Bounded $n$ can be handled separately since $h(n)$ is then uniformly bounded by (PF2), (PF11). The initial weight contributes an independent additive uniform on $[0,1]$ in $S_N$ for each $N\ge1$, as the horizontally shifted point never visits the origin. Thus $\mathbb P(|S_N|\ge1/4)\ge1/2$. In what follows we may require $n$ sufficiently large in terms of the fixed parameters.

Take $m=m(n,a)$ in (PF1), set $w=w_m$ and $A=A_m$. By (PF4), (PF11),
$$
 n\le w\le C n,\qquad A\asymp h(n),\qquad A_i\asymp h(w_i)\quad(i\ge1).
 \tag{NL4}
$$
Thus $A\to\infty$ uniformly as $n\to\infty$ under (NL1)'s hypothesis, since $h(1)\ge1/8$ by centering and the independent initial uniform. Whenever $i\le m$ and $A_i\ge\tau A$ for fixed $\tau>0$,
$$
 c(\tau) n\le w_i\le C n .
 \tag{NL5}
$$
For the lower bound apply the hypothesis to $r=w_i$ if $w_i<n$. For the upper use $A_i\le C A$ and $w_i/A_i\le C w/A$ from (TU1), (TU15). For every fixed $\tau\in(0,1)$ we can take the first dyadic $s\le m$ with $A_s\ge\tau A$. Since $s>1$ eventually, (TU6) gives $A_s\le4\tau A$.

**Step 2. A negative slab.** There exist constants $\zeta,p,\lambda>0$ and a height $l\le m$ with
$$
 A_l\asymp A,\quad w_l\asymp n,\qquad
 \mathbb P\left\{\max_{i\in J} U_i^l\le-\zeta A\right\}\ge p
 \quad\text{for every interval of at most }\lambda n\text{ starts}.
 \tag{NL6}
$$

First, there is a height $j\le m$ with $D_j\ge c_1 A$. Here $D_j=\mathbb E|U_0^j|$. We give the argument to specify its uniformity. For $s$ as at the end of Step 1 we have
$$
 A\le C(D_m+A_s)+C(\tau)(D_m+D_s)
 \tag{NL7}
$$
with $C$ independent of $\tau$. To see this take an integer median $y$ of the maximizing displacement at $m$. By (TU5) and Markov, on each side of $y$ including equality, the probability is at least $1/4$ that a displacement within $C_1 w$ of $j_m$ gives reward at least $-C_1 D_m$, for a fixed large $C_1$. In fact the maximizing displacement has each side probability at least $1/2$, and the stated restrictions together fail with probability at most $1/4$. Indeed first exclude $U_0^m<-16 D_m$ by Markov, then use (TU5) at $z=16$ and $L=C_1$ sufficiently large, increasing $C_1$ to at least 16. Reversing the smaller-displacement event about the midpoint of $(0,0)$ and $(y,m-1)$, applying Harris's inequality and crossing the resulting paths as in (TU10) gives
$$
 \mathbb P\left\{R_0^m(y)+\max_{0\le i\le2 C_1 w} U_i^m
                   \ge -2 C_1 D_m\right\}\ge1/16 .
$$
The possible starts are in the displayed range since the displacement on the reversed event is at most $y$, and $y$ itself lies within $C_1 w$ of $j_m$ by the two side events.

Partition this interval into at most $C'(\tau)$ intervals of at most $w_s$ starts by (NL5). For each such interval choose a maximizing start using only the slab of $m$ rows. Prepend $s$ independent rows from one deterministic point so that all these starts in the interval are attainable with mean cost at most $2 A_s$, using the consecutive displacements defining $w_s$. Conditional on the selected start the expected negative part of the connection is at most $2 A_s+D_s\le3 A_s$. With conditional probability at least $1/2$ the connection costs at most $6 A_s$. Thus on this interval the probability of a maximum above $6 A_s+u$ is at most $2D_{m+s}/u$. Taking $u=64 C'(\tau)D_{m+s}$, the whole interval exceeds that threshold with probability at most $1/32$. Apply (TU4) to $R_0^m(y)$ at probability $1/32$ to obtain (NL7), since $D_{m+s}\le2(D_m+D_s)$ by concatenating free optimizers and (TU3). Take $\tau$ sufficiently small so $C A_s\le A/2$. Then (NL7) gives the claim for some $j\in\{s,m\}$.

By (TU4) and its following negative probability bound there exist $\zeta,p>0$ such that
$$
 \mathbb P\{U_0^j\le-2\zeta A\}\ge2p .
$$
Take a smaller fixed $\tau'$ and the first dyadic $u\le m$ with $A_u\ge\tau'A$. Choose $\tau'$ sufficiently small that $A_u\le4\tau'A$, $3 A_u/(\zeta A)\le p$ and $u<j$, the last since $j$ is dyadic and $A_j\ge c_1 A$. Set $l=j-u$. For any interval of at most $w_u$ starts, take the start maximizing $U_i^l$ in the last $l$ rows and prepend $u$ rows as before. With probability at least $1-p$, the selected connection scores at least $-\zeta A$. Consequently the probability of $\max U_i^l\le-\zeta A$ over the interval is at least $p$, by applying the negative probability bound for the full $j$ rows from the deterministic initial point. By (NL5), $w_u\ge c(\tau') n$. Testing a single start gives $A_l\ge p\zeta A$, so (TU1), (NL5) give the other statements of (NL6).


**Step 3. Conditional variance.** For a sufficiently large fixed integer $q$, take $H=q l$. Then
$$
 c A\le A_H\le C q^{1-\eta} A,\qquad
 c n\le w_H\le C q n
 \tag{NL8}
$$
by (NL6), (TU1), (TU14), (TU15), with constants independent of $q$. We claim
$$
 k_H(0)\ge c_2 A^2
 \tag{NL9}
$$
for a fixed $c_2>0$.

Let $P(y)$ be the independent upper profile vanishing at $j_H$ as in (PF17) at this height. Write
$$
 X_H(0)=\max_{y\ge0}\{R_0^H(y)+P(y)\}.
$$
For an ordinary path $\pi$ from zero to first entrance at $(y,H)$, set $M(\pi)=\max_{(x,r)\in\pi,\,r<H}|x-\rho r|/w_H$. Then $|y-j_H|/w_H\le M(\pi)+C$ by (TU1). There is a slab event of probability at least $1/2$ on which simultaneously for these paths
$$
 R(\pi)/A_H\le C_2-c_3 M(\pi),
 \tag{NL10}
$$
by (TU2), where $R(\pi)$ is the centered score of its counted vertices. This event is decreasing in the slab weights. There is an event in the upper rows of probability at least $1/2$ on which
$$
 P(y)/A_H\le C_3+(c_3/4)|y-j_H|/w_H
 \quad\text{for all }y,
 \tag{NL11}
$$
by (PF17). All constants here are independent of $q$.

In each of the $q$ successive slabs of height $l$ require that all starting columns $x$ at its initial row $r$ with $|x-\rho r|\le L w_H$ satisfy $U_x^l\le-\zeta A$. For fixed $L$ the probability that these events and (NL10) all hold is bounded below by $p(q,L)>0$. Indeed each interval is covered by a bounded number depending on $q,L$ of intervals in (NL6), by (NL8). The events are decreasing so one can multiply their lower bounds by Harris's inequality. The maxima over unbounded displacement may be truncated first and then increased to their limits.

When these slab events hold, any path with $M(\pi)\le L$ has $R(\pi)\le-q\zeta A$ by addition on first entrances. If $M(\pi)>L$, take $L=L(q)$ large enough that (NL10) and $A_H\ge c A$ give the same bound. Use the average of this bound and (NL10) for every path. On (NL11) this yields
$$
 X_H(0)\le -q\zeta A/2+C_4 A_H
$$
for a constant $C_4$ independent of $q$. Fix $q$ sufficiently large for this to be at most $-8 A_H$ by (NL8). Thus given any upper rows in (NL11), this inequality holds with conditional probability at least $p(q,L)>0$. Testing $j_H$ gives $X_H(0)\ge-4 A_H$ with conditional probability at least $1/2$ since the ordinary reward to that column has expected negative part at most $e_H+D_H=A_H$. Applying the identity for variance from the squared difference of two independent draws, conditionally on these upper rows, proves (NL9) after averaging.

**Step 4. A test at a multiple of the desired length.** Resample the slab below height $H$ independently keeping the upper rows fixed, with tildes for the second draw. Take $d=K N$ where the integer $K$ is sufficiently large that
$$
 k_H(d)\le c_2 A^2/2
$$
by (PF16), (NL8) and $N\ge n$. Since the top horizontal increments are unchanged, the cocycle identity gives
$$
 Z=S_d-\widetilde S_d
   =X_H(0)-\widetilde X_H(0)-X_H(d)+\widetilde X_H(d).
$$
By conditional independence, stationarity and (NL9),
$$
 \mathbb E Z^2=4(k_H(0)-k_H(d))\ge2 c_2 A^2.
$$
By (PF16) and (NL8), $\mathbb E Z^4\le C A^4$, with $q$ fixed. Cauchy–Schwarz applied on $|Z|\ge\sqrt{c_2}A$ yields probability at least $c_4>0$ for that event. Since both $S_d$ and $\widetilde S_d$ have the original law,
$$
 \mathbb P\{|S_d|\ge\sqrt{c_2}A/2\}\ge c_4/2 .
$$
At least one of the $K$ successive increments of length $N$ then has absolute value at least $\sqrt{c_2}A/(2K)$. A union bound and (NL4) prove (NL1).

For (NL2), take $n$ maximizing $h(r)/r^\epsilon$ for $1\le r\le N$. This choice gives the hypothesis in (NL1) with $C_0=1$ and $h(n)\ge(n/N)^\epsilon h(N)\ge N^{-\epsilon}h(N)$. At the selected direction, [17, the all-length lower bound](../../results/17-variance-power/proof.md) gives $\mathbb E S_N^2\ge c N^{2/3+\eta'}$ for some $\eta'>0$. By (PF3), (PF11), $h(N)\ge c' N^{1/3+\eta'/2}$. Use (NL2) with $\epsilon=\eta'/4$ for (NL3).

## Consequences for one label

For $0<\gamma<1$, the following are equivalent.
* The one-time variables $N^{-\gamma} S_N$ form a tight family.
* The profile maximum satisfies $h(N)\le C N^\gamma$ at all lengths.
* For every fixed $p\ge1$, $\|\max_{0\le i\le N}|S_i|\|_p\le C_p N^\gamma$ at all lengths.

Indeed if the second fails, take running records of $h(N)/N^\gamma$ tending to infinity. At each record use (NL1) with $n=N,\alpha=\gamma,C_0=1$ to contradict tightness. The second gives the third by (PF2), (PF11) and the dyadic argument in [20, Step 4](../../results/20-profile/proof.md). The third implies the first by Markov's inequality.

In particular tightness at scale $\sqrt N$ already gives bounded moments of all finite orders of the rescaled absolute maximum. Piecewise linear interpolation is tight in the space of continuous functions, by the usual moment tightness criterion. Explicitly take any fixed $p>2$. The $p$th norm of an increment on $[s,t]$ of the interpolation is bounded by $C_p \sqrt{t-s}$ using the endpoint estimate on full mesh intervals and the same estimate on an individual fractional interval by linearity. The largest mesh increment tends to zero in probability by summing its $p$th moment over $N$ intervals. Thus this tightness transfers to the process with integer parts in the target space. Neither the required one-time tightness nor the finite-dimensional Brownian laws have been established.

