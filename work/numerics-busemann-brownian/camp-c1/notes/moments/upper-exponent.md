# A strict upper exponent for the width at one mean

Work in the uniform model at a single mean $a>1/2$ satisfying
$$
 c n^\alpha\le \mathbb E |S_n^a|\le C n^\alpha
 \qquad(n\ge1),\quad 0<\alpha<1 .
 \tag{MV154}
$$
Use [19, ordinary notation and estimates](../../results/19-tilts/basic.md), [20, stationary bounds](../../results/20-profile/proof.md) and [(WC2)–(WC3)](../../results/21-counts/growth.md). In particular the contact ratio $\rho$ obeys $\psi_a(\rho)=0$, where $\psi_a(x)=a x+\mathfrak b(a)-g(x,1)$, and $\ell(u)$ is the length of $\{x\ge0:\psi_a(x)\le u\}$. In this note $t$ is an integer height. Let $W=w_t$ and $A=A_t$. The reward $R_i^t(y)$ goes to first entrance at column $y$ on row $t$, omitting the entrance weight and subtracting the supporting plane. We use [Theorem 42](lower-shifts.md) only for full unconditional support of limiting increments.

**Theorem 44. Conditional author proof pending check.** There are $s_0>0$, $\eta>0$, $C<\infty$ such that
$$
 \frac{\ell(u)}{\ell(v)}\le C(u/v)^\eta
 \qquad(0<u\le v\le s_0).
 \tag{MV155}
