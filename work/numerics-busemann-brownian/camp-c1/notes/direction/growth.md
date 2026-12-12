# An upper power below one half for ordinary scores under two stationary first moment bounds

Use i.i.d. uniform vertex weights and the definitions in [the regularity note](regularity.md). Fix a compact interval $I$ of labels, and suppose
$$
 c_0\sqrt n\leq\mathbb E|S_n^a|\leq C_0\sqrt n
 \qquad(a\in I,\ n\geq1)
 \tag{DG1}
$$
for fixed $0<c_0,C_0<\infty$. The interval may consist of one point.

For a fixed $a\in I$, let $R_x^m(y)$ be the maximal score to first entrance at $(y,m)$ from $(x,0)$. It counts all weights through row $m-1$, including the last vertex before that vertical step, and subtracts $\mu_1(a)(y-x)+\mu_2(a)m$. Write
$$
 \begin{gathered}
 U_x^m=\max_{y\geq x} R_x^m(y),\qquad b_m=-\mathbb E U_0^m,\qquad
 D_m=\mathbb E|U_0^m|,\qquad a_m(j)=-\mathbb E R_0^m(j),\\
 e_m=\min_{j\geq0}a_m(j),\qquad A_m=e_m+D_m,\qquad
 w_m(V)=|\{j\geq0:a_m(j)\leq2V\}|,\qquad w_m=w_m(A_m)
 \end{gathered}
$$
and let $j_m$ be the smallest minimizing $j$. All depend on $a$.

**Theorem 12. Author proof under (DG1), pending check.** There exist $1/4<\chi<1/2$ and $C<\infty$, uniform in $a\in I$, with
$$
 A_m\leq C m^\chi\qquad (m\geq1).
 \tag{DG2}
$$

**Corollary 13. Author proof under (DG1), pending check.** Suppose $I$ has nonempty interior and let $I'$ be a compact subinterval of its interior. There are $c>0$ and $C<\infty$ such that
$$
 f(t)+f'(t)(u-t)-f(u)\geq c|u-t|^{(1-\chi)/(1-2\chi)}
 \qquad(f'(t)\in I',\ 0\leq u\leq1).
 \tag{DG3}
$$
Also, for every integer $j\geq0$ and integer $m\geq1$ with $f'(j/(j+m))\in I'$,
$$
 0\leq g(j,m)-\mathbb E L(0,(j,m))\leq C m^\chi,\qquad
 \|L(0,(j,m))-\mathbb E L(0,(j,m))\|_p\leq C_p m^\chi
 \quad(1\leq p<\infty).
 \tag{DG4}
$$

The proof uses [the moment consequences (DR4)](regularity.md), [15, (AT3), (AT5)–(AT8), (AT12)–(AT14)](../../results/15-all-lengths/proof.md), [17, (BX3) with its Corollary 2](../../results/17-variance-power/boxes.md) and [17, (SE1)](../../results/17-variance-power/separation.md). The last two estimates are also in the corresponding [box](../sign/boxes.md) and [negative mean](../sign/separation.md) reports. The uniformity checks in Steps 1–2 of the regularity note apply to all these uses independent of whether $I$ contains more than one point. Those steps through the box and ordinary mean estimates use only the lower stationary first moment bound, as is explicit in the proof of (DR4). The upper variance bound of (DR1) is unnecessary here.

Here is the argument. Suppose the growth of $A_m$ reaches exponent $1/2$. At suitably chosen scales $M$ a small width compared to $A_M^2$ would make the upper stationary profile nearly constant on intervals of that width. Then there is little gain in choosing a different start in the next slab. This would force growth close to linear instead of square root. At the scales with width comparable to $A_M^2$, break the maximizing path into $k$ slabs. The total variation of its displacement from the central slope on that partition is bounded by a fixed multiple of $A_M^2$, uniformly on dyadic partitions. But a function of bounded variation is differentiable almost everywhere. This makes the path predictable to a small fraction of one slab width on most slabs from a much coarser mesh. For each prescribed list of intervals of this small width, the ordinary score has strongly negative mean over the slabs. There are too few lists to permit the actual score.

