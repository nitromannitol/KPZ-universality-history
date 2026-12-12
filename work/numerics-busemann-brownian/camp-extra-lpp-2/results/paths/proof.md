# Uniform path rewards under the variance consequence of a finite predictor bound

Let $L(x,y)$ denote up-right vertex last passage omitting $y$ for independent uniforms on $[0,1]$ on $\mathbb Z^2$. Use the shape $g$, the smallest maximizer $t$ of $g(u,1-u)+(u-1/2)^2$, the Busemann limit $B$ in direction $(t,1-t)$ and its slope $\mu=\nabla g(t,1-t)$ at the author scope of [01](../../main/results/01-moments/proof.md). In particular
$$
 \mu\cdot z-g(z)\ge (z_1-t|z|_1)^2/|z|_1\qquad(z\in\mathbb R_+^2\setminus\{0\}).
 \tag{UR1}
$$
Write $\ell(x)=x_1+x_2$, $s(x)=x_1-t\ell(x)$, $C(x,y)=B(x,y)-\mu\cdot(y-x)$, and $v(n)=\mathbb E C(0,ne_1)^2$. For an up-right path $\pi$ from $x$ to $y$ put $R(\pi)=\sum_{z\in\pi\setminus\{y\}}\omega_z-\mu\cdot(y-x)$, and put $R(x,y)=L(x,y)-\mu\cdot(y-x)$ for the maximum. The centered reward adds on concatenation. All logarithms are natural.

**Theorem 1.** Author proof conditional on
$$
 v(n)\le C_0 n\qquad(n\ge1).
 \tag{UR2}
$$
For each $A,M\ge1$ there are constants $c,C>0$ such that, with probability at least $1-C T^{-A}$, all $x\le y$ in $[-T^M,T^M]^2$ with $\ell(y)-\ell(x)\le T$ satisfy, for integers $T\ge2$,
$$
 R(x,y)\le C T^{1/3}\log^{31}(2T)
          -c\,\frac{(s(y)-s(x))^2}{T\log^2(2T)}.
 \tag{UR3}
$$
In the same box for each $0\le m\le T$ there exists an up-right path of length $m$ from $x$ with reward at least $-C T^{1/3}\log^{10}(2T)$ and terminal displacement at most $C T^{2/3}\log^{10}(2T)$ in the $s$ coordinate, and the corresponding assertion holds for paths ending at $x$. These two existence statements permit paths outside the box.

For the natural projective problem, (UR2) follows from a power below $1/2$ on just the predictors using the preceding block of the same dyadic length in one fixed orientation. Indeed use the adjacent comparison [(J2)](../implication.md) with this finite conditioning, sum over doublings and then use the binary expansion and the triangle inequality. The theorem does not assume that these predictors are small in the actual uniform model.

The proof begins with a first-moment version of the argument in [04, Steps 1 and 2](../../main/results/04-spread/proof.md) and [the diffusivity note, (AD4) and (AD5)](../../main/notes/diffusivity/REPORT.md), now on antidiagonals. To control all starting times of a path, extend both ends by free maxima with restricted displacements. Within a narrow strip, a large positive score then requires large fluctuations on two fixed levels. For paths crossing the strip we use a tilted free maximum from one fixed start and a path interchange. Finally, many high scores on a single path give disjoint witnesses. The proof needs only 01 and [the fixed-cone bound (DC12)](../../main/notes/corner/REPORT.md) at their recorded scopes in addition to (UR2).

## First moments on levels

**Lemma 2.** For each $m\ge1$, write $z_i=(i,m-i)$, $b=\lfloor tm\rfloor$, $F(i)=C(z_b,z_i)$ and set
$$
 R_i=R(0,z_i),\quad U=\max_{0\le i\le m}R_i,\quad J=\arg\max_i R_i,\quad
 H=C(0,z_b)=\max_{0\le i\le m}(R_i-F(i)).
$$
Let $K$ be the horizontal position of the recovering path at level $m$. Use a consistent preference for the first step whenever ordinary free maxima tie. Then $H=R_K-F(K)$. For $A_\lambda=\max_{0\le i\le m}(R_i+\lambda(i-tm))$ we have
$$
 \begin{aligned}
 \mathbb E|U|+\mathbb E|H|+\mathbb E|F(K)|&\le C m^{1/3}\log^{6}(2m),\\
 \mathbb E(|K-tm|+|J-tm|)&\le C m^{2/3}\log^{4}(2m),\\
 \mathbb E A_\lambda&\le \lambda^2 m/4.
 \end{aligned}
 \tag{UR4}
