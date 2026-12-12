# Coalescence for the finite-history predictor

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$, the last-passage value $L$ omitting the final vertex, its shape $g$ and the smallest maximizer $t=t_*$ of $g(u,1-u)+(u-1/2)^2$. Write $B$ for the point-to-point Busemann limit in direction $(t,1-t)$ and $\mu=\nabla g(t,1-t)$ for its mean vector. Put $\bar B(x,y)=B(x,y)-\mu\cdot(y-x)$. The level of $x$ is $x_1+x_2$ and $v_i(r)=(i,r-i)$ is the vertex at level $r$ with horizontal coordinate $i$. Let $p_T$ denote the probability that the two paths recovering weights at every step from $v_0(0),v_1(0)$ have no common vertex through their $T$th steps. Their steps are almost surely unique by conditioning on the two fresh successor weights given all later levels.

**Theorem 1.** Proved at author level given the inputs below. There is a constant $C$ depending only on the selected law and direction such that for every positive integer $T$,
$$
 p_T\leq C T^{-1/4}\log^{1/4}(2T)\,.
\tag{TC1}
$$
Suppose in addition that some $C_0<\infty$ satisfies
$$
 \left\|\max_{0\leq j\leq l}|\bar B(v_0(0),v_j(0))|\right\|_{8/3}
 \leq C_0\sqrt l\log(2l)
 \qquad(l\geq1)\,.
\tag{TC2}
$$
Then
$$
 p_T\leq C(C_0) T^{-1/3}\log^{7/3}(2T)\qquad(T\geq1)\,.
\tag{TC3}
$$

The inputs are [01, Theorem 1, (M3), Corollary 2](../../main/results/01-moments/proof.md) and the fixed-cone bound [corner, Theorem 3, (DC12)](../../main/notes/corner/REPORT.md), all at their author scope. The first bound uses (DC12) only at one fixed aperture. The proof is inspired by the conditioning and downward shift in [the R31 record, I2, claim 1](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md). It takes no coalescence estimate as input. Under (TC2) the improved bound (TC3) shortens the histories needed in [the finite-observation criterion](../../results/information/finite.md).

Fix one path and its weights. For each time interval compare its score against a supporting plane. Paths disjoint from it that stay nearby have low maximal score with a probability bounded below. Many time intervals must then have a large gap between the paths or a large centered cocycle difference between their endpoints. We charge these costs simultaneously to adjacent pairs of surviving paths. Their intervals on every intermediate level have disjoint interiors. This lets us use (TC2) at deterministic positions despite the unspecified positions of the endpoints. A final choice of width adapted to the oscillation of the cocycle on the terminal level makes the argument work even at the moment exponent $8/3$.

## 1. The deterministic scales and the test

Use $L_T:=\log(2T)$ and take $T$ sufficiently large. We give two versions of the same test, called 1 and 2. A constant $A\geq1$ will be fixed large depending on the law, direction and, in version 2, $C_0$. Choose a dyadic integer $w\geq1$ and take
$$
 \begin{array}{c|c|c|c}
 &m&\Delta=\sqrt{m/w}&\text{width range}\\ \hline
 1&\lceil A w^3\rceil&\asymp\sqrt A w
 &w\leq T^{1/4} L_T^{-1/4}\\
 2&\lceil A w^2 L_T^2\rceil&\asymp\sqrt{A w}\,L_T
 &w\leq T^{1/3} L_T^{-4/3}
 \end{array}
\tag{TC4}
$$
In version 1 only a width comparable to its upper limit will be used. Put $N=\lfloor T/m\rfloor$ and divide $[0,T]$ at deterministic integer levels $0=a_0<\cdots<a_N=T$ with lengths as equal as possible. Each length is in $[m,2m]$.

Write $P_x$ for the recovering path from $v_x(0)$, $P_x(r)$ for its vertex at level $r$, and $W(\pi)$ for the collected weight on a segment $\pi$. Fix a proposed deterministic $P=P_x$ for $0\leq r\leq T$. For interval $i=0,\ldots,N-1$ let $z_i=P(a_{i+1})-P(a_i)$. In version 1 require each horizontal fraction $(z_i)_1/|z_i|_1$ in $[t-\epsilon,t+\epsilon]$ with $\epsilon=\min(t,1-t)/2$, and set $h_i=\nabla g(z_i)$. In version 2 use $h_i=\mu$ for every $i$ without the fraction restriction. The vectors $h_i$ are uniformly bounded and $g(z)\leq h_i\cdot z$ for $z$ in the nonnegative quadrant since $g$ is concave and homogeneous. Define the scores
$$
 d_i=W(P|_{[a_i,a_{i+1}]})-h_i\cdot z_i\,.
