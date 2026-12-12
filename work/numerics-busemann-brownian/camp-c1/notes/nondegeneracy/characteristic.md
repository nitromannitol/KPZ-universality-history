# The mean cost at the characteristic displacement

Use the uniform weights and direction in [the estimates at all heights, (AB1)–(AB5)](boxes.md). Write $\rho=t/(1-t)$. The ordinary reward $R_x^m(y)$ includes both end weights on the path from $(x,0)$ to $(y,m-1)$ and subtracts $\mu_1(y-x)+\mu_2m$. Put
$$
 a_m(j)=-\mathbb E R_0^m(j),\quad j_m=\min\arg\min_{j\geq0}a_m(j),\quad
 U_i^m=\max_{y\geq i}R_i^m(y),\qquad D_m=\mathbb E|U_0^m|.
$$
Use $A_m=a_m(j_m)+D_m$, $C_m=\max_{l\leq m} A_l$ and $w_m=|\{j:a_m(j)\leq 2 C_m\}|$ with $l$ positive and $j$ nonnegative integers.

**Theorem 1.** Proved at author level, pending checks. There is a constant $C$ depending only on the law and direction, including the coefficient in (AB1), such that for all $m\geq1$,
$$
 a_m(\lfloor\rho m\rfloor)\leq C C_m.
\tag{CH1}
$$
Consequently, for every fixed $H<\infty$, every $m\geq1$ and every integer $y\geq0$ with $|y-\rho m|\leq H$,
$$
 \mathbb P\{|R_0^m(y)|>z C_m\}\leq C_H e^{-c_H z}\qquad(z\geq0).
\tag{CH2}
$$

We use [the box estimates at every height](boxes.md) and [the recentering at the characteristic, (SW2)](shape-width.md). The proof of that recentering uses the mean cost at the characteristic only in the limit of infinitely many slabs of a fixed height. Other inputs are [the cost bound from the log-concave distribution function, (IN9)](../sign/intrinsic.md), [the disjoint occurrence argument of 04, Step 2](../../results/04-spread/proof.md), [the two selected paths of (BX8)](../sign/boxes.md), and [the grouped slabs argument of (AV11)–(AV14)](equivalence.md). These are project author inputs with the scope given there. The stationary direction includes $t_*$ by [01, Corollary 2](../../results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf).

A large cost at the characteristic gives a supporting line of nonzero slope for the finite-height mean cost. At a height attaining the largest characteristic cost so far, both ends of a partial path can be connected to fixed outer vertices by paying this larger cost. We use this to exclude long displacements toward the side of increasing cost, with exponential decay in the number of crossings of a fixed band. For bounded displacements toward the same side, even one favorable slab becomes unlikely. Grouping enough slabs forces movement in the opposite direction at every competitive score. That would give a negative mean score per row on the characteristic, contradicting the shape.

## Proof

**Step 1. A large slope at a record height, proved under the contrary assumption.** Suppose (CH1) fails. Take a sequence $m$ with $a_m(\lfloor\rho m\rfloor)/C_m\to\infty$, and replace each $m$ by a height through $m$ maximizing the numerator. This can only increase the ratio since $C_m$ is nondecreasing. On the resulting sequence, still denoted by $m$, write
$$
 q=\lfloor\rho m\rfloor,\qquad B=a_m(q),\qquad A=C_m,\qquad w=w_m.
$$
Then $m\to\infty$, $B/A\to\infty$, and $a_h(\lfloor\rho h\rfloor)\leq B$ for every $1\leq h\leq m$. We have $A\geq1/4$, so $B\to\infty$.

By convexity on the integers [in Step 1 of the mean cost estimates](../sign/intrinsic.md), there is a slope $\sigma s$, $\sigma=\pm1$, $s>0$, with
$$
 a_m(j)\geq B+\sigma s(j-q)\quad(j\geq0).
