# Local finiteness of the directional jumps from stationary first moment bounds

Use [the independent uniform model and (DO1)](predictors.md) on $J$, $0<\beta<1$, $\alpha=1-\beta$. Work on a compact subinterval $J_0$ inside the interior of $J$. For this statement use the **uncentered** horizontal profile
$$
 I_{[0,n)}(p)=\big(B^p((i,0),(i+1,0))\big)_{0\leq i<n}.
$$
We take right limits from a countable dense set of means on a slightly larger compact interval, as justified below. For a closed interval $B\subset J_0$ let $N_n(B)$ be the number of discontinuities of this vector profile in $B$ as a function of the mean.

**Theorem 33. Conditional on (DO1), author proof pending check.** Almost surely on each such compact interval the vector profile is piecewise constant with finitely many jumps. Uniformly for integers $n\geq1$, $B\subset J_0$ and $1\leq q<1/\alpha$,
$$
 \|N_n(B)\|_q\leq C_q(1+|B| n^\alpha).
 \tag{DV1}
$$
When $|B| n^\alpha\geq1$,
$$
 \mathbb E N_n(B)\geq c |B| n^\alpha .
 \tag{DV2}
$$
In particular the expected number of distinct profiles over a fixed nontrivial interval is comparable to $\sqrt n$ when $\beta=1/2$. For $h>0$, the probability of a change of the entire length-$n$ vector under a shift of its mean by $h$ obeys the averaged upper bound
$$
 \int_{p,p+h\in J_0}
 \mathbb P\big(I_{[0,n)}(p)\ne I_{[0,n)}(p+h)\big)\,dp
 \leq C \min(1,h n^\alpha).
 \tag{DV3}
$$

We use [the width estimates (DL2), (DL5), (DL9)](balanced.md), [the path bounds and disjoint occurrence argument of Theorem 25](counts.md) and [the stationary stretched exponential tails (MV37)](../moments/linear.md). The proof first counts the number of different first entrances to a higher row as the mean varies, for a **single** start. When the first entrances of the two endpoints of a tested block do not change as a label pair is traversed, any change of the block is inherited from that higher row. Over many disjoint tested blocks only a bounded number can inherit such a change for each pair, because the fixed-mean entrance map has few distinct values. The resulting factor suppresses the growth in the number of mean intervals needed at the next spatial scale.

## Proof

**Step 1. Setup with a finite mesh, conditional on (DO1).** For a finite increasing sequence $P=(p_0,\ldots,p_l)$ in $J_0$ define
$$
 N_n(P)=\sum_{k=0}^{l-1}
 \mathbf1_{\{ I_{[0,n)}(p_k)\ne I_{[0,n)}(p_{k+1})\}} .
$$
The change event is equivalent to a change of $B^p((0,0),(n,0))$ by coordinatewise monotonicity. A subscript denoting any other horizontal interval and row uses that interval instead of $[0,n)$ on row zero. For each finite mesh all the properties of the fixed-mean cocycles and recovering rays below hold simultaneously almost surely.

We use the following auxiliary estimate. Given any large integer $m$ and finite $P$ in an interval of length at most $m^{-\alpha}$, choose a reference $p_0\in P$ and the least integer $T$ with $w_T(p_0)\geq m$. By (DL5),
$$
 w_T(p_0)\asymp w_{2T}(p_0)\asymp m,\qquad
 A_T(p_0)\asymp A_{2T}(p_0)\asymp m^\beta .
 \tag{DV4}
$$
Here the least choice and the bounded ratio for successive heights give the first comparison, without monotonicity of the widths. By (DL2), (DL9), and $d_T(p_0)\asymp m^{-\alpha}$ in (DL5),
$$
 T|\rho(p)-\rho(p_0)|\leq C m\qquad(p\in P).
$$
Since $W_T=\max(w_T(p_0),w_T(p))\geq m$, [(DS3)](mixed.md) gives $w_T(p)\asymp m$ for all $p\in P$, and likewise $w_{2T}(p)\asymp m$. All comparisons here and below are uniform in $P$ and $m$.

Denote by $K_T^p(i)$ the column at first entrance on row $T$ of the recovering ray from $(i,0)$. There is a random variable $D\geq1$ such that
$$
 \begin{aligned}
 &\max_{p\in P}\#\{K_T^p(i):0\leq i\leq m\}\leq D,\\
 &\max_{0\leq i\leq m}\#\{K_T^p(i):p\in P\}\leq D,\\
 &\max_{0\leq i\leq m,\ p\in P}|K_T^p(i)-\lfloor\rho(p_0)T\rfloor|
       \leq m D,\\
 &\mathbb P(D>u)\leq C\exp(-c u^a)\qquad(u\geq1)
 \end{aligned}
 \tag{DV5}
