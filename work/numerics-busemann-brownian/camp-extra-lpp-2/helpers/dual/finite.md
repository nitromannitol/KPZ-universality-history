# A finite perpendicular predictor criterion

Let the vertex weights be independent uniform $[0,1]$, let $t=t_*$ be the smallest maximizer of $g(u,1-u)+(u-1/2)^2$, and use the point-to-point Busemann cocycle $B$ in direction $(t,1-t)$ at the scope of [01](../../main/results/01-moments/proof.md). Write $\mu_i=\mathbb EB(0,e_i)$, $\rho=t/(1-t)$ and $\lambda=1/\rho$. Put
$$
 \begin{aligned}
 H^s_i&=B((i,s),(i+1,s)),\qquad H^s_{<m}=(H^s_i:0\le i<m),\\
 V_l(s)&=B((0,s),(0,s+l))-l\mu_2,\qquad V_l=V_l(0),\\
 A_n&=B((-n,0),0)-n\mu_1,\qquad
 D_l(m)=\left\|\mathbb E[V_l\mid H^0_{<m}]\right\|_2.
 \end{aligned}
$$

## Theorem 1

Author proof at the scopes stated below. Fix any $C>\rho$. Assume that there exist $K<\infty$ and $0\le a<1/3$ such that
$$
 D_l(\lceil C l\rceil)\le K l^a \qquad(l\ge1\text{ dyadic}).\tag{DP1}
$$
Then for some $a'<1/2$ the horizontal reversed natural predictor satisfies
$$
 b_n^- = \left\|\mathbb E[A_n\mid (H^0_i:i\ge0)]\right\|_2
 \le C' n^{a'}\qquad(n\ge1).\tag{DP2}
$$
In particular the Maxwell–Woodroofe series converges and the horizontal functional limit of [the implication note](../../results/implication.md) holds with a strictly positive variance coefficient. Also the vertical forward natural predictor has a power bound below $1/2$ and its functional limit has a strictly positive coefficient. The two limiting variances satisfy $\sigma_h^2=\lambda\sigma_v^2$.

By reflection symmetry of the shape $t\le1/2$, so $C=2$ always works. If (DP1) is assumed for **all** integer $l$, then any $C>0$ works. The hypothesis concerns only two finite sets of sides at the same southwest corner. An estimate with the full outgoing horizontal ray is not assumed.

In addition to 01 we use [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md), [04 (P2)](../../main/results/04-spread/proof.md) and the finite-history implication specified next. None of the geometric estimates requires a quantitative modulus of the shape derivative at the selected direction.

## Finite-history input

We use the following implication in the order of the horizontal increments or its reverse, and also in the order of the vertical increments. For the relevant one-dimensional stationary process let $b_r(m)$ be the centered length-$r$ sum predicted from the immediately preceding $m$ increments in that order, in $L^2$ norm. If
$$
 b_r(\lceil r^p\rceil)\le C_0 r^u\quad(r\ge1\text{ dyadic}),\qquad
 p\ge1,\quad 0\le u<1/2,\quad p>3u,
 \tag{DP3}
$$
then the corresponding infinite-history norms have some power bound below $1/2$.

Here are the precise author inputs to this implication. The equal-length adjacent conditioning gives $v(r)\le C r$ for the relevant axial variance by the comparison (J2) in [the implication note](../../results/implication.md), summed over dyadic scales and then by binary decomposition. This gives (UR2) for [the uniform path estimate](../../results/paths/proof.md). Then [the independent terminal profile estimate (TA2)](../tilt/adaptive.md) gives the coalescence exponent $c$ for any $c<4/9$. For the probability of distinct entrances to a row, reduce to the pair on the same level as in [07, Step 2](../../main/results/07-variation/proof.md). This reduction uses no rate from 07. For vertical increments interchange the axes throughout. The reflected direction has the same quadratic contact of coefficient one by symmetry of $g$ and satisfies the same fixed-cone estimate by reflection. The inputs for (UR3) and (TA2) use this contact and fixed cones. The smallest-maximizer convention is used to select the original law and direction, and is not needed again after reflection.

