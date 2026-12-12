# Exponential bounds for scores and transverse displacement

Use [the slab notation and Proposition 1](slabs.md). Write
$$
 \ell_p(h)=\operatorname{Leb}\{x\ge0:\psi_p(x)\le h\}.
$$

**Proposition 2.** Uniformly on the compact interval of labels, for all $m\ge1$ with $A=A_m,w=w_m$ and every contact $\rho$,
$$
 w\asymp m\ell_p(A/m),\quad |j_m-\rho m|\le Cw,\quad
 |mx-j_m|\le C w(1+m\psi_p(x)/A)\qquad(x\ge0).
 \tag{SW11}
$$
For every real $b_0$ and $z\ge0$,
$$
 P\left\{\sup_P\left(\frac{R(P)}A+
       c\max_{(x,r)\in P}\frac{|x-\rho r-b_0|}w\right)>z\right\}
            \le C e^{-cz},
 \tag{SW12}
$$
where paths are any nonempty up-right pieces in rows $[0,2m)$ whose first vertex satisfies $|x-\rho r-b_0|\le w$. In particular $U_0^m/A$ has bounded moments of every finite order.

Use first $\nu=j_m/m$ as slope in (SW12) and write $u(x,r)=x-\nu r$. This proof uses the connection and traversal construction of [17, boxes](../17-variance-power/boxes.md) and the all-height comparison of [19, basic](../19-tilts/basic.md). For unbounded weights the overshoot in splitting a path needs separate control.

## 1. A bound for a maximum over starts