$$

**Step 1. Spatial maxima, proved under (UR2).** For every deterministic level and base point $x$ on it, with $e=(1,-1)$,
$$
 \left\|\max_{|i|\le l}|C(x,x+ie)|\right\|_2\le C\sqrt l\,\log^2(2l)\quad(l\ge1).
 \tag{UR5}
$$
Indeed the maximum of the centered horizontal sums has $L^2$ norm at most $C\sqrt l\log(2l)$ by expanding each prefix into at most one aligned block of each dyadic length. At each length, sum second moments over all aligned blocks and use (UR2). Then [the corner estimate, Lemma 2(b)](../corner.md) gives the same bound for the vertical maximum, using the fourth norm $O(l)$ from 01 on the exceptional set of arbitrarily small polynomial probability. A centered antidiagonal sum is a difference of horizontal and vertical sums by additivity. Hence its norm at length $l$ is at most $C\sqrt l\log(2l)$. The same dyadic maximum argument on each side proves (UR5).

**Step 2. Free and stationary rewards, proved.** Domination and recovery give the formula for $H$ and its maximizer $K$, and $\mathbb E H=0$. Any rule selecting an endpoint on level $m$ using the weights on levels $0,\ldots,m-1$ has expected centered reward at most $-(\mathbb E(i-tm))^2/m$. Concatenate independent translated copies of that rule on successive disjoint slabs and use the law of large numbers for displacement and reward. For the endpoints of the concatenation, (M3) of 01, summed over all endpoints on a level, gives the almost sure shape upper bound. Continuity and homogeneity and (UR1) give the assertion. Apply this to a rule maximizing $A_\lambda$ and optimize the resulting quadratic to get the last inequality in (UR4).

Put $Z=\mathbb E|F(K)|$, $D=1+\mathbb E|U|+Z$ and $Y=1+\mathbb E(|K-tm|+|J-tm|)$. Since $U\ge R_K=H+F(K)$ and $\mathbb E U\le0$, one has
$$
 |\mathbb E U|\le Z,\qquad \mathbb E|H-U|\le 2Z,\qquad \mathbb E|R_K|\le 4D.
$$
For $\lambda>0$ put $A_\pm=A_{\pm\lambda}$. One has $A_++A_-\ge2U$, so the mean absolute value of the sum is at most $\lambda^2m/2+4D$. Since both tilted maxima are increasing in the independent weights, the covariance of $A_-$ with $\operatorname{sgn}(A_+-\mathbb EA_+)$ is nonnegative. This product inequality follows by conditioning one coordinate at a time, starting with the one-coordinate identity using an independent copy. Hence
$$
 \mathbb E|A_+-\mathbb E A_+|
 \le \mathbb E|A_++A_--\mathbb E(A_++A_-)|
 \le C(D+\lambda^2m)
$$
and the same holds for the other sign. Each mean lies between $-2D-\lambda^2m/4$ and $\lambda^2m/4$. Thus
$$
 \mathbb E(|A_+|+|A_-|)\le C(D+\lambda^2m),\qquad
 Y\le 1+C(D+\lambda^2m)/\lambda,
 \tag{UR6}
$$
using $\lambda |i-tm|\le\max(A_+,A_-)-R_i$ for $i=J,K$.
Take $\lambda=\sqrt{D/m}$ to get $Y\le C\sqrt{mD}$. By (UR5), Cauchy–Schwarz on each dyadic annulus of distances $l<|K-tm|\le 2l$, and Cauchy–Schwarz over the annuli,
$$
 Z\le C+C\log^2(2m)\sum_l\sqrt{l\,\mathbb P(l<|K-tm|\le2l)}
 \le C\sqrt Y\log^{5/2}(2m).
$$

**Step 3. Quantiles, proved.** We spell out the comparison for antidiagonals. Translate the variables $U,H,J$ by $de$ for an integer $d\ge1$, denoting the results by subscripts $d$ with $J_d$ a relative position. For any $s\in\mathbb R$,
$$
 \mathbb P(U>s,U_d>s)\le\mathbb P(U>s)^2+2Y/d .
 \tag{UR7}
