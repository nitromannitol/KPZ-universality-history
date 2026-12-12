# Excluding a global variance upper bound of order two thirds

Take independent uniform $[0,1]$ weights on $\mathbb Z^2$. Use last-passage values $L(x,y)$ omitting the final vertex. Let $g$ be their shape and $f(t)=g(t,1-t)$. Fix $0<t<1$ at which $f$ is differentiable and $\kappa>0$ such that
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)\,.
\tag{CR1}
$$
Let $\rho=t/(1-t)$, $\mu=\nabla g(t,1-t)$, and let $B(x,y)$ be the limit of $L(x,z)-L(y,z)$ in direction $(t,1-t)$. For integers $i$ write $S_i=B(0,ie_1)-\mu_1 i$, $v(i)=\mathbb E S_i^2$. Let $P$ denote the product law, $E$ its expectation, and $\theta_x$ translation of the origin to $x$.

**Theorem 1.** Proved at author level, pending checks. For every $t,\kappa$ as in (CR1),
$$
 \limsup_{n\to\infty} v(n)/n^{2/3}=\infty\,.
\tag{CR2}
$$
In particular this holds for the smallest maximizer $t_*$ of $f(t)+(t-1/2)^2$ with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability.

The law, direction and moments are those of [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md). The point-to-point limit along every sequence in the fixed exposed direction comes from [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 3.1(i)](../../sources/1510.00859v2.pdf). We use [02, (V9) and (V10)](../../results/02-variance/proof.md) for one-site differentiation and [the endpoint argument, (EN3), (EN8), (EN13) and Step 8](endpoint.md) for maxima and exits under a hypothetical variance upper bound. All new results here have author status.

Assume the variance upper bound holds. The variance then controls how strongly the environment seen from a geodesic can differ from the product law on each side of a horizontal row. A limiting law, invariant under following the geodesic, has both half-plane marginals absolutely continuous. Seen from its first entrance at column zero, the sum of the incoming and outgoing heights is maximal at zero. Horizontal ergodicity forces this maximum to have gaps $o(n^{1/3})$ in probability at displacement $n$.

To contradict this, we make some terminal sites worse than two competitors by order $n^{1/3}$, for paths from every possible start on a lower row. We lower the weights in a tube above the site. The change of measure costs a constant because the tube has width proportional to $n$ and length proportional to $n^{5/3}$. The sum of the two heights must then have a gap at that site, whatever the incoming profile. Far above the initial row such events retain their product-law probabilities under the limiting law. Invariance under following the geodesic now contradicts the small gaps.

## Proof of Theorem 1

**Step 1. Consequences of the contrary assumption, proved under that assumption.** Suppose that $v(n)\leq C_0 n^{2/3}$ for all positive integers $n$ with $C_0<\infty$. Constants $c,C>0$ can depend on $t,\kappa,C_0$, and each subsequent fixed parameter dependence will be indicated. Take the recovering path from zero, with vertical preference at ties, and let $K_m$ be its first column on row $m$, including $K_0=0$. Write $P^x$ for the path from $(x,0)$ and $K_m^x$ for its absolute first column at height $m$. For $m\geq1$ and $k\geq0$ put
$$
\begin{aligned}
 G_m(x,x+k)&=L((x,0),(x+k,m-1))+\omega_{(x+k,m-1)},\\
 R_m(k)&=G_m(0,k)-\mu_1 k-\mu_2 m,\qquad k_0=\lfloor\rho m\rfloor,\\
 F_m(k)&=B((k_0,m),(k,m))-\mu_1(k-k_0),\\
 H_m&=\max_{k\geq0}(R_m(k)-F_m(k)),\qquad U_m=\max_{k\geq0}R_m(k)\,.
\end{aligned}
$$
The first maximum is attained at $K_m$ and equals $B(0,(k_0,m))-\mu_1 k_0-\mu_2m$. In particular its mean is zero. The [endpoint argument, (EN3), (EN5), (EN8) and Step 8](endpoint.md) gives
$$
\begin{aligned}
 E|K_m-\rho m|&\leq C m^{3/5},\\
 E|H_m|+E|U_m|+E|R_m(K_m)|&\leq C m^{1/5},\\
 \left\|\max_{|i|\leq l}(-S_i)\right\|_{4/3}&\leq C l^{1/3}\quad(l\geq1)\,.