$$
for some $a,c,C>0$ independent of $P,m$. We prove this in Steps 2–3.

**Step 2. Uniform path estimates on the mesh, conditional on (DO1).** We first record the tail strength in two prior estimates. By (MV37) and integration, the $r$th norms of the centered increments over length $k$ are at most $C r^C k^\beta$ for $r\geq1$. This also holds for maxima over prefixes up to $k$. In fact for $r\geq2/\beta$ take dyadic subdivisions as in [(MV38)](../moments/linear.md), using the next power of two for $k$. The geometric series with ratio $2^{1/r-\beta}$ is bounded uniformly. Then take monotonicity for smaller $r$. Taking $r$ a sufficiently small positive power of the tail parameter shows that all the corresponding normalized maxima have tails at most $C e^{-c u^a}$ for some $a>0$.

Similarly in [(DN11)](counts.md) one can take exceptional probability $C e^{-c u^a}$ at threshold $u$ after reducing $a>0$. To check this, the initial comparison there uses [15, (AT5)](../../results/15-all-lengths/proof.md), an exponential lower tail for the comparison column at the cost scale, and the just noted maximal bounds. The estimate for the top profile on annuli uses $r$th norms at most $C r^C 2^{j\beta}$ after division by $A$. Thus for the linear envelope $u+b2^j$ with fixed $b>0$, its error summed over $j\geq0$ is bounded by $(C_b r^C u^{-\alpha})^r$ for $r\geq 2/\min(\alpha,\beta)$, by splitting at $2^j=u$. Again take $r$ a small power of $u$. The ordinary tube bound for the paths in that proof is already exponential. This gives the claimed tail for (DN11).

Let $p_-$ and $p_+$ be the extreme means of $P$. By ordering the rays from each fixed start between the rays at these two means, and using (DN11) at height $2T$, outside an event of probability $C e^{-c u^a}$ every path from $0\leq i\leq m$ at any mean of $P$ satisfies
$$
 |x-r\rho(p_0)|\leq C u m
 \tag{DV6}
$$
at every site $(x,r)$ through first entrance on row $2T$. Indeed apply (DN11) at the two extremes and use the preceding bounds on the relative directions. The interlacing applies also to horizontal runs since both their initial and their last columns are ordered.

For a path between first entrances on two rows write its score as the sum of its weights including the initial site and omitting the terminal one, minus $\mu(p_0)$ dotted with the displacement. The same convention starts the path at $(i,0)$ for the first slab. With the same kind of exceptional probability, all the indicated paths have score at least $-C u m^\beta$ on each of the two successive slabs of height $T$.
To see this first work from row zero to height $t=T,2T$ and use $j=j_t(p_0)$ [as in the growth estimates](growth.md). For each $p\in P$, put
$$
 H_p(y)=-B^p((j,t),(y,t))+p_0(y-j),\qquad
 F_i^p=\max_{y\geq i}\{R_i^t(y)+H_p(y)\},
$$
where $R_i^t(y)$ is the maximal score, measured with $\mu(p_0)$, from $(i,0)$ to first entrance at $(y,t)$. By [15, (AT12)](../../results/15-all-lengths/proof.md),
$$
 F_0^p\geq R_0^t(j),\qquad
 F_i^p-F_0^p=-B^p((0,0),(i,0))+p_0 i,\qquad
 R_i^t(K_t^p(i))=F_i^p-H_p(K_t^p(i)).
$$
The first variable $R_0^t(j)$ is bounded below by $-C u m^\beta$ outside an exceptional event of the required size by (AT5) and (DV4). The second difference is bounded in absolute value by $C u m^\beta$ using the endpoint means $p_\pm$, the maximal bounds above, and $m|p_+-p_-|\leq m^\beta$. By (DV6) and [(DL6)](balanced.md), $|K_t^p(i)-j|\leq C u m$. The maximum of $|H_p(y)|$ in that interval is at most $C' u m^\beta$ with the required exceptional probability, by using the two extreme means again. Here the deterministic mean displacement costs at most $C u m^{1-\alpha}$ and the centered scale is $C(um)^\beta$, so the tail at threshold $C'u m^\beta$ remains stretched exponential after reducing $a$. This proves the lower bound through both $T$ and $2T$ from row zero. To subtract the first slab in the latter estimate use the upper bound $C u m^\beta$ on all path scores from these starts through height $T$ by [(MV26)](../moments/allscales.md), covering the starts by a bounded number of intervals of length $w_T(p_0)$. This proves the score bound separately on each slab.