$$
In particular there is a unique contact at $a$, and for some $\eta'>0$
$$
 \frac{w_N}{w_m}\le C(N/m)^{1-\eta'}
 \qquad(N\ge m\ge1).
 \tag{MV156}
$$
Only the single mean in (MV154) is used for the stationary hypothesis.

The key point is that if (MV155) fails, there are heights at which the rescaled shape cost tends to zero on an interval but rises to infinity immediately beyond the right endpoint $r$ of that interval. At such heights, a narrow strip moving at speed $\rho+rW/t$ has a strictly negative expected ordinary score. A stationary profile above the strip has positive probability of preferring a different terminal interval. Meanwhile a positive excess over that speed has negligible effect on an ordinary exponential moment even after any fixed reward for such excess. Combining these facts over many independent slabs forces strictly positive shape cost at some velocity inside the interval.

## Proof

**Step 1. Consequences of failure.** If there are $0<\theta<1$ and $s_0>0$ such that $\ell(\theta s)\le\ell(s)/2$ for $0<s\le s_0$, iteration and monotonicity give (MV155). Otherwise, for each integer $n\ge2$ choose $s\le1/n$ with $\ell(n^{-2n}s)>\ell(s)/2$. Partition $[n^{-2n}s,s]$ into $n$ consecutive multiplicative intervals of ratio $n^2$. On some interval $[u_n/n,n u_n]$ the length ratio is at most $2^{1/n}$, so $u_n\to0$ and
$$
 \ell(K u_n)/\ell(u_n/K)\to1
 \qquad\text{for every fixed }K\ge1 .
 \tag{MV157}
$$
Choose the first dyadic $t=t_n$ with $A_t/t\le u_n$. Such a height exists and tends to infinity by (TU1). Also $A_t/t\asymp u_n$ since $A_{t/2}\le C A_t$ and the preceding dyadic ratio is larger than $u_n$.

Define
$$
 Q_t(v)=\frac{t}{A}\psi_a(\rho+vW/t),
$$
with value $+\infty$ for negative displacement ratios. The interval $\{Q_t\le1\}$ contains zero and has length bounded above and below by positive constants by (TU1). Along a subsequence its endpoints tend to $l\le0\le r$, $l<r$. For every fixed $K>0$ the endpoints of $\{Q_t\le K\}$ have the same limits by (MV157), nesting, and (TU1). Therefore
$$
 \begin{split}
 Q_t(v)&\longrightarrow0\qquad(l<v<r),\\
 \inf_{v\ge r+\epsilon} Q_t(v)&\longrightarrow+\infty
                  \qquad(\epsilon>0).
 \end{split}\tag{MV158}
$$
All subsequent limits with $t$ are taken along this subsequence. Write
$$
 d=\rho t+rW .
$$

For each fixed integer $L\ge1$ and $s\in\{\lfloor t/L\rfloor,\lceil t/L\rceil\}$,
$$
 w_s\asymp W/L,\qquad A_s\asymp A/L^\alpha .
 \tag{MV159}
$$
The comparison constants are independent of $L$, for $t$ sufficiently large depending on $L$. In fact (WC2) first bounds $A_s/s$ between two fixed multiples of $A_t/t$ depending on $L$. By (MV157) the ratio of the two corresponding $\ell$ lengths tends to one. Apply (TU1) to the widths and $A_s\asymp w_s^\alpha$ to the costs. In particular $W,A\to\infty$ by (TU1) and (WC2).

**Step 2. An unlikely excess and its exponential moments.** Fix $D<\infty$. For any interval $J$ of at most $1+D W$ starting columns we have, uniformly for such $J$ and for every fixed $\epsilon>0$, $H<\infty$,
$$
 \mathbb P\{\exists i\in J,\ y-i\ge d+\epsilon W:
                          R_i^t(y)\ge-H A\}\longrightarrow0 .
 \tag{MV160}
$$
To prove this, the $W$ integer displacements with mean cost at most $2A$ all lie within $C W$ of $\rho t$ and below $d+o(W)$, by (TU3) and the convergence of the sublevel endpoints in Step 1. Their least displacement $z=z_t$ therefore satisfies, for large $t$,
$$
 d-C W\le z\le d-W/2,\qquad
 \mathbb E |R_0^t(z)|\le 4A.
 \tag{MV161}
$$
The absolute first moment bound uses $\mathbb E(R_0^t(z))^+\le D_t$.

Partition $J$ into a bounded number of intervals of length at most $\epsilon W/4$, and let $x$ be the rightmost start of one interval. Put $b=\lceil d+\epsilon W/2\rceil$. A path in (MV160) from this interval ends at $y\ge x+b$. Cross it first with an optimal path from $x$ to $x+z$, and then cross the resulting path from $x$ to $y$ with an optimal path from $x+b-z$ to $x+b$. The two path exchanges produce a path from $x$ to $x+b$. On each exchange the sum of centered scores is preserved. The two companion scores are bounded above by free maxima from the original start $i$ and from $x+b-z$. The two pilot paths of displacement $z$ have scores at least $-C_1 A$ with arbitrarily high probability by (MV161) and (TU4), choosing $C_1$ large. All required free maxima are at most $C_1 A$ with arbitrarily high probability by (TU2). Hence on these high-probability events a path in (MV160) gives $R_x^t(x+b)\ge-(H+4C_1)A$. But the mean cost of displacement $b$ divided by $A$ tends to infinity by (TU3) and (MV158), so the last probability tends to zero by (TU4). Taking $C_1$ arbitrarily large and summing over the bounded partition proves (MV160).

We also need, for all **fixed** $p,q>0$, a finite bound
$$
 \limsup_{t\to\infty}
 \mathbb E \sup_{\substack{i\in J\\y\ge i}}
 \exp\left\{p R_i^t(y)/A + q |y-i-\rho t|/W\right\}
 <\infty .
 \tag{MV162}
$$
A direct use of (TU2) would restrict $p,q$. Instead use $L$ consecutive parts of heights $s$ as in (MV159) with $L$ a large fixed integer to be chosen. Set $u=\lfloor W/L\rfloor$. For each part boundary at row $j$, partition columns into cells
$$
 \lfloor\rho j\rfloor+u k+\{0,\ldots,u-1\},\qquad k\in\mathbb Z .
$$
For fixed entrance and exit cell indices $k,k'$ of one part, and a path piece of centered score $R'$ and displacement $d'$, let $Y=|d'-\rho s|/w_s$. Then
$$
 Y\ge c|k'-k|-C .
$$
The positive part of the supremum of $R'/A_s+c_0Y$ over all starts in the entrance cell and all such pieces has a uniform exponential upper tail by (TU2), covering that cell by a bounded number of intervals of width $w_s$. The displacement at first entrance differs from the last counted displacement from the slope line by at most $\rho$. Denote this positive supremum by $Z$. Choose $L$ so large that
$$
 p A_s/A\le c_1,\qquad q w_s/W\le (c_0/2)p A_s/A ,
$$
where $c_1$ is small enough for $\mathbb E e^{c_1 Z}$ to be bounded. This choice is possible by (MV159) since $0<\alpha<1$. Then every piece for this cell pair satisfies
$$
 p R'/A + q |d'-\rho s|/W
 \le (p A_s/A)\{ Z-(c_0/2) Y\}.
$$
The expected supremum of its exponential for that pair is thus at most $C e^{-c p L^{-\alpha}|k'-k|}$. If there is no piece, take the supremum of the exponentials to be zero. For any fixed list of cell indices these piece bounds use independent slabs. Add scores and bound the absolute displacement error by the sum of the errors in the pieces. Sum the resulting expectation of the product over all index lists, starting from at most $C_D L$ cells. The successive sums over $k'-k$ converge, giving a finite bound depending on $L,p,q,D$ but independent of $t$ sufficiently large. This proves (MV162).

For each $\lambda>0$ and $B>0$, the following consequence will be useful:
$$
 \mathbb E\sup_{\substack{i\in J\\ y\ge i}}
 e^{\lambda R_i^t(y)/A}
 \left[e^{B ((y-i-d')/W)^+}-1\right]\longrightarrow0
 \qquad (|d'-d|\le1).
 \tag{MV163}
$$
The convergence is uniform over the indicated choices. The supremum has bounded second moment by (MV162), since $r\ge0$. To check convergence in probability, the positive excess is at most $\epsilon$ off the supercritical region $y-i>d'+\epsilon W$. On this complement the prefactor has tight supremum by (MV162), so choose $\epsilon$ small. On the supercritical region the supremum of $R_i^t(y)/A$ tends to $-\infty$ in probability by (MV160). Bound the expression there by the product of the supremum of $e^{\lambda R_i^t(y)/(2A)}$ on that region and the tight supremum with the other half of the reward coefficient and the full displacement coefficient in (MV162). This proves (MV163).

**Step 3. Strict loss in a narrow corridor.** There are fixed $\delta>0$, $\lambda>0$, $\nu>0$ such that for every integer $d'$ with $|d'-d|\le1$, putting $b=\lfloor\delta W\rfloor$ and
$$
 Z_t(d')=\max_{\substack{|i|\le b\\ |y-d'|\le b\\ y\ge i}}
              R_i^t(y)/A ,
$$
we have for all large $t$
$$
 \mathbb E e^{\lambda Z_t(d')}\le 1-\nu .
 \tag{MV164}
$$

For the proof, take $x=b$ and the displacement $z$ from (MV161). Choose $C_0\ge1$ so that
$$
 R_x^t(x+z)\ge-C_0 A,\qquad U_x^t\le C_0 A
 \tag{MV165}
$$
with probability at least $1/2$ by (MV161) and (TU2). For now let $0<\delta\le1/16$. On the terminal row fix the centered profile
$$
 V(y)=B_a((y,t),(d',t))+a(y-d').
$$
For a number $p_0>0$ independent of sufficiently small $\delta$, uniformly for large $t$,
$$
 \mathbb P\{V(x+z)\ge (2C_0+2)A\}\ge p_0 .
 \tag{MV166}
$$
Indeed the distance between $x+z$ and $d'$ is between $c W$ and $C W$ by (MV161). For any sequence of such columns and heights, the centered profile with origin $d'$, spatial normalization $W$ and vertical normalization $W^\alpha$ is tight on compact intervals by (PF3) and the usual moment continuity estimate for its linear interpolation. Select a convergent subsequence for the profiles and the normalized columns. The limiting column is nonzero. Its limiting value has full support by [Theorem 42](lower-shifts.md), and $A/W^\alpha$ is bounded. Thus along this subsequence the probabilities in (MV166) have positive limit inferior, using the open event with any strictly larger fixed threshold in units $W^\alpha$. This proves the uniform lower bound by contradiction.

By (PF3) take $\delta$ small enough that $\max_{|y-d'|\le b}|V(y)|\le A$ except on probability $p_0/2$. These profile events are independent of (MV165), so with probability at least $p=p_0/4$,
$$
 R_x^t(x+z)+V(x+z)\ \ge\ R_x^t(y)+V(y)+A
 \qquad (|y-d'|\le b).
$$
For all large $t$ the tested endpoints $y$ are strictly to the right of $x+z$. By crossing optimal paths from $i\le x$ to $y$ and from $x$ to $x+z$, the same inequality holds with the two rewards on the line replaced by $R_i^t(x+z)$ and $R_i^t(y)$ for all $|i|\le b$. Denote this event by $E$. Thus for every tested pair,
$$
 R_i^t(y)\le
 B_a((i,0),(y,t))-a(y-i)-t\mathfrak b(a)-A{\bf1}_E .
 \tag{MV167}
$$
This follows from domination everywhere and from testing the displaced endpoint $x+z$ on $E$.

The maximum of the centered cocycle term in (MV167), divided by $A$, is at most its value at $(0,d')$ divided by $A$ plus the two absolute horizontal oscillations from the reference columns divided by $A$. The value at $(0,d')$ here refers to the pair of columns $0$ on row zero and $d'$ on row $t$. It has mean zero and second norm uniformly bounded after division by $A$, by [(PF16)](../../results/20-profile/exits.md) and (PF3) since $|d'-\rho t|\le C W$. The two oscillations have second norms at most $C\delta^\alpha$ after division, again by (PF3). Decrease $\delta$ further to make the sum of their expectations at most $p/2$. Denote the resulting upper bound for $Z_t(d')$ including $-{\bf1}_E$ by $X_t$. We have
$$
 \mathbb E X_t\le -p/2,\qquad \mathbb E X_t^2\le C.
$$
For a fixed large $M$ this gives $\mathbb E\max(Z_t(d'),-M)\le-p/4$ by truncating the upper bound $X_t$ from below. The positive part of $Z_t(d')$ has a uniform exponential upper tail by (TU2). Taylor's inequality for the exponential applied to the truncated variable for fixed small $\lambda>0$ gives (MV164).

**Step 4. Summing over paths.** Fix $\delta,\lambda,\nu$ from (MV164) and the corresponding integer $b=\lfloor\delta W\rfloor$. Use $m$ consecutive slabs of height $t$ and put $g_j=\lfloor j d\rfloor$ for $0\le j\le m$. For a path from zero reaching row $mt$ at first entrance, let $x_j$ be its entrance column at row $jt$, $x_0=0$. Construct integer indices $k_j$ recursively starting at $k_0=0$. Keep $k_j=k_{j-1}$ if
$$
 |x_j-g_j-b k_{j-1}|\le b.
$$
Otherwise choose $k_j$ nearest to $(x_j-g_j)/b$, breaking ties deterministically. In all cases $|x_j-g_j-bk_j|\le b$, with error at most $b/2$ immediately after a change. Write
$$
 v_j=\frac{x_j-x_{j-1}-(g_j-g_{j-1})}{W}.
$$
Then
$$
 \sum_{j=1}^m |v_j|\ge \frac{b}{3W}
               \sum_{j=1}^m|k_j-k_{j-1}|.
 \tag{MV168}
$$
In fact, between successive changes the real sequence $x_j-g_j$ travels from a point within $b/2$ of the old center to outside its radius $b$. The absolute displacement is at least $b/2$. For an index jump of magnitude $h\ge2$ it is also at least $b(h-1)$. These bounds imply (MV168) by summing over the disjoint time intervals ending in changes.

For a fixed small $\epsilon>0$, now prescribe the final displacement
$$
 x_m=\lfloor m(d-\epsilon W)\rfloor .
$$
Choose $\epsilon$ with $l<r-\epsilon<r$, so for large $t$ this is a nonnegative displacement by (MV158). We have $\sum v_j\ge-m\epsilon-1/W$, and hence
$$
 \sum v_j^+\ge \frac{\delta}{12}\sum |k_j-k_{j-1}|
                         -m\epsilon/2-1/(2W)
 \tag{MV169}
$$
for large $t$. Let $B>0$ be fixed for now. For every prescribed list of indices, in slab $j$ let $F_j$ be the supremum over all pieces between the two indicated cells (radii $b$ and centers $g_{j-1}+b k_{j-1}$ and $g_j+b k_j$) of
$$
 \exp\{\lambda R/A+B v_j^+\}.
$$
Use zero for no allowed pieces. The quantities $F_j$ for this fixed list are independent. Since $|g_j-g_{j-1}-d|\le1$, by (MV163)–(MV164) and (TU2), for all sufficiently large $t$ depending on $B$,
$$
 \mathbb E F_j\le
 \begin{cases}
 1-\nu/2 & k_j=k_{j-1},\\
 C_1     & k_j\ne k_{j-1}.
 \end{cases}
$$
Here $C_1$ is independent of $B$, because in the second case we can discard the terminal restriction, keep the ordinary exponential moment of the supremum over one starting cell, and add an error tending to zero by (MV163). Make $\lambda$ in Step 3 small enough for that ordinary exponential moment, or use (MV162).

Every path with the prescribed final displacement has a list of these indices and additive reward, so (MV169) gives
$$
 \begin{split}
 \mathbb E\exp\{\lambda R_0^{mt}(x_m)/A\}
 &\le e^{B(m\epsilon+1/W)/2}
 \sum_{k_1,\ldots,k_m}
 \prod_{j=1}^m e^{-(B\delta/12)|k_j-k_{j-1}|}\ \mathbb E F_j\\
 &\le e^{B(m\epsilon+1/W)/2}
 \left(1-\nu/2+2C_1\sum_{h\ge1}e^{-B\delta h/12}\right)^m.
 \end{split}\tag{MV170}
$$
The product on the first line includes both factors at each $j$. Take $B$ sufficiently large that the bracket is at most $1-\nu/4$. Then choose $\epsilon>0$ sufficiently small, still with $l<r-\epsilon<r$, that the upper bound is at most $e^{B/(2W)-c m}$ for some fixed $c>0$.

By Jensen and the shape limit, first taking $m\to\infty$ with $t$ fixed sufficiently large gives
$$
 Q_t(r-\epsilon)\ge c/\lambda .
$$
Indeed $R_0^{mt}(x_m)$ is the passage value to $(x_m,mt-1)$ including that endpoint less the plane at $(x_m,mt)$, and its expectation divided by $m$ tends to $-t\psi_a(\rho+(r-\epsilon)W/t)$. The discrepancy of one row at the endpoint has no effect on this shape limit. This contradicts (MV158) as $t\to\infty$. Thus (MV155) holds.

**Step 5. Consequences.** Since $\ell(u)\to0$ as $u\downarrow0$, the contact interval has zero length and hence is a singleton. Enlarge the constant in (MV155) to cover all $v$ up to $\sup_t A_t/t<\infty$. By (WC2),
$$
 (A_N/N)/(A_m/m)\le C(N/m)^{-(1-\alpha)} .
$$
When $N/m$ is sufficiently large, apply (MV155) with these two arguments and (TU1) to get
$$
 w_N/w_m\le C(N/m)^{1-\eta(1-\alpha)} .
$$
Bounded ratios follow from (WC2). Decrease $\eta$ if needed to keep the exponent positive. This proves (MV156).

## Scope

This is conditional on the single-mean bound (MV154); the argument has not established that bound for the selected mean. It excludes intervals of near-constant sublevel length over arbitrarily many scales, without asserting a quadratic shape or an exact scaling power.