$$
Call a vector of these scores **admissible** when
$$
 d_i\leq C_1\sqrt{m L_T}\quad\text{for every }i,
 \qquad \sum_i d_i\geq -N\Delta
\tag{TC5}
$$
with a fixed $C_1$ large enough for Section 3. On the set $J=\{i:d_i\geq-2\Delta\}$ put
$$
 b_i=2\Delta+(d_i)^+,\qquad R_i=\left\lceil wb_i/\Delta\right\rceil .
$$
One has $\sum_{i\in J} b_i\geq N\Delta$, by adding $2\Delta$ to each $d_i$ and dropping negative terms. Also $b_i\leq C_2\sqrt{m L_T}$ and $R_i\leq C_3 w^{3/2}\sqrt{L_T}$ by (TC4), (TC5), with constants independent of $A$. Here and below changing constants on a bounded range of $T$ is harmless.

For $i\in J$ consider directed paths $Q$ of levels $a_i,\ldots,a_{i+1}$ avoiding the collected vertices of $P$ at those levels. Require their horizontal distances from $P$ at the two ends and their mean horizontal distance on the collected levels to be at most $R_i$. Let
$$
 G_i=\max_Q\big\{W(Q)-h_i\cdot(Q(a_{i+1})-Q(a_i))\big\}\,,
$$
with $G_i=-\infty$ for the empty family.

## 2. The probability of a low score

**Lemma 2.** In either version, with (TC2) in version 2, there exist $A$ sufficiently large and $c>0$ such that for every deterministic proposed path and admissible scores as above, under independent uniform weights off the path,
$$
 \mathbb P\{G_i\leq d_i-b_i/4\}\geq c\qquad(i\in J)\,.
\tag{TC6}
$$

Proof. First use fresh independent weights on the whole lattice, with the family of candidates and all the $h_i$ fixed. The law of $G_i$ is unchanged. Suppose the family is nonempty. By domination of every path by $B$ and additivity, in version 2 we have
$$
 \mathbb E G_i\leq C(C_0)\sqrt{R_i}\,L_T\,.
$$
Indeed insert $\bar B(P(a_i),P(a_{i+1}))$, which has mean zero for these deterministic endpoints, and take maxima of the two remaining centered cocycle differences at opposite ends. Their norms are bounded by (TC2) on intervals of length $2R_i$ by stationarity and subtraction of prefixes. The logarithm is bounded by $C L_T$ since $R_i$ is polynomial in $T$. In version 1 use throughout this argument the Busemann cocycle in the deterministic direction $z_i/|z_i|_1$, whose mean vector equals $h_i$ and whose first moments are uniformly bounded on the chosen compact interval by 01. The central term then still has mean zero, and $\mathbb E G_i\leq C R_i$ by summing absolute centered antidiagonal increments over the two endpoint intervals. The path under consideration is deterministic in this comparison. Thus in both versions we may take
$$
 \mathbb E G_i\leq b_i/16
\tag{TC7}
$$
by increasing $A$. Indeed $R_i\leq 2w b_i/\Delta$, and for version 2 the bound $\sqrt{R_i}L_T\leq C b_i/\sqrt A$ follows from $b_i\geq\Delta$.

For this finite maximum,
$$
 \mathbb P\{G_i\leq\mathbb E G_i\}\geq e^{-1}\,.