\end{aligned}
\tag{CR3}
$$
Also for sufficiently small positive $\lambda$, the two tilted maxima $A_\pm=\sup_{k\geq0}\{R_m(k)\pm\lambda(k-\rho m)\}$ satisfy
$$
 E|A_+|+E|A_-|\leq C(m\lambda^2+m^{1/5})\,.
\tag{CR4}
$$
This is the estimate in [the proof of (EN8)](endpoint.md), before the choice of $\lambda$. Constants can cover all $m\geq1$.

**Step 2. Two absolutely continuous marginals, proved under the same assumption.** On the compact product space of weights define
$$
 Q_T(A)=\frac1{T+1}\sum_{j=T}^{2T} P\{\theta_{(K_j,j)}\omega\in A\}\qquad(T\geq1)\,.
$$
Let $\mathcal P$ be the sigma field of rows below zero, $\mathcal F$ that of rows at or above zero, and $\mathcal F_1$ that of rows at or above one. We prove for $\mathcal A=\mathcal P$ and $\mathcal A=\mathcal F$ that
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
 \sup_{A\in\mathcal A,\ P(A)\leq\delta}Q_T(A)=0\,.
\tag{CR5}
$$

First take $A\in\mathcal P$ or $A\in\mathcal F_1$. Put $N=\lceil T^{3/5}\rceil$, take fixed $b\geq1$, $D>b+1$, and set $d=\lceil DN\rceil$. Define
$$
 \mathcal W=\{(i,j)\in\mathbb Z^2:T\leq j\leq2T,\ |i-\rho j|\leq bN\},
 \qquad X=\sum_{z\in\mathcal W}(2\omega_z-1)\mathbf1_A(\theta_z\omega)\,.
$$
These summands are centered and pairwise orthogonal. For different rows use the centered weight on the later row if $A\in\mathcal P$ and on the earlier row if $A\in\mathcal F_1$. On the same row both indicators omit that row. Hence $E X^2=|\mathcal W|P(A)/3$. For $\phi(u)=u(1-u)$, integration by parts as in [02, (V10)](../../results/02-variance/proof.md) gives
$$
 E[S_d X]=E\sum_{z\in\mathcal W}\phi(\omega_z)\mathbf1_A(\theta_z\omega)
     (\mathbf1_{\{z\in P^0\}}-\mathbf1_{\{z\in P^d\}})\,.
\tag{CR6}
$$
The indicator multiplying each score is independent of that weight when all other coordinates are held fixed. For large $T$ all sites in the window are in the nonnegative quadrant. By the variance assumption and Cauchy–Schwarz, $|E[S_d X]|\leq C T b^{1/2}D^{1/3}\sqrt{P(A)}$.

We bound all visits of $P^d$ to the window by clipping horizontal runs at the right edge. Put $x_j=K_j^d$, $a_j=\rho j+bN$, $u_j=(a_j-x_j)^+$. On row $j$ the path visits the integer interval $[x_j,x_{j+1}]$. The number of these sites at or to the left of $a_j$ is at most
$$
 \mathbf1_{\{x_j\leq a_j\}}+u_j-u_{j+1}+\rho\mathbf1_{\{x_{j+1}\leq a_{j+1}\}}\,.
$$
Indeed the length of the part of the interval below $a_j$ is $u_j-(a_j-x_{j+1})^+$, and increasing $a_j$ to $a_{j+1}$ raises the subtracted positive part by at most the last term. By (CR3) and $x_j\overset{\rm law}=d+K_j$, $Eu_T\leq C N$ and $P(x_j\leq a_j)\leq C/(D-b)$ up to row $2T+1$. Summing gives
$$
 E|P^d\cap\mathcal W|\leq C N+C T/(D-b)\,.
\tag{CR7}
$$

For arbitrary $\epsilon>0$ there exists $\eta>0$ such that
$$
 \limsup_{T\to\infty} Q_T\{\phi(\omega_0)<\eta\}<\epsilon\,.
$$
In fact the mean path length through first entrance on row $2T+1$ is at most $CT$ by (CR3), so for fixed large $C_1(\epsilon)$ the length exceeds $R=\lceil C_1 T\rceil$ with probability less than $\epsilon/4$. The probability some path of $R$ vertices from zero has at least $\epsilon T/4$ bad sites is at most $4^R P(\phi(\omega_0)<\eta)^{\epsilon T/4}$ by counting paths and subsets. This tends to zero for small enough $\eta$. Shorter paths can be extended.