Let $M\ge1$, $V\ge A_M$, $W=w_M(V)$ and $I_0$ be a finite interval of integer starts. Then
$$
 P\{\max_{i\in I_0}U_i^M>zV\}\le
 C\left(\frac1z+\frac{\#I_0}{z^2 W}\right)\qquad(z\ge1).
 \tag{SW13}
$$
Here is the [stopped rule of 17](../17-variance-power/stopping.md) in this setting. A rule starting at a fixed site, using a bounded stopping time in independent slabs of $M$ rows and producing an integrable score to first entrance after the last used slab, has nonpositive expectation. Repeat it with translation from the new starts, as long as enough slabs remain for the deterministic maximum duration, within $n$ slabs. The decision to begin the next run is independent of the next score. The expected number of runs grows linearly in $n$ and finishing vertically costs at most a fixed amount for the bounded remainder. Thus (SW3) at height $nM$ proves the assertion.

Let $l$ be the smallest displacement of cost at most $2V$. All integers from $l$ through $l+W$, including one extension, have expected negative parts of their rewards at most $C_1 V$ by (SW1). Number the consecutive slabs from zero. For $K=\lfloor c_0 z\rfloor$ and $K\le j\le2K$, in slab $j$ test for a free optimum above $zV$ at some column in $[jl,jl+KW]$. Each such column is reachable by $j$ displacements in $[l,l+W]$. The tests are independent with common probability $p_0$. Use first just the test at $K$, connecting to the maximizing start by predetermined displacements given that start. The expected earlier cost is at most $C_1 KV$, and the maximum in slab $K$ has expected negative part at most $D_M$. The nonpositive expectation of the combined rule implies $p_0\le(1+C_1K)/z$, at most $1/2$ for $c_0$ small and $z$ large.

Stop instead at the first successful test, or after slab $2K$ if none succeeds. On success use the connection to that slab, on failure use displacement $l$ throughout. Given the successful slab and its index, earlier tested slabs have individual laws conditioned on failure, increasing each expected negative part bound by at most a factor two. Thus the rule gives $z[1-(1-p_0)^{K+1}]\le 2 C_1(2K+1)$. For $c_0$ small and $z$ large the bracket is at most $1/2$, whence $p_0\le C/z$. Covering $I_0$ proves (SW13).

## 2. Two outer rows

Fix a large constant $C_1$ now denoting a transverse tolerance, larger than $10(1+\sup\nu)$. Let $l$ be the first column counted by $w$ and $d_0=l+w/2$. Choose a fixed $K$ so large that $2K+2$ is a power of two and the following connections are available. Let $M=(2K+2)m$ and take the lower and upper outer rows $-Km$ and $(2+K)m$. For every real $\gamma$, a fixed starting column in the lower outer row,
$$
 x_0(\gamma)=\lfloor\gamma-Kd_0\rfloor,
$$
can reach every $(x,r)$ with $0\le r<2m$ and $|u(x,r)-\gamma|\le C_1 w$ at expected negative part at most $C A$, by first entrance at $(x,r)$. Indeed $x-x_0(\gamma)-k_r$ differs from $K d_0$ by at most $(C+C_1)w+1$ by (SW10). Use $K$ slabs with displacements in $[l,l+w]$, followed by $k_r$ for the last $r$ rows. The interval of sums has midpoint $K d_0$ and radius $K w/2$. Integer displacements in the full sum interval are available. The same construction using $k_{2m-s}$ connects $(y,s)$ after a final counted vertex $(y,s-1)$ of transverse coordinate within $C_1 w$ of $\beta$ to column
$$
 y_0(\beta)=\lfloor\beta+2m\nu+Kd_0\rfloor
$$
in the upper outer row, with the same bound. The change in transverse coordinate at the extra step is bounded. A height of zero in these constructions costs nothing. Each use of a slab with one extra column in its displacement costs at most $2A+p$ in mean and at most $3A+p$ in expected negative part.

For $V=C_2 A$ at the outer height $M$, with $C_2$ a large fixed constant,
$$
 V\ge A_M,\qquad w\le w_M(V)\le C w,\qquad |j_M-(2K+2)j_m|\le C w.
 \tag{SW14}
$$
For the lower width concatenate fixed affordable displacements. The resulting interval includes $(2K+2)j_m$. For the upper width iterate (SW5) over doublings with intermediate parameters $2\cdot 2^j A$ at heights $2^j m$, using the prescribed $V$ at the last one.

We use the disjoint occurrence bound for increasing threshold events of path scores. For any fixed finite list of families the probability that qualifying paths exist with disjoint sets of counted vertices is at most the product of the individual probabilities. For finite fair bits, if $A'\square B'$ means there are disjoint sets of ones certifying the increasing events, the section with last bit zero is $A'_0\square B'_0$. The one section is contained in the union of $A'_1\square B'_0$ and $A'_0\square B'_1$, whose intersection contains the zero section. Induction and monotonicity give
$$
 P(A'\square B')\le
 [P(A'_1)P(B'_0)+P(A'_0)P(B'_1)]/2\le P(A')P(B').
$$
Iterate and approximate weights from below by their quantile maps on binary truncations of independent uniforms. Strict threshold events and finite witnesses pass to the limit by exhaustion. This is the argument of [04, Step 2](../04-spread/proof.md).

## 3. All path pieces in a tube

Let $D\ge1$ and let $Z$ be the maximum score for pieces in the tube $|u-\gamma|\le D w$, in rows $[0,2m)$. Then
$$
 P(Z>z\sqrt D\,A)\le C e^{-c z}\qquad(z\ge0).
 \tag{SW15}
$$
Here are the selection rules. In any fixed nonempty family of paths in the tube let the probability of exceeding a threshold $h$ be $\eta$. On success select one qualifying path with latest starting row and one with earliest ending row, with deterministic tie rules. Each choice on its selected row is measurable in the slab from that row upwards for the first path, respectively through that row from below for the second. Connect the latest start by the lower construction and the earliest end by the upper construction in Step 2. Each connection fails at cost $H A$ with probability at most $C\eta/H$, by summing the conditional bound over the corresponding choices. The outer column parameters may be chosen as a function of the respective selected vertex, without using the other selection. No independence of the two choices is needed. With probability at least $\eta-\eta^2$ the two paths intersect by disjoint occurrence. Exchange tails to connect the selected ends to each other inside the tube. The unused recombination stays in the tube, so the score of the first recombination is at least $2h-Z$. The exchange preserves the sum of the two scores.

For (SW15) cap the weights in the tube at $B=C_3(A+\log(2D))$, with $C_3$ fixed sufficiently large. There are at most $C D m^2$ sites there by (SW1), and $A\ge c m^{1/4}$. The total excess $V_+$ of all weights over this cap has $E e^{c_1 V_+}\le C$ uniformly. Indeed each factor in the product is at most $1+C e^{-c_2 B}$ by the exponential tail at a sufficiently small $c_1>0$. In particular $B\le C\sqrt D\,A$. Let $\widehat Z$ be the capped maximum, so $0\le Z-\widehat Z\le V_+$. Splitting at the first prefix of a path whose capped score exceeds $z$ gives
$$
 P(\widehat Z>2z+C_4 B)\le P(\widehat Z>z)^2\qquad(z\ge0)
$$
by disjoint occurrence. The overshoot is at most $B$ and the centering defect of the split is at most $|p-q(p)|$ at a horizontal split, zero at a vertical one. Increase $C_4$ to cover the case of a single vertex. The selections and recombination above apply to capped scores using $\widehat Z$ on the right. The connections use original weights, and the capped score is a lower bound for the score between the selected vertices.

For detail at the quantile used to start this recursion, fix $0<p_*<1/64$. Increase $C_3$ if needed so the probability of any capping is smaller than $p_*^2/8$, uniformly. Consequently every atom of $\widehat Z$ has mass less than $p_*^2/8$ since the original maximum of finitely many continuous path scores has no atoms. If $P(\widehat Z>4C_4 B)\le p_*$ take that threshold to start iteration. Otherwise there is $z_0\ge4C_4 B$ with $p_*/2\le P(\widehat Z>z_0)\le p_*$. Then $P(\widehat Z>(3/2)^2 z_0)\le p_*^2$. Hence for some $h\in\{z_0,3z_0/2\}$ we have
$$
 \eta=P(\widehat Z>h)\ge p_*/4,\qquad P(\widehat Z>3h/2)\le\eta/2.
$$
Apply the selections to this full family. Except for probability at most $\eta^2+\eta/2$ of the successful cases, the recombination has score at least $h/2$. With $H$ a large fixed constant, with probability at least $\eta/4$ both connections cost at most $H A$ each and the full path between outer rows has score at least $h/2-2H A$. Take the outer column parameters equal to the respective selected transverse coordinates. All possible lower outer starts lie within a deterministic interval of $O(D w)$ integers. By (SW13)–(SW14), when $h/A$ is large the probability of such a score is bounded by $C(A/h+D A^2/h^2)$ using a slightly smaller strict threshold. Thus $z_0\le h\le C\sqrt D A$.

This gives a threshold $C\sqrt D A$ where the capped tail is at most $p_*$. Iteration with thresholds bounded by $C' 2^k\sqrt D A$ gives a tail bounded by $p_*^{2^k}$. Adding $V_+$ proves (SW15).

## 4. Crossing a tube and summing

In the tube of radius $3D w$ at $\gamma$ let $J$ be the maximum score of a piece whose first transverse coordinate lies within $C_1 w$ of $\gamma$ and last within $C_1 w$ of $\gamma+D w$, or use $\gamma-D w$ throughout. The maximum of an empty class is $-\infty$. We claim
$$
 \lim_{D\to\infty}\sup_{m,p,\gamma} P(J>-D^{3/4} A)=0 .
 \tag{SW16}
$$
If a probability is at least a fixed $\eta\in(0,1/4)$, raise the threshold to have probability exactly $\eta$, using continuity of the uncapped maximum. Use the selections of Step 3 and take fixed connection parameters $\gamma,\gamma\pm D w$. With probability at least $\eta-\eta^2$ the recombination has score at least $-2D^{3/4}A-Z$ with $Z$ for the larger tube. By (SW15), $P(Z>D^{3/4} A)\to0$ uniformly. The probability of selection and a connection below $-D^{3/4} A$ also tends to zero. Thus with probability at least $\eta/2$ a path of score at least $-5D^{3/4} A$ joins the two fixed outer columns. If that displacement is negative the path is impossible. Otherwise the displacement differs from $j_M$ by at least $D w/2$ when $D$ is large by (SW14) and $|d_0-j_m|\le w$. Applying (SW2) at height $M$ and parameter $V$ of (SW14) gives probability at most $C(D^{-1/4}+D^{-1/2})$, a contradiction.

Put $C_5=1+\sup_{p\in I}|p-q(p)|$. First choose $\lambda>0$ small enough that the exponential of $\lambda Z/(\sqrt D A)$ has uniformly bounded second moment by (SW15) for the larger tube. Then choose $D$ large and **fixed**. By (SW16) and Cauchy–Schwarz on its exceptional event,
$$
 E\exp\{\lambda(J+C_5)/(\sqrt D A)\}<1/4
$$
uniformly. On the complementary event use $\exp(-\lambda D^{1/4}+\lambda C_5/(\sqrt D A))$.

Start a path in the interval $|u-\gamma|\le w$. End its first piece at the first vertex where the distance of $u$ from $\gamma$ reaches or exceeds $D w$. Recenter by exactly $+D w$ or $-D w$ on the exit side and start the next piece at the next vertex, if any. Each step changes $u$ by at most $1+\nu$. Therefore for large $D$ every complete piece belongs to the preceding family at its center and sign, and the final possibly empty remainder stays in the last enlarged tube. For $k$ complete pieces the maximum distance from the original center is at most $(k+3)D w$. Centers are deterministic for each prescribed list of signs.

For this list the expected supremum of the products of the exponential weights over **disjoint** piece choices is at most the product of the expected separate suprema. To see this, integrate in the positive thresholds for the factors the indicator that disjoint pieces exceed all the corresponding thresholds. The integral dominates the product for each disjoint choice. Use the disjoint occurrence inequality at fixed thresholds, then Tonelli. Include the empty remainder as a constant weight one with empty witness. Use weights $\exp\{\lambda(R+C_5)/(\sqrt D A)\}$ for complete pieces and omit $C_5$ for the remainder. Their product dominates the exponential of the score with the same parameter, since each splitting defect costs at most $C_5$. Thus the expected supremum is at most $C 4^{-k}$. Sum over $2^k$ sign lists and over $k$ with the extra factor $\exp\{\lambda c'(k+3)\sqrt D\}$ for a small fixed $c'>0$. Markov proves (SW12) at slope $\nu$. Covering a bounded multiple of the starting interval needs only a bounded number of such bounds, including the shift of the center in the penalty. The negative part of $U_0^m$ has the asserted moments by the log concave cdf estimate in Proposition 1.

## 5. Comparison to the shape

On row $l m$ use the intervals $[l j_m+i w,l j_m+(i+1)w)$ for integer indices $i$. Let $Y^{(l)}_{ij}$ be the maximum score divided by $A$ from interval $i$ there to first entrance in interval $j$ on the next such row. Use $-\infty$ for empty classes. These arrays are independent over $l$. Estimate (SW12) with slope $\nu$ implies, for small fixed $\theta,\delta>0$,
$$
 E\exp\{2\theta Y^{(l)}_{ij}\}\le C e^{-2\delta|i-j|}.
$$
Indeed terminal transverse displacement differs from $(j-i)w$ by at most $2w+\nu$ at the last counted vertex. For paths of $k$ slabs from zero sum over all interval sequences starting at index zero, weighting the exponential of the score at parameter $2\theta/A$ by $\exp(\delta\sum_l|i_{l+1}-i_l|)$. The expected sum using interval maxima is at most $C_6^k$ by the exponential estimate. For $y=\lfloor kmx\rfloor$ in the last interval of index $i_k$, Jensen yields
$$
 2\theta E R_0^{km}(y)/A+\delta|i_k|\le k\log C_6 .
$$
After division by $k$ the first expectation without its coefficient tends to $-m\psi_p(x)$ by the shape theorem in mean. The difference of the last counted weight from the omitted-end convention has bounded expectation and the endpoint changes level by one. This proves the last comparison in (SW11) and hence $|j_m-\rho m|\le Cw$ and $m\ell_p(A/m)\le Cw$. Conversely (SW3) gives $w\le1+m\ell_p(2A/m)\le1+2m\ell_p(A/m)$ by convexity about a contact. The additive one is absorbed by $m\ell_p(A/m)\ge A/p$ by monotonicity of $G$ to the right of a contact. The slope change in (SW12) moves all transverse coordinates by at most $2C w$, already covered. $\square$

