# Cancellation between consecutive path segments

Take the independent uniform weights, the direction and the two empirical entrance laws of [the band entropy estimate](bands.md). Write $K_r$ for the first-entrance column on row $r$ of the recovering path from zero. Use the ordinary rewards $R_{m,x}(y)$, maxima $U_m$, and costs $D_m,a_m,e_m$ of [the stopping estimate](stopping.md), with $j_m$ the least minimizing column of $a_m$. Put
$$
 C_r=R_{r,0}(K_r),\qquad
 A_m=e_m+2\mathbb E U_m^-,\qquad w_m=|\{j\geq0:a_m(j)\leq2 A_m\}|\,.
$$
Since $\mathbb E U_m\leq0$, one has $D_m+e_m\leq A_m\leq2(D_m+e_m)$. Also $A_{2m}\leq2A_m$ by concatenating two deterministic displacements and separately two independent ordinary maxima as in [the mean costs, Step 4](intrinsic.md). For $T\geq1$ let
$$
 P_{T,m}(u)=\frac1T\sum_{r=T}^{2T-1}
 \mathbb P\left\{\frac{|C_{r+m}-C_r|}{A_m}
       +\left(\frac{|K_{r+m}-K_r-j_m|}{w_m}\right)^{3/4}>u\right\}.
$$
Let $\delta_m=1-A_{2m}/(2 A_m)\in[0,1]$.

**Theorem 1.** Conditional on [the power bound, (EB1)](bands.md). For every $\eta>0$ there are $\epsilon_0>0$ and $B<\infty$ depending only on $\eta$, the law and the direction such that if (EB1) holds with $0<\epsilon\leq\epsilon_0$ and $C_0<\infty$, then
$$
 \limsup_{T\to\infty}\frac1{\log(2T)}
       \sum_{\substack{m=2^i\leq T/2\\i\geq0}}
             \delta_m P_{T,m}(B)\leq\eta\,.
\tag{CS1}
$$

The estimate is an author proof pending check. It uses [the bounded stopping rule, (ST1)](stopping.md), [the inexpensive displacement argument, (GS6)](greedy.md) and [the entropy of the two marginals, (EB2)](bands.md). The counting theorem (GS3) and its fourth-moment hypothesis are not needed.

Two adjacent segments have additive scores. If one of them is large and positive, a large ordinary score must occur somewhere in a window of starts in the second slab seen from one of the two outer endpoints. A long displacement that is inexpensive relative to the ordinary maximum can be detected in the same way. The product-law probabilities decay as a power of the threshold, so relative entropy controls the logarithm of the size on these events. Outside these events, cancellation of two large scores is small. Then their sum has a larger logarithm after normalization by $A_{2m}$ than the mean of the two logarithms after normalization by $A_m$, with a gain depending on $\delta_m$.

## Proof

**Step 1. A comparison visible in a single band, proved.** For $m\leq T/2$, $T\leq r<2T$, write $A=A_m$, $w=w_m$. For $i=1,2$ let
$$
 z_i=\frac{C_{r+im}-C_{r+(i-1)m}}{A},\qquad
 d_i=\frac{|K_{r+im}-K_{r+(i-1)m}-j_m|}{w},\qquad
 H=\max(1,|z_1|,|z_2|,d_1^{3/4},d_2^{3/4}).
$$
Fix $0<\tau<1/8$. Call the pair exceptional if some $d_i^{3/4}\geq H/2$ or some $z_i\geq\tau H$. For every dyadic number $L$ sufficiently large depending on $\tau$, if the pair is exceptional and $L\leq H<2L$, then a single event $E_{m,L}$ occurs either on rows $[m,2m)$ of the future at height $r$ or on rows $[m,2m)$ of the reversed past at height $r+2m$. Its product probability obeys
$$
 P(E_{m,L})\leq C(\tau)L^{-1/3}\,.
\tag{CS2}
$$

Indeed from the first outer entrance the second segment starts within $(2L)^{4/3}w$ of column $j_m$ in the translated coordinates. From the last outer entrance the first segment traversed in reverse starts within this same distance of $j_m$ in the reversed coordinates. The latter field on row zero begins at the column just reached, one row below the last entrance. The segment uses exactly the vertices in the corresponding $m$ rows in both conventions, and the horizontal displacement and the centered reward are unchanged by reversal.

![Forward and reversed views of the two adjacent segments](cancellation.svg)

A future observation sees the upper segment in the second band. The reversed past observation sees the lower segment in its second band.

In that band let $I$ be the interval of starts within $(2L)^{4/3}w$ of $j_m$. Use as $E_{m,L}$ the union of the following events.
- Some $x\in I$ has $U_{m,x}\geq \tau L A$.
- From some $x\in I$ there is a displacement at distance at least $(L/2)^{4/3} w$ from $j_m$ with loss at most $4L A$ relative to $U_{m,x}$.

Every recovering segment is optimal for its endpoints. Hence the exceptional event implies the stated occurrence, since a reward of at least $-2L A$ has loss at most $4L A$ if the first event fails. The first event has product probability at most $C(\tau)L^{-2/3}$ by (ST1) at threshold $\tau L/2$.