The probability averaged over the tested rows that the first entrance of $P^0$ lies outside the window is at most $C/b$ by (CR3). Combining these facts with (CR6)–(CR7) gives, for all sufficiently large $T$,
$$
 Q_T(A)\leq\epsilon+C/b+
 C\eta^{-1}\{b^{1/2}D^{1/3}\sqrt{P(A)}+N/T+1/(D-b)\}\,.
$$
Choose successively $\eta$, $b$, $D$, then take $P(A)$ small to get (CR5) on $\mathcal P$ and $\mathcal F_1$.

For $A\in\mathcal F$, view an entrance from the preceding one. The average of $E(K_j-K_{j-1})$ over the tested rows is bounded by $C$ by telescoping and (CR3). For each integer $M\geq1$ this gives
$$
 Q_T(A)\leq C/M+1/(T+1)+\sum_{r=0}^{M}Q_T(\theta_{(r,1)}^{-1}A)\,.
$$
Here the sum covers horizontal displacements at most $M$, and the single extra term covers the first row index. Every event in the sum belongs to $\mathcal F_1$ and has product probability $P(A)$. This proves (CR5).

**Step 3. An invariant limit and its gaps, proved under the same assumption.** Take a weak subsequential limit $Q$ of the $Q_T$. By (CR5) each of its two marginals on $\mathcal P$ and $\mathcal F$ is absolutely continuous relative to its product law. Indeed cover each null set by open sets of arbitrarily small product probability in that half-plane and use weak convergence. Along this subsequence, bounded measurable functions of either half can be used in place of continuous functions of that half, including in products with bounded continuous functions of the whole field. To see this, approximate each bounded measurable function in product-law $L^1$ by continuous functions with the same sup norm bound. The expected absolute approximation errors under $Q$ and uniformly for the $Q_T$ along the tail of the subsequence tend to zero by absolute continuity and (CR5). This also gives joint weak convergence for finite lists of real measurable functions each defined on one of the two halves, by testing products of bounded continuous functions of their values.

Define $\Theta\omega=\theta_{(K_1,1)}\omega$. The integer $K_1$ is measurable on $\mathcal F$, and each $Q_T$ is absolutely continuous with respect to the full product law since there are countably many translations. Following a first entrance by one more gives $|Q_T(\Theta^{-1}A)-Q_T(A)|\leq1/(T+1)$ for every event. For a bounded continuous function of $\Theta\omega$, decompose by $K_1=r$ and use the preceding approximation on each fixed $r$. The tail is negligible by (CR5) since $K_1$ is finite almost surely. Thus $Q$ is invariant under $\Theta$. Also $\Theta^m\omega=\theta_{(K_m,m)}\omega$ almost surely under $Q$ by absolute continuity of its future marginal.

Let $\omega^-_{(i,j)}=\omega_{(-i,-1-j)}$ and let $B^-$ be the forward cocycle in $\omega^-$, with the same direction. At the row between the two halves define
$$
 \mathcal G(l)= B^-(0,-le_1)+B(0,le_1)\qquad(l\in\mathbb Z)\,.
$$
Each summand uses only its own half. We claim
$$
 Q\{\mathcal G(l)\geq0\text{ for all }l\in\mathbb Z\}=1\,.
\tag{CR8}
$$
In the original field take $j$ uniform on $[T,2T]\cap\mathbb Z$ independently. Write $i=K_j$ and view the environment from $(i,j)$. For a fixed $l$ with $i+l\geq0$, optimality gives
$$
 G_j(0,i)-G_j(0,i+l)+B((i,j),(i+l,j))\geq0\,.
$$
Reflecting the paths, the difference of the two $G$ values is the difference of passages from $0,-le_1$ to the same point $(i,j-1)$ in the reflected translated field. The omitted weight is then the same in the two passages. By (CR3) the target has direction tending in probability to $(t,1-t)$ and $P(i+l<0)\to0$. The difference of these finite passages differs in probability by $o(1)$ from $B^-(0,-le_1)$ in the translated field. Indeed, [GRS, Theorem 3.1(i)](../../sources/1510.00859v2.pdf) holds for every sequence in this one direction on a common full-probability event. Thus for each fixed positive tolerance, the product probability of a violation for some target of level at least $h$ and direction within $1/h$ tends to zero as $h\to\infty$. This event uses only the lower half after reflection. Use (CR5) first choosing $h$ large and then sending $T$ to infinity. Joint convergence of the two half-plane variables proves (CR8) by a countable intersection.

For every $c>0$,
$$
 Q\{\mathcal G(l)>c |l|^{1/3}\}\longrightarrow0\qquad(|l|\to\infty)\,.