## Proof of Theorem 12

**Step 1. Scale comparisons, author proof under (DG1).** By (DR4), (AT5) and (AT6),
$$
 \begin{aligned}
 c m^{1/4}\leq A_m&\leq C\sqrt{m\log(2m)},\qquad
 c A_m\leq w_m\leq C A_m^2,\qquad 0\leq j_m\leq Cm,\\
 A_{km}&\leq 2k A_m,\qquad
 w_{2m}\leq C w_m,\qquad
 w_m/A_m\leq C w_{km}/A_{km},\\
 |j_{km}-k j_m|&\leq C k A_m w_{km}/A_{km}.
 \end{aligned}
 \tag{DG5}
$$
Here $k,m$ are any positive integers. By convexity as in (AT6), for $V\geq A_m$
$$
 w_m(V)\leq C(V/A_m)w_m\leq C V A_m.
 \tag{DG6}
$$
The negative tail of $U_0^m$ in units $D_m$ and that of each $R_0^m(j)$ in units of its first absolute moment are bounded by $C e^{-c z}$ at negative threshold $-z$ in the respective units, by (AT5).

Use the following form of (BX3). For any dyadic $m$ and $V\geq A_m$ such that
$$
 A_h\leq C_1 (h/m)^{1/4}V\qquad(h\leq m\text{ dyadic}),
 \tag{DG7}
$$
put $W=w_m(V)$. For starts in any interval of $W$ consecutive columns on row zero, every path from one of those starts in rows $[0,2m)$ has score at most
$$
 V\left(Z-c\frac{|y-x-rj_m/m|}W\right)
 \tag{DG8}
$$
if it goes from $(x,0)$ through $(y,r-1)$, $1\leq r\leq 2m$. Here $Z\geq0$ can be taken to depend only on the first $r$ rows if $r$ is fixed, with $\mathbb P(Z>z)\leq C e^{-c z}$, constants depending also on $C_1$. Indeed in (BX3) use the center of the starting interval, subtract its distance to the start and the bounded difference $j_m/m$ in the last coordinate, and take the positive part of the supremum for the allowed paths. We will also use the bound in (BX3) for the maximum displacement at intermediate vertices.

**Step 2. Selection of scales, author proof under the contrary assumption.** It suffices to prove (DG2) for dyadic heights. For arbitrary $m$ concatenate the deterministic minimizing displacements and separately the ordinary maximizing paths on the dyadic summands in its binary expansion. Then $e_m$ is bounded by the sum of the corresponding $e_h$ and $D_m\leq 2\mathbb E(U_0^m)^-$ by nonpositive mean. The latter expression is at most twice the sum of the corresponding $D_h$. This gives (DG2) by a geometric series if the dyadic assertion holds.

Suppose the dyadic assertion fails. We can choose a sequence of labels in $I$ and dyadic $M$ tending to infinity with numbers $\epsilon\downarrow0$ such that
$$
 A_{M/k}\leq k^{-1/2+\epsilon}A_M\quad(k\leq M),\qquad
 A_{kM}\leq k^{1/2+\epsilon}A_M
 \qquad(k\text{ dyadic}).
 \tag{DG9}
$$
Indeed for small $\epsilon>0$ choose a label and a large integer $r\geq\epsilon^{-2}$ with $d_r=\log_2 A_{2^r}-r/2\geq-\epsilon^2 r$, possible by failure and the uniform bound at finite scales. Maximize $d_i-\epsilon |i-r|$ over nonnegative integers $i$ at that label. The maximum exists by (DG5), and its index tends to infinity as $\epsilon\downarrow0$ by comparison with $i=r$ and the uniform bounds. Set $M=2^i$. Comparison with all other indices gives (DG9).

Write $A=A_M$ and $w=w_M$. For every fixed dyadic $K$ there is $c_K>0$ with
$$
 c_K A\leq A_{M/K}\leq A,\qquad c_K w\leq w_{M/K}\leq C w
 \tag{DG10}
