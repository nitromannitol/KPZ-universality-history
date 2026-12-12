# Coalescence for a deterministic linear terminal profile

Take the independent uniforms and centered rewards $R_x^m(j)$ of [the finite slab comparison](clipping.md). Let $U_m=\max_{j\geq0}R_0^m(j)$ and let $J_m(x)$ be the maximizing absolute terminal column for $R_x^m(j)$, $j\geq x$. Thus the path starts at $(x,0)$, includes its last vertex in row $m-1$, and then enters row $m$ by a vertical step. We view the path from this start to first entry in the row. In this note define
$$
 p_m=\mathbb P\{J_m(0)\neq J_m(1)\},\qquad
 V_s(q)=\left(\frac1s\sum_{u=s}^{2s-1}\mathbb E|U_u|^q\right)^{1/q}
$$
for integers $m,s\geq1$ and $q>2$. All constants below may depend on the law and direction.

**Theorem 1.** Proved at author level, pending check. For each $q>2$, $0\leq\delta<1/2$, $C_0<\infty$ and $\epsilon>0$, if $V_s(q)\leq C_0s^\delta$ for all integers $s\geq1$, then
$$
 p_{2s}\leq\epsilon p_s + C(q,\delta,C_0,\epsilon)V_s(q)^2/s\qquad(s\geq1)\,.
\tag{OB1}
$$
Consequently for all $T\geq1$,
$$
 p_T\leq C(q,\delta,C_0)T^{2\delta-1}\,.
\tag{OB2}
$$

**Corollary 2.** Conditional on $v(n)\leq C_0 n^\beta$ for all $n\geq1$ with $2/3\leq\beta<1$ and $C_0<\infty$. Let $a_\beta<a<1/2$ and $\omega=a/(2-a)$ be as in [Corollary 2 of the finite slab comparison](clipping.md). Then
$$
 p_T\leq C(C_0,\beta,a) T^{2\omega-1}\qquad(T\geq1)\,.
\tag{OB3}
$$
Under the linear upper bound $v(n)\leq C_0 n$ at all lengths,
$$
 p_T\leq C(C_0)T^{-1/3}\log^{20/3}(2T)\qquad(T\geq1)\,.
\tag{OB4}
$$

The proof adapts the tests over a range of widths and a range of heights in [11, (BA15)–(BA21)](../../results/11-basins/occupancy.md). The horizontal order of the row is used twice. A site belongs to the preimage of a terminal column independently of its own weight and using only fresh weights to its right in that row. To average the test over $L$ rows we use columns at most $L$ to the left of the selected interval. This keeps the variance of the test bounded even though a path can have a long horizontal run. The $q$th moment with $q>2$ permits summation over all widths without a logarithm. For the conditional conclusions we use [the higher ordinary moments, (HM2) and (HM3)](higher.md).

## Proof of Theorem 1

**Step 1. Preimages on rows below a common terminal row, proved.** For each $u\geq1$ start in row $-u$, keeping row zero as the terminal row. Let $H_{u,i}$ be the centered ordinary maximum from column $i$ and $\pi_{u,i}$ its maximizing path. The maximizing terminal column $\kappa_u(i)$ has the law of $J_u(i)$. All paths are defined simultaneously almost surely by continuity of the weights and [04, (P5)](../../results/04-spread/proof.md), which also gives the following tail uniformly in $u$ for $d\geq C_1 u$ with $C_1$ sufficiently large,
$$
 \mathbb P(\kappa_u(i)-i\geq d)\leq C e^{-cd}\,.
\tag{OB5}
$$
Indeed the score at displacement zero is at least $-\mu_2u$. On every event of agreement at a vertex the remaining maximizing paths coincide, by uniqueness from that vertex. Thus $\kappa_u$ is nondecreasing.

Let $A_u=\{i:\kappa_u(i)=0\}$ and $N_u=|A_u|$. For every bounded nonnegative family $Y_{u,i}$ defined by translating a common observable horizontally, stationarity gives
$$
 \mathbb E\sum_{i\in A_u}Y_{u,i}=\mathbb E Y_{u,0}\,.
\tag{OB6}
$$
Translate the term at $i$ so that its start is at zero. Its terminal column must then be $-i$. The alternatives sum to one, proving (OB6), and in particular $\mathbb E N_u=1$. Thus $A_u$ is empty or a finite interval almost surely. The rightmost member, if there is one, has $\kappa_u(i+1)\neq\kappa_u(i)$. The same translation with this indicator gives $\mathbb P(N_u>0)=p_u$. A path ending at zero meets $A_r$ on every intervening row $-r$, so the events of survival decrease with $u$. Finally $p_u\geq c/u$ by (OB5)–(OB6). In fact the expectation of $|A_u\setminus[-C_2u,0]|$ is at most $1/2$ by (OB5) and summation with $C_2$ large, and the remaining interval contains at most $C_2u+1$ sites.

