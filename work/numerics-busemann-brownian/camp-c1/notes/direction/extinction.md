# A deterministic upper interval can be missed by every stationary optimizer

Use the independent uniform model and the two first moment bounds [(DL1)](balanced.md) on a compact interval of slope labels. As there use the horizontal mean $p$ in a compact subinterval of the interior of its range. Write $q$ for the vertical mean, $\rho$ for the characteristic ratio, $w_m$ for the width and $A_m$ for the cost at height $m$. Let $R_i^m(y)$ be the centered ordinary first-entrance reward through a slab of $m$ rows, defined for $y\geq i$, and put $R_i^m(y)=-\infty$ for $y<i$. Write $A=A_m$.

**Theorem 24. Author proof under (DL1), pending check.** Fix $C,D<\infty$, $d>0$ and integers $W,m$ satisfying
$$
 d w_m\leq W\leq D w_m .
 \tag{DM1}
$$
For all sufficiently large $m$ there is a positive constant $p_0$ independent of $m,W,p$, depending only on the stated bounds and compact intervals, such that with probability at least $p_0$ in the independent slab, the following holds simultaneously for every real profile $H$ on $\mathbb Z$ with
$$
 \max_{|y|\leq W} H(y)-\min_{|y|\leq W} H(y)\leq C A .
 \tag{DM2}
$$
For every integer $i\leq W/8$,
$$
 \max_{|y|\leq W/8}\{R_i^m(y)+H(y)\}
 < \max\{R_i^m(-W)+H(-W), R_i^m(W)+H(W)\}.
 \tag{DM3}
$$
No start to the right of $W/8$ can reach a center column. Thus no first entrance from any start on the lower row can occur in the central interval for the stationary profile using this slab. The same holds for starts still lower by continuation of the recovering path.

At the selected point with two-sided quadratic contact in [Theorem 21](balanced.md) for $\beta=1/2$, one can take $m=\lceil W^{3/2}\rceil$ and replace $C A$ by $C\sqrt W$ in (DM2), with an adjusted constant. The theorem applies conditionally on the actual weights in all rows at or above the upper row if (DM2) holds for the centered upper profile, since this profile uses only those rows. The positive probability pertains only to the fresh slab.

The inputs are [the extended tube estimate (BX3)](../moments/allscales.md), [the simultaneous negative event (DK7)](barriers.md), [the relative estimates (DL5) and deterministic target costs (DL11)](balanced.md) and [the negative tail (AT5)](../../results/15-all-lengths/proof.md). The moments helper independently proposed a related construction using negative slabs.


## Proof

**Step 1. One reference start, author proof.** Put $i_0=-\lfloor\rho m\rfloor$, which lies to the left of $-W$ for all sufficiently large $m$ by (DL5) and the compact range of positive $\rho$. It suffices to achieve
$$
 \max_{|y|\leq W/8} R_{i_0}^m(y)
     < \min\{R_{i_0}^m(-W),R_{i_0}^m(W)\}-C A .
 \tag{DM4}
$$
Indeed for $i<i_0$ and any central $y$, the path from $i$ to $y$ and that from $i_0$ to $-W$ cross, so
$$
 R_i^m(y)-R_i^m(-W)\leq R_{i_0}^m(y)-R_{i_0}^m(-W).
$$
For $i>i_0$ with $i\leq y$, cross the paths from $i$ to $y$ and from $i_0$ to $W$ to obtain the analogous comparison using $W$. If $i>y$ the desired inequality holds for that column since its reward is $-\infty$. This gives (DM3) by (DM2).

Rotate the slab through a half turn, mapping $(x,r)$ to $(-x,m-1-r)$. Reversal of the counted vertices maps each reward from $i_0$ to $y$ to the centered reward from $-y$ to $z=\lfloor\rho m\rfloor$ through the rotated slab. Both endpoints are counted. The scores have the same centering as before, and the rotated slab has the original product law. We now work with paths starting at central or side columns $x$ and going to this common terminal column $z$.

**Step 2. The two parts of the slab, author proof under (DL1).** Take $s=\lfloor\epsilon m\rfloor$ with $0<\epsilon<1/4$ to be chosen small but fixed. The partition is at first entrance to row $s$ in the rotated slab. Write $x_\pm=\pm W$ and $y_\pm=x_\pm+\lfloor \rho s\rfloor$. There is a fixed $B$, chosen before $\epsilon$, such that except for probability at most $1/8$ in the last $m-s$ rows the following both hold.