$$
eventually by (DG5), (DG9). For every fixed dyadic multiple $K M$ both quantities at that height are also comparable to $A,w$ with constants depending on $K$. Indeed $A_{K M}\geq c D_{M/L}$ by (AT7), and $D_{M/L}\geq c A$ by (AT8) for the fixed dyadic $L$ there at exponent $1/4$, using (DG9). The width lower comparison follows from (DG5). Thus (DG7) holds at each of these fixed ratios for the actual parameter $V=A_m$, with constants allowed to depend on the ratio. Here and below (AT8) can be used with any sufficiently large fixed dyadic $L$ for that exponent, as shown by its proof.

**Step 3. Ruling out small widths, author proof under the contrary assumption.** We claim that on the selected sequence
$$
 \liminf w/A^2>0.
 \tag{DG11}
$$
Pass to a subsequence with $w=o(A^2)$ if not. We first prove
$$
 \mathbb E\max_{0\leq i\leq w}(-S_i)=o(A).
 \tag{DG12}
$$
We suppress the label and extend $S_i$ to integer $i$ by $B(0,ie_1)-i\mu_1$. Fix a large dyadic $K$ and put $h=M/K$. We may take an integer $r$ with $c_K w\leq r\leq w/16$ and $4r\leq w_h$ by (DG10). Put $R=w+1$, $h_R=\mathbb E\max_{0\leq i<R}(-S_i)$. For the gap between the largest and the $2r$th largest of these $R$ values, (AT14) gives the mean bound
$$
 8 A_h+C(r/R)h_R.
$$
In detail the common displacement interval for $4r$ starts gives mean $2r$th largest at least $h_{R-4r+1}-8A_h$ by using the highest upper height there and averaging the negative parts of the corresponding $4r$ rewards. Concavity of $h_R$ yields the bound. We choose $r$ small enough as a fraction of $w$ to give $C r/R\leq1/2$, reducing $c_K$ if necessary. The mean positive part of the $2r$th largest is at most
$$
 \sum_{i=0}^{w}\mathbb E |S_i|/(2r)
 \leq C_K \sqrt w =o(A)
$$
by (DG1). Thus $\limsup h_R/A\leq16 K^{-1/2}$ by (DG9). Let $K$ tend to infinity.

The expected maximum of $-S_i$ for $-w\leq i\leq0$ is the same, by translating and using the zero mean of the anchor. Applying the weak maximal inequality for a stationary sequence to the nonnegative maxima over successive periods of length $w$ in each of the two directions now gives
$$
 \sup_{i\in\mathbb Z}\frac{-S_i}{A(1+|i|/w)}
     \ \longrightarrow\ 0\qquad\text{in probability}.
 \tag{DG13}
$$
Indeed the maximum on period $j\geq0$ relative to the original origin is at most the sum of the first $j+1$ period maxima relative to their own initial points. For the weak inequality, if a nonnegative stationary sequence $X_j$ has a prefix average among the first $n$ above $u$ at a fraction of starting indices, mark those indices. On $[0,L)$ greedily take disjoint witnessing intervals beginning at each next uncovered mark in increasing order. Their total length is at least the number of marks, and the total sum of $X$ on them exceeds $u$ times that length if there is any mark. Taking expectations gives probability of a mark at zero at most $(L+n)\mathbb E X_0/(Lu)$. Let $L$ and then $n$ tend to infinity.

Fix any dyadic $h=M/K$ with $K$ fixed. For every fixed $D>0$ we have
$$
 \max_{|i|\leq D w} U_i^h \ \leq\ U_0^h+o_{\mathbb P}(A).
 \tag{DG14}
$$
Use the stationary comparison (AT12) with upper reference $(j_h,h)$,
$$
 F_i=\max_{y\geq i}\{R_i^h(y)+H(y)\},\qquad
 H(y)=-B((j_h,h),(y,h))+\mu_1(y-j_h).