The same variance bound gives (EV1) via [the maximal displacement estimate (FM1)](../influence/maximal.md). Choose $0<c<4/9$ close enough to $4/9$ that $p>4u/(3c)$. Apply [the conditional total variation estimate, Corollary 2](../entropy/conditioned.md), which uses [the dyadic shifts lemma](../entropy/windows.md), to conclude (DP3). Where that argument uses coalescence for coding the rounded profiles, use the first inequality of [(EN1)](../../results/information/proof.md) and the just obtained exponent $c$. Thus the status of this note is conditional on the indicated author inputs for (DP3), in particular (TA2), as well as on the still open hypothesis (DP1).

## Proof

### Step 1. Passing through a finite slab

Fix $b$ with $\rho<b<C$. The following estimate applies to a centered variable $X$ measurable in the weights on rows at least $s\ge1$, an integer $m\ge0$, and an integer $l\ge1$. Assume $\|X\|_4\le C_1 l$, $s,m\le C_1 l$ and $N-m\ge b s+\epsilon l$ where $\epsilon>0$ is fixed. Then for any $D>0$,
$$
 \left\|\mathbb E[X\mid H^0_{<m}]\right\|_2
 \le \left\|\mathbb E[X\mid H^s_{<N}]\right\|_2 + O_{D,\epsilon,C_1}(l^{-D}).
 \tag{DP4}
$$
One may also include $V_s(-s)$ in place of the observed list $H^0_{<m}$ after translating the whole lower slab to rows $-s,\ldots,-1$ and taking $m=0$. In that version $X$ uses rows at least zero and the upper list is $H^0_{<N}$. The conclusion holds also for the list of all vertical gaps in that descending slab on column zero.

Indeed, the heights of the starts $(i,0)$, $0\le i\le m$, relative to $(0,s)$ are maxima over their possible entrance columns $j$ on row $s$, with the top boundary contribution $-\sum_{h=0}^{j-1}H_h^s$, by domination and a recovering path. If each first entrance lies in $[0,N]$, the truncated maxima with $j\le N$ recover the observed increments from the upper list and the independent slab. In the vertical version use the starts $(0,r)$ for $-s\le r<0$ and the terminal height zero for row zero. An entrance farther right requires reaching column $N$ before the upper row with horizontal displacement at least $N-m\ge bs+\epsilon l$. Such a path has horizontal fraction at least $b/(1+b)>t$ at a level at least $\epsilon l$ relative to its start. The probability is $O_A(l^{-A})$ for every $A$, by (DC12) summed over all levels at least $\epsilon l$ and $O(l+1)$ starts. This avoids any use of a shrinking cone. For bounded parameters one can increase constants. The truncated observations $Y'$ therefore agree with the true observations $Y$ off an event of arbitrarily small polynomial probability.

For the $L^2$ comparison set $G(Y)=\mathbb E[X\mid Y]$ and clip $G$ at height $L=l^{D+4}$. The clipping error in $L^2$ is at most $\|X\|_4^2/L$. The clipped functions of $Y$ and $Y'$ differ in $L^2$ by at most $2L\mathbb P(Y\ne Y')^{1/2}$. Increase the powers if necessary so that the combined error is $O(l^{-D})$. The orthogonal projection of $X$ onto the upper list and fresh slab has norm $\|\mathbb E[X\mid H^s_{<N}]\|_2$, by independence. The clipped function of $Y'$ belongs to that field and approximates $G(Y)$. Equivalently the projection of $G(Y)$ onto this field is within that error, but its norm alone does not suffice. Instead write
$$
 \|G(Y)\|_2^2=\mathbb E[X G(Y)]
 \le \|\mathbb E[X\mid H^s_{<N}]\|_2\big(\|G(Y)\|_2+O(l^{-D})\big)
       +\|X\|_2 O(l^{-D}).
$$
Taking the clipping and probability exponents arbitrarily large proves (DP4), even if $\|G(Y)\|_2$ is small. For $s=0$ the needed comparison is just the tower property.

### Step 2. A vertical estimate from the hypothesis

Use the vertical version of (DP4) with $X=V_l$, $s=l$ and $N=\lceil Cl\rceil$. The fourth-moment bound holds by 01, and there is slack $C-b>0$. By (DP1) the prediction of $V_l$ from its $l$ immediately preceding vertical gaps has norm $O(l^a)$ at dyadic $l$. Apply (DP3) with $p=1$ since $3a<1$. By subadditivity and binary decomposition there are $0<u<1/2$ and $C_2$ such that
$$
 \left\|\mathbb E[V_l\mid (J_r:r<0)]\right\|_2\le C_2 l^u
 \quad(l\ge1),\qquad J_r=B((0,r),(0,r+1)).
 \tag{DP5}