\tag{CH3}
$$
Here $q\geq1$ for large $m$, and the slope must be nonzero since $a_m(j_m)\leq A$. A positive slope is bounded by $\mu_1$ by appending one horizontal step. The magnitude of a negative slope is at most $a_m(0)/q\leq C$, by (CH3). Put $d=B/s$. Then
$$
 d\to\infty,\qquad \sigma(q-j_m)\geq (1-A/B)d,\qquad d\leq C w .
\tag{CH4}
$$
The middle inequality follows by testing $j_m$ in (CH3), and the last by [(SW2)](shape-width.md).

Throughout the proof write $u(x,r)=\sigma(x-\rho r)$ for the signed transverse coordinate of a vertex in rows $0\leq r<m$. A path from $(x,0)$ to $(y,m-1)$ has transverse change $\sigma(y-x-\rho m)$ when measured up to first entrance in row $m$. This differs from the change at the last counted vertex by a bounded constant. For any fixed $L>0$ and any real $b$ the positive part of
$$
 \sup\{R(P)/A:P\text{ in rows }[0,m),\
                 |u(\text{first vertex of }P)-b|\leq Ld\}
\tag{CH5}
$$
has a uniformly exponential upper tail. This follows from (AB4) recentered by (SW2), covering the interval of starts by $O_L(1)$ intervals of radius $w$ by (CH4). The same applies to intervals of bounded length. We use $R(P)$ with the centering convention in [the box estimate](boxes.md), so for a partial path from row $r$ to row $r'-1$ the vertical charge is $\mu_2(r'-r)$.

**Step 2. A single full slab, proved under the contrary assumption.** For every fixed $L,z\geq1$, uniformly over intervals $I$ of length at most $L d$,
$$
 \mathbb P\left\{
 \begin{array}{c}
 \text{some }x\in I\cap\mathbb Z,\ y\geq x\text{ satisfy}\\
 \sigma(y-x-\rho m)\geq-d/10,\quad R_x^m(y)\geq-z A
 \end{array}\right\}\longrightarrow0 .