$$
The differences $F_i-F_0$ have the law of $-S_i$. The same is true for the upper profile $H(j_h+i)$. Thus (DG13) shows that $\max_{|i|\leq D w} F_i\leq F_0+o_{\mathbb P}(A)$. Also $F_0\leq U_0^h+o_{\mathbb P}(A)$. In fact at distances $|y-j_h|>L w$ use (DG8), (DG10) and (DG13) to bound the reward plus profile from above by $A(C Z+1-c_K L)$ outside a probability tending to zero. Since $U_0^h/A$ is tight, this part contributes no excess with probability tending to one as first the sequence index and then $L$ tend to infinity. At distances at most $L w$ use (DG13) for fixed $L$.

Choose $i,Y$ attaining the largest ordinary reward on the left of (DG14) using the slab alone. We have $Y-j_h=O_{\mathbb P}(w)$. Cover the starts by a bounded number of intervals of length $w_h$ using (DG10), apply (DG8) on each and compare with the tight lower bound $U_0^h/A$. Conditional on this choice the upper profile has its original distribution. Thus $H(Y)=o_{\mathbb P}(A)$ by the first moment upper bound (DG1) since $w=o(A^2)$. Consequently $U_i^h\leq F_i-H(Y)$ gives (DG14).

Choose the fixed $K$ in (AT8) at exponent $1/4$. Then $D_h\geq c A$, and (SE1) gives $b_h\geq c' A$ by (DG9)–(DG10). Take an arbitrarily large fixed dyadic $P\geq K$. In the ordinary optimizer of height $P h$ the first entrances on rows $jh$, $0\leq j<P$, are within $O_{\mathbb P}(w)$ of $j j_h$. Indeed the intermediate version of (DG8) at $P h$ bounds distances from the line of slope $j_{P h}/(P h)$ by $O_{\mathbb P}(w_{P h})$, and the slope comparison and fixed-ratio bounds in (DG5), (DG10) apply. Apply (DG14) in each of the $P$ slabs about these deterministic predicted columns. With each $U^{h,(j)}$ computed in its own slab, this gives
$$
 U_0^{P h}\leq\sum_{j=0}^{P-1} U_{j j_h}^{h,(j)}+o_{\mathbb P}(A).
$$
The positive part of the difference divided by $A$ is uniformly integrable by (DG8) at $P h$ and the negative tails in Step 1 at $h$, with $P$ fixed. Taking expectations now gives $b_{P h}\geq c' P A-o(A)$. But $b_{P h}\leq A_{P h}\leq(P/K)^{1/2+\epsilon} A$ by (DG9), a contradiction for large fixed $P$. This proves (DG11).


**Step 4. Bounds on transverse variation, author proof under the contrary assumption.** For a fixed dyadic $k\geq1$ set $m=M/k$. For all sufficiently late terms in the selected sequence (threshold allowed to depend on $k$) take
$$
 V=2 A/\sqrt k,\qquad W=w_m(V).
$$
By (DG9), $V\geq A_m$ and (DG7) holds uniformly with $C_1=1$. Hence (DG8) holds with constants independent of $k$ for this choice. The same holds with any fixed fraction of $m$ rows instead of all $m$ rows.

For integers $1\leq h\leq m$ split an ordinary path from zero through $k h$ rows into $k$ segments at first entrances. Let $x_i$ be its first column on row $ih$, $0\leq i<k$, and let $x_k$ be the last column on row $k h-1$, regarding the path as taking a vertical step immediately afterwards. If its total score is at least $-C_2 A$ for a fixed $C_2$, then, except on probability $C e^{-c k}$ simultaneously for all such paths,
$$
 \sum_{i=0}^{k-1}|x_{i+1}-x_i-hj_m/m|\leq C_3 k W.
 \tag{DG15}
$$
The constants are independent of $k,h$ except that the threshold for $M$ may depend on $k$. For the proof take
$$
 q_i=\lfloor (x_i-i h j_m/m)/W\rfloor,\qquad
 u_i=q_{i+1}-q_i .
$$
For each deterministic list of the $u_i$, since $q_0=0$ the starting columns in each slab lie in a specified interval of $W$ integers. By (DG8), for that list the total score divided by $V$ is at most
$$
 \sum_{i=0}^{k-1} Z_i+c k-c\sum_{i=0}^{k-1}|u_i|,