For the second event cover $I$ by a bounded number of intervals of at most $d w$ columns with $d=\lfloor (L/2)^{4/3}/3\rfloor$. On each such interval the crossing [in the consecutive-segment proof, (GS6)](greedy.md) gives a path from the appropriate deterministic endpoint with displacement at distance at least $d w$ from $j_m$, and reward at least $R_{m,x'}(x'+j_m)-4L A$ where $x'$ is that endpoint. The probability of $R_{m,x'}(x'+j_m)<-L A$ is at most $C/L$ by its first absolute moment. The remaining probability is bounded by $C(L/d+d^{-1/2})\leq C' L^{-1/3}$ by [the mean cost estimate, (IN3)](intrinsic.md). This proves (CS2) with no upper moment hypothesis.

**Step 2. Paying for exceptional pairs, proved.** Use $\mathbb E_T$ for the expectation over weights and the independent uniform choice of $r\in[T,2T)$. Let $h_m^\pm$ be as in [the relative entropy estimate](bands.md), with its larger range $[T,4T)$. For dyadic $R$ sufficiently large depending on $\tau$,
$$
 \mathbb E_T[\log(2H)\mathbf1_{\{H\geq R,\ {\rm exceptional}\}}]
 \leq C\{ h_m^++h_m^-+C(\tau) R^{-1/6}\}\,.
\tag{CS3}
$$
To see this put $F=\sup_{L\geq R}\log(4L)\mathbf1_{E_{m,L}}$ on the second band over dyadic $L$. By (CS2),
$$
 \mathbb E_P e^{F/6}\leq1+C(\tau)\sum_{L\geq R} L^{-1/6}
 \leq1+C'(\tau) R^{-1/6}\,.
$$
By Jensen's inequality applied to the exponential divided by the density, $Q_T^\pm F\leq 6(h_m^\pm+\log\mathbb E_P e^{F/6})$, first for bounded truncations. Either $r$ or $r+2m$ averaged over $[T,2T)$ has counting weights at most three times those of the full range in $Q_T^\pm$. Applying the observation of Step 1 proves (CS3).

**Step 3. A logarithmic comparison of adjacent sizes, proved.** Fix $b\geq R$ and write
$$
 L_m=\mathbb E_T\log(1+|C_{r+m}-C_r|/(b A_m)).
$$
For a nonexceptional pair with $H\geq R$ put $s=|z_1|+|z_2|$. Then $s\geq H$ and $|z_1+z_2|\geq(1-2\tau)s$, since the largest absolute score is negative. Thus with $q=\max(1,A_{2m}/A_m)$,
$$
\begin{aligned}
 \log\left(1+\frac{A_m |z_1+z_2|}{b A_{2m}}\right)
    -\frac12\sum_{i=1}^2\log(1+|z_i|/b)
 &\geq \log(1-2\tau)+
       \log\left(\frac{1+s/(b q)}{1+s/(2b)}\right)\\
 &\geq -4\tau+c\delta_m\mathbf1_{\{H\geq 2b\}} .
\end{aligned}
\tag{CS4}
$$
For the second inequality, if $s\geq2b$ the ratio is at least $1+(2/q-1)/2$, and $2/q-1\geq\delta_m$. For $H<R$ the left side is at least $-R/b$. On exceptional pairs with $H\geq R$ it is at least $-\log(2H)$. The event defining $P_{T,m}(4b)$ forces $H\geq2b$. We can therefore include its contribution on the right of the averaged inequality by increasing the coefficient of (CS3).

The first child's logarithm has mean $L_m$. The second one has mean differing by at most $C (m/T)\log(2T)$ by shifting the interval of averaging by $m$. Indeed only $2m$ terms differ, and the expectation of each logarithm is at most $C\log(2T)$ by Jensen, $A_m\geq1/4$, $|C_j|\leq C(j+K_j)$ and [05, (B6)](../../results/05-slab/proof.md). Hence
$$
 c\delta_m P_{T,m}(4b)
 \leq L_{2m}-L_m+C\left(\tau+R/b+C(\tau)R^{-1/6}
       +h_m^++h_m^-+(m/T)\log(2T)\right)\,.
\tag{CS5}
$$

**Step 4. Summation, proved under (EB1).** For $0<\nu<1/2$, sum (CS5) over dyadic $m\leq T^{1-\nu}$. Let $M$ be twice the largest of these $m$. By [the finite comparison, Step 5](clipping.md) using [04, (P8)](../../results/04-spread/proof.md) with $a=1/3+4\epsilon$ as in [the entropy bound, Step 1](bands.md), we have $\mathbb E |C_j|\leq C(C_0,\epsilon) j^{a/(2-a)}$. Here $a/(2-a)\leq1/5+4\epsilon$. Also $A_M\geq c M^{1/5}$ by [the terminal test, (TW2)](terminal.md). Jensen's inequality therefore gives
$$
 L_M\leq C(C_0,\epsilon)+(\nu/5+4\epsilon)\log(2T)\,.
$$
The entropy terms sum to at most $C(C_0,\epsilon)+C\epsilon\log(2T)$ by (EB2). The shifts cost at most $C T^{-\nu}\log(2T)$. For the remaining dyadic $T^{1-\nu}<m\leq T/2$ bound $\delta_m P_{T,m}(4b)$ by one. Dividing by $\log(2T)$ and letting $T$ tend to infinity bounds the limit superior in (CS1) at $B=4b$ by
$$
 C\big(\nu+\epsilon+\tau+R/b+C(\tau)R^{-1/6}\big)\,.
$$
Choose $\nu,\epsilon_0,\tau$ sufficiently small, then $R$ sufficiently large depending on $\tau$, then $b$ sufficiently large.

## What remains

Open. The factor $\delta_m$ in (CS1) can be small on an interval where $A_{2m}$ is nearly twice $A_m$. The estimate does not prove that the heights with substantial negative ordinary mean admit a cheaper preceding slab and a later height with small $A_{km}/(kA_m)$ within bounded ratios. Such simultaneous control would allow the disjoint tests in [the logarithmic gain](gain.md) at more heights.