**Step 2. Counting visits to one range of widths, proved.** Fix $s\geq2$, let $I=[s,2s)\cap\mathbb Z$, $P=p_s$ and $L=\lceil C_3\log(2s)\rceil$ with sufficiently large fixed $C_3$. For dyadic $l\geq1$ put
$$
 D_u=\mathbf1_{\{l\leq N_u<2l\}},\qquad M=\sum_{u\in I}D_u,\qquad x=\mathbb E M/s\,.
$$
We prove
$$
 x\leq C LP/s+
 C(q)\left(\frac{P^3 V_s(q)^2}{s}(1+L/l)l^{1-2/q}\right)^{q/(3q+2)}\,.
\tag{OB7}
$$
It suffices to treat $s x\geq C_4 L P$ with $C_4$ sufficiently large. Set
$$
 R=C_5 V_s(q)(l x)^{-1/q},\qquad
 \psi(z)=\min(1,\max(0,1/2+z/(2R)))\,.
$$
For $u\in I$ put
$$
 F_u=
 \begin{cases}
 (2l)^{-1}\sum_{i\in A_u}\psi(H_{u,i}),& N_u\leq 2l,\\
 1,&N_u>2l.
 \end{cases}
$$
A visit with $D_u=1$ is good if at least $l/2$ members satisfy $|H_{u,i}|<R$. Let $H$ count good visits. By (OB6) and Markov's inequality
$$
 \mathbb E H\geq sx-\frac2{l R^q}\sum_{u\in I}\mathbb E|U_u|^q
 \geq 3s x/4
$$
when $C_5$ is large enough. By survival $\mathbb E H^2\geq(\mathbb E H)^2/P$.

**Step 3. A score on the following rows, proved.** For each $r\in I$ and $j\in\mathbb Z$ let
$$
 \lambda_{r,j}=\frac1L\sum_{\substack{b\in I\\ b<r\leq b+L}}
 D_b\,\mathbf1_{\{\min A_b-L\leq j\leq\max A_b\}}\,,
$$
where a summand with $D_b=0$ is zero, even for $A_b=\varnothing$. Set
$$
 G=\sum_{u\in I}F_u,\qquad
 Z=\sum_{r\in I}\sum_{j\in\mathbb Z}
 \lambda_{r,j}\mathbf1_{\{j\in A_r\}}(2\omega_{(j,-r)}-1)\,.
$$
The coefficient of the centered weight in $Z$ uses only rows strictly above $-r$ and sites strictly to its right on row $-r$. For $\lambda_{r,j}$ this follows from $b<r$. For membership in $A_r$ the maximizing path from $j$ uses the weight at that start additively in every competing score. Hence distinct terms are orthogonal, using the lower row when rows differ and the leftmost term otherwise. By $\lambda_{r,j}\leq1$ and the number of columns in its defining intervals,
$$
 \mathbb E Z^2\leq (2l+L)s x/3,\qquad
 \mathbb E[G Z]\leq s\sqrt{P(2l+L)s x/3}\,.
\tag{OB8}
$$
Indeed $\sum_{r,j}\lambda_{r,j}\leq(2l+L)M$ and $G\leq s\mathbf1_{\{N_s>0\}}$. The bound on the sum also justifies termwise expectation and the second norm limit of finite subsums.

For $j\in A_r$, varying $\omega_{(j,-r)}$ leaves this membership unchanged and can only enlarge every $A_u$ with $u\geq r$ as the weight increases. In fact paths through the site end at zero. A path that previously ended at zero can therefore only be replaced by another such path if the old maximum is overtaken. For $u<r$ the test is unchanged. All $H_{u,i}$ are increasing. Hence $F_u$ is nondecreasing on this slice, including transitions to the value one. When $N_u\leq2l$ and $i\in A_u$ with $|H_{u,i}|<R$, its term in the derivative of $F_u$ at almost every value of the coordinate contributes
$$
 \frac1{4lR}\mathbf1_{\{(j,-r)\in\pi_{u,i}\}}\,.
$$
Indeed each maximum is the larger of a constant and a translate of the varied weight, according as the path avoids or contains the site. For almost every fixed choice of the other coordinates, uniqueness holds at almost every weight. At such a weight each current summand is stable in membership except possibly at a single transition per summand. The monotonicity argument also gives the bound on the derivative directly by retaining just the current summands in a right difference quotient.