$$
where the $Z_i$ are independent with uniformly bounded exponential moment at some fixed positive parameter $\lambda$. Thus the probability for this list of any score at least $-C_2 A$ is bounded by
$$
 \exp(C k-\lambda c\textstyle\sum_i |u_i|),
$$
since $A/V=\sqrt k/2$. To sum over $\sum_i |u_i|\geq L k$ retain half the last exponent and use
$$
 \left(\sum_{u\in\mathbb Z}e^{-\lambda c|u|/2}\right)^k
$$
for the remaining sum. Take $L$ sufficiently large to get (DG15) because the left side there divided by $W$ is at most $k+\sum_i|u_i|$. Increasing $C_3$ can make the failure probability strictly less than $1/4$ also at bounded $k$.

For $h=m$, every displacement $y$ with $a_M(y)\leq2 A$ has probability at least $3/4$ of a reward at least $-16 A$, by bounding the first absolute moment by $4 A$ as in (AT6). Apply (DG15) with $C_2=16$. Positive probability of simultaneous success implies the deterministic bounds
$$
 |y-k j_m|\leq C_3 k W,\qquad w\leq C k W.
$$
It follows by (DG11), (DG5) and (DG6) that for every fixed dyadic $k$,
$$
 \begin{aligned}
 c A/\sqrt k\leq A_m\leq C A/\sqrt k,\quad
 c A^2/k\leq w_m\leq W\leq C A^2/k,\qquad
 |j_M-k j_m|\leq C A^2 .
 \end{aligned}
 \tag{DG16}
$$
Here and from now on, the constants are independent of $k$ and the lower threshold on the sequence index may depend on $k$. In detail $W\geq c A^2/k$, whereas $W\leq C V A_m\leq C V^2$. Hence $A_m\geq c V$ and $w_m\geq c W$.

**Step 5. Negative expected scores on short intervals of starts, author proof under the contrary assumption.** There is a fixed dyadic $k_0$ such that for every dyadic $k\geq k_0$ we have
$$
 b_m\geq c A/\sqrt k,\qquad m=M/k ,
 \tag{DG17}
$$
for sufficiently late terms. Indeed for all dyadic $r\leq m$ we have $A_r\leq C(r/m)^{1/4} A_m$ from (DG9), (DG16). These bounds therefore hold with uniform constants at all fixed dyadic fractions of $M$. By (DG16), for a sufficiently large fixed dyadic $L$ and $k\geq L$ we have $A_m\leq L^{-1/5} A_{Lm}$. Use (AT8) at exponent $1/5$ with this $L$, increasing it if needed, to get $D_m\geq c A_{Lm}\geq c' A_m$. Now apply (SE1).

Take a sufficiently large fixed power of two $L_1$. Let
$$
 s=m/L_1,\qquad \theta=1-1/L_1,\qquad h=m-s .
$$
There exist constants $\delta,\lambda,c_4>0$ such that for every nonempty integer interval $J$ of length at most $\delta A^2/k$,
$$
 \mathbb E\exp\left(\lambda\frac{\sqrt k}{A}\max_{x\in J} U_x^h\right)
       \leq e^{-c_4}.
 \tag{DG18}
$$
To prove this first require $|J|\leq w_s$, possible for the chosen length bound by (DG16) at $k L_1$, taking $\delta$ small. The starting interval is a translate of a subset of the affordable displacement interval for $s$ rows. Prepend $s$ independent rows, connecting from a fixed starting column to a maximizing start in $J$. The expected cost of this connection is at most $2 A_s$ since the maximizing start is independent of the preceding rows. Thus
$$
 \mathbb E\max_{x\in J} U_x^h\leq -b_m+2A_s\leq -c A/\sqrt k