\tag{CR9}
$$
To prove this, the law under $Q$ of $S_l/|l|^{1/3}$ has the same subsequential limits as under $P$ along each sequence where the latter law converges. For a bounded Lipschitz test $F$, the variable $F(S_l/|l|^{1/3})$ changes by $o(1)$ in product-law $L^1$ under each fixed horizontal shift by additivity and the unit first moment. Integrating against the density of the future marginal, truncate the density at a finite bound, then average its horizontal shifts over a fixed finite interval. The error of replacing a fixed bounded density by this average tends to zero as $|l|\to\infty$. As the interval increases, the averaged density tends in $L^1$ to its mean by horizontal ergodicity. Finally remove the truncation. This proves the assertion, and the same argument applies on the reflected lower half to $(B^-(0,-le_1)+l\mu_1)/|l|^{1/3}$.

The centered variables divided by $|l|^{1/3}$ are tight under $P$ by the variance assumption and thus under $Q$ by the absolute continuity of each marginal. Their two product-law distributions are negatives of one another by stationarity. Along any joint limit under $Q$, after further extraction for the product-law marginal if needed, the two limiting marginals therefore have opposite laws. Their sum is nonnegative by (CR8), so it is zero almost surely. Indeed two ordered real random variables with the same law agree almost surely. This proves (CR9).

**Step 4. A simultaneous lower tail in both directions, proved under the same assumption.** For any fixed $0<b<B_0<\infty$ and $A>0$ we prove that some $p_0=p_0(b,B_0,A)>0$ satisfies, for all sufficiently large integers $n$ and integers $z_-<0<z_+$ with $bn\leq |z_\pm|\leq B_0 n$,
$$
 P\{S_{z_-}\leq -A n^{1/3},\ S_{z_+}\leq -A n^{1/3}\}\geq p_0\,.
\tag{CR10}
$$
The constants may also depend on $t,\kappa,C_0$ as before. We work entirely under $P$ in this step.

For $0<\delta<1$ fixed small let $s=\lfloor\delta n^{5/3}\rfloor$, $w=bn/4$ and
$$
 \mathcal T=\{(i,j):0\leq j<s,\ |i-\rho j|\leq w\}\,.
$$
In the representations of the three heights $B((z,0),(0,s))$ for $z\in\{0,z_-,z_+\}$, a path to first entrance at $(i,s)$ has score equal to its slab weight plus $B((i,s),(0,s))$. We will decrease the weights in $\mathcal T$ by $\epsilon\phi(\omega_x)$, with $\epsilon=L_0 n^{1/3}/s$ for fixed $L_0$.

![A central tube and two competing starting points](tube.svg)

The central tube lies over the tested column. The two other starts are at distance at least $bn$ from it. The paths drawn indicate the regions used for counting visits.

First choose $\eta>0$ small enough that outside probability $o(1)$ every path starting at zero of at most $\lceil (3+\rho)s\rceil$ vertices has fewer than $s/8$ sites with $\phi(\omega_x)<\eta$. This follows from the same path and subset count as in Step 2. Take $C_2=C_2(B_0)$ large enough that $S_{z_\pm}\leq C_2 n^{1/3}$ for both signs outside probability $1/16$ by the variance bound. Choose $L_0$ so large that $L_0\eta/4>A+C_2$.

We claim that outside probability at most $1/8$ for large $n$, every path from zero with score within $L_0 n^{1/3}$ of the maximum has at least $s/2$ vertices in $\mathcal T$ with $\phi\geq\eta$. Call a row $1\leq m\leq s$ bad if for some $k\geq0$ with $|k-\rho m|>w$ one has
$$
 R_m(k)-F_m(k)\geq H_m-L_0 n^{1/3}\,.
$$
Every near-maximizing path as above must have its first entrance within distance $w$ of the characteristic at each row that is not bad. Indeed the total score loss is the sum of nonnegative cocycle excesses over the edges of the prefix to row $s$. Its loss up to first entrance at any earlier row is at most this sum, and maximizing the prefix to that fixed entrance can only reduce the loss.

To bound the probability a row is bad, take $\lambda=h n^{-2/3}$ with $h$ large and fixed, small enough in $\lambda$ for (CR4) once $n$ is large. By (CR3) and Markov's inequality on the annuli $2^j w<|k-\rho m|\leq 2^{j+1}w$ for $j\geq0$,
$$
 P\{\text{some }|k-\rho m|>w:\ -F_m(k)>(\lambda/2)|k-\rho m|\}
 \leq C (\lambda w^{2/3})^{-4/3}\,.