* Every path through these rows ending in column $z$, with arbitrary start, has score at most $B A$.
* The two deterministic starting columns $y_\pm$ on row $s$ each have a path through these rows to $z$ of score at least $-B A$.

For the first bound reverse the second part of the slab and apply (BX3) to the ordinary maximum from the common terminal, using reference height $m$ and restricting to the first $m-s$ rows of that reversed slab. For the second, both displacements are within $W+2$ of $\rho(m-s)$, hence within a fixed multiple of $w_{m-s}$ by (DM1), (DL5), uniformly in $\epsilon$. The cost upper bound (DL11) and the first absolute moment bound by this cost plus $2D_{m-s}$ give the required probabilities by increasing $B$ and using $A_{m-s}\leq C' A$.


Take $F>C+3 B+1$ after any increase of $B$ in the next paragraph. Use three events in the first $s$ rows. The tubes refer to the transverse coordinate $u=x-r\rho$ at a vertex $(x,r)$.

1. $E$ is the event that every path through these rows starting in $[-W/8,W/8]$ and confined to $|u|\leq W/3$ has score at most $-F A$.
2. $G$ is the event that every path from a center column through these rows which leaves that tube also has score at most $-F A$.
3. $V$ is the event that both side starts $x_\pm$ can reach $y_\pm$ through these rows with score at least $-B A$ while staying within $|u-x_\pm|\leq W/4$.

We show that for sufficiently small fixed $\epsilon$ and all sufficiently large $m$,
$$
 \mathbb P(E)\geq p_1>0,\qquad
 \mathbb P(G^c)\leq 1/8,\qquad \mathbb P(V^c)\leq1/8,
 \tag{DM5}
$$
where $p_1$ may depend on the fixed $\epsilon$. For $V$ first ignore the confinement. The two prescribed displacements are within one of $\rho s$, so (DL11), (DL5) give failure probability at most $1/16$ for both together by choosing $B$ sufficiently large uniformly as $\epsilon$ varies with $s$ sufficiently large. Fix this $B$ and then $F$ as above.

Write $L=W/w_s$. Then by (DL5),
$$
 L\geq c\epsilon^{-\eta},\qquad A/A_s\leq C' L^\beta,
 \qquad |j_s-\rho s|\leq C' w_s ,
$$
where the last bound uses (DL6). Cover the center starts by at most $C'(L+1)$ intervals of at most $w_s$ starts. For any start in such an interval a path leaving $|u|\leq W/3$ has deviation at least $W/6$ from the line of slope $j_s/s$ through the midpoint of that starting interval, for $L$ sufficiently large. This follows by subtracting $W/8$ and $(C'+1)w_s$ from $W/3$. Likewise a path from a side start leaving its side tube has at least this deviation relative to that side start. Thus the probability of any of these paths of score above $-(F+1)A$ is at most
$$
 C''(L+1)\exp\big(-c'(c''L-C'(F+1)L^\beta)\big)
$$
by (BX3) using the intermediate displacement of the path. Since $\beta<1$ we can choose $\epsilon$ sufficiently small for this bound to be below $1/16$. This proves the asserted bounds for $G,V$. Finally for fixed $\epsilon$ the ratios $L,A/A_s$ stay bounded above uniformly by (DL5). Apply (DK7) at $s$ to obtain the lower bound for $E$, since imposing the score bound on all paths is stronger than imposing it on confined paths.

**Step 3. Intersection of the events, author proof under (DL1).** The events $E,G$ are decreasing in the product field, since each concerns only scores of a fixed family of paths. By Harris's inequality $\mathbb P(G^c\mid E)\leq \mathbb P(G^c)$. The possible unbounded endpoint sets are handled by first restricting endpoints to finite columns and taking monotone limits. The event $V$ uses only weights in the two side tubes, which are disjoint from the central tube, and hence is independent of $E$. All the last-row estimates in Step 2 concern only the rows at or above $s$ in the rotated slab, independently of $E$ as well. Thus by (DM5) and a conditional union bound the desired events hold together with probability at least $5p_1/8$.

The full reward from each center start to $z$ is then at most $(-F+B) A$, while each side start has a reward at least $-2B A$ by concatenating through its prescribed column. The choice of $F$ proves (DM4) after rotation back. This proves the theorem.

## Scope

The proof gives a single conditional probability of missing the central interval. The observations made at larger scales can depend on previously exposed slabs. A product of probabilities over scales would require additional control on the number of upper profiles satisfying (DM2) throughout those observations.