$$
by (DG16), (DG17) for sufficiently large $L_1$. By (DG8) the positive tail in units $A/\sqrt k$ is uniformly exponential, taking $\delta$ small to have $|J|\leq W$. The negative second moment in those units is bounded by comparison with one fixed start. In fact $D_h\leq2\sum_{r} D_r\leq C A/\sqrt k$ over the dyadic summands $r$ of $h$, by concatenation and the record bound at $m$, and (AT5) supplies the negative tail. Taylor's inequality gives (DG18) with sufficiently small $\lambda>0$ and then some $c_4>0$.

**Step 6. A deterministic collection of lists, author proof.** Fix $D<\infty$. For a function $X$ on $[0,1]$ with $X(0)=0$ and total variation at most $D$, consider its values $X(i/k)$, $0\leq i<k$. We construct sets $\mathcal L_k$ of lists $(z_i)_{0\leq i<k}$ of reals, independent of $X$, with
$$
 |\mathcal L_k|\leq \exp(c_4 k/2)
 \tag{DG19}
$$
for all sufficiently large dyadic $k$, such that for every such function and all sufficiently large dyadic $k$ depending on that function, some list in the set satisfies
$$
 \max_{i<k}|X(i/k)-z_i|\leq \delta/(10k).
 \tag{DG20}
$$
This is a pointwise assertion in the function. In particular a uniform threshold over all functions of bounded variation is not needed.

Fix a small number $d>0$ with $3d<\delta/10$. Let $B$ be a large fixed power of two and $k\geq B$ dyadic. Divide $[0,1]$ into $k/B$ intervals of length $B/k$. On each such interval use the linear interpolation between the actual endpoint values. Call an interval bad if at a mesh point $i/k$ within it the error exceeds $d/k$. For every fixed function the fraction of bad intervals tends to zero as $k$ tends to infinity. Indeed at every point of differentiability in the interior, the affine approximation at that point has error $o(B/k)$ uniformly on the interval containing it, including both endpoints. Linear interpolation thus has error $o(B/k)$ too, and $B$ is fixed. Differentiability almost everywhere for functions of bounded variation and bounded convergence give the assertion, ignoring the countable partition boundaries.

Round each endpoint value on the coarse partition to a nearest multiple of $d/k$, recording the integer index, beginning with zero. The sum of the absolute changes in these indices is at most $(D/d+1)k$. Prescribe an arbitrary subset of at most $\tau k/B$ intervals as bad. Record also the successive rounded changes at the fine mesh points on each bad interval, beginning from its own rounded left endpoint. The total absolute sum of these further changes is also at most $(D/d+1)k$. Construct the list from linear interpolation on the other intervals and the separately recorded values on bad intervals, using the supplied coarse values at boundaries. Inconsistent lists may be discarded. For the actual choices this gives error at most $2d/k$ for all large $k$.

For completeness, integer lists of length $l$ and sum of absolute values at most $H=\lceil(D/d+1)k\rceil$ number at most
$$
 2^l {H+l\choose l} \leq (2e(H+l)/l)^l
$$
for $l\geq1$. This counts the coarse changes with $l=k/B$ and the additional changes padded by zeros with $l=\lceil\tau k\rceil$. The choice of bad intervals costs a factor at most $2^{k/B}$. Choose $B$ large and $\tau$ small so that (DG19) follows for large $k$. The actual choices are admitted eventually for every fixed function. This proves the assertion.

**Step 7. The contradiction, author proof under the contrary assumption.** Consider the ordinary maximizing path for $U_0^M$. With probability bounded below, uniformly in late terms, it satisfies the three conditions
$$
 U_0^M\geq-C_5 A,\quad
 \max_{(x,r)\text{ on the path}}|x-rj_M/M|\leq C_5 A^2,\quad
 \text{score in the final }M/L_1\text{ rows}\leq C_5 A .
 \tag{DG21}
$$
In the last condition the segment begins at first entrance to its rows. In fact the first two hold with probability arbitrarily close to one by the definition of $D_M$, (DG5) and the intermediate version of (DG8). The possible starts of the final segment on this event are in an interval of length $O(A^2)$, covered by a bounded number of intervals of length $w_M$ by (DG11). Apply (DG8) at $M$ translated to the start of these rows. First fix the constants for the first two conditions and then the upper bound for the last one, combining them into $C_5$.