$$
Indeed the maximum on each annulus is bounded by the centered negative-sum maximum around $k_0$ to radius $2^{j+1}w+1$, and the resulting factors $2^{-8j/9}$ are summable. Outside this event a bad row requires $\max(A_+,A_-)-H_m+L_0 n^{1/3}\geq\lambda w/2$. By (CR3) and (CR4) this gives a probability bound for each bad row of
$$
 C(b)\{h^{-4/3}+\delta h+(1+L_0)/h\}\,.
$$
Choose $h$ sufficiently large and then $\delta$ sufficiently small that the last display is at most $1/256$. By Markov's inequality and the bound for row $s$ itself, except with probability at most $9/256$ the last row is not bad and at most $s/8$ rows are bad. Consequently the length to first entrance at row $s$ is at most $(1+\rho)s+w+1\leq (3+\rho)s$. The count of bad weights and the entrance bounds give the claim.

Next the two original maximizing paths from $z_\pm$ each visit at most $\eta s$ sites of the tube outside probability $1/8$ for large $n$, after further decreasing $\delta$. Here is the count including horizontal steps. For the positive start repeat (CR7) with $x_j=K_j^{z_+}$, $a_j=\rho j+w$, and rows $0\leq j<s$. Then $u_0=0$ and $P(x_j\leq a_j)\leq C(b) s^{3/5}/n$ by (CR3). For the negative start write $x_j=K_j^{z_-}$, $a_j=\rho j-w$, and $v_j(x)=\min((x-a_j)^+,2w)$. The number of visited sites in the tube on row $j$ is at most
$$
 v_j(x_{j+1})-v_j(x_j)+2\mathbf1_{\{x_{j+1}\geq a_j\}}
 \leq v_{j+1}(x_{j+1})-v_j(x_j)+(2+\rho)\mathbf1_{\{x_{j+1}\geq a_j\}}\,.
$$
The indicator has expectation at most $C(b) s^{3/5}/n$ by (CR3), since $bn-w-\rho\geq bn/2$ for large $n$. Summing, the expected number of visits of either path divided by $s$ is at most $C(b)(n/s+\delta^{3/5})$. This proves the required bound.

The intersection of all good events has probability at least $1/2$. There the modified height from zero decreases by at least $\epsilon\eta s/2$, since all paths within $L_0n^{1/3}$ of the original maximum have at least this loss and none of the other paths can gain. The modified height from either other start decreases by at most $\epsilon\eta s/4$ by keeping its original optimal path and using $\phi\leq1/4$. The boundary at row $s$ is unchanged. Subtracting the heights gives both inequalities of (CR10) in the modified field. These comparisons apply on a full-probability set for both fields by the absolute continuity below.

