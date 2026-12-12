# Smoothing the terminal profile by changing the uniforms

Use i.i.d. uniform $[0,1]$ vertex weights on $\mathbb Z^2$, the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$, and the Busemann cocycle $B$ in direction $(t_*,1-t_*)$ at the scope of [01](../../main/results/01-moments/proof.md). Write $I_j=B(je_1,(j+1)e_1)$, $\mu=\mathbb E I_0$, $\rho=t_* /(1-t_*)$, $\mathcal R_T=\sigma(\omega_{(x,y)}:y\geq T)$ and
$$
 v(l)=\mathbb E\left(\sum_{j=0}^{l-1}(I_j-\mu)\right)^2.
$$
Write $\mathsf I$ for mutual information in nats, $\mathrm H$ for discrete entropy and $h$ for differential entropy. All estimates here are author proofs conditional on the indicated assumptions. No coalescence input is needed in this note.

**Theorem 1.** Suppose $v(l)\leq C_0 l$ for all $l\geq1$. For every consecutive horizontal block $Y$ of $n$ increments and either adjacent infinite ray $H$, we have
$$
 \mathsf I(Y;\mathcal R_T\mid H)\leq C n T^{-1/2}\log^4(2T). \tag{ES1}
$$
There is a localized version. Put the bottom indices of $Y$ at $0,\ldots,n-1$. Take a finite deterministic region between rows $0,T$ with at most $M$ vertices below row $T$ and with a terminal interval of $N$ vertices on row $T$. Suppose an event $E$ of probability at least $1/2$ implies that the recovering paths from all starts $(i,0)$ for $0\leq i\leq n$ stay in this region up to and including their first entrance to row $T$. With $\mathsf I_*$ denoting information under $\mathbb P(\cdot\mid E)$,
$$
 \mathsf I_*(Y;\mathcal R_T)\leq
 C\left[(1+N/\sqrt T)\log^4(2T)+M T^{-3/2}+n T^{-1/2}\right]. \tag{ES2}
$$

**Theorem 2.** Under $v(l)\leq C_0 l$ use [the maximal displacement estimate (FM1)](../influence/maximal.md), with the author inputs of (AD4)–(AD5). Take $Z_i=I_{i-1}$ or $Z_i=I_{-i}$ throughout. Put
$$
 U_n=\sum_{i=1}^n(Z_i-\mu),\qquad
 \mathcal P_m=\sigma(Z_i:1-m\leq i\leq0),\quad \mathcal P=\sigma(Z_i:i\leq0).
$$
Let $\Delta_{n,m}$ be the total variation distance between the conditional laws of $(Z_1,\ldots,Z_n)$ given $\mathcal P$ and given $\mathcal P_m$, in the supremum-over-events convention. For each $1<d<3/2$ there are $C,\eta>0$ such that
$$
 \mathbb E\Delta_{n,m}^2\leq C\left[n m^{-d/2}\log^4(2m)+m^{-\eta}\right],
 \qquad 1\leq n\leq m. \tag{ES3}
$$

**Corollary 3.** Suppose in a single orientation, at every dyadic $n$,
$$
 \|\mathbb E[U_n\mid\mathcal P_{\lceil n^p\rceil}]\|_2\leq K n^a,
 \qquad 0\leq a<1/2,\quad p\geq1,\quad p>8a/3. \tag{ES4}