\tag{TC8}
$$
Here are details of the volume argument. Its cumulative distribution function $F$ is log-concave since $\{(u,s):0\leq u_j\leq1,\ G_i(u)\leq s\}$ is convex, with $u$ the finite list of weights. Indeed for bounded nonnegative log-concave functions of all variables, integration in one variable preserves log-concavity. To see this for the compact integration ranges here, take two sections $f_0,f_1$ in the variable of integration, with positive integrals $b_0',b_1'$. On the interiors of their support intervals the normalized densities are continuous and positive. Map their equal quantiles by the increasing function $T_0(x)$ with derivative $T_0'(x)=f_0(x)b_1'/(f_1(T_0(x))b_0')$. At interpolation parameter $0<\theta<1$, the middle section at $(1-\theta)x+\theta T_0(x)$ is at least $f_0(x)^{1-\theta} f_1(T_0(x))^\theta$. The derivative of this change of variables is at least $T_0'(x)^\theta$ by the arithmetic-geometric mean inequality. Integrate on the first support interval to get a lower bound $(b_0')^{1-\theta}(b_1')^\theta$ for the middle integral. Zero section integrals require no argument. Apply this successively to the indicator of the convex set. The law of $G_i$ has no atoms since each individual candidate uses a nonempty set of independent continuous weights. Thus $F(G_i)$ is uniform, and Jensen's inequality for $\log F$ gives $\log F(\mathbb E G_i)\geq-1$.

If $d_i\geq2\Delta$ then $d_i-b_i/4\geq b_i/4$ and (TC7), (TC8) suffice. In the other case $b_i\leq4\Delta$, $R_i\leq4w$ and $d_i-b_i/4\geq-3\Delta$. The following perturbation lowers all scores at bounded cost. At each collected level shift the weights off $P$ within horizontal distance $16w$ of $P$ from $x$ to $x-\delta x(1-x)$, with $\delta=C_4\Delta/m$ and $C_4$ a large numerical constant. Every candidate uses at least three quarters of its sites in this set by the mean distance bound. Except with probability $o(1)$ as $m\to\infty$, uniformly over the parameters, every candidate has at most a quarter of its sites with weights outside $[2^{-18},1-2^{-18}]$. For a segment of length $l\in[m,2m]$ a union bound over paths and subsets costs at most
$$
 (8w+1)\,4^l(2^{-17})^{l/4}
$$
since all its collected sites avoid the fixed path. Thus each candidate loses at least $m\delta\, 2^{-20}$ under the shift. Choose $C_4$ so this is at least $5\Delta$. Increase $A$ to ensure $\delta\leq1/2$ and the exceptional probability is at most $1/(2e)$. With (TC7), (TC8), this gives probability at least $1/(2e)$ of $G_i\leq-3\Delta$ under the shifted law.

The one-site density of the new law relative to uniform has second moment $\int_0^1(1-\delta(1-2x))^{-1}dx\leq1+2\delta^2$, by subtracting the linear term. At most $66mw$ sites are shifted. Since $mw\delta^2=C_4^2$, the product density has bounded second moment. Cauchy–Schwarz transfers the probability lower bound to the original law with a fixed positive constant. This proves (TC6). $\square$

**Lemma 3.** In either version, with (TC2) in version 2, except with probability at most $C T^{-10}$ the following holds simultaneously at the widths of (TC4) and all starts $1\leq x\leq T$. Whenever the recovering path $P=P_x$ satisfies the fraction requirement in version 1 and (TC5), its low scores satisfy
$$
 \sum_{i\in J} b_i\mathbf1_{\{G_i\leq d_i-b_i/4\}}\geq c' N\Delta\,.
\tag{TC9}
$$

Proof. Fix the proposed path, condition on the weights collected by it and on every weight at levels $T$ and higher. Admissibility is now fixed. Under the remaining product law the indicators for the different time intervals are independent since the final vertex is omitted. Their weighted sum has mean at least $c N\Delta$ by Lemma 2. For weights in $[0,B_*]$, the probability that such a sum with mean $\nu$ is less than $\nu/2$ is at most $\exp(-\nu/(8B_*))$. Indeed apply Markov's inequality to the exponential of minus the sum divided by $B_*$ and use $e^{-s}\leq1-(1-e^{-1})s$ on $[0,1]$. With $c'=c/2$ the failure probability is bounded by
$$
 \exp\!\left(-c''\,\frac{N}{\sqrt{w L_T}}\right)
$$
by the upper bound on $b_i$. For (TC4) the exponent in absolute value grows faster than $T^{1/10}$ in both versions, since $N\geq T/(2m)$.

For a deterministic terminal vertex $z$ of level $T$, the recovering prefix maximizes $W(\pi)+B(\pi(T),z)$ over all length $T$ paths $\pi$ from this start by additivity and recovery. The terminal terms are fixed under our conditioning by the point-to-point representation. The maximizing path is unique almost surely, since every maximizer must recover each edge. Therefore the event that this particular path maximizes is decreasing in the unexposed weights, while failure of (TC9) is increasing. Harris's inequality bounds the probability of their intersection by the product, conditional on the exposed variables. For this finite product the inequality follows by conditioning one coordinate at a time and using the sign of the product of two oppositely ordered differences in one variable. Integrate the bound on the intersection with admissibility, which was decided by the exposed variables. Summing over all proposed paths costs a factor one by uniqueness. A union over $T$ starts and $O(L_T)$ widths proves the lemma. $\square$

## 3. The choice of width and the score lower bounds

For $1\leq x\leq T$ the first inequality of (TC5) holds simultaneously except on a set of probability at most $CT^{-10}$, also simultaneously over widths. Indeed $P_x$ maximizes between its endpoints on each interval. Every endpoint lies in the set of levels $0,\ldots,T$ with horizontal coordinates in $[0,2T]$. Apply a union bound over all pairs and use (M3) of 01 for the upper tail above $g$, recalling that $g(z_i)\leq h_i\cdot z_i$. Take $C_1$ a sufficiently large numerical constant.

For version 1 take the largest dyadic $w\leq c_1 T^{1/4} L_T^{-1/4}$ for a small fixed $c_1>0$. All segment directions lie within the required interval except with probability at most $CT^{-10}$ by (DC12) at the specified aperture applied to every proposed start and duration in this box. Indeed $m$ grows faster than $T^{1/2}$ and we can use exponent $40$ in (DC12). The supporting planes have $h_i\cdot z_i=g(z_i)$. Concavity and homogeneity give
$$
 \sum_i d_i
 \geq L(P(0),P(T))-g(P(T)-P(0))
 \geq -C_5\sqrt{T L_T}
$$
simultaneously for all starts except on a set of probability at most $CT^{-10}$ by the lower bound and tail in (M3). Since $N\Delta\geq T/(2\sqrt{mw})$, choosing $c_1$ small gives the second inequality in (TC5).

For version 2 let $z_x=v_{x+\lfloor tT\rfloor}(T)$. By (M3), the bounded tangent deficit at the rounded direction, and a union bound,
$$
 B(v_x(0),z_x)\geq L(v_x(0),z_x)
 \geq \mu\cdot(z_x-v_x(0))-C_6\sqrt{T L_T}
$$
for all $1\leq x\leq T$ except with probability at most $CT^{-10}$. Let
$$
 D=C_6\sqrt{T L_T}
   +2\max_{0\leq j\leq 2T}|\bar B(v_0(T),v_j(T))|\,.
$$
Then $\sum_i d_i=\bar B(P(0),P(T))\geq-D$ for these starts by additivity, since both $P(T)$ and $z_x$ lie in the displayed terminal range. By (TC2) we have $\|D\|_{p}\leq C\sqrt T L_T$ with $p=8/3$.

Write $W_*=T^{1/3}L_T^{-4/3}$. Choose the largest dyadic $1\leq w\leq W_*$ such that
$$
 D\leq \frac{T}{2\sqrt{mw}}\,.
\tag{TC10}
$$
The second inequality in (TC5) then holds at this width for every start. If there is no such width, then the probability of that event is at most $C (T^{-1/2}L_T^2)^p$ by applying the moment estimate at $w=1$. If $P_w$ is the probability of selecting $w$, then
$$
 P_w\leq C(w/W_*)^{3p/2}
\tag{TC11}
$$
by Markov's inequality and failure of (TC10) at $2w$ when $2w\leq W_*$. This includes the largest width by increasing $C$. The choice is common to all starts, and Lemma 3 was simultaneous before making this choice.

## 4. The endpoints of disjoint pairs

For a surviving adjacent pair use $P=P_x$ and $Q=P_{x-1}$, and put
$$
 g_x(r)=P_x(r)_1-P_{x-1}(r)_1,\qquad
 e_x(r)=|\bar B(P_{x-1}(r),P_x(r))|\,.
$$
For any fixed level the intervals between adjacent paths have disjoint interiors by order and coalescence, and $g_x(r)\geq0$. In fact for all $r=0,\ldots,T$,
$$
 \sum_{x=1}^T g_x(r)\leq2T\,.
\tag{TC12}
$$
The sum of the widths telescopes between $P_0(r)$ and $P_T(r)$.

On interval $i$ define $U_{x,i}$ as the sum of $g_x(a_i)$, $g_x(a_{i+1})$ and the mean of $g_x(r)$ over $a_i\leq r<a_{i+1}$. Let $E_{x,i}=e_x(a_i)+e_x(a_{i+1})$. Whenever (TC9) holds, the pair satisfies
$$
 c' N\Delta\leq C\frac{\Delta}{w}\sum_i U_{x,i}
                         +4\sum_i E_{x,i}\,.
\tag{TC13}
$$
To see this, for every index counted in (TC9) the segment of $Q$ either belongs to the candidate family for $G_i$, or has $U_{x,i}>R_i$ since disjointness holds. In the latter case $b_i\leq(\Delta/w) U_{x,i}$. In the former, its corrected score is at most $d_i-b_i/4$. Both paths recover the cocycle, so subtracting their corrected scores on the interval gives the difference of the two endpoint cocycles centered by $h_i$. Therefore $b_i/4\leq E_{x,i}+\|\mu-h_i\|_1 U_{x,i}$. The last term is zero in version 2. In version 1 its coefficient is bounded and $\Delta/w\geq1$. Summing gives (TC13).

**Proof of (TC1).** On the simultaneous good event of Sections 2 and 3 apply (TC13) to every surviving pair. By (TC12), $\sum_{x=1}^T U_{x,i}\leq6T$. Also $\sum_{x=1}^T e_x(r)$ is bounded by the sum of the absolute centered single-step antidiagonal differences over $[0,2T]$ on level $r$, by disjointness. Its expectation is at most $CT$ by (M1) of 01. Divide by $T N\Delta$, add the exceptional probability and use stationarity. The result is
$$
 p_T\leq C(T^{-10}+w^{-1}+\Delta^{-1})\leq C'T^{-1/4}L_T^{1/4}\,.
$$
Enlarging the constant for bounded $T$ proves (TC1). $\square$

**Proof of (TC3).** Use the good event for version 2 including successful width selection. For a fixed dyadic $w\leq W_*$ let $\mathcal S_w$ be the set of $x\in[1,T]$ for which the adjacent pair survives, the good event holds, and width $w$ was selected. Let $q_w=T^{-1}\mathbb E|\mathcal S_w|\leq P_w$. For every deterministic level $r$ we claim
$$
 \frac1T\,\mathbb E\sum_{x\in\mathcal S_w}e_x(r)
 \leq C L_T \sqrt{q_w}\,P_w^{1/2-1/p}\,.
\tag{TC14}
$$

Group disjoint intervals by lengths in $[l,2l)$ for dyadic $l\leq 2T$. At most one such interval starts in each $[jl,(j+1)l)$. For an interval starting there its cost is bounded by twice the maximum absolute centered antidiagonal prefix sum of length up to $3l$ starting at $jl$ on level $r$. This has $p$-norm at most $C\sqrt l L_T$ by (TC2). There are at most $C T/l$ candidate cells, and the expected number in use is bounded by $C T\min(q_w,P_w/l)$. Hölder's inequality applied to the sum over cells and expectation bounds the normalized cost at this scale by
$$
 C L_T l^{1/2-1/p}\min(q_w,P_w/l)^{1-1/p}\,.
$$
For $q_w>0$ sum the first bound up to $l=P_w/q_w$ and the second above, using $1/2-1/p>0$. This gives (TC14). For $q_w=0$ the claim is immediate.

Sum (TC13) over $\mathcal S_w$, take expectations and divide by $T N\Delta$. Use (TC12) on the event selecting $w$ and (TC14) at the $N+1$ deterministic levels for this choice. Since $\Delta\geq \sqrt w L_T$,
$$
 q_w\leq C P_w/w+C w^{-1/2}\sqrt{q_w} P_w^{1/2-1/p}
 \leq \tfrac12 q_w+C' w^{-1}P_w^{1-2/p}\,.
$$
By (TC11) and $(3p/2)(1-2/p)=1$, this gives $q_w\leq C/W_*$. Sum over $O(L_T)$ widths, include the probability of failed selection and the remaining exceptional probability from Sections 2 and 3. Stationarity yields
$$
 p_T\leq C(L_T/W_*+T^{-p/2}L_T^{2p}+T^{-10})\leq C'T^{-1/3} L_T^{7/3}\,.
$$
Again bounded $T$ are covered by increasing the constant. $\square$

## 5. Consequence for the finite histories

Choose once and for all either $Z_i=I_{i-1}$ or $Z_i=I_{-i}$, where $I_j=B(je_1,(j+1)e_1)$. Let $\mathcal P_m=\sigma(Z_i:1-m\leq i\leq0)$, $\mathcal P=\sigma(Z_i:i\leq0)$ and
$$
 U_n=\sum_{j=1}^n (Z_j-\mu_1),\qquad
 b_n(m)=\|\mathbb E[U_n\mid\mathcal P_m]\|_2,\qquad
 b_n=\|\mathbb E[U_n\mid\mathcal P]\|_2\,.
$$

**Corollary 4.** Conditional on the finite-history bound. Suppose some $K<\infty$, $0\leq a\leq1/3$ satisfy
$$
 b_n(m(n))\leq K n^a\quad\text{for every dyadic }n\geq1,\qquad
 m(n)=\max(n^3,\lceil n^3\log^{42}(2n)\rceil)\,.
\tag{TC15}
$$
Then the natural Maxwell–Woodroofe series $\sum_{n\geq1}n^{-3/2} b_n$ converges. The horizontal Busemann process has a positive Brownian functional limit using [04, (P2)](../../main/results/04-spread/proof.md) for $a<1/3$ and [the endpoint result, (CP1)](../../results/endpoint/proof.md) for $a=1/3$.

**Proof. Step 1.** We first use only $m(n)\geq n^3$ to obtain (TC2). The [finite-history argument, (FW3) to (FW4)](../../results/information/finite.md) uses (DC12) and 01 and applies to the present observations. For $p=8/3$, every prediction $D$ of a dyadic block of length $r$ given at most $m(r)$ immediately preceding observations has $\|D\|_p\leq C\sqrt r$. Indeed $\|D\|_2\leq K r^{1/3}$ by contraction. By [the corner comparison, Lemma 2(a)](../../results/corner.md), $\mathbb P(|U_r|>C_0r)\leq C_B r^{-B}$ for every $B>0$, and $\|U_r\|_{2p}\leq C_p r$ by 01. Conditional Jensen bounds the $p$th moment of $(|D|-C_0 r)^+$ by a constant using $B\geq2p$. Clipping at $C_0r$ costs at most $(C_0r)^{p-2} K^2 r^{2/3}$ in the $p$th moment, giving the claim.

For $n=2^k$ apply Step 2 of the finite-history argument with the lowest block size $r_0=2^{\lceil k/3\rceil}$ in place of $2^{\lceil k/4\rceil}$. The predictions for every dyadic scale $r\geq r_0$ use at most $n\leq m(r)$ observations. In detail, for the consecutive blocks of length $r$ subtract their predictions given the observed part of $Z_1,\ldots,Z_n$ before each block. The residuals at $r_0$ form a martingale difference list. At each higher scale the sum of the two child predictions minus the parent prediction is also a martingale difference across successive parent blocks. Telescoping these lists gives $U_n$, since its initial prediction is zero. By (FW3), each list of $s$ differences of $p$-norm bounded by $D$ has sum of norm at most $\sqrt{(p-1)s}D$. Thus with $D_k=2^{-k/2}\|U_{2^k}\|_p$,
$$
 D_k\leq\sqrt{p-1}\,D_{\lceil k/3\rceil}+C k
 \qquad(k\geq2)\,.
$$
The bound on predictions in the preceding paragraph is the endpoint version of (FW4) with exponent exactly $1/2$, so each scale costs a constant after normalization. Since $\sqrt{p-1}<3$, induction gives $D_k\leq C'(1+k)$.

Binary decomposition extends the resulting $\|U_n\|_p\leq C\sqrt n\log(2n)$ to all lengths by stationarity. For a horizontal maximum over a power-of-two interval of length $n$, the maximum absolute centered change on the $n/r$ aligned dyadic blocks of length $r$ has norm at most $C(n/r)^{1/p}\sqrt r\log(2n)$ by summing $p$th moments. Every prefix uses at most one such block per length. Summing geometrically over lengths gives the same bound $C\sqrt n\log(2n)$ for the prefix maximum since $p>2$. By [(PC1)](../../results/corner.md), vertical maxima satisfy this bound too, using the $2p$ moment from 01 on the exceptional event of arbitrarily small polynomial probability. For each deterministic $j\geq1$, splitting the antidiagonal difference via $(0,-j)$ into two coordinate sums gives the bound on its $p$-norm by stationarity. Apply the dyadic maximal argument once more to get (TC2).

**Step 2.** By (TC3) the probability of distinct first entrances to row $T$ for paths from $0,e_1$ is at most $CT^{-1/3}\log^{7/3}(2T)$. Indeed the paths either meet at $e_1$ or continue from $e_2,e_1$. Starting from the latter pair, a meeting through $T-1$ steps forces a common first entrance by the argument of [07, Step 2](../../main/results/07-variation/proof.md). Use the unconditional bound for that translated pair, with no conditioning on the first step.

Apply the rate-free bounds of [the information argument](../../results/information/proof.md). We detail the powers since the shortening uses each one. In its first inequality of (EN1), take $\delta=T^{-1/3}$. Monotonicity of $u\log(e/(\delta u))$ on $[0,1]$ gives per-site cost $C T^{-1/3}\log^{10/3}(2T)$. In (EN5) to (EN7), use the fixed cone of Corollary 3 there with $T=\lfloor d/4\rfloor$. Hence the two one-site informations in (EN8) are bounded by $C d^{-1/3}\log^{10/3}(2d)$. Next in the proof of (EN10), the finite counting bound from (EN2), (EN3) at $T=\lfloor k/4\rfloor$ has expected number of runs at most $1+Ck^{2/3}\log^{7/3}(2k)$ and logarithmic cost per run $O(\log(2k))$. The conditional information sum over the other $k$ sites costs at most $C k^{2/3}\log^{10/3}(2k)$ by the improved (EN8) and the unchanged $O(\log(2k))$ estimate at distance one. The same dyadic recursion therefore gives $e(l)\leq C l^{2/3}\log^{10/3}(2l)$ for excess entropy. Step 2 of that argument now gives
$$
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
 \leq C n m^{-1/3}\log^{10/3}(2m)\,.
\tag{TC16}
$$
No R31 estimate is used in these substitutions.

**Step 3.** Repeat Step 1 at $p'=21/8$. The block prediction exponent $1-2(1-1/3)/p'$ from (FW4) is now strictly below $1/2$, so the cost $C k$ in the recurrence is replaced by a constant by geometric summation. Iterating gives
$$
 \|U_n\|_{p'}\leq C\sqrt n\log^\lambda(2n),\qquad
 \lambda=\frac{\log(13/8)}{2\log 3}<\frac14
$$
at dyadic lengths. By (TC16) and the truncation in Step 3 of the finite-history argument, the norm of the change of conditional means is bounded by
$$
 C\|U_n\|_{p'}\big(n m^{-1/3}\log^{10/3}(2m)\big)^{5/42}\,.
$$
Here $5/42=1/2-1/p'$. At $m=m(n)$ this gives
$$
 \frac{b_n}{\sqrt n}\leq K n^{a-1/2}
 + C\log^{\,\lambda-80/63}(2n)
$$
since $(42-10)(5/42)/3=80/63$. The logarithmic exponent is below $-1$, so the dyadic series converges. The natural summability and Brownian functional limit with possibly zero variance follow by [the implication note](../../results/implication.md).

Finally (J2) there uses only two consecutive blocks, so its right side at dyadic $n$ is at most $K n^{a-1/2}$ by (TC15) since $m(n)\geq n$. If the limiting variance were zero, summing at $n,2n,\ldots$ would give $\|U_n\|_2\leq C n^a$ on dyadics, hence the same at every length by binary decomposition for $a>0$, and $O(\log(2n))$ for $a=0$. This contradicts (P2) with $2a<\beta<2/3$ for $a<1/3$, or (CP1) at equality. $\square$

**Remaining problem.** No bound (TC15) is proved. The unconditional estimate (TC1) and the conditional estimate (TC3) concern coalescence. Neither controls the prediction from the short part of the natural ray.