For large $n$ the increasing map $u\mapsto u-\epsilon\phi(u)$ fixes zero and one and has derivative at least $1/2$. The second moment of its image density for a uniform variable is
$$
 \int_0^1(1-\epsilon\phi'(u))^{-1}du\leq1+2\epsilon^2
$$
because $\int_0^1\phi'(u)du=0$ and $|\phi'|\leq1$. Thus the full density has second moment at most $\exp(2\epsilon^2|\mathcal T|)\leq\exp(C(b)L_0^2/\delta)$. Cauchy–Schwarz proves (CR10).

**Step 5. A site that loses for every start, proved under the same assumption.** Take $T=\lfloor n^{5/3}\rfloor$. By [the exit spread, (EN13)](endpoint.md) and (CR3) there exist a deterministic $r\in[T,2T]$ and nonnegative integers $b_-<b_+$ with
$$
 b_+-b_-\geq c n,\qquad P(K_r\leq b_-)\geq1/16,\qquad P(K_r\geq b_+)\geq1/16\,.
$$
The proof of (EN13) uses only the variance upper bound and $E K_m\leq C m$, so holds for each sufficiently large $T$. Set $k=\lfloor(b_-+b_+)/2\rfloor$. For the slab of rows $0,\ldots,r-1$ put $h(y)=B((y,r),(0,r))$. We show that with probability at least $p_1>0$ independent of $n$,
$$
 G_r(x,0)+h(0)\leq \sup_{y\geq x}\{G_r(x,y)+h(y)\}-n^{1/3}
 \qquad\text{for every integer }x\leq0\,.
\tag{CR11}
$$

From the start $-k$ each of the two ranges
$$
 [0,b_-]\cap[\rho r-C_3 n,\rho r+C_3 n],
 \qquad [b_+,\infty)\cap[\rho r-C_3 n,\rho r+C_3 n]
$$
has probability at least $1/32$ of containing a displacement $l$ with $G_r(-k,l-k)-\mu_1 l-\mu_2r\geq-C_3 n^{1/3}$. Indeed take $C_3$ large and apply (CR3) and Markov's inequality to the stationary exit at that start. The two existence events involve only the slab and are increasing, so both hold with probability at least $1/1024$ by Harris's inequality. Take the least witness in each range. By $E|U_r|\leq C r^{1/5}$, the further condition $G_r(-k,0)-\mu_1 k-\mu_2r\leq C_4 n^{1/3}$ leaves probability at least $1/2048$ for a sufficiently large fixed $C_4$.

The two resulting terminal sites $z_-,z_+$ have opposite signs and $bn\leq |z_\pm|\leq B_0 n$ for fixed $0<b<B_0$. This follows from the separation of the ranges and the choice of their midpoint. The upper rows are independent of this choice. Apply (CR10) at row $r$ with $A=C_3+C_4+1$. Since $h(z)=-B((0,r),(z,r))$, each rival exceeds the score to zero from $-k$ by at least $n^{1/3}$ with simultaneous probability at least $p_0/2048$. For $x\leq-k$ the left rival has at least the same advantage by crossing the path from $x$ to zero with the one from $-k$ to $z_-$ and exchanging tails. For $-k\leq x\leq0$ use the right rival, crossing the path from $x$ to zero with the one from $-k$ to $z_+$. This proves (CR11).

**Step 6. Contradiction by counting sites, proved.** Put $m=2r$ for the height $r$ of Step 5. For each integer $y$ with $|y-\rho m|\leq n$, let $E_{n,y}$ be the translation of event (CR11) to the slab on rows $r,\ldots,2r-1$, with terminal site $y$ on row $m$. The product probability is at least $p_1$ by translation. The event uses only rows at or above $r$. Therefore
$$
 \inf_{|y-\rho m|\leq n}Q(E_{n,y})\geq p_1-o(1)\,.
$$
Indeed the density of the future marginal of $Q$ in product-law $L^1$ can be approximated by a function of finitely many rows. Those rows are independent of the event for large $r$. Also by absolute continuity of that marginal and (CR3), choose a fixed $C_5$ large so that $Q(|K_m-\rho m|>C_5 n)<p_1/4$.

We explain why on $E_{n,y}$ one has $\mathcal G(y-K_m)\circ\Theta^m\geq n^{1/3}$. Work from the first entrance on row $m$, so that the translated site is $l=y-K_m$ and the lower slab has rows $-r,\ldots,-1$. In this frame put
$$
 g^-(l)=B^-(-le_1,0),\qquad h^+(l)=B(le_1,0)\,.
$$
Then $g^-(l)+h^+(l)=-\mathcal G(l)\leq0$, with equality at zero by (CR8) and invariance. In the lower half-plane $g^-(l)$ has the representation
$$
 g^-(l)=\max_{x\leq l}\{G_{[-r,-1]}(x,l)+ B^-((-x,r),0)\}\,,
$$
where $G_{[-r,-1]}$ is $G_r$ translated to those rows. To see this, take the first entrance at height $r$ in the reflected field and reverse the prefix. Both endpoints of the unreflected slab passage are counted. The representation holds for all integer $l$ simultaneously by recovery and the finite-run bound of 01 under the product law on the lower half, hence also under $Q$ and its shift by $\Theta^m$. The translated event (CR11) lets us improve the score of the maximizing start $x$ in this expression by at least $n^{1/3}$ upon changing the terminal site, with its upper height included. The boundary term $B^-((-x,r),0)$ is unchanged. Thus $g^-(l)+h^+(l)\leq-n^{1/3}$, as claimed.

For large $n$ each event $E_{n,y}\cap\{|K_m-\rho m|\leq C_5 n\}$ has probability at least $p_1/2$. On this event the relative index $l$ is within $(C_5+1)n$ of zero. Distinct $y$ give distinct relative indices. Taking expectations and using invariance of $Q$ gives
$$
 c n\leq \sum_{|l|\leq(C_5+1)n} Q\{\mathcal G(l)\geq n^{1/3}\}=o(n)\,.
$$
The last equality follows from (CR9) by taking $c$ there smaller than $(C_5+1)^{-1/3}$ and averaging. This contradiction excludes the assumed global upper bound. Each variance is finite by 01, so a finite upper limit in (CR2) would imply such a bound.