\tag{CH6}
$$
Partition into $O_L(1)$ intervals of diameter at most $d/10$. In one such interval choose its extreme integer $x'$ in direction $\sigma$, ignoring an empty interval. For a candidate $x,y$ in it, $\sigma(y-x'-q)\geq-d/4$ for large $m$. Thus $y$ lies beyond $x'+j_m$ in direction $\sigma$ by (CH4). The ordinary paths from $x$ to $y$ and from $x'$ to $x'+j_m$ must intersect by the opposite orders. Hence
$$
 R_{x'}^m(y)\geq R_{x'}^m(x'+j_m)-z A-U_x^m .
$$
Put $j_*=q-\sigma\lfloor d/4\rfloor$. It is nonnegative by (CH4), and
$\sigma(y-x'-j_*)\geq0$. Set $x''=x'+j_*-j_m$. Crossing once more with the path from $x''$ to $x''+j_m=x'+j_*$ gives
$$
 R_{x'}^m(x'+j_*)\geq R_{x'}^m(y)+R_{x''}^m(x''+j_m)-U_{x''}^m .
$$
The two rewards to the minimizing displacement have expected negative parts at most $2A$ by their means and the upper bound by the respective ordinary maxima. The upper tails for the supremum over $x$ and for $U_{x''}^m$ follow from (CH5). Thus if the indicated event has probability bounded below along a subsequence, for one subinterval and some fixed $H,p>0$ we have $\mathbb P(R_0^m(j_*)\geq-H A)\geq p$ there, by deterministic translation. But (IN9) would give $a_m(j_*)\leq C_{H,p} A$, contradicting $a_m(j_*)\geq 3 B/4$ from (CH3). This proves (CH6).

**Step 3. A long crossing in part of the slab, proved under the contrary assumption.** Fix $H_0=4(1+\rho)$. For real $b$, $D\geq1$ write $J(b,D)$ for the supremum of the scores of nonempty paths in rows $[0,m)$ having first and last transverse coordinates within $H_0$ of $b$ and $b+D d$ respectively. Take this value to be $-\infty$ for an empty family. The family is finite since the first vertex lies in a finite set and the last vertex does as well. We claim
$$
 \lim_{D\to\infty}\limsup_{m\to\infty}\sup_b
       \mathbb P\{J(b,D)>-B\}=0 .
\tag{CH7}
$$
All limits in $m$ here and below are on the sequence of Step 1.

We describe two connections inside these same $m$ rows. Put
$$
 x_0=\lfloor\sigma b-H_0-2\rfloor,\qquad
 y_0=\lceil\rho m+\sigma(b+Dd)+H_0+2\rceil .
$$
For a possible first vertex $(x,r)$ and last vertex $(y,s-1)$, we have
$$
 x-x_0=\rho r+O(1),\qquad y_0-y=\rho(m-s)+O(1),
$$
both nonnegative with errors bounded solely in terms of $\rho$. If $r>0$, connect from $(x_0,0)$ to first entrance at $(x,r)$ using rows strictly below $r$. If $s<m$, leave the selected last vertex by a vertical step and connect from $(y,s)$ to $(y_0,m-1)$ using rows at least $s$. These two ordinary rewards have expected negative parts bounded by $C B$. Indeed their displacements are between the floor of the respective characteristic displacement and a bounded number of steps beyond it, so the record bound and appending horizontal steps give mean costs at most $B+C$. Their positive parts have means at most $A$. If $r=0$, use only horizontal steps to the selected first vertex, counting the additional weights strictly before it. If $s=m$, use only horizontal steps after the selected last vertex on its row. These two exceptional connections have deterministic lower bounds $-C$ for the additional centered scores.

If (CH7) fails, for arbitrarily large fixed $D$ and a subsequence of $m$ there is a choice of $b$ with the indicated probability at least a fixed $p\in(0,1/4)$. Increase the threshold to a value $a\geq -B$ for which the probability of a path above it is $p$, using continuity of the finite maximum. Choose a path above it with latest possible starting row, and one with earliest possible ending row, using fixed tie rules. The first selected vertex, restricted to selection on row $r$, uses only rows at least $r$, since all paths tested in that case start on or above that row. The second selected last vertex on row $s-1$ uses only rows at most $s-1$ by the opposite argument. Therefore the probability of selection with either connection costing more than $M B$ is at most $C p/M$, by summing the two conditional bounds over the possible selected vertices.

By disjoint occurrence, the two selected paths must intersect outside an event of probability at most $p^2$. On intersection, exchange tails to give a path from the latest start to the earliest end. Its score is at least $2a-J(b,D)$ since the other recombination still lies in the family and the two scores add to the same total. By (CH5), $\mathbb P(J(b,D)>B)=o(1)$ uniformly in $b,D$. Therefore, with $M$ fixed sufficiently large, the two connections give
$$
 \mathbb P\{R_{x_0}^m(y_0)\geq -(3+2M)B\}\geq p/2
$$
for large $m$, with impossibility if $y_0<x_0$. In the feasible case $\sigma(y_0-x_0-q)\geq Dd-O(1)$. Thus (CH3) gives $a_m(y_0-x_0)\geq B D$ for all large $m$. On the other hand (IN9) gives $a_m(y_0-x_0)\leq C_{M,p} B$ since $D_m\leq A=o(B)$. This excludes arbitrarily large $D$, proving (CH7).

**Step 4. Cell transitions, proved under the contrary assumption.** Take a slab of height $m$. Partition starts by $u(x,0)\in[b+s W,b+(s+1)W)$ and first entrances at the top by $u(y,m)\in[b+l W,b+(l+1)W)$, for integer indices $s,l$. Here $b$ is any real number and $W=Dd$ with $D$ a sufficiently large constant to be fixed. Let $Y_{s,l}$ be the supremum of scores divided by $A$ from these starts to these entrances, with value $-\infty$ for an empty family.

We will choose $D$ and a fixed $\lambda_0>0$ so that for each fixed $0<\lambda\leq\lambda_0$, each of $\gamma=3,6$, and all sufficiently large $m$,
$$
 \sup_{b,s}\sum_l e^{\gamma(l-s)}
                  \mathbb E e^{\lambda Y_{s,l}}\leq C_4 .
\tag{CH8}
$$
The threshold for $m$ may depend on $\lambda$. The constant $C_4$ need not.

For $l-s\leq2$ the unweighted expectation is bounded by $2$ for sufficiently small $\lambda_0$ by (CH5) once $D$ is fixed. For $k=l-s\geq3$ consider a candidate path. Since one step changes $u$ by at most $1+\rho$, it reaches each successive threshold $b+(s+j)W$ for $1\leq j\leq k-1$ before or at its last counted vertex when $m$ is large. Let $z_j$ be the first vertex reaching or exceeding that threshold. These vertices are strictly ordered on the path, with overshoots at most $1+\rho$. Keep as separate pieces the parts from $z_1$ through $z_2$, from $z_3$ through $z_4$, and so on for $\lfloor(k-1)/2\rfloor$ pieces. Each belongs to the family of $J$ at the corresponding pair of thresholds. Keep also the intervening pieces, including the initial part and the final part, without duplicating any vertex. Each such additional piece is empty or belongs to a family in (CH5), with first transverse coordinate in the initial cell or within $H_0$ of a prescribed threshold. No restriction on its last vertex is needed. The prescribed families are deterministic for each fixed pair of cells and offset $b$.

For any list of these pieces, the sum of their rewards with a fixed constant $C_5=1+|\mu_2-\mu_1|$ added per piece bounds the full score above. This holds because the centering error at each split is zero for a vertical step and has magnitude $|\mu_2-\mu_1|$ for a horizontal step, with empty pieces scored zero.

We use the following product bound. The expected supremum of the products
$$
 \prod_P \exp(\lambda(R(P)+C_5)/A)
$$
over vertex-disjoint choices in these families is at most the product of the expected individual suprema. Indeed integrate over positive thresholds for each factor the probability that disjoint paths exceed all thresholds. This integral dominates the expected supremum by considering the rectangle below the factors of each possible choice. Disjoint occurrence bounds the probability by the product of individual probabilities. Apply Tonelli and, for infinite families, exhaustion by finite rectangles. Empty pieces have an empty witness. This is precisely [the disjoint traversal argument of (BX3), Step 5](../sign/boxes.md).

Fix $D$ so large that the probability in (CH7) is at most $e^{-100}$ for all sufficiently large $m$ and all offsets. Now choose $\lambda_0>0$ so small using (CH5) that for every $0<\lambda\leq\lambda_0$ the expected square of the supremum of each individual factor is at most $2$, uniformly in the cell indices and offsets. For a crossing factor, Cauchy–Schwarz gives the sharper first moment bound
$$
 e^{\lambda(-B+C_5)/A}+\sqrt{2}e^{-50}\leq e^{-40}
$$
for all sufficiently large $m$ depending on $\lambda$. Thus the overall exponential expectation for $k\geq3$ is at most
$$
 2(2 e^{-40})^{\lfloor(k-1)/2\rfloor}.
$$
This proves (CH8) for both weights by summing the geometric bounds.

**Step 5. A fixed number of consecutive slabs, proved under the contrary assumption.** Continue the cells at each slab boundary with common offset $b$ in the global transverse coordinate. In coordinates measured from the first row of each slab, this just changes the real offset, which is allowed in (CH8). Take an integer $K>20D$. Define $V_{s,l}$ to be the supremum of the scores divided by $A$ of actual paths through $K$ slabs from cell $s$ to cell $l$, ending by first entrance to the terminal row. The pieces of each such path concatenate at their true first entrance columns. For bounding the exponential moments above we can drop this requirement and sum over all lists of intermediate cells. By independence of the slabs, (CH8) gives for each fixed $0<\lambda\leq\lambda_0$, both $\gamma=3,6$, and all sufficiently large $m$,
$$
 \sup_{b,s}\sum_l e^{\gamma(l-s)}
              \mathbb E e^{\lambda V_{s,l}}\leq C_4^K .
\tag{CH9}
$$

For fixed integer $j\geq0$ we claim that $V_{s,s+j}\to-\infty$ in probability uniformly over $s,b$. Fix a score threshold $-z$ with $z\geq1$. First, lists of intermediate cells with some index change of magnitude greater than $M$ can be discarded with an error tending to zero as $M\to\infty$, uniformly for large $m$. Indeed the single-step estimate at $\gamma=3$ has a uniform summable tail on the negative indices by the unweighted bound $2$, and on the positive indices by the $\gamma=6$ estimate. In the product yielding (CH9) at $\gamma=3$ and $\lambda=\lambda_0$, the part with any one of the $K$ changes so large therefore vanishes uniformly. Apply Markov's inequality, using the factor $e^{3j}\geq1$ at the prescribed final cell.

At fixed $M$, there are only a bounded number of potential starting cells relative to $s$. By (CH5) all their normalized single-slab scores are bounded above by a fixed $H$ outside a probability that can be made arbitrarily small by increasing $H$. For a path with normalized total score above $-z$, all its $K$ normalized scores are then at least $-z-(K-1)H$. But if every one of its transverse changes up to the next entrance were less than $-d/10$, then the actual final transverse coordinate would be more than $K d/10>W$ below the initial one. This is impossible at $j\geq0$. Therefore some slab satisfies the event of (CH6), whose probability tends to zero after taking the union over the bounded number of candidate starting cells. This proves the claim.

Fix $0<\theta<1/2$ small and put $\lambda=\theta\lambda_0$. By Hölder and (CH9) at $\lambda_0$,
$$
 \sup_{b,s}\sum_{l<s} e^{3(l-s)}\mathbb E e^{\lambda V_{s,l}}
 \leq\left(\sum_{j<0} e^{3j}\right)^{1-\theta} C_4^{K\theta}<1/2
$$
if $\theta$ is sufficiently small. For each fixed $j\geq0$ the claim just proved and (CH9) at $2\lambda$ show that $\mathbb E e^{\lambda V_{s,s+j}}$ tends to zero uniformly. The sum with weight $e^{3j}$ over $j\geq0$ therefore tends to zero uniformly as well by (CH9) at $\gamma=6$. Choose a single sufficiently large $m$ so that
$$
 \sup_{b,s}\sum_l e^{3(l-s)}\mathbb E e^{\lambda V_{s,l}}<3/4.
\tag{CH10}
$$

**Step 6. Returning to the characteristic, proved.** Take $l$ successive groups of $K$ slabs from the origin. Use global offset $-W/2$ so that the origin and the characteristic terminal column $y=\lfloor\rho lKm\rfloor$ at first entrance on row $lKm$ both have index zero. Here $m$ was taken sufficiently large that $W>2$. By independence of groups and (CH10),
$$
 \mathbb E e^{\lambda R_0^{lKm}(y)/A}\leq(3/4)^l .
$$
Indeed sum over all lists of group boundary indices. The product of factors $e^{3(l'-s')}$ for successive changes from $s'$ to $l'$ telescopes to one on every list beginning and ending in the prescribed cell. Jensen's inequality yields $\mathbb E R_0^{lKm}(y)\leq l A \log(3/4)/\lambda$. This is impossible as $l\to\infty$ at fixed $m,K$, by the shape estimate [01, (M3)](../../results/01-moments/proof.md) and $g(\rho,1)=\mu_1\rho+\mu_2$. Thus (CH1) holds.

For (CH2), convexity, $a_m(0)\leq C m$ and the bound $\mu_1$ on the positive successive differences imply a uniform bound on the absolute successive differences within bounded distance of $\rho m$, for all large $m$. The remaining finite heights and displacements are absorbed in the constant. Thus $a_m(y)\leq C_H C_m$. The positive tail follows from (AB5), and the negative part has mean at most $a_m(y)+D_m\leq C'_H C_m$. Log-concavity of the distribution function, as in [the proof of (IN9)](../sign/intrinsic.md), now gives the exponential lower tail by comparing the distribution function at $-4 C'_H C_m$ and $4 C'_H C_m$ and extrapolating its logarithm to the left. Increase $C'_H$ if needed to include the positive first moment. This proves (CH2).