**Step 3. Two counts, conditional on (DO1).** For a fixed mean, select one start for every distinct first entrance on row $T$. Their paths through the first slab are vertex-disjoint, excluding the terminal row, since recovery uniquely continues after a meeting. For a fixed start, select one mean for each distinct first entrance on row $T$. Their paths through the **second** slab are vertex-disjoint. Otherwise two different prefixes from the same start to a common site, with different first entrances on row $T$, would be ordinary maximizing paths, contrary to almost sure uniqueness for continuous independent weights. This uses only countably many finite endpoints.

Thus either count in (DV5) being at least $k$ requires $k$ disjoint paths on one of two slabs, within the tube (DV6) and each with score at least $-C u m^\beta$, except with probability at most $C e^{-c u^a}$. Choose $u=k^\epsilon$ with $0<\epsilon<\min(1/16,\alpha/8)$. Apply [Step 2 of the count proof, (DN12)](counts.md) to these disjoint paths. For clarity, the cells in that proof now cover the deterministic tube $|x-r\rho(p_0)|\leq C u m$ on either slab. By (DV4) and (DL6) the constants in that proof can be adjusted by fixed factors. There is also a minor change in the maximal possible $k$. On the tube event, $k\leq C k^\epsilon m+1$ by counting the available sites on the first row of the selected slab. Since $m\leq C T$ this still ensures the heights of the $\lceil k^{1/4}\rceil$ subdivisions tend uniformly to infinity. With these choices the same argument forces at least $k^{1/2}$ disjoint paths scoring above minus their cost scale from one cell of a subdivision, except with probability $C u k^{1/2} e^{-c k^{1/8}}$. By the disjoint occurrence bound of (DN12) and the low-score event [(DK7)](barriers.md), the probability over all such cells is at most $C u k^{1/2}(1-p_*)^{\lfloor k^{1/2}\rfloor}$ for some fixed $p_*>0$. This argument charges a single event of disjoint paths without multiplying by the number of means or starts. It gives the two counts with the tail in (DV5), and (DV6) gives the remaining bound. We may take $D$ to be the maximum of the three normalized quantities and one.


**Step 4. The recursion for inherited changes, conditional on (DO1).** For any integer $M\geq2$ let
$$
 A_q(n,M)=\sup_P \|N_n(P)\|_q ,