$$
Indeed free optimal paths use the same remaining path when they meet, by dynamic programming with a consistent tie rule. Equal final sites require $|J-tm|+|J_d-tm|\ge d$. Otherwise the paths have disjoint sets of collected vertices. For clarity, the increasing-event disjoint occurrence inequality used here and below follows from the finite fair-bit proof in [04, (P10)](../../main/results/04-spread/proof.md). For increasing events $A,B$ write $A\square B$ for the existence of disjoint sets of ones certifying them. With subscripts for the sections in a last bit, the zero section is $A_0\square B_0$, and the one section is contained in $(A_1\square B_0)\cup(A_0\square B_1)$ whose intersection contains the zero section. Induction gives the bound $\tfrac12(\mathbb P(A_1)\mathbb P(B_0)+\mathbb P(A_0)\mathbb P(B_1))\le\mathbb P(A)\mathbb P(B)$. Iteration bounds the probability of disjoint certificates for any fixed number of increasing events by the product. Approximate each uniform from below by its finite binary truncation. Paths with strictly sufficient scores certify at all sufficiently fine precisions, using only the bits on their collected vertices. This proves the bound also for the disjoint paths here.

Let $Q$ be the quantile of $U$, which has continuous distribution because of the common independent uniform at the start. For $0<p\le1/2$, write $q=3p/4$, $d=\lceil32Y/p\rceil$. Apply (UR7) at $Q(1-q)$ to get $\mathbb P(U>Q(1-q),U_d\le Q(1-q))\ge q(1-q)-p/16\ge5p/16$. Requiring $U_d\le Q(1-p)$ still leaves probability at least $p/16$. Similarly $\mathbb P(U\le Q(q),U_d>Q(p))\ge p/16$. Both events have probability at most $p$. The integral of $|U-U_d|$ on either is at most $4Z+C\sqrt{p d}\log(2d)$ since $H-H_d$ is a difference of two centered spatial sums of length $d$. For $w(p)=Q(1-p)-Q(p)$ this gives
$$
 p(w(3p/4)-w(p))\le C(Z+\sqrt Y\log(2d)).
$$
Sum with $p_j=(3/4)^j/2$ down to the first $j$ such that $p_j\le m^{-4}/2$. For $m\ge2$ the logarithms cost at most $C\log(2m)$ since $Y\le 1+2m$. By monotonicity $\int_{p_j}^{1/2} w$ is bounded by the sum of $p_i(w(p_{i+1})-w(p_i))$ over $i<j$. The integral below $p_j$ is bounded by $C m p_j$ since $|U|\le C m$. The full integral equals $\mathbb E|U-Q(1/2)|$. Thus
$$
 D\le C\sqrt Y\,\log^{7/2}(2m).
$$
Combine with $Y\le C\sqrt{mD}$ and $\mathbb E|H-U|\le2Z$ to get (UR4), increasing constants at bounded lengths. $\square$

## Extension of segments

**Lemma 3.** For $T\ge2$ put $L_0=\log(2T)$ and $V=T^{2/3}L_0^{10}$. Outside probability $O_{A,M}(T^{-A})$, simultaneously for all $x\in[-T^M,T^M]^2$ and $0\le m\le T$, there is a path of length $m$ starting at $x$, and one ending at $x$, each of transverse displacement at most $V$ in absolute value and centered reward at least $-T^{1/3}L_0^{10}$.

**Proof.** For $1\le m\le T$ consider the maximum $U^*$ restricted to $|i-tm|\le V$. By (UR4), Markov's inequality and $U^*\le U$, with $D_0=T^{1/3}L_0^7$ we have for all sufficiently large $T$
$$
 \mathbb P(U^*\le-D_0)\le1/4,\qquad \mathbb P(U^*\le D_0)\ge3/4
$$
uniformly in $m$. The distribution function of the maximum of a finite family of affine functions of independent uniforms is log-concave. Indeed the sublevel sets inside the unit cube are convex and the convex combination of two such sets is included in the sublevel set at the corresponding combination of levels. The needed volume inequality for bounded convex bodies $A,B\subset\mathbb R^d$ is
$$
 |(1-u)A+uB|\ge |A|^{1-u}|B|^u\qquad(0<u<1).
