# A quadratic cost throughout a slab

Use the uniform model, direction and notation of [the estimates at all heights (AB1)–(AB5)](boxes.md). Put $\rho=t/(1-t)$, write $u(x,r)=x-\rho r$, and for a nonempty finite up-right path $P$ set
$$
 D(P)=\max_{z\in P}|u(z)-u(z_0)|,
$$
where $z_0$ is its first vertex. The centered reward $R(P)$ counts each vertex of the path, charging an additional final vertical step as in that note. Write $B$ for the stationary cocycle,
$$
 S_i=B(0,ie_1)-\mu_1 i,\qquad v(n)=\mathbb E S_n^2,\qquad
 \|Y\|_{p,\infty}=\sup_{z>0} z\,\mathbb P\{|Y|>z\}^{1/p}.
$$
Let $\Gamma_m$ be the stationary recovering path from zero until just before its first entrance at height $m$. Its terminal column is denoted by $K_m$.

**Theorem 1.** Author proof pending checks. Suppose
$$
 v(n)\leq C_0 n\qquad(n\geq1).
\tag{SH1}
$$
For all integers $m\geq1$, real $b$ and $d>0$, there are constants $c,C>0$, depending only on the parameters in (AB1) and $C_0$, such that
$$
 \mathbb P\left\{\begin{array}{l}
 \text{some }P\text{ in rows }[0,m)\text{ starts with }b\leq u(z_0)\leq b+d,\\
 D(P)\geq d,\quad R(P)\geq-c\,D(P)^2/(m+D(P))
 \end{array}\right\}
 \leq C\exp\{-c d^3/(m+d)^2\}.
\tag{SH2}
$$
Moreover, for every $n,m\geq1$,
$$
 \left\|\max_{|i|\leq n}|S_i|\right\|_{2,\infty}\leq C\sqrt n ,
 \qquad
 \|D(\Gamma_m)\|_{3,\infty}+\|K_m-\rho m\|_{3,\infty}\leq C m^{2/3}.
\tag{SH3}
$$
The maximum in (SH2) allows both a varying start row and a varying end row.

The ordinary bound comes from choosing the height $h$ of the autonomous slabs using the ratio $w_h/C_h$ of affordable width to cost. At this height a prescribed displacement costs much more than the sum of the ordinary costs of the slabs. The number of affordable widths traversed gives the exponent in (SH2). The stationary bounds use [longitudinal tails (LT3)](longitudinal.md). The estimate of the maximum with both signs in (SH3) uses paths merging groups of starting columns at a sequence of increasing heights. Compare [the polynomial estimate (Q2) and the endpoint bounds (Q1)](../projective/quadratic.md).

## Proof

**Step 1. Picking the slab height, proved under (SH1).** By [the ordinary comparison (AV2)–(AV3)](equivalence.md) and [the cost estimates (EX3)](exact.md),
$$
 C_h\leq C\sqrt{w_h},\qquad
 w_h^2\leq C h C_h,\qquad
 w_h\longrightarrow\infty .
\tag{SH4}
$$
Take $L$ a large fixed constant and choose the first dyadic $h$ with
$$
 r=w_h/C_h\geq L(1+m/d).
$$
This exists by (SH4). For $L>w_1/C_1$, the bound $w_h\leq C w_{h/2}$ of [(SW2)](shape-width.md) and monotonicity of $C_h$ give
$$
 L(1+m/d)\leq r\leq C L(1+m/d).
\tag{SH5}
$$
Put $A=C_h$, $w=w_h$ and $k=\lceil m/h\rceil$. Then
$$
 w\leq C r^2,\qquad k\leq 1+C m/(rw)\leq 1+C d/(L w).
\tag{SH6}
$$
The first bound uses $w=rA$ and the first part of (SH4), while the second uses the second part of (SH4). All constants so far except the factors displayed are independent of $L$.

**Step 2. The exponential estimate, proved under (SH1).** Partition $[0,m)$ into $k$ consecutive slabs of height $h$, except possibly for the shorter final one. Give every vertex cell index $\lfloor (u-b)/w\rfloor$. In each slab allow arbitrary nonempty path pieces inside it. Give a piece the initial cell of its first vertex and the final cell of the vertex immediately above its last vertex, to account for the charged vertical step. For a piece $P'$ define
$$
 Q(P')=1+D(P')/w.