$$
Then $\|\mathbb E[U_n\mid\mathcal P]\|_2\leq C n^{a'}$ at dyadic lengths for some $a'<1/2$. This implies projective summability. In particular the adjacent observation bound with $p=1$ suffices for every $a<3/8$. For $a<1/3$ the positive Brownian functional limit follows using (P2), and for $a=1/3$ it follows with the endpoint result (CP1). This corollary does not assume a variance bound in addition to (ES4).

## Proof of Theorem 1

**Step 1. Describing a profile to bounded absolute error.** Let $F_i$ be the terminal cocycle heights $B((i,T),(a,T))$ on an interval of $N$ integers whose leftmost index is $a$. Set $f_i=F_i+\mu(i-a)$, so $f_a=0$ and the squared norm of each difference over distance $l$ is $v(l)$. Put $R=T^{1/4}$. There is a countable code $G$, measurable in these heights, determining values $\widehat F_i$ on the interval with
$$
 \sup_i|F_i-\widehat F_i|\leq 2R,\qquad
 \mathrm H(G)\leq C(1+N/\sqrt T)\log^4(2T). \tag{ES5}
$$

Here are details. For a consecutive interval $J$ with leftmost index $b$ and cardinality $l$,
$$
 \mathbb E\max_{i\in J}|f_i-f_b|^2\leq C l\log^2(2l).
$$
Round $l$ up to a power of two for this estimate, extending the stationary profile as needed. Each prefix uses at most one aligned dyadic subinterval at each length. At one length the squared second norm of the largest absolute increment among those subintervals is at most the sum of their variances, at most $2C_0 l$. Add the norms over lengths and square.

Split the terminal interval into consecutive blocks of $L=2^{\lfloor\log_2\sqrt T\rfloor}$ sites, with a possibly shorter final block. Pad the latter by keeping the last $f$ value fixed up to length $L$. The same maximal estimate holds for these padded intervals. Within each block recursively bisect whenever $\max_{i\in J}|f_i-f_b|>R$, always stopping at a singleton. At length $l$ the expected count of bisections per block is at most
$$
 (L/l) C l\log^2(2l)/R^2\leq C\log^2(2L).
$$
Thus the number $D$ of terminal pieces in one block has $\mathbb E D\leq C\log^3(2L)$. Encode the floors of $f$ at the block starts using their successive signed differences. The expected absolute value of each such difference is at most $1+C\sqrt L$, so its entropy is at most $C\log(2L)$ by comparison to a geometric variable for the magnitude plus one sign bit.

For each block let $b_0$ be its start and $V=\max_{i}|\lfloor f_i\rfloor-\lfloor f_{b_0}\rfloor|$ within it. Then $\mathbb E V\leq C(1+\sqrt L\log(2L))$. Encode $D,V$, the $D$ starting positions of pieces and the $D$ integer offsets of the floors at their starts from the block's initial floor. Given $D,V$ this needs at most $D\log(L(2V+1))$ nats in entropy. Its expectation is at most $C\log^4(2L)$ since $D\leq L$ and
$$
 \mathbb E[D\log(2V+1)]\leq \mathbb E D\log(1+2L\mathbb E V/\mathbb E D).
$$
The entropies of $D,V$ themselves are at most $C\log(2L)$. Use the recovered floor at the start of each piece throughout that piece as the approximation of $f$, then subtract the deterministic linear term. This gives (ES5), including $L=1$ after increasing constants.

**Step 2. Transport through a finite region.** Use the region of (ES2). Keep only vertices below the terminal row from which there is a directed path in the region to that row, with no earlier visit to the terminal row. On the terminal interval use heights $H_i=F_i$ and $H'_i=\widehat F_i$. Below the terminal row compute two arrays in decreasing order of level $x+y$. For a vertex $z$ let $m_z,m'_z$ be the maxima of the respective heights at allowed successors. Use $W_z=\omega_z$, $\psi(w)=w(1-w)$ and
$$
 \begin{aligned}
 c_z&=\max(-s,\min(s,m'_z-m_z)),\qquad s=C_1 R/T,\\
 W'_z&=W_z-c_z\psi(W_z),\qquad H_z=m_z+W_z,\qquad H'_z=m'_z+W'_z .
 \end{aligned} \tag{ES6}
$$
We work for $T$ large enough that $s\leq1/2$, with fixed $C_1$ chosen below. Here $m_z,m'_z$ do not involve the weight at $z$. Conditional on the terminal data, this is an invertible triangular transformation of the independent uniforms, since $w\mapsto w-c_z\psi(w)$ fixes 0 and 1 and has derivative in $[1/2,3/2]$. If $\lambda$ is product uniform law on the retained sites below the top row, then
$$
 \mathbb E D(\mathcal L(W'\mid\mathcal R_T)\Vert\lambda)
 =\sum_z\mathbb E[-\log(1-c_z(1-2W_z))]\leq C M s^2. \tag{ES7}
$$
Indeed integrate in successive coordinates, using that the previous transformed coordinates and $\mathcal R_T$ determine their original predecessors in the calculation. The linear term vanishes by independence and uniformity of $W_z$ and the remaining term is at most $C s^2$. The relative entropy chain rule and the fact that $G$ is a function of $\mathcal R_T$ give
$$
 \mathsf I(G,W';\mathcal R_T)
 \leq \mathrm H(G)+\mathbb E D(\mathcal L(W'\mid\mathcal R_T)\Vert\lambda).
 \tag{ES8}
$$
In particular the controlled heights $H'$ are computed from data of this information cost alone, by applying the ordinary recursion with $W'$ and $\widehat F$.

**Step 3. Uniform contraction along possible paths.** Put $D_z=|H'_z-H_z|$. A local error at most $u$ at all allowed successors gives error at most $f_w(u)=u-\min(u,s)\psi(w)$ at $z$ with $w=W_z$, by (ES6) and monotonicity of this nonnegative function on $u\geq0$. Thus $D_z\leq2R$ throughout. From each bottom start choose a successor of maximal error repeatedly until the terminal row. The error is bounded by the composition of the $f_w$ along this path applied to $2R$, starting at the top and working back.

There are $a,c>0$ such that the probability of any directed path of length $l\geq T$ from one fixed site with $\sum_{j<l}\psi(W_{z_j})<a l$ is at most $C e^{-cT}$. To see this, take $u>0$ large enough that $\mathbb E e^{-u\psi(W)}<1/8$ and $a>0$ small enough that $e^{ua}\leq2$. For each $l$ the $2^l$ possible paths have individual probabilities at most $4^{-l}$ by independence along each path. Sum over $l$. This includes every allowed path to the terminal row.

Take $C_1\geq4/a$. In the composition along a path, steps whose input is at least $s$ consume $s\psi(w)$ of the error bound, so the sum of $\psi$ on these steps is at most $2R/s\leq aT/2$. At the other steps the bound is multiplied by $1-\psi(w)\leq e^{-\psi(w)}$. Consequently for each bottom start,
$$
 \mathbb P\{D_z>2R e^{-aT/2}\}\leq C e^{-cT}. \tag{ES9}
$$
All probability estimates here are under the original product law. No independence after choosing the error-maximizing path is needed.

**Step 4. Passing from height accuracy to information.** Let $S_i=\sum_{j=0}^{i-1}I_j$ for $1\leq i\leq n$. On $E$, domination and recovery imply $S_i=H_{(0,0)}-H_{(i,0)}$. Indeed each true height relative to the terminal reference is attained by a path in the region. Set $S'_i=H'_{(0,0)}-H'_{(i,0)}$ everywhere. With $\Theta_i$ independent uniform on $[0,1]$, independent of the field, let
$$
 Q_i=\lfloor S_i/\delta+\Theta_i\rfloor,\qquad
 Q'_i=\lfloor S'_i/\delta+\Theta_i\rfloor,\qquad \delta=T^{-1}.
$$
Use $\Theta=(\Theta_i)$ and retain the event $E$ on the original field only. Given any two real values, the chance that this shared random shift puts them in different cells is at most the absolute difference divided by $\delta$. From (ES9) at two starts and $\mathbb P(E)\geq1/2$, we get
$$
 P_*(Q_i\ne Q'_i)\leq C e^{-c'T},\qquad
 |Q_i-Q'_i|\leq 1+4R/\delta\quad P_*\text{-almost surely}.
$$
Here and below constants may be enlarged and $c'$ decreased. By encoding the indicator and then the nonzero difference at each coordinate,
$$
 \mathrm H_*(Q\mid Q',\Theta)\leq C n e^{-c''T}. \tag{ES10}
$$

We include the rounding estimate for the true profile. Under the original law let $\mathcal D$ be all weights except $W_{(j,0)}$ for $0\leq j<n$. The map to $Y$ is a composition of successive translations in decreasing order of $j$. Indeed with $J_i=B((i,0),(i,1))$, $A_i=B((i,1),(i+1,1))$ it satisfies
$$
 I_i=W_{(i,0)}+(A_i-J_{i+1})^+,
 \qquad J_i=J_n+\sum_{j=i}^{n-1}(I_j-A_j),
 \qquad W_{(i,0)}=\min(I_i,J_i).
$$
So $h(Y\mid\mathcal D)=0$ and any cell with fixed $Q,\Theta$ has volume $\delta^n$ in $Y$ coordinates. At fixed $\mathcal D$ the $I_i$ and the $J_i$ vary by at most $2\delta$ within that cell. Cells meeting the conditional support are contained in the image of $[-2\delta,1+2\delta]^n$. Thus $\mathrm H(Q\mid\mathcal D,\Theta)\leq n\log((1+4\delta)/\delta)$ and $h(Y\mid Q,\Theta)\leq n\log\delta$. The chain rule, as in [the elementary rounding argument (EN2)](../../results/information/proof.md), yields
$$
 \mathsf I(Y;\mathcal R_T\mid Q,\Theta)
 \leq\mathsf I(Y;\mathcal D\mid Q,\Theta)\leq n\log(1+4\delta).
$$

For any conditional information under $P_*$ we have
$$
 \mathsf I_*(X;A\mid D)\leq2(\mathsf I(X;A\mid D)+\log 2)
$$
by adjoining the indicator of $E$ and using the chain rule. Since $\Theta$ remains independent of the original variables under $P_*$, the last bounds give
$$
 \begin{aligned}
 \mathsf I_*(Y;\mathcal R_T)
 &\leq \mathsf I_*(Q';\mathcal R_T\mid\Theta)+\mathrm H_*(Q\mid Q',\Theta)
       +\mathsf I_*(Y;\mathcal R_T\mid Q,\Theta)\\
 &\leq 2\mathsf I(G,W';\mathcal R_T)+C+C n e^{-c''T}+2n\log(1+4\delta).
 \end{aligned}
$$
Use (ES5), (ES7) and (ES8) to conclude (ES2). For bounded $T$ use the same general conditional information inequality and $\mathsf I(Y;\mathcal R_T)\leq n h(I_0)$ by the density bound above.

**Step 5. Entropy rate and both orientations.** For fixed $T$ and $n$ tending to infinity apply (ES2) with columns $0,\ldots,2n$ throughout the slab. Let $K_n$ be the first entrance column at row $T$ from $(n,0)$. Set $E=\{K_n\leq2n\}$. Planarity gives the required containment for all starts. Write $p=\mathbb P(E^c)$, which tends to zero since $K_n-n$ has the fixed law of a finite displacement, by [01, (M1)](../../main/results/01-moments/proof.md). For the bad event of probability $p>0$,
$$
 p\,\mathsf I(Y;\mathcal R_T\mid E^c)\leq C n p\log(e/p).
$$
Indeed $h(Y\mid E^c)\leq(n/2)\log(C/p)$ by second moments and the normal entropy bound. Given $\mathcal R_T$, the law of $Y$ has density at most one by Step 4. With $q=\mathbb P(E^c\mid\mathcal R_T)$, further conditioning on the bad event gives density at most $1/q$ there. Hence $p h(Y\mid\mathcal R_T,E^c)\geq\mathbb E[q\log q]\geq p\log p$. The term is zero if $p=0$. Adjoin the indicator of $E$, divide (ES2) by $n$ and let $n\to\infty$. We get
$$
 \limsup_{n\to\infty} n^{-1}\mathsf I(Y;\mathcal R_T)
 \leq C T^{-1/2}\log^4(2T).
$$
For each orientation the finite conditional entropies of a site given its preceding $j$ sites, with or without $\mathcal R_T$, decrease in $j$. Their averages over $j=0,\ldots,n-1$ are normalized block entropies by stationarity and the chain rule, and are nonnegative by the density estimate above. The decreasing sequences thus have finite nonnegative limits. By continuity of mutual information for increasing conditioning lists these limits are the corresponding conditional entropies given the infinite adjacent ray. Consequently the normalized information has a limit equal to the conditional one-site information in either orientation. Applying the chain rule to $Y$ with its adjacent ray given proves (ES1). $\square$

## Proof of Theorem 2

We use Steps 2–5 of [the conditioned total variation argument](conditioned.md), replacing its input (EV4). We give the details of the replacement and the resulting sums. By [the maximal displacement estimate (FM1)](../influence/maximal.md), for $T=\lfloor r^d\rfloor$ the probability that the path from a fixed start $(x_0,0)$ has a vertex $(x,y)$ with $0\leq y<T$ and $|x-x_0-\rho y|\geq r/2$ is at most $C r^{-\zeta}$, for any fixed $0<\zeta<1-2d/3$.

Take $m$ dyadic and large. Set $\alpha=d/2$, $\delta=(1-\alpha)/2$ and $r_0=2^{\lceil\delta\log_2 m\rceil}$. Start with $H=\mathcal P$ and the block of length $m$ following it. Recursively split into a nearest half $D$ and a farthest half $A$, of length $k$ each, continuing on $D$ alone until the remaining block has length $r_0$. For each split use the chain rule to bound
$$
 \mathsf I_*(A,D;H)\leq
 \mathsf I_*(D;H)+\mathsf I_*(A;H)+\mathsf I_*(D;A\mid H).
$$
Here $P_*$ will be conditioning on a simultaneous event. In the last term reveal $D$ from nearest to farthest in groups of lengths $r=k/2,k/4,\ldots,r_0$, with a final group of length $r_0$ left, or just the final group for $k=r_0$. Whenever $G$ is a nonfinal group of length $r$, its already observed adjacent ray $H'$ together with $G$ is separated from $A$ by $r$ unobserved sites.

Use the following conditions on the event $E$.

1. For each separation $A,H$ of gap $k$ and $A,(G,H')$ of gap $r$, put $l$ equal to the gap and $T=\lfloor l^d\rfloor$. For the two nearest path starts require the displacement bound above with $l$ in place of $r$. This separates the two rays below row $T$ by the line of slope $\rho$ through the midpoint of the gap at row zero, as in Step 3 of the conditioned total variation argument.
2. For each block $A$ of length $k$ used in the term $\mathsf I_*(A;H)$, require the same bound for both of its endpoint starts up to $T=\lfloor k^d\rfloor$. If the indices of $A$ in physical coordinates are $a,\ldots,a+k-1$, the two starts have columns $a,a+k$. By order, all needed paths for $A$ lie within $a+\rho y-k-2\leq x\leq a+\rho y+2k+2$ up to and including first entrance into row $T$. The extra two units cover the final vertical step since $\rho\leq1$ by the smallest-maximizer choice and symmetry of the shape. This region has at most $C k T$ vertices below the top and $C k$ terminal vertices.

There are at most $C\log^2(2m)$ requirements, each failing with probability at most $C r_0^{-\zeta}$. Thus $\mathbb P(E^c)\leq C m^{-\eta}$ for some $\eta>0$. Take $P_*=\mathbb P(\cdot\mid E)$, assuming $m$ large enough that $\mathbb P(E)\geq1/2$. Each separated pair has information at most $\log 2$ given its own $\mathcal R_T$ under $P_*$ by (EV7). Indeed each side on $E$ is a function of its own disjoint slab piece and the terminal row. The conditional information between the two slab pieces given the upper rows under $P_*$ is at most $D(P_*\Vert\mathbb P)=\log(1/\mathbb P(E))$ by product structure and the relative entropy chain rule.

For $A,H$ use (ES2) on the specified region. Adjoining $\mathcal R_T$ gives
$$
 \mathsf I_*(A;H)\leq \mathsf I_*(A;\mathcal R_T)+\log 2
 \leq C k^{1-\alpha}\log^4(2k).
$$
For each nonfinal group, use (ES1) transferred to $P_*$ by adjoining $\mathbf 1_E$ as in Step 4 of Theorem 1. We have
$$
 \mathsf I_*(G;A\mid H')\leq
 \mathsf I_*(G;\mathcal R_T\mid H')+\mathsf I_*(G,H';A\mid\mathcal R_T)
 \leq C r^{1-\alpha}\log^4(2r).
$$
The final group and last unsplit block cost $C r_0\log(2m)$ each by (EV5)–(EV6) of the conditioned argument. The needed estimate (EV6) uses only the elementary one-row inversion and 01. In particular it needs no coalescence bound. Summing the nested geometric series and the final costs gives
$$
 \mathsf I_*((Z_1,\ldots,Z_m);\mathcal P)\leq C m^{1-\alpha}\log^4(2m).
$$

Apply Step 5 of the conditioned argument. Namely, among disjoint successive $n$-blocks in the length-$m$ sample, the sum of the conditional informations about the earlier past beyond each nearest $m$ observations is bounded by the last display. This is the chain rule since the nearest observations include all preceding entries of the sample. For each block the original expected squared conditional total variation is at most three times its version under $P_*$ plus $13\mathbb P(E^c)$, by that Step 5. The version under $P_*$ is at most half its conditional information. The original expectations are identical by stationarity, so averaging over $\lfloor m/n\rfloor\geq m/(2n)$ blocks gives (ES3). Use the largest dyadic integer $m'\leq m$ for the sample length if $m$ is not dyadic, retaining $m$ preceding observations. The case $n>m'$ and the bounded values of $m$ use the trivial bound of one. $\square$

## Proof of Corollary 3

By [the dyadic shifts lemma](windows.md), (ES4) gives $v(l)\leq C l$ for every $l$ and a dyadic power bound with exponent $a_q<1/2$ when the history is enlarged to $\lceil n^q\rceil$ for any $p\leq q<p/(2a)$, taking the upper endpoint infinite at zero. Since $p>8a/3$, choose such a $q>4/3$ and then $1<d<3/2$ with $qd/2>1$. Theorem 2 gives $\mathbb E\Delta_{n,\lceil n^q\rceil}^2\leq C n^{-\epsilon}$ for some $\epsilon>0$.

Steps 2–3 of the proof of Corollary 2 in [the conditioned argument](conditioned.md) now apply, with no coalescence input. In detail, any $2<t<4(1-a_q)$ gives $\|U_n\|_t\leq C\sqrt n\log^\lambda(2n)$ at dyadic lengths, where $\lambda=\log(\sqrt{t-1})/\log q$, by the finite-history martingale recursion of that proof. Clipping at level $\|U_n\|_t L^{-1/t}$ with $L=\mathbb E\Delta_{n,\lceil n^q\rceil}^2>0$ costs $4\|U_n\|_t L^{1/2-1/t}$ for the difference of conditional means in second norm. If $L=0$ the means agree. Thus the full predictor has a power strictly below $1/2$ at dyadic lengths. [The implication note](../../results/implication.md) gives full summability and the limit with nonnegative variance. If that variance were zero, the adjacent variance comparison (J2) with the original finite predictor in (ES4) would give $\sqrt{v(n)}\leq C n^a$ by backward summation at dyadic lengths. Binary decomposition extends this to every length for $a>0$ and gives $O(\log(2n))$ at zero. This contradicts [04, (P2)](../../main/results/04-spread/proof.md) for $a<1/3$, and [the endpoint result (CP1)](../../results/endpoint/proof.md) at $a=1/3$. $\square$

The missing input is still a finite predictor bound (ES4). No upper bound on the predictor follows here from linear variance alone.