$$
Here is a slicing proof. The positive-volume case in dimension one is the arithmetic-geometric mean inequality. In higher dimensions pair the sections perpendicular to the first coordinate at the same cumulative volume fraction $v\in(0,1)$, using their respective normalized uniform measures. If the section volumes there are $a,b$, their coordinates have derivatives $|A|/a,|B|/b$ in $v$. This change of variables is valid on compact subintervals of $(0,1)$, since the section volumes are bounded above and away from zero on interior compact intervals by convexity and existence of an interior ball. The section of the sum at the corresponding interpolated coordinate has volume at least $a^{1-u} b^u$ by induction. Multiply this by the derivative $(1-u)|A|/a+u|B|/b$ of the interpolated coordinate and integrate, using the arithmetic-geometric mean inequality and then exhausting $(0,1)$. This proves the inequality. Zero volumes give a trivial lower bound.

The two probability bounds and log-concavity give $\mathbb P(U^*<-(2j+1)D_0)\le 3^{-j}$ for integers $j\ge1$, by extending the secant of the log distribution function to the left. Reflect the weights in the endpoint to obtain the reversed assertion. Omitting the other endpoint changes any path score by at most one. A union bound gives the claim, since $L_0^{10}/L_0^7=L_0^3$. Length zero is immediate. $\square$

## Path interchange and disjoint crossings

It is enough to prove (UR3) in slabs of levels $[a,a+T]$ with polynomially many choices of $a$, since any path can use its starting level for $a$. We always allow a fixed polynomial enlargement of the box in Lemma 3. By translation we may write the two bounding levels as $0,T$. A strip will mean a set of sites with $s$ coordinate in a prescribed interval. Only sites between the two levels are used.

**Step 1. Positive scores in a strip, proved.** Put
$$
 W=T^{2/3}L_0^{15}.
$$
Take any $w$ with $W\le w\le T$, and any strip of width $6w$. Let $M_w$ be the largest centered reward over all paths in this strip, including segments starting or ending at arbitrary levels within $[0,T]$. We claim
$$
 \mathbb P(M_w>C\sqrt w\, L_0^5)=O_{A,M}(T^{-A})
 \tag{UR8}
$$
uniformly over polynomially bounded locations of the strip.

To see the initial probability estimate, extend both ends of any such path to the two bounding levels by Lemma 3. Both extended endpoints lie in the strip enlarged by $V$ on each side. The total cost of extension is at most $2 T^{1/3}L_0^{10}$. All extended scores are bounded above by $C(x,y)$ for their respective endpoints. Choose a fixed reference vertex on the lower level with $s$ coordinate at distance at most one from the strip midpoint and its characteristic translate on the upper level, rounding the horizontal displacement down. By additivity all these $C(x,y)$ are bounded above by the absolute centered cocycle between the reference vertices and two spatial maxima of radius $10w$ on the bounding levels. The expected bound is at most $C T^{1/3} L_0^6+C\sqrt w L_0^2$ by (UR4) and (UR5). Since $\sqrt w\,L_0^3\ge T^{1/3}L_0^{10}$, Markov's inequality gives $\mathbb P(M_w>x)\le1/4$ with $x=C_1\sqrt w L_0^3$ and a sufficiently large constant.

For any positive integer $k$, a path scoring more than $k(x+C_2)$ has $k$ disjoint consecutive pieces scoring strictly more than $x$. Stop each piece when its score first exceeds $x$, where $C_2$ bounds the one-step reward. Collected sites are disjoint by the endpoint convention. Thus by the disjoint occurrence bound of Lemma 2, the probability is at most $4^{-k}$. Take $k=\lceil L_0^2\rceil$ to prove (UR8).

**Step 2. A fast crossing is unlikely, proved.** For $W\le w\le T$ partition the transverse line into intervals of length $w/8$, with endpoints at integer multiples of $w/8$. Given an interval $I=[b,b+w/8)$, call it a fast crossing if some path within the slab starts at a site whose transverse coordinate is in $I$, has absolute transverse displacement at least $w$, and has centered reward strictly greater than $-\delta w^2/T$. It may start and end at arbitrary levels. For any prescribed $p_0>0$, there exists $\delta>0$ such that for all sufficiently large $T$ the probability of a fast crossing from any such interval is at most $p_0$, uniformly over the polynomial range used here.

Consider first positive displacement. Extend the proposed path in both directions by Lemma 3, obtaining a path from $x$ at level zero to $y$ at level $T$, with
$$
 s(x)\in[b-V,b+w/8+V],\qquad s(y)\ge b+w-V,\qquad R(x,y)>-2\delta w^2/T
