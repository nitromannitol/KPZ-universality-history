# Exponential tails from a record of ordinary costs

Take independent uniform weights and a direction $t$ satisfying [15, (AT1)](../15-all-lengths/proof.md). Use the centered ordinary rewards $R_{h,x}(y)$, ordinary maxima $U_{h,x}$ and costs $D_h,a_h,e_h$ of [the stopping rule](stopping.md). Put $A_h=e_h+D_h$, let $j_h$ be the least minimizer of $a_h$ and put $w_h=|\{j\geq0:a_h(j)\leq2A_h\}|$. For a nonempty finite up-right path $P$ from $(x,r)$ to $(y,s-1)$, write
$$
 R(P)=\sum_{z\in P}\omega_z-\mu_1(y-x)-\mu_2(s-r)\,.
$$
Thus the last vertex is included and a final vertical step is charged without including the vertex reached by this step. For a dyadic height $m=2^i$ put $v=j_m/m$ and $u(x,r)=x-v r$.

**Theorem 1.** Proved, author claim. Fix $0<\delta<1$ and $C_0\geq1$. Suppose the dyadic height $m=2^i$, $i\geq0$, satisfies
$$
 A_{m/2^l}\leq C_0\,2^{-\delta l} A_m
       \qquad(0\leq l\leq i)\,.
\tag{BX1}
$$
There are $c,C>0$ depending only on $\delta,C_0$, the law and direction such that the following bounds hold with $A=A_m$, $w=w_m$. For $D\geq1$, $b\in\mathbb R$, take the tube
$$
 \mathcal T(b,D)=\{(x,r)\in\mathbb Z^2:0\leq r<2m,\ |u(x,r)-b|\leq D w\}\,.
$$
For $z\geq0$,
$$
 \mathbb P\{\sup_{P\subseteq\mathcal T(b,D)} R(P)>z\sqrt D A\}\leq C e^{-c z}\,.
\tag{BX2}
$$
For paths in rows $[0,2m)$ starting at a vertex with $|u-b|\leq w$, one has
$$
 \mathbb P\left\{\sup_P\left(\frac{R(P)}A+
              c\max_{y\in P}\frac{|u(y)-b|}w\right)>z\right\}\leq C e^{-c z}
       \qquad(z\geq0)\,.
\tag{BX3}
$$
In particular $\|U_h^+\|_p\leq C(p) A$ for every $1\leq h\leq2m$ and every finite $p\geq1$, and $\|U_m\|_p+\|U_{2m}\|_p\leq C(p) A$.

The proof uses [15, Steps 1–2](../15-all-lengths/proof.md), [the stopping rule, (ST1)](stopping.md) and the disjoint occurrence argument of [04, Step 2](../../results/04-spread/proof.md). The record (BX1) uses only shorter scales. In particular the upper moments in this theorem do not require any bound on the growth of the costs at larger heights.

For a supremum over a tube, a path of large score splits into two disjoint paths exceeding a smaller threshold. This gives an exponential tail from a single quantile. To bound that quantile we connect two deterministically placed outer rows to a random path in the tube. The starting vertex must be selected without looking below its row, and the final vertex without looking above its row. We use the latest start and the earliest end of two potentially different paths and exchange their remaining portions at an intersection. A second use of this construction shows that traversing the tube costs a large amount with high probability. We then divide a path into disjoint pieces that make such traversals.

## Proof

**Parameters for the width, proved.** We will also use $w_h(B)$ with $B\ge A_h$. In this case (AT3) holds with $B,w_h(B)$ replacing $A_h,w_h$. Indeed the same proof uses the first displacement outside the interval of cost at most $2B$ and the increasing secant slopes to give cost at least $L B$ at distance at least $Lw_h(B)$, uses $D_h,e_h\le B$ for the comparison at the minimizing column and at the crossed start, and concludes by (AT28). For $B'\ge A_{2h}$ with $B'\le C_0' B$, the splitting argument for (AT6) then gives $w_{2h}(B')\le C(C_0')w_h(B)$. In that argument the first absolute moment at a chosen displacement of cost at most $2B'$ is at most $4B'$, the two shorter maxima have expected positive parts at most $B$ each, and the parameter $80$ in (AT3) can be replaced by $16(1+C_0')$. Also $w_h(B)\ge c B$ by extending paths horizontally from a minimizing displacement.

**Step 1. Displacements for the two connections, proved under (BX1).** We have $A\geq1/4$, $w\geq c A$ and $0\leq v\leq C$ by [15, (AT4) and Step 1](../15-all-lengths/proof.md), using $e_m\leq a_m(0)\leq C m$. For each dyadic $h\leq m$ one has
$$
 \frac{w_h}{A_h}\leq C\frac wA\,.