$$
For the $j$th slab and integers $s,l$ let
$$
 Y^{(j)}_{s,l}=\sup_{P'}\exp\{\lambda R(P')/A+\eta Q(P')\},
$$
where the supremum is over pieces with cells $s,l$, with value zero for the empty family.

For fixed sufficiently small $\lambda,\eta>0$ we have
$$
 \sup_{j,s}\sum_l\mathbb E Y^{(j)}_{s,l}\leq C_1'
\tag{SH7}
$$
with $C_1'\geq1$ independent of all parameters chosen in Step 1. Indeed [(AB4)](boxes.md), recentered at $\rho$ by [(SW2)](shape-width.md), gives a uniform exponential upper tail for
$$
 \sup_{P'\text{ from }s}\{R(P')/A+c_1 Q(P')\}
$$
at some $c_1>0$. This uses that the interval of initial transverse coordinates has length $w$, and $D(P')$ differs by at most $w$ from the largest absolute deviation from the left end of that interval. The local coordinates of each slab just translate the cell origin. Also $|l-s|\leq Q(P')+\rho/w$. Choose $\lambda$ small enough to integrate the displayed upper tail, and $\eta=\lambda c_1/2$. A factor $C e^{-\eta|l-s|}$ remains after integration, proving (SH7).

For a full path $P$ as in (SH2), the intersections with the successive occupied slabs are such pieces. The final cell of each piece before the last is the initial cell of the next. The centered rewards add exactly, and
$$
 D(P)/w\leq (1+\rho)\sum Q(P')
$$
because each connecting vertical step has transverse change $-\rho$. For any fixed sequence of occupied slabs and initial cell, the expected sum of products of the $Y$ over all compatible cell lists is at most $(C_1')^k$ by (SH7) and independence of distinct slabs. There are at most $k^2$ choices of first and last slab and at most $2+d/w$ initial cells.

First test paths with $D(P)\geq d$ and $R(P)\geq -a d^2/(m+d)$, with $a>0$ small. On this event one product is at least
$$
 \exp\left\{\frac{\eta d}{(1+\rho)w}
             -\frac{\lambda a d^2}{(m+d) A}\right\}.
$$
By (SH5), $d^2/((m+d)A)\leq C L d/w$. Choose $L$ sufficiently large to absorb the contribution $(C_1')^k$ by (SH6), then choose $a$ sufficiently small. Markov's inequality gives an upper bound $C e^{-c d/w}$ for the event, since $k^2(2+d/w)$ can also be absorbed by changing $c,C$. By (SH5) and (SH6),
$$
 d/w\geq c_L d^3/(m+d)^2 .
$$
Apply the same bound with $2^j d$ in place of $d$, $j\geq0$, keeping the interval of starts inside the allowed interval. On $2^j d\leq D(P)<2^{j+1}d$ the required score bound in (SH2) implies the tested one for $c\leq a/4$. The exponent for $2^j d$ is at least $2^j d^3/(m+d)^2$. Sum this geometric tail when $d^3/(m+d)^2\geq1$, and use the trivial probability bound otherwise. This proves (SH2).

**Step 3. Upper heights, proved under (SH1).** For every positive $l$ and every $j$ with $a_l(j)\leq 2 C_l$,
$$
 \mathbb P\{R_0^l(j)<-z C_l\}\leq C e^{-cz}\quad(z\geq0).
\tag{SH8}
$$
Its positive part has mean at most $D_l\leq C_l$ and its mean is at least $-2 C_l$. Thus apply the log-concave distribution function estimate [15, (AT5)](../../results/15-all-lengths/proof.md), as in [the proof of (CH2)](characteristic.md).

Take the first dyadic $l$ with $w_l\geq n+1$. Then $w_l\leq C(n+1)$ by (SW2). Let $a$ be the left endpoint of the affordable interval, and $q=\lfloor\rho l\rfloor$. We have $|a-q|\leq C w_l$ by (SW2) and $a\leq j_l<a+w_l$. Write
$$
 H(y)=-B((q,l),(y,l))+\mu_1(y-q).
$$
The upper profile $H$ is independent of the slab of rows $0,\ldots,l-1$ by [05, Step 2](../../results/05-slab/proof.md). Choose an index $J$ maximizing $H$ over $[a,a+n]\cap\mathbb Z$ using only this profile. As in [(AV4)](equivalence.md),
$$
 \max_{a\leq y\leq a+n}(H(y)-H(a))
 \leq X_{l,0}-R_0^l(J)-H(a),
$$
where $X_{l,0}$ is the centered cocycle from zero to $(q,l)$ in [(LT2)](longitudinal.md). The left side has the law of $\max_{0\leq i\leq n}(-S_i)$. The three terms on the right have upper tails at scale $\sqrt n$ bounded in weak second moment, respectively by (LT3), by (SH8) and independence with $C_l\leq C\sqrt{w_l}$, and by (SH1). This gives the same bound for this maximum by the union bound.

**Step 4. Lower heights, proved under (SH1).** We construct a family of paths from all the columns $0,\ldots,n$ on row zero to a single deterministic column on a higher row. Choose a fixed sufficiently large integer $K$ and take the least integer $J$ with $K^J\geq n+1$. For $j=1,\ldots,J$ let $m_j$ be the first dyadic height with $w_{m_j}\geq K^j$. We have
$$
 K^j\leq w_{m_j}\leq C K^j,\qquad m_{j-1}\leq m_j/2\quad(2\leq j\leq J).
\tag{SH9}
$$
The first bound follows from (SW2), with constant independent of $K$ since $K>w_1$. The first attained heights are nondecreasing in $j$, and for sufficiently large $K$ their widths in (SH9) cannot coincide. Both heights are dyadic. Let $M_j=\sum_{i=1}^j m_i$ and $b_j=\sum_{i=1}^j d_i$, where $d_i$ is the largest displacement with $a_{m_i}(d_i)\leq2 C_{m_i}$. Put $M_0=b_0=0$. By (SW2),
$$
 M_J\leq 2 m_J,\qquad
 w_{M_J}\leq C w_{m_J}\leq C_K n,\qquad
 |b_J-\rho M_J|\leq C\sum_{i=1}^J w_{m_i}\leq C_K n.
\tag{SH10}
$$

On rows $M_{j-1},\ldots,M_j-1$, for each $s=0,\ldots,K^{J-j+1}-1$ use an ordinary optimal piece from column
$$
 b_{j-1}+s K^{j-1}
 \quad\text{to first entrance at column}\quad
 b_j+\lfloor s/K\rfloor K^j .
$$
Its displacement is $d_j-(s\bmod K)K^{j-1}$, in the affordable interval of width $w_{m_j}$. These pieces concatenate through successive rows to produce paths from all $K^J$ initial columns to $b_J$ on row $M_J$. Write $Z_j$ for the largest negative part of the scores in the $j$th collection of pieces. By (SH8) and the union bound, with $C_{m_j}\leq C K^{j/2}$ from (SH4) and (SH9),
$$
 \|Z_j\|_2\leq C_K(1+J-j)K^{j/2},\qquad
 \|\textstyle\sum_j Z_j\|_2\leq C_K\sqrt n .
$$
Indeed the tail in units $C K^{j/2}$ is bounded by the minimum of one and $C K^{J-j+1}e^{-c z}$, and the series in $J-j$ after factoring out $K^{J/2}$ converges.

For each $i=0,\ldots,n$, the centered cocycle from $(i,0)$ to $(b_J,M_J)$ dominates the score of its concatenated path, hence is at least $-\sum_j Z_j$. By additivity,
$$
 \max_{0\leq i\leq n} S_i
 \leq B(0,(b_J,M_J))-\mu_1 b_J-\mu_2 M_J+\sum_j Z_j .
$$
Split the centered cocycle at $(\lfloor\rho M_J\rfloor,M_J)$. Equations (SH10), (LT3) and (SH1) give a weak second moment bound at $\sqrt n$ for the sum. This proves the same bound for the displayed maximum. Using Step 3, translation of the interval and subtraction of a single endpoint increment controlled by (SH1) now gives the first assertion of (SH3).

**Step 5. The stationary path, proved under (SH1).** In Step 3 use $l=m$ and set $q=\lfloor\rho m\rfloor$. The recovery identity [05, (B9)](../../results/05-slab/proof.md) gives
$$
 X_{m,0}=R(\Gamma_m)+H(K_m),\qquad
 |K_m-q|\leq D(\Gamma_m)+1+\rho .
$$
Take $d\geq m^{2/3}$ with $d\leq m$. Outside the exceptional event in (SH2) with $b=0$, on $D(\Gamma_m)\geq d$ we have
$$
 R(\Gamma_m)<-c\,D(\Gamma_m)^2/(m+D(\Gamma_m)).
$$
By [(LT2)](longitudinal.md) and $C_m\leq C m^{1/3}$ from (SH4), the probability that $X_{m,0}<-c d^2/(4m)$ is at most $C e^{-c' d^2/m^{4/3}}$. Otherwise the upper height at $K_m$ is at least $c D(\Gamma_m)^2/(2(m+D(\Gamma_m)))$. On the annulus $u\leq D(\Gamma_m)<2u$ with $d\leq u\leq m$, use the first part of (SH3) at radius $\lceil2u+1+\rho\rceil$ to bound the probability of this last event by $C m^2/u^3$. Sum over dyadic $u$ starting at $d$. The two exponential errors are also bounded by $C m^2/d^3$.

For all $u\geq m$, the event $D(\Gamma_m)\geq u$ has probability at most $C_A u^{-A}$ for each fixed $A>0$ by [09, (L1)](../../results/09-labels/proof.md). Indeed such a path has a vertex $(x,r)$ with $0\leq r<m$ and $|x-\rho r|\geq u$. At its level $p=x+r$ we have $p\geq c u$ and $|x-\rho r|\geq c' p$, since $p\leq |x-\rho r|+(1+\rho)m$. Thus $|x/p-t|\geq c''$ while the supporting face is the singleton $\{t\}$ by (AB1). Sum (L1) over $p\geq c u$ with exponent $A+2$. This proves the second part of (SH3) using the endpoint inequality and the trivial bound for $d<m^{2/3}$.

## What remains

The linear variance bound (SH1) is a hypothesis. The weak second moment of the maximum in (SH3) gives no uniform integrability of its square. The finite-slab covariance estimate of [05, (B4)](../../results/05-slab/proof.md) remains open.