$$
where the supremum is over meshes with at most $M$ points in $J_0$ spanning length at most $n^{-\alpha}$. This deterministic bound uses notation distinct from the ordinary costs $A_T(p)$. For $1\leq q<q'\leq 1/\alpha$, $r=(1/q-1/q')^{-1}$ and every sufficiently large integer $b$ independent of $n,M$, we will prove
$$
 A_q(n,M)\leq C b^\alpha+
           C r^C b^{\alpha-1/q} A_{q'}(bn,M).
 \tag{DV7}
$$

Put $m=bn$ and first take a mesh $P$ of span at most $m^{-\alpha}$ with at most $M$ points. Use $T$ from Step 1 and partition $[0,m)$ into $b$ consecutive blocks $[ln,(l+1)n)$ for $0\leq l<b$. For the block with index $l$, a change between two consecutive means $p_k,p_{k+1}$ of $P$ is counted as follows.

* If $K_T^{p_k}(i)\ne K_T^{p_{k+1}}(i)$ at either endpoint $i=ln,(l+1)n$, charge that pair to the endpoint. As $p$ increases the entrance map at a fixed start is nonincreasing by ordering of the rays. The number of charges to the two endpoints is at most $2D$ by (DV5).
* Otherwise the first entrance columns are some $a\leq a'$ at the two starts, the same at both means. The two lower path scores to those fixed terminals do not depend on the mean. By additivity a change requires $a<a'$ and a change of the horizontal increment on $[a,a')$ of row $T$ between $p_k,p_{k+1}$. Let $L_l$ count these inherited changes.

For each fixed $k$ the number of blocks $l$ with such a change is at most $D$ by the first count of (DV5). Indeed the entrance map for $p_k$ is nondecreasing in the start and must strictly increase across every one of these disjoint blocks. All upper intervals used are within distance $mD$ of $z=\lfloor\rho(p_0)T\rfloor$. Write $U_j$ for the change count at the same mesh on the upper interval $[z+jm,z+(j+1)m)$ of row $T$ for each integer $j$. Every inherited pair is counted on at least one such interval with $|j|\leq D+1$, by monotonicity in the mean of each horizontal increment. We have the deterministic inequality
$$
 \sum_{l=0}^{b-1}L_l\leq D \sum_{|j|\leq D+1} U_j .
 \tag{DV8}
$$
The upper interval counts need not be independent of $D$. By Hölder, (DV5) and stationarity,
$$
 \begin{aligned}
 \left\|\sum_l L_l\right\|_q
 &\leq \sum_j\|D\,\mathbf1_{\{|j|\leq D+1\}}\|_r\|U_j\|_{q'}\\
 &\leq C \|D(2+D)^2\|_r A_{q'}(m,M)
 \leq C r^C A_{q'}(m,M).
 \end{aligned}
$$
The second bound used the summable majorant $(1+|j|)^{-2}D(2+D)^2$. Each $L_l$ has the same distribution by translation invariance since the classification uses just the two endpoints, the fixed height and the mesh. Therefore
$$
 b\|L_0\|_q^q=\mathbb E\sum_l L_l^q
 \leq \mathbb E\left(\sum_l L_l\right)^q.
$$
Adding the endpoint charges proves
$$
 \|N_n(P)\|_q\leq C+C r^C b^{-1/q} A_{q'}(m,M).
$$
For a general mesh of span at most $n^{-\alpha}$, split its points into at most $1+\lceil b^\alpha\rceil$ consecutive submeshes each of span at most $m^{-\alpha}$. The changes between submeshes cost at most one per cut, and each submesh has at most $M$ points. Sum the last bound by the triangle inequality. This proves (DV7).

**Step 5. Closing the moment bound, conditional on (DO1).** Fix $1\leq q<q_*<1/\alpha$. Set $q_j=q_*-(q_*-q)/(j+1)$ for $j\geq0$ and $r_j=(1/q_j-1/q_{j+1})^{-1}$. Thus $r_j\leq C_{q,q_*}(j+2)^2$. In (DV7) at step $j$ choose
$$
 b_j=\lceil C_1(j+2)^{C_2}\rceil
$$
with fixed constants large enough to make $C r_j^C b_j^{\alpha-1/q_j}\leq1/2$ for all $j$. This is possible because $1/q_*>\alpha$. Iterate (DV7) from $q_0=q$, $n_0=n$, $n_{j+1}=b_j n_j$. Since every $A_{q_j}(n_j,M)$ is at most $M$, the remainder after $k$ steps is at most $2^{-k}M$. First let $k$ tend to infinity at fixed $M$ to obtain
$$
 A_q(n,M)\leq C\sum_{j\geq0}2^{-j} b_j^\alpha\leq C_q
$$
uniformly in $M,n$. Splitting a general finite mesh of span $|B|$ as at the end of Step 4 now gives the upper bound in (DV1) for finite meshes.

**Step 6. Versions and the lower bound, conditional on (DO1).** Take a countable dense set of means in a slightly enlarged compact interval with $J_0$ in its interior. Use the simultaneous coordinatewise order and define the vector profile by right limits. At each deterministic mean this agrees almost surely with its original value, by comparison from both sides and convergence of the expectations to that mean. The proof for meshes applies also to this slightly enlarged interval. Along nested finite meshes exhausting the countable set the counts are nondecreasing by order. Their limits are finite almost surely by Step 5. Thus only finitely many distinct values occur along the dense set for each vector profile, and its right-limit version is piecewise constant with finitely many jumps. Any fixed endpoint has probability zero of a jump since the two one-sided expectations agree. Exhausting any prescribed interval by nested meshes using both endpoints proves (DV1) by monotone convergence. All statements can be made simultaneously for countably many starts, rows and lengths and for a compact exhaustion of the interior of $J$.

If $p,p+n^{-\alpha}$ belong to $J_0$, the difference of the uncentered sums over the block at the two means has mean $n^\beta$ and second norm bounded by $C n^\beta$ by (MV38). Its probability of being nonzero is at least $c$ by Cauchy–Schwarz. Partition $B$ into $\lfloor |B| n^\alpha\rfloor$ intervals of this length plus a remainder. This gives (DV2). Finally for each sample the Lebesgue measure of the set of allowed $p$ where the vector profile changes between $p$ and $p+h$ is at most $h N_n(J_0)$. Integrate and use (DV1) and the trivial bound $|J_0|$ to get (DV3). $\square$

## Scope

Local finiteness here is conditional on (DO1) throughout a nontrivial interval of means. The expected count estimates concern a size window $n^{-\alpha}$ or larger. The averaged bound (DV3) does not by itself give a uniform $C h n^\alpha$ bound on the change probability at a specified mean in a much shorter window.