\tag{BX4}
$$
Indeed concatenate $k=m/h$ deterministic displacements of cost at most $2A_h$. This gives a full interval of $k(w_h-1)+1$ displacements of cost at most $2k A_h$. Also $A\leq2k A_h$ by concatenating minimizers and separately ordinary maxima, using $D_m\leq2\mathbb E U_m^-\leq2kD_h$. By convexity of $a_m$, an integer column $j$ with $a_m(j)\leq H A$ has
$$
 |j-j_m|\leq C(1+H)w\,.
\tag{BX5}
$$
This follows from the linear lower bound beyond the endpoints of the interval as in [15, Step 1](../15-all-lengths/proof.md). Applying (BX5) to the two ends gives $w_h-1\leq C A_h w/A$. Absorb the one using $A_h\geq1/4$ and $w/A\geq c$.

For $2h\leq m$, $a_{2h}(2j_h)\leq2A_h$. Applying (BX5) at $2h$ and then (BX4) gives
$$
 |2j_h-j_{2h}|\leq C(A_h+A_{2h})w/A\,.
$$
Consequently $\sum_{h\leq m}|j_h-hv|\leq C w$ over dyadic $h$. In fact the error at $h$ is at most half the error at $2h$ plus half the displayed bound. Sum downward using the geometric series from (BX1). By binary expansion of the number of rows, using two copies of $m$ when needed, for each integer $0\leq r\leq2m$ there is a deterministic displacement $k_r$ with
$$
 |k_r-r v|\leq C w,\qquad a_r(k_r)\leq C A\,.
\tag{BX6}
$$
For $r=0$ take $k_0=0$ and cost zero. The second estimate follows by concatenation and (BX1).

Let $a$ be the left endpoint of the displacement interval defining $w$, and $d_0=a+w/2$. Every integer in $[a,a+w]$ has cost at most $C A$, since the extra column costs at most $\mu_1$ more than the preceding one. Fix $K$ large depending only on the constants in (BX6) and the upper bound for $v$, with $2K+2$ a power of two. Use outer rows $-Km$ and $(K+2)m$.

For every real $\alpha$, there is a fixed column $x_0(\alpha)$ on the lower outer row from which every $(x,r)$ in the tube rows with $|u(x,r)-\alpha|\leq C_1 w$ can be reached at mean cost at most $C A$. Here take $C_1=10(1+\sup v)$ with the fixed upper bound for $v$ above and choose $K$ sufficiently large for this $C_1$. Indeed set $x_0(\alpha)=\lfloor\alpha-K d_0\rfloor$. The integer $x-x_0(\alpha)-k_r$ belongs to $[K a,K(a+w)]$ by (BX6). Use $K$ slabs of height $m$ and then the remaining $r$ rows. Similarly for every $\beta$ take $y_0(\beta)=\lfloor\beta+2m v+K d_0\rfloor$ on the upper outer row. From the vertex $(y,s)$ just above a last vertex $(y,s-1)$ with $|u(y,s-1)-\beta|\leq C_1 w$ we can reach $y_0(\beta)$ on that row at mean cost at most $C A$, using $k_{2m-s}$ and $K$ slabs. These estimates also bound expected negative parts by $C A$. For each piece of dyadic height its positive part is bounded by the ordinary maximum from that start, of first absolute moment $D_h$, and their sum is at most $C A$ by (BX1). We may use the specified concatenations for these connections.