$$
The vertical functional limit follows by [the implication note](../../results/implication.md). Its coefficient is positive since the original adjacent power $a<1/3$ in the variance comparison would otherwise contradict the transposed [04 (P2)](../../main/results/04-spread/proof.md). In detail, if the variance limit divided by length is zero, summing (J2) to infinity gives $\|V_l\|_2\le C l^a$ at dyadic $l$, hence $O(l^{a_1})$ for any $a<a_1<1/3$ at all lengths. The transposed direction satisfies (P1) of 04.

We record a maximal moment bound. For some $p_0>2$ and all $l$,
$$
 \left\|\max_{0\le j\le l}|V_j|\right\|_{p_0}\le C_3 \sqrt l .
 \tag{DP6}
$$
Indeed interpolate the $L^2$ bound (DP5) with the $L^4$ bound $O(l)$ to get, for $p_0$ close enough to two, a full-history predictor norm $O(l^{1/2-\eta})$ in $L^{p_0}$ for some $\eta>0$. For dyadic $l$ and dyadic $r\mid l$, let $B_{j,r}$ be the prediction of the length-$r$ block starting at vertical index $jr$ from all earlier gaps. The unit blocks minus their predictions are martingale differences. At each $r<l$ the terms $B_{2j,r}+B_{2j+1,r}-B_{j,2r}$ are martingale differences over consecutive pairs by conditioning at pair starts, with norm $O(r^{1/2-\eta})$. The sum of these lists and the last prediction $B_{0,l}$ is $V_l$. Apply [(FW3)](../../results/information/finite.md) in each list and sum $C\sqrt l\sum_{r\text{ dyadic}}r^{-\eta}$ to bound $\|V_l\|_{p_0}$. Any prefix is a sum of at most one aligned block per dyadic scale. The norm of the maximum block at scale $r$ is at most $C(l/r)^{1/p_0}\sqrt r$. The geometric sum is $O(\sqrt l)$ since $p_0>2$. Round a general $l$ up to the next power of two.

### Step 3. Enlarging the finite horizontal observation

For every $q$ with $1<q<1/(2a)$, interpreting the endpoint as infinity for $a=0$, we claim that for each fixed $K_0<\infty$ the bound
$$
 D_l(m)\le C_q l^{u_q},\qquad 1\le m\le K_0 l^q,\quad l\ge1
 \tag{DP7}
$$
holds with some $u_q<1/2$. The point is to allow translation of the upper observing row while keeping a finite number of columns.

Take $a_0$ with $a<a_0<1/(2q)$, and choose $\theta>0$ with $(q+\theta)a_0<1/2$. Take a dyadic $R$ of order $l^q$ so large that $m+b l\le (C-b)R/2$, and let $M=2\vee\lceil l^\theta\rceil$. For $d=jR$, $1\le j<M$, we have
$$
 V_l-V_l(d)=V_d-V_d(l)\,.
$$
For $s_0=0$ or $l$, decompose $V_d(s_0)$ into dyadic blocks of lengths $r\ge R$ in increasing order of the nonzero binary digits. Each block begins at $s=s_0+s'$ with $0\le s'\le r-R$. Then
$$
 \lceil C r\rceil-m-b s\ge (C-b)r/2.
$$
Apply (DP4) to this block at scale $r$, then (DP1) by translation. Its projection onto $H^0_{<m}$ has norm at most $C_4 r^{a_0}$. Summing the distinct geometric scales proves
$$
 \left\|\mathbb E[V_l-M^{-1}\textstyle\sum_{j<M}V_l(jR)\mid H^0_{<m}]\right\|_2
 \le C_5(MR)^{a_0}.
$$
For large $l$, $R\ge l$. The separated blocks in the average have pairwise covariance bounded by $C_6\sqrt l\, l^u$ by (DP5), stationarity and (DP6), since the earlier block is measurable in the entire vertical past preceding the later one. Thus
$$
 D_l(m)\le C_7\big((MR)^{a_0}+\sqrt{l/M}+l^{1/4+u/2}\big)
$$
by contraction of the average. The three exponents are strictly below $1/2$, proving (DP7).

### Step 4. Returning to the horizontal predictor

Set $k=\lfloor\lambda n\rfloor$. We show with some $w<1/2$ that
$$
 \left\|\mathbb E[A_n\mid U]+V_k\right\|_2\le C_8 n^w,
 \qquad U=(J_i:i\ge0).
 \tag{DP8}