For each dyadic $k\geq k_0$ write $x_i$ for the first entrance column of this path on row $ih$ with $h=\theta M/k$ and $0\leq i\leq k$. The partition always ends on row $\theta M$. Its cumulative score through the partition on (DG21) is at least $-2 C_5 A$. By (DG15) with $C_2=2 C_5$ and (DG16), except for probability $C e^{-c k}$ the following therefore holds on (DG21),
$$
 \sum_{i=0}^{k-1}\left|
     \frac{x_{i+1}-x_i-\theta j_M/k}{A^2}\right|\leq D
 \tag{DG22}
$$
for one fixed $D$ independent of $k$. Use this $D$ in Step 6.

For any prescribed list of $k$ nonempty integer intervals of lengths at most $\delta A^2/k$, the probability of any path through the first $\theta M$ rows with starts in the specified intervals at the successive partition heights and score at least $-2C_5 A$ is at most
$$
 \exp(2\lambda C_5\sqrt k-c_4 k).
$$
Indeed the score is bounded above by the sum of the corresponding ordinary maxima over the starts on these $k$ independent slabs, so (DG18) applies. For each list in (DG19) take the intervals of all integers within distance $\delta A^2/(4k)$ of the centers
$$
 i\theta j_M/k+A^2 z_i\qquad(0\leq i<k).
$$
Their lengths satisfy the required bound for each fixed $k$ and sufficiently late terms as $A\to\infty$. Ignore lists having an empty interval. Thus the probability of existence for any of these lists is at most $\exp(2\lambda C_5\sqrt k-c_4 k/2)$.

Take a fixed sufficiently large dyadic $k_*$. The preceding error probabilities and those in (DG22), summed over all dyadic $k\geq k_*$, are strictly smaller than the lower probability in (DG21). For every finite dyadic cutoff $K\geq k_*$, at all sufficiently late terms with $M$ divisible by $K L_1$ there is therefore a path satisfying (DG21), (DG22) for all dyadic $k\in[k_*,K]$ and avoiding all the prescribed lists at each such $k$. Choose a sequence of such paths with $K\to\infty$. On the mesh of denominator $K$ put
$$
 X_M(i/K)=\frac{x_i-i\theta j_M/K}{A^2},
$$
where $x_i$ now denotes the starts for that mesh, including the terminal $x_K$. The coarser sampled values coincide because the first entrance is used in each partition. By (DG22), $X_M(0)=0$ and its total variation on the mesh is at most $D$. Pass to a diagonal subsequence converging at every dyadic point. The limiting dyadic values extend to a function $X$ of variation at most $D$, by keeping every specified value and filling the remaining values by right limits along the dyadic points. Such limits exist by bounded variation and the bound on finite variations passes to the extension by approximating unspecified points from the right in order.

Apply Step 6 to this fixed function at one sufficiently large dyadic $k\geq k_*$. Fix the resulting list from (DG20). Convergence at this finite mesh ensures that the sampled values of $X_M$ have error at most $\delta/(4k)$ from the list for all sufficiently late paths, contradicting their avoidance of all prescribed lists. This proves (DG2).


## Proof of Corollary 13

**Step 8. Dual slopes and point-to-point rewards, author proof under (DG1).** Write
$$
 W_m(j)=L(0,(j,m-1))+\omega_{(j,m-1)},\quad
 M_m(j)=\mathbb E W_m(j),\qquad G(r)=g(r,1).
$$
The mean is concave in the column variable by crossing as in Step 1 of 15. Its rescaling $r\mapsto M_m(mr)/m$, linearly interpolated between grid points, tends uniformly on every compact positive interval to $G$ by [01, (M3)](../../results/01-moments/proof.md), local Lipschitz continuity of $g$ in the interior and boundedness of individual weights. Consequently every supporting slope at the grid points of such an interval converges uniformly to the derivative $G'$ at the corresponding point. To see this compare it with the two secant slopes over each fixed small radius, take $m$ large and use uniform continuity of $G'$ on a slightly larger compact interval as the radius decreases.