Put $M=(2K+2)m$ and $A'=C_2 A$ with $C_2$ fixed sufficiently large. Then
$$
 D_M+e_M\leq A',\qquad
 w\leq w_M(A')\leq C w,\qquad |j_M-(2K+2)j_m|\leq C w\,.
\tag{BX7}
$$
The first estimate and the lower width follow by concatenation as above with $C_2$ sufficiently large. For the upper width apply [15, Step 2](../15-all-lengths/proof.md) over successive doublings, using parameters $2(2^l) A$ at height $2^l m$ and increasing the last one if needed. The last assertion follows because the displacement $(2K+2)j_m$ is in the interval of cost at most $2A'$.

**Step 2. Two paths and their connections, proved under (BX1).** For a finite family of paths in the tube defined by restrictions on the first and last vertices, consider the event of some path with $R(P)>q$. If it has probability $p$, then except on an event of probability at most $p^2$ there are no two vertex-disjoint paths in the family both exceeding $q$. This is the increasing-event disjoint occurrence inequality in [04, Step 2](../../results/04-spread/proof.md), by approximating the uniforms from below by binary truncations. It holds also for different families with the product of their probabilities, and for finitely many families by iteration, since disjoint occurrence of increasing events is increasing.

On the event of a path exceeding $q$, select one such path with latest starting row and one with earliest ending row. Resolve ties by a fixed ordering. The first path together with its starting vertex, restricted to the event that it begins in row $r$, is measurable in rows at or above $r$. Indeed selection at row $r$ tests only paths beginning at or above $r$. The last vertex of the other path and its selection in row $s-1$ use only rows at or below $s-1$. Hence the two connections in Step 1 each have the prescribed expected negative part bound even for these random choices, if their outer columns are chosen from their own respective selected vertices. More precisely summing the conditional estimates over possible vertices bounds the probability of selection and a connection below $-H A$ by $C p/H$ for each connection. No independence between the two selections is used.

If the selected paths intersect, exchanging their tails gives a path from the latest selected start to the earliest selected end. The other recombination is also in the tube. Thus the first recombination has reward at least $2q-Z$, where $Z$ denotes the supremum of $R(P)$ over *all* path pieces in the tube. Indeed exchanging tails preserves the sum of the two rewards, including the two vertical charges. These statements hold also if the selected paths coincide.

![Two selected paths intersect, and their recombination connects the two selected endpoints](boxes.svg)

The lower connection reaches the latest start and the upper one leaves the earliest end. Their rows are disjoint from the selected path pieces used for their respective choices.

**Step 3. The upper tail in a fixed tube, proved under (BX1).** The tube in (BX2) is finite. For $Z$ as in Step 2 we have
$$
 \mathbb P(Z>2z+C_3)\leq\mathbb P(Z>z)^2\qquad(z\geq0)\,.
\tag{BX8}
$$
In fact a path exceeding $2z+C_3$ can be split immediately after its first prefix above $z$. The overshoot and the change in centering at a split between successive vertices are bounded by constants depending only on $\mu$. Taking $C_3$ large gives two nonempty disjoint subpaths both above $z$, proving (BX8). The centering difference at a horizontal split is $\mu_2-\mu_1$ and at a vertical split is zero.

Fix a small numerical $p_0<1/16$. If $\mathbb P(Z>4C_3)>p_0$, take $z_0>4C_3$ with $\mathbb P(Z>z_0)=p_0$. This is possible by continuity, as each nonempty path score is a sum of independent continuous weights plus a constant and the family is finite. Since $(3/2)^2z_0\geq2z_0+C_3$, (BX8) gives $\mathbb P(Z>(3/2)^2z_0)\leq p_0^2$. Thus for some $q\in\{z_0,3z_0/2\}$ one has
$$
 p=\mathbb P(Z>q)\geq p_0/2,\qquad
 \mathbb P(Z>3q/2)\leq p/2\,.
$$
Apply Step 2 to all path pieces in this tube. With probability at least $p/2-p^2$ the paths intersect and their recombination has reward at least $q/2$. For the lower and upper connections choose $\alpha,\beta$ to equal the respective selected transverse coordinates. Then with probability at least $p/4$, after increasing a fixed $H$, the two connections and the recombination give
$$
 \max_{x_0} U_{M,x_0}\geq q/2-2H A
$$
in the full slab between the outer rows. Here the possible lower columns lie in a deterministic interval of at most $C D w$ integers. There is no constraint on the final column. The tail estimate [for the ordinary maximum, (ST1)](stopping.md) at height $M$ and parameter $A'$ in (BX7) implies $q\leq C\sqrt D A$. Indeed for $q/A$ sufficiently large the probability on the left is at most $C(A/q+D A^2/q^2)$ using a slightly smaller strict threshold.

If the initial comparison at $4C_3$ failed, use that fixed value as $z_0$. Since $A\geq1/4$, in either case the probability of exceeding $C\sqrt D A$ is at most $p_0$. Iterating (BX8), the thresholds at step $k$ are at most $2^k(C\sqrt D A+C_3)$ and the probabilities at most $p_0^{2^k}$. This proves (BX2).

**Step 4. A transverse traversal, proved under (BX1).** In $\mathcal T(b,3D)$ let $J$ denote the maximum reward of a path with initial transverse coordinate within $C_1$ of $b$ and final transverse coordinate within $C_1$ of $b+D w$, or use $b-D w$ throughout instead. Set $J=-\infty$ for an empty family. We claim
$$
 \lim_{D\to\infty}\sup_{m,b}\mathbb P(J>-D^{3/4} A)=0
\tag{BX9}
$$
where the supremum uses (BX1). If the probability is at least a fixed $0<p<1/4$, increase the threshold to $q\geq-D^{3/4} A$ at which the probability is $p$, by continuity. Use Step 2 for this family. With probability at least $p-p^2$ we obtain the indicated recombination and its reward is at least $-2D^{3/4}A-Z$. By (BX2), $Z>D^{3/4}A$ has probability tending to zero uniformly. For the two connections use the fixed $\alpha=b$ and $\beta=b\pm D w$. Their failures at cost $D^{3/4} A$ also have vanishing probability by Step 2.

Consequently the ordinary path between two fixed outer vertices has reward at least $-5D^{3/4}A$ with probability at least $p/2$ for large $D$. Its displacement, when nonnegative, differs from $j_M$ by at least $D w/2$ by (BX7) and $|d_0-j_m|\leq w$. If the displacement is negative the path is impossible. In the first case [15, (AT3)](../15-all-lengths/proof.md) with (BX7) bounds the probability by $C(D^{-1/4}+D^{-1/2})$, a contradiction.

By (BX2), with some fixed $\lambda>0$ sufficiently small the second moment of $\exp(\lambda Z/(\sqrt D A))$ is bounded uniformly in these tubes. By Cauchy–Schwarz and (BX9), we can fix $D$ sufficiently large depending only on the constants of the theorem so that
$$
 \sup_{m,b}\mathbb E \exp\left(\frac{\lambda(J+C_4)}{\sqrt D A}\right)<1/4\,,
\tag{BX10}
$$
with $C_4=|\mu_2-\mu_1|+1$. In fact outside the event in (BX9) the exponential is bounded by $\exp(-\lambda D^{1/4}+4\lambda C_4/\sqrt D)$.

**Step 5. Decomposition into disjoint traversals, proved under (BX1).** First treat paths whose starting transverse coordinate is within $C_1$ of a fixed $b$. Starting with center $b$, end the first piece at the first vertex whose transverse coordinate differs by at least $D w$ from this center. Recenter by exactly $+D w$ or $-D w$ according to the exit side. If there is a next vertex, start the second piece there and continue the same rule. Each step changes the transverse coordinate by at most $1+v$. Taking $D$ large, every completed piece therefore belongs to the family in Step 4 for its center and sign. The final incomplete piece, which may be empty, lies in $\mathcal T$ of radius parameter $3D$ at its last center. A path with $k$ complete pieces has
$$
 \max_{y\in P}|u(y)-b|\leq(k+3)D w\,.
$$

Fix a list of $k$ signs. The centers are then deterministic. For the corresponding complete piece families and one final unrestricted family in the last tube, the expected supremum of the product of the exponential weights of *vertex-disjoint* pieces is at most the product of the expected suprema in the separate families. To check this, integrate the indicator that there are disjoint pieces whose weights exceed respective positive thresholds $s_1,\ldots,s_{k+1}$. For each realization the integral dominates the product for each possible disjoint tuple, by the rectangle of thresholds below its weights. At fixed thresholds the probability is at most the product of the separate probabilities by Step 2. Integrate this bound using Tonelli's theorem. For the last family allow also the empty piece of weight one, with an empty witness.

Use the weights $\exp(\lambda(R+C_4)/(\sqrt D A))$ on complete pieces and $\exp(\lambda R/(\sqrt D A))$ on the last piece. They dominate the exponential of the full reward, because the centering difference at each split is bounded by $C_4$. By (BX10) and (BX2), the expected supremum for the prescribed signs is at most $C 4^{-k}$. There are $2^k$ sign lists. We may multiply the bound by $\exp(\lambda c_5 (k+3)\sqrt D)$ with fixed $c_5>0$ sufficiently small that the sum over $k$ still converges. Markov's inequality proves (BX3) for the stated narrower starting interval.

For the full starting interval $|u-b|\leq w$, take the initial family in Step 4 with first coordinate within $C_1 w$ of $b$ and final coordinate within $C_1 w$ of $b\pm D w$. The proof of Step 4 applies verbatim because Step 1 allows these widths. Keep $D$ large enough that $D>2C_1$. Steps 4 and 5 with these enlarged families therefore give (BX3) as stated. The moment assertions follow by integration for the positive parts and [15, (AT5)](../15-all-lengths/proof.md) for the negative parts, since $D_{2m}\leq4D_m$.

## A larger choice of cost scale

**Corollary 2.** Proved, author claim. Suppose $V\geq A_m$ and for all dyadic $h\leq m$ we have $A_h\leq C_0 (h/m)^\delta V$ with the parameters of Theorem 1. Then (BX2), (BX3) and the positive moment conclusion hold with $V$ in place of $A$ and $w_m(V)$ in place of $w$. In addition
$$
 \|U_m\|_4+\|U_{2m}\|_4\leq C V\,.
\tag{BX11}
$$

**Step 6. Verification for the larger scale, proved.** In Step 1 replace $A_h$ for $h<m$ by $A_h+(h/m)^\delta V$ and replace $A_m$ by $V$. Use intervals of columns at these respective parameters. The proof of (BX4) only needs that $V$ is at most $2(m/h)$ times the new parameter at $h$, which holds since $\delta<1$. All costs and absolute means remain bounded by the new parameters. The geometric sum in (BX6) now uses $C_0+1$. In (BX7) use $A'=C_2 V$, with the same concatenations and the width comparison above. The rest of the proof uses only these estimates and $V\geq A_m$. This yields the two tails and the positive moments. For (BX11) use the same negative tails from Step 5.