$$
In fact the same estimate holds with the left side replaced by $\|\mathbb E[A_n+V_k\mid\mathcal H]\|_2$ for any subfield $\mathcal H$ of the northeast quadrant of weights.

For clarity, use the comparison of [the corner note, (PC3)–(PC5)](../../results/corner.md). For $j\ge0$ let $G(j)$ be the maximum from $(-n,0)$ to $(-1,j)$ counting both endpoints, and write $R(j)=G(j)-\mu_1 n-\mu_2j$. Fix $0<\delta<\min(1,\lambda/4)$ and set $F=\max_{|j-k|\le\delta n}R(j)$ and $G_*=\max_{|j-k|\le\delta n}(R(j)-(V_j-V_k))$. By recovery and first entrance into column zero, $A_n+V_k=G_*$ except with probability $O_D(n^{-D})$ for every $D$ by (DC12). The $L^4$ norms of the variables here are $O(n)$ from 01, the bounded path weights, and nonnegative increments. The ordinary maximum $F$ uses only the independent west strip. Thus for any such $\mathcal H$,
$$
 \|\mathbb E[A_n+V_k\mid\mathcal H]\|_2\le 1+\|G_*-F\|_2
$$
for all sufficiently large $n$, by centering the difference with $F$.

Set $L=\lceil n^{4/5}\rceil$, $M_s=\max_{|j-k|\le s,\ j\ge0}|V_j-V_k|$. On the truncation window outside $|j-k|\le L$ the ordinary reward is below $R(k)$ by at least $c n^{3/5}$ except with probability $O_D(n^{-D})$, by the quadratic tangent deficit (UR1), [01 (M3)](../../main/results/01-moments/proof.md) and a union bound, as in (PC4). The change from $n$ to $n-1$ in the shape costs a bounded amount by the interior Lipschitz bound. If in addition $M_{\lceil\delta n\rceil}<c n^{3/5}$, both maxima are reached inside $L$ and $|G_*-F|\le M_L$. Otherwise $|G_*-F|\le M_{\lceil\delta n\rceil}$. By (DP6) for the two translated intervals on either side, $\|M_s\|_{p_0}\le C\sqrt s$, so the additional exception has probability $O(n^{-p_0/10})$. Hölder gives
$$
 \|G_*-F\|_2\le C\big(n^{2/5}+n^{1/2-(p_0-2)/20}\big).
$$
This proves (DP8).

Choose now $3/2<q<1/(2a)$. Since $k\asymp n$, (DP7) at $l=k$ and (DP8) with $\mathcal H=\sigma(H^0_{<\lceil n^q\rceil})$ prove the finite horizontal reversed bound with exponent $\max(w,u_q)<1/2$. This meets (DP3) because $q>3/2$. The infinite-history consequence and subadditivity prove (DP2). It implies the horizontal functional limit with a nonnegative variance coefficient by [the implication note](../../results/implication.md). By (DP8),
$$
 \|A_n\|_2\ge\|\mathbb E[A_n\mid U]\|_2\ge\|V_k\|_2-C_8 n^w.
$$
The positive vertical variance limit of Step 2 and $k/n\to\lambda>0$ give $\sigma_h\ge \sqrt\lambda\,\sigma_v>0$. Conversely (DP2) gives (DP6) for reversed horizontal sums by the very same martingale calculation. A forward horizontal prefix is the difference of two reversed prefixes on the same finite block, so its maximum has that bound too. Apply the proof of (DP8) with the axes interchanged to the vertical sum from $(0,-l)$ to zero and the horizontal outgoing prefix of length $\lfloor\rho l\rfloor$. It gives $\sigma_v\ge\sqrt\rho\,\sigma_h$, proving equality.

Finally suppose the finite hypothesis holds at every integer with any $C>0$. Fix $C'>\rho$, $b>\rho$, and take a fixed integer $D$ so large that $C(D-1)>C'+b+2$. Write $V_l=V_{Dl}-V_{(D-1)l}(l)$. In the projection onto $H^0_{<\lceil C'l\rceil}$ use the hypothesis directly for the first term, and use (DP4) for the second with $s=l$, $N=\lceil C(D-1)l\rceil$. This gives the hypothesis with $C'$ at dyadic lengths and proves the last assertion. $\square$

The perpendicular predictor hypothesis (DP1) remains unproved.