For a bounded nondecreasing function $g$ of one uniform weight, integration against $2w-1$ gives $\int_{(0,1)} w(1-w)\,dg(w)$, which is at least the integral using only its almost everywhere derivative. Apply this comparison as in [11, (BA7)](../../results/11-basins/proof.md) to $G$ in each term of $Z$. Only the case $j\in A_r$ with nonzero $\lambda_{r,j}$ is needed, with the coefficient held fixed. All resulting derivative terms are nonnegative.

**Step 4. A lower bound from pairs of visits, proved.** With probability at least $1-C s^{-10}$ all $A_u$, $u\in I$, are contained in $[-C_6s,0]$, and every segment of $L$ consecutive vertices of a path in $[-C_6s,0]\times[-2s,0]$ has sum of $\phi(\omega)=\omega(1-\omega)$ at least $c L$. The first assertion follows by summing (OB5) and the second by the count of [11, Step 2 of the occupancy bound](../../results/11-basins/occupancy.md). For each segment, the event that half its weights are outside $[1/128,127/128]$ costs at most $2^L(1/64)^{L/2}$, and there are at most $C s^2 2^L$ segments. Choose $C_3$ sufficiently large.

Consider good visits $b,u$ with $b+L\leq u$. For each of the at least $l/2$ active terms at $u$, use the last $L$ vertices of its path strictly before first entrance to row $-b$. The entrance column belongs to $A_b$. Each of these preceding vertices $(j,-r)$ satisfies
$$
 b<r\leq b+L,\qquad \min A_b-L\leq j\leq\max A_b,\qquad j\in A_r\,.
$$
The summand of $\lambda_{r,j}$ from $b$ is $1/L$. On the event above these vertices therefore give a total contribution at least $c/R$ for the pair of visits after summing over active terms. Different $b$ use their own summands of the coefficients, so overlapped segments have their required multiplicities. By Step 3,
$$
 \mathbb E[G Z]\geq\frac cR
 \left(\tfrac12\mathbb E H^2-(L+1)\mathbb E H-C s^{-8}\right)
 \geq \frac{c'}R\frac{(s x)^2}{P}\,.
$$
The last inequality uses $\mathbb E H\geq3s x/4$, $s x\geq C_4 LP$ and $P\geq c/s$ for sufficiently large $C_4$ and $s$. A bounded range of smaller $s$ can be covered in (OB7) by increasing its first constant, since $x\leq P$.

Comparing with (OB8) gives $s x^3\leq C P^3(2l+L)R^2$. Substitution of $R$ proves (OB7).

**Step 5. Summing widths, proved under the moment assumption.** Write $K=s/V_s(q)^2$. The assumption implies $K\geq C_0^{-2}s^{1-2\delta}$, and $K\leq 12s$ by the first independent uniform weight in $U_u$. For sufficiently large $s$ sum (OB7) over dyadic $1\leq l\leq K$. The probability of any larger width at a given time is at most $1/K$ by $\mathbb E N_u=1$. Let $a=q/(3q+2)$ and $b=(q-2)/(3q+2)>0$. The sum of the factors $(1+L/l)^a l^b$ is at most $C(q)(K^b+L^a)$ by two geometric sums since $b-a<0$. Under the polynomial lower bound on $K$ this is at most $C(q,\delta,C_0)K^b$. As survival decreases with time this gives
$$
 p_{2s}\leq 1/K+C P\log^2(2s)/s+
 C(q,\delta,C_0)P^{3a} K^{b-a}\,.
$$
Since $3a<1$ and $b-a=3a-1$, Young's inequality absorbs the last two terms into $\epsilon P+C(q,\delta,C_0,\epsilon)/K$, with bounded smaller $s$ covered using $K\leq12s$. This proves (OB1). Take $\epsilon=1/4$ and iterate over dyadic heights. The contributions sum by the geometric factor $2^{1-2\delta}/4\leq1/2$, and monotonicity between powers of two proves (OB2).

## Proof of Corollary 2

**Step 6. Variance inputs, proved conditionally.** For (OB3) use [the higher moments, (HM2)](higher.md) with any $2<q<1/\omega$ and (OB2) with $\delta=\omega$. Under the linear variance upper bound, [the higher moments, (HM3)](higher.md) give $V_s(q)\leq C s^{1/3}\log^{10/3}(2s)$ for fixed $2<q<3$. This satisfies the hypothesis of (OB1) with $\delta=2/5$ after increasing the constant. Use the bound with logarithm for the last term of (OB1) and iterate as in Step 5 to get (OB4).