For $r=t/(1-t)$, $G'(r)=\mu_1(f'(t))$. The mapping $a\mapsto\mu_1(a)$ is continuous and strictly increasing, by the tangent inequalities [in (DA14)](windows.md) or directly by comparing two distinct supporting lines at either contact. The ratios with labels in $I'$ lie in a compact positive interval. Thus, for every sufficiently large $m$ and every $j$ as in (DG4), we may take a supporting slope of $M_m$ at $j$ and write it as $\mu_1(a')$ with $a'\in I$. Then $j$ minimizes $a_m$ at this label, and
$$
 M_m(j)\leq g(j,m)\leq \mu_1(a')j+\mu_2(a')m=M_m(j)+e_m(a').
 \tag{DG23}
$$
The first inequality follows from $W_m(j)\leq L(0,(j,m))$ and the upper bound of (M3). This proves the mean bound in (DG4).

For the same $a'$ the negative tail of $W_m(j)-\mu_1(a')j-\mu_2(a')m$ is exponentially bounded at scale $C m^\chi$ by (AT5) and (DG2), since its first absolute moment is at most $2 D_m+e_m$. Also
$$
 L(0,(j,m))\leq W_{m+1}(j)
 \leq U_0^{m+1}+\mu_1(a')j+\mu_2(a')(m+1).
$$
The positive part of $U_0^{m+1}$ at this label has exponential tail at scale $C m^\chi$ by (DG8) at a dyadic $M\in[m+1,2(m+1)]$ with $V=C M^\chi$ sufficiently large, using (DG2) and $\chi>1/4$. These bounds and (DG23) prove the remaining part of (DG4). Constants can cover bounded heights as well, since the possible columns are then bounded.

**Step 9. A lower bound for the tangent deficit, author proof under (DG1).** It suffices first to prove the bound for small distances. For $f'(t)=a\in I'$, set $r=t/(1-t)$, and let
$$
 \Delta_a(x)=\mu_1(a)x+\mu_2(a)-G(x).
$$
Take any sufficiently small $l>0$ and either sign $\sigma=1,-1$. Put $b=\Delta_a(r+\sigma l)$. The deficit at $r$ vanishes, so by convexity the full interval between the two ratios has deficit at most $b$. The labels throughout this interval belong to a compact subinterval of the interior of $I$, uniformly by continuity. Take
$$
 m=\left\lceil C_6 l^{-1/(1-2\chi)}\right\rceil .
$$
There are two integer columns $j_1<j_2$ with $j_2-j_1\geq ml/2$ and both ratios $j_i/m$ in the stated interval. At the targets $z_i=(j_i,m)$, (DG4) and domination by the cocycle imply
$$
 \mathbb E|B^a(0,z_i)-\mu(a)\cdot z_i|\leq C m^\chi+2m b.
$$
Indeed the centered variable has mean zero, and its negative part is bounded by that of the centered ordinary reward plus the bias and tangent deficit. By additivity, stationarity and (DG1),
$$
 c_0\sqrt{ml/2}\leq \mathbb E|S_{j_2-j_1}^a|
                 \leq 2C m^\chi+4m b .
$$
Choose $C_6$ sufficiently large to absorb the first term, giving $b\geq c\sqrt{l/m}\geq c' l^{(1-\chi)/(1-2\chi)}$. In the original coordinates the deficit at $u$ equals $(1-u)\Delta_a(u/(1-u))$. The change of variable has derivative bounded above and below by positive constants on the compact intervals used. This proves (DG3) for small distances. The convexity of the deficit along each side extends the estimate to all distances after decreasing the constant.

## Scope

This proof uses both bounds in (DG1). In particular, if the first alternative of [Corollary 10](flat.md) fails then (DG2)–(DG4) hold locally on the dense open set of slope labels there. They do not identify a direction with a nondegenerate Brownian limit or a violation. The upper power here is for ordinary rewards and is conditional on the stationary estimates. The prediction of a one-third exponent is not proved.