$$
for sufficiently large $T$, since $w^2/T\ge T^{1/3}L_0^{30}$. Fix a site $x_0$ at level zero with $s(x_0)$ at distance at most one from $b+w/4$. Let $z$ be its ordinary free maximizing endpoint at level $T$. With probability tending to one, $|s(z)-s(x_0)|\le V$ and $R(x_0,z)\ge-\delta w^2/T$ by (UR4). On this event, $s(x)<s(x_0)$ and $s(z)<s(y)$. Up-right paths joining $x$ to $y$ and $x_0$ to $z$ must meet, as the difference of their horizontal positions changes by at most one at each step. Exchanging their tails gives
$$
 R(x_0,y)\ge R(x,y)+R(x_0,z)-R(x,z).
$$
On an event of probability tending to one, $R(x,z)\le\delta w^2/T$ simultaneously for all such $x,z$. Indeed $R(x,z)\le C(x,z)$ and the two-level estimate in Step 1 bounds the expected supremum of the absolute centered cocycle by $C T^{1/3}L_0^6+C\sqrt w L_0^2=o(w^2/T)$. No conditioning on the proposed path is used.

Thus except on a set of probability tending to zero the proposed crossing implies $R(x_0,y)>-4\delta w^2/T$ with $s(y)-s(x_0)\ge w/2$. For $0<\alpha<1$ take $\lambda=\alpha w/T$ and $\delta=\alpha/100$. The tilted maximum from $x_0$ must exceed $(\alpha/4)w^2/T$. By (UR6) and the bound on $D$ in Lemma 2 its probability is at most
$$
 C\frac{T^{4/3}L_0^6}{\alpha w^2}+C\alpha.
$$
The negative displacement case uses $s(x_0)$ at distance at most one from $b-w/8$ and $\lambda=-\alpha w/T$, with both spatial orderings reversed. The same estimates hold. Choose $\alpha$ sufficiently small in terms of $p_0$ and then $T$ sufficiently large. This proves the claim.

**Step 3. Chaining the crossings, proved.** Fix $p_0=10^{-12}$, and fix the corresponding $\delta$ from Step 2. Use all widths $w=2^j W\le T$ with $j\ge0$. Given a path, start at its initial vertex. Stop a piece at the first vertex with transverse displacement at least $w$ in absolute value from the beginning of the piece. Start again there, retaining a possible final incomplete piece. Each complete piece has displacement of absolute value in $[w,w+1]$. Every piece lies in a strip of width $6w$ centered at the midpoint of the interval containing its first site. From any one such starting interval there are at most $64$ possible next intervals for large $T$ since the absolute displacement is at most $w+1$.

For fixed width and initial interval the existence of a path with $k$ complete pieces, at least half fast in the sense that their own scores exceed $-\delta w^2/T$, has probability at most
$$
 64^k\, 2^k\, p_0^{k/2}.
$$
Indeed list the successive starting intervals and a subset of fast indices. Those pieces certify the fast crossings by disjoint sets of collected vertices even if some intervals repeat. Apply the disjoint occurrence inequality of Lemma 2. There are polynomially many initial intervals, possible starting levels of slabs and widths. Consequently for a sufficiently large $C_3=C_3(A,M)$, outside probability $O_{A,M}(T^{-A})$ every path with $k\ge C_3 L_0$ complete pieces has at least $k/2$ pieces with score at most $-\delta w^2/T$. Simultaneously by (UR8) we can suppose that each piece scores at most $C\sqrt w L_0^5$, which is at most $\delta w^2/(8T)$ for sufficiently large $T$ by the choice of $W$. Including the last incomplete piece, every such path has total score at most $-\delta k w^2/(4T)$.

At width $W$ a path with fewer than $C_3 L_0$ complete pieces has score at most $C L_0\sqrt W L_0^5$. Thus every path has score at most $C T^{1/3} L_0^{16}$. If its absolute transverse displacement $d$ exceeds $8(C_3+1)L_0 W$, take the largest width from the list at most $d/(4(C_3+1)L_0)$. Then $w\ge d/(8(C_3+1)L_0)$ and $k\ge C_3 L_0$, since $d\le(k+1)(w+1)$. Its score is at most $-c d^2/(T L_0^2)$. For smaller $d$, the term $d^2/(T L_0^2)$ is bounded by $C W^2/T=C T^{1/3} L_0^{30}$. Increasing the positive logarithmic exponent to $31$ covers these displacements as well. This proves (UR3), with bounded $T$ absorbed in the constants, and Lemma 3 gives the stated existence assertions. $\square$

**Scope.** The path bounds are conditional on linear variance. They do not bound the conditional mean of a horizontal sum given its natural past by themselves.
