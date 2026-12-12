# From a tilted variance bound to the contradiction at row entrances

This continues the proof of [Theorem 8](tilted.md) under its contrary assumption (MT3). The numbered CR references are to [10, critical.md](../../results/10-endpoint/critical.md). The argument below changes the tests and the estimates of the horizontal profile required in that proof.

## 7. Horizontal entrances and the limiting environment

**Author proof under (MT3).** Write $K_j$ for the column of first entrance to the horizontal row $j$ by the recovering path from zero. In this file $K_j$ always denotes a horizontal entrance. Let $S_l=\overline B(0,le_1)$. We first record
$$
 \mathbb E|K_j-\rho j|\le C j^{3/5},\qquad
 \mathbb E|\overline B(0,(\lfloor\rho j\rfloor,j))|\le C j^{1/5},\qquad
 \mathbb E|S_l|\le C |l|^{1/3}\,.
 \tag{MT19}
$$
For the first two estimates put $m=\lfloor(c-\rho)j\rfloor$, taking $j$ sufficiently large. The first hit of $h\ge m$ occurs at a vertical step and is itself the first entrance to its row $J_m^*$. Its expected distance in row index from $j$ is $O(j^{3/5})$ by (MT18) and the exceptional probability of the initial restriction in Section 1. Its column is $cJ_m^*-m+O(1)$. The intervening path segment to the entrance at row $j$, in either order, has length at most $C|J_m^*-j|+C j^{1/20}$ except with probability $O_A(j^{-A})$ for every $A$. This follows from the suffix estimate in Section 1, since both entrances occur within $Cj$ steps up to such an error by (L1). Their step counts have moments of order $O_p(j^p)$ by the same bound. This proves the first assertion. The second follows from (MT18) and a bounded change from $z_0$. For $l>0$ let $d=\lfloor l/(c-\rho)\rfloor$. The displacement from $le_1$ to $p_d$ is within bounded distance of $(\lfloor\rho d\rfloor,d)$. Apply (MT3), the second assertion, additivity and stationarity to obtain the last assertion. Negative $l$ follow by stationarity.

For the product law $P$ and the translation $\theta_z$ bringing $z$ to zero, consider
$$
 Q_T(A)=\frac1{T+1}\sum_{j=T}^{2T}P\{\theta_{(K_j,j)}\omega\in A\}\,.
$$
Let $\mathcal P,\mathcal F,\mathcal F_1$ denote the sigma fields of rows strictly below zero, at least zero and at least one. We establish (CR5), namely
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
 \sup_{A\in\mathcal A,\ P(A)\le\delta}Q_T(A)=0
 \quad(\mathcal A=\mathcal P,\mathcal F)\,.
 \tag{MT20}
$$
In doing so we give the counting estimate also for any fixed row range $a_1T\le j\le a_2T$, $0<a_1<a_2<\infty$, for use in Section 9.

Take $N=\lceil T^{3/5}\rceil$, constants $D_1>b_1+2$, $b_1\ge1$, and $d=\lceil D_1N/(c-\rho)\rceil$. Write $\mathcal W$ for a deterministic subset of the sites in that row range with $|i-\rho j|\le b_1N$. For $A\in\mathcal P$ or $\mathcal F_1$ let
$$
 X=\sum_{z\in\mathcal W}(2\omega_z-1)\mathbf1_A(\theta_z\omega),\qquad
 \phi(x)=x(1-x)\,.
$$
The summands are centered and pairwise orthogonal by conditioning on a row omitted by both event indicators, using the later of the two tested rows for $\mathcal P$ and the earlier for $\mathcal F_1$. Thus $\mathbb E X^2=|\mathcal W|P(A)/3$. The derivative formula as in (MT14) gives
$$
 \begin{aligned}
 \mathbb E[\overline B(0,p_d)X]
 &=\mathbb E\sum_{z\in\mathcal W}\phi(\omega_z)\mathbf1_A(\theta_z\omega)
 \left(\mathbf1_{z\in P^0}-\mathbf1_{z\in P^{p_d}}\right),\\
 |\mathbb E[\overline B(0,p_d)X]|&\le C D_1^{1/3} N^{1/3}\sqrt{|\mathcal W|P(A)}\,,
 \end{aligned}
 \tag{MT21}
$$
where $P^x$ denotes the recovering path from site $x$. The indicators omit the differentiated weight. The estimate uses Cauchy–Schwarz and (MT3).

For the shifted path let $x_j$ be its first column on row $j$. For large $T$ we have $d<a_1T$ and $x_j$ has the law of $\lfloor cd\rfloor+K_{j-d}$. Thus by (MT19), with $a_j=\rho j+b_1N$, $P(x_j\le a_j)\le C/(D_1-b_1)$ uniformly in the tested rows and one extra row, and $\mathbb E(a_j-x_j)^+\le C N$. As in (CR7), the number of visited sites with column at most $a_j$ on row $j$ is at most
$$
 \mathbf1_{x_j\le a_j}+(a_j-x_j)^+-(a_{j+1}-x_{j+1})^+
     +\rho\mathbf1_{x_{j+1}\le a_{j+1}}\,.
$$
This follows by intersecting the visited interval $[x_j,x_{j+1}]$ with $(-\infty,a_j]$. Summing gives
$$
 \mathbb E|P^{p_d}\cap\mathcal W|\le C N+C T/(D_1-b_1)\,.
 \tag{MT22}
$$

Use the full window for $a_1=1,a_2=2$. By (MT19) the expected fraction of entrances missed by the window is at most $C/b_1$. For arbitrary $\epsilon>0$ choose $\eta_0>0$ sufficiently small so that the expected fraction of entrances with $\phi(\omega_z)<\eta_0$ is at most $\epsilon$ for all large $T$. This uses the path and subset count in Section 4 and a bound $C T$ for the length through row $2T+1$ up to a probability tending to zero by (L1). The right side of (MT21) and (MT22) now give
$$
 Q_T(A)\le \epsilon+C/b_1+
 C\eta_0^{-1}\left(b_1^{1/2}D_1^{1/3}\sqrt{P(A)}+N/T+1/(D_1-b_1)\right).
$$
Choose successively $\eta_0,b_1,D_1$ and then the probability threshold to obtain (MT20) for $\mathcal P,\mathcal F_1$. For $A\in\mathcal F$, view an entrance from the preceding row. By telescoping, the mean horizontal displacement averaged over those rows is bounded. For each integer $M\ge1$ this gives
$$
 Q_T(A)\le C/M+1/(T+1)+\sum_{l=0}^M Q_T(\theta_{(l,1)}^{-1}A)\,,
$$
whose sum is covered by the estimate for $\mathcal F_1$. This proves (MT20).

Take a weak subsequential limit $Q$ on the compact space of fields. By [10, critical.md, Step 3](../../results/10-endpoint/critical.md), it has the following properties. Its marginals on $\mathcal P,\mathcal F$ are absolutely continuous relative to the corresponding product laws. It is invariant under the shift $\Theta\omega=\theta_{(K_1,1)}\omega$, with $\Theta^m\omega=\theta_{(K_m,m)}\omega$ almost surely. Writing $B^-$ for the cocycle of the reflected field $\omega^-_{(i,j)}=\omega_{(-i,-1-j)}$, set
$$
 \mathcal G(l)=B^-(0,-le_1)+B(0,le_1)\,.
$$
Then
$$
 Q\{\mathcal G(l)\ge0\text{ for every integer }l\}=1,\qquad
 Q\{\mathcal G(l)>a|l|^{1/3}\}\to0\quad(|l|\to\infty,\ a>0)\,.
 \tag{MT23}
$$
More precisely, the inputs to that step are (CR5), convergence of $K_j/j$ to $\rho$ in probability, tightness of $S_l/|l|^{1/3}$ under $P$, the unit first moment and the common-event limit in [GRS, Theorem 3.1(i)](../../sources/1510.00859v2.pdf). Here (MT19) and (MT20) give the first three. In particular the horizontal variance upper bound used for tightness in that step is replaced by the last assertion of (MT19). The argument identifies the lower incoming profile by reflecting optimal paths up to first entrance and the upper profile by the point-to-point limit. Absolute continuity and horizontal ergodicity preserve the two limiting marginal laws after centering and normalization. They are negatives of each other by stationarity, so the nonnegative sum has limit zero by stochastic order.

## 8. Lowering the weights in a tube

**Author proof under (MT3).** For fixed $0<b_1<B_1<\infty$ and $A>0$, and every sufficiently large $n$, take integer $z_-<0<z_+$ with $b_1 n\le|z_\pm|\le B_1 n$. We prove the estimate of (CR10),
$$
 P(S_{z_-}\le -A n^{1/3},\ S_{z_+}\le -A n^{1/3})\ge p_1>0
 \tag{MT24}
$$
uniformly over these $n,z_\pm$. The confinement of near-maximizing paths will be tested at tilted levels.

For a small fixed $\delta>0$ put $s=\lfloor\delta n^{5/3}\rfloor$, $w=b_1n/4$ and use the tube
$$
 \mathcal T=\{(i,j):0\le j<s,\ |i-\rho j|\le w\}.
$$
At each of the three starts $(z,0)$ for $z=0,z_-,z_+$ evaluate $B((z,0),(0,s))$ by the maximum of the prefix score to first entrance at a site $y$ of row $s$ plus $B(y,(0,s))$. The prefix omits the terminal weight. The loss of a path from this maximum is the sum of nonnegative cocycle excesses over its edges. In particular a path from zero within $L_0 n^{1/3}$ of the maximum has every prefix to an endpoint $z$ within $L_0 n^{1/3}$ of $B(0,z)$, where $L_0$ is any fixed positive constant.

There are fixed constants $\gamma_0>0$ and $C_{13}$ such that, outside probability tending to zero, every such path has
$$
 h(z)\ge\gamma_0 |z|_1
 \quad\text{at every prefix of length }|z|_1\ge C_{13}(1+L_0)n^{1/3}\,.
 \tag{MT25}
$$
Indeed points in the first quadrant with $h(z)<\gamma_0|z|_1$ have direction outside a fixed aperture about the characteristic for small enough $\gamma_0$, so their mean-plane deficit is at least $c_1 |z|_1$ by (MT1). Uniformly over these points for large lengths, $B(0,z)-L(0,z)\ge c_1 |z|_1/2$ except with probability tending to zero by (L1), (M3) and a union bound. For the lower estimate on the cocycle split the displacement into horizontal and vertical parts. Parts shorter than $\epsilon |z|_1$ can be discarded by nonnegativity at a cost at most $C\epsilon |z|_1$ in the mean. This proves (MT25). It implies that the path length to row $s$ is at most $C_{14}s$ since $h(z)\le cs$ there. It stays above $h=-b'$ with $b'=\lceil C_{13}(1+L_0)n^{1/3}\rceil$ even for the earlier prefixes.

Choose fixed $0<\gamma_1<\gamma_2<\gamma_0$. Test integer levels $m\in[\gamma_1s,\gamma_2s]$ spaced by $\lceil c\rceil+1$, so there are at least $c_{15}s$ distinct first hits before or at row $s$ for every path satisfying (MT25). Only one hit can be the omitted terminal vertex. For these $m$, let $R'(z)$ be the ordinary maximum defined in Section 1 with $\alpha=0$ and the larger starting allowance $b'$, and let $H,F$ be the original quantities for $m$. Call a level bad if some first-hit site $z$ outside $|i-\rho j|\le w$ has $R'(z)-F(z)\ge H-L_0n^{1/3}$. Such a site has $|j-rm|\ge c_{16}n$ for a fixed $c_{16}>0$, since $m\le h(z)<m+c$.

Take $\tau=h_0 n^{-2/3}$ for a large fixed $h_0$. By (MT18) and the maximal estimate for bounded coordinate changes from Section 3, the probability of any such $z$ with $-F(z)>(\tau/2)|j-rm|$ is at most
$$
 C(b_1)\sum_{k\ge0}\left(\frac{(2^k n)^{1/3}}{\tau 2^k n}\right)^{4/3}
 \le C(b_1)h_0^{-4/3}\,.
$$
Outside that event a bad level requires $\max(A_+',A_-')-H+L_0 n^{1/3}\ge\tau c_{16}n/2$, where the two maxima use the larger allowance in (MT7). Since $b'=o(m)$, (MT7), (MT18) and Markov's inequality bound the bad probability by
$$
 C(b_1)\left(h_0^{-4/3}+\delta h_0+(1+L_0)/h_0\right)\,.
$$
For fixed $L_0$ choose $h_0$ large and then $\delta$ small enough to ensure, except with probability at most $1/16$, fewer than half the tested levels are bad. Hence at least $c_{15}s/3$ vertices of every path under consideration are in the tube and counted in the prefix. For sufficiently small fixed $\eta_0>0$, outside probability tending to zero every path of length at most $C_{14}s$ from zero has fewer than $c_{15}s/6$ vertices with $\phi(\omega_z)<\eta_0$ by the path and subset count of Section 4. We have shown that for $c_{17}=c_{15}/6$, except with probability at most $1/8$ for large $n$, each near-maximizing path has at least $c_{17}s$ counted vertices in the tube with $\phi\ge\eta_0$. The constants $c_{17},\eta_0$ do not depend on $L_0$.

The two other original maximizing paths visit at most $c_{17}\eta_0 s$ tube vertices each outside probability $1/8$ after decreasing $\delta$. Indeed the clipping calculation of [10, critical.md, Step 4](../../results/10-endpoint/critical.md) uses only $\mathbb E|K_j-\rho j|\le C j^{3/5}$, which is (MT19). For the positive start use the upper cutoff $a_j=\rho j+w$ as in (MT22). For the negative start clip the visited interval to $[\rho j-w,\rho j+w]$ and telescope $v_j(x)=\min((x-\rho j+w)^+,2w)$ between successive entrances $x_j,x_{j+1}$. The per-row upper bound is $v_{j+1}(x_{j+1})-v_j(x_j)+(2+\rho)\mathbf1_{x_{j+1}\ge\rho j-w}$. The expected visit counts divided by $s$ are at most $C(b_1)(n/s+\delta^{3/5})$ using (MT19), as required.

By (MT19) choose $C_{18}$ large enough that both $S_{z_\pm}\le C_{18}n^{1/3}$ outside probability $1/16$. Now take $L_0$ so large that $c_{17}\eta_0 L_0/2>A+C_{18}$, and choose $h_0,\delta$ as above. Lower each tube weight by $\epsilon\phi(\omega_z)$ with $\epsilon=L_0n^{1/3}/s$. On the intersection of the good events the maximum from zero loses at least $\epsilon c_{17}\eta_0s$ by the near-maximizer estimate and the fact that other paths cannot gain. Each of the other two maxima loses at most $\epsilon c_{17}\eta_0s/4$ by retaining the old maximizer. The profile on row $s$ is unchanged. Thus both inequalities in (MT24) hold in the modified field on an event of original probability at least $1/2$. As in (CR10), the map on $[0,1]$ is increasing for large $n$, and the density of the modified field relative to $P$ has second moment at most $(1+2\epsilon^2)^{|\mathcal T|}\le \exp(C(b_1)L_0^2/\delta)$. This follows by integrating $(1-\epsilon\phi'(u))^{-1}$ on $[0,1]$ and using $\int\phi'=0$. Absolute continuity justifies the common recovery and variational formulas. Cauchy–Schwarz proves (MT24).

## 9. Two separated ranges of high ordinary rewards

**Author proof under (MT3).** Write $G_j(x,y)$ for the maximum from $(x,0)$ to $(y,j)$ ending with a vertical step and omitting the last weight, and put
$$
 R_j^{\rm hor}(i)=G_j(0,i)-\mu_1 i-\mu_2 j\,.
$$
For a large integer $n$ let $T=\lfloor n^{5/3}\rfloor$, $N=\lceil T^{3/5}\rceil$. Fix the row range $[rT/2,3rT]$. For some fixed $C_{19}$ define the favorable entrance event at row $j$ by
$$
 E_j=\{|K_j-\rho j|\le C_{19} N,\ R_j^{\rm hor}(K_j)\ge-C_{19} n^{1/3}\}\,.
$$
We show that there exist a row $j$ in that range and integers $b_-<b_+$ with
$$
 b_+-b_-\ge c_{20}n,\quad
 P(E_j,\ K_j\le b_-)\ge c_{20},\qquad
 P(E_j,\ K_j\ge b_+)\ge c_{20}\,,
 \tag{MT26}
$$
for a fixed $c_{20}>0$ and all sufficiently large $n$.

First,
$$
 \sum_{rT/2\le j\le 3rT}P(E_j)\ge c_{21}T\,.
 \tag{MT27}
$$
Use the first hits of integer levels $m\in[T,2T]$ spaced by $\lceil c\rceil+1$. Each is a horizontal first entrance, and their rows are all different since a vertical step increases $h$ by $c$. By (MT18), the height of each hit lies within $C_{22} N$ of $rm$ and its centered reward from zero is at least $-C_{22} n^{1/3}$ with probability at least $1/2$ for large enough $C_{22}$. Here one uses the exponentially or rapidly small exceptions in Section 1, since (MT18) uses $K=J$ on failure of the initial strip restriction. At a true recovering hit $(i,j)$ the optimal reward equals $G_j(0,i)$ before centering by domination. Also $|i-\rho j|\le(c-\rho)|j-rm|+c$. Taking $C_{19}$ large and counting the distinct rows gives (MT27).

Suppose (MT26) fails, with a fixed small separation threshold $\epsilon n$ and a separate fixed small probability threshold $p_2$ in place of $c_{20}$. For each row take the integer median of $K_j$ conditional on $E_j$ when the conditioning event has positive probability. The two tails at distance at least $\lceil\epsilon n\rceil$ from this median each have joint probability with $E_j$ less than $p_2$. Otherwise the median and that tail threshold would witness the two ranges. Hence there exist deterministic integer intervals $I_j\subseteq [\rho j-C_{19}N,\rho j+C_{19}N]$ of size at most $2\lceil\epsilon n\rceil+1$ with
$$
 \sum_j P(K_j\in I_j)\ge c_{21}T/2
$$
by taking $p_2$ sufficiently small, independent of $\epsilon$. Empty intervals may be used at null rows.

Use (MT21) with $A$ the sure event and $\mathcal W$ consisting of these intervals. By the same path and subset count as in Section 7, the positive contribution from $P^0$ is at least $c_{23}T$ for some $c_{23}>0$ independent of $\epsilon$, since the path length through the tested rows is at most $CT$ up to probability tending to zero. By (MT22), taking $D_1$ sufficiently large in terms of $C_{19}$ and $c_{23}$ makes the contribution from $P^{p_d}$ at most $c_{23}T/2$. But $|\mathcal W|\le C\epsilon nT$ for large $n$, so the second line of (MT21) bounds the difference by $C D_1^{1/3}\sqrt\epsilon\,T$. Now take $\epsilon$ sufficiently small to get a contradiction. This proves (MT26), taking $c_{20}$ no larger than either fixed threshold.

## 10. The contradiction

**Author proof under (MT3).** Use $j,b_-,b_+$ from (MT26) and put $k=\lfloor(b_-+b_+)/2\rfloor$. From the horizontal start $-k$ on row zero each of the ranges
$$
 [0,b_-]\cap[\rho j-C_{19}N,\rho j+C_{19}N],
 \quad [b_+,\infty)\cap[\rho j-C_{19}N,\rho j+C_{19}N]
$$
has probability at least $c_{20}$ of containing a displacement $l$ with
$$
 G_j(-k,l-k)-\mu_1 l-\mu_2 j\ge -C_{19} n^{1/3}\,.
$$
These events are increasing in the independent weights on rows $0,\ldots,j-1$, so both hold with probability at least $c_{20}^2$. The ordinary centered score to column zero at displacement $k$ also satisfies
$$
 P\{G_j(-k,0)-\mu_1 k-\mu_2 j>C_{24} n^{1/3}\}\le c_{20}^2/2
$$
for some fixed $C_{24}$. Indeed domination bounds the left score by $\overline B((-k,0),(0,j))$, whose absolute first moment is at most $C(j^{1/5}+(1+|k-\rho j|)^{1/3})\le C'n^{1/3}$ by (MT19) and additivity. Thus a sufficient upper bound follows by Markov's inequality without a bound on the ordinary maximum over all horizontal endpoints.

On the joint event select the least witnessing displacement in each range. The terminal columns $z_-,z_+$ have opposite signs and $b_1n\le |z_\pm|\le B_1n$ for fixed $0<b_1<B_1$. They are independent of the weights on rows at least $j$. Write $h^+(y)=B((y,j),(0,j))$. Apply (MT24) in this upper field with $A=C_{19}+C_{24}+1$. With probability at least $p_3>0$ both rivals exceed the score to zero from $-k$ by $n^{1/3}$ after adding the respective values of $h^+$. By crossing as in [10, (CR11)](../../results/10-endpoint/critical.md), the left rival keeps its advantage for $x\le-k$ and the right rival for $-k\le x\le0$. Therefore
$$
 G_j(x,0)+h^+(0)\le\sup_{y\ge x}\{G_j(x,y)+h^+(y)\}-n^{1/3}
 \qquad\text{for all integers }x\le0
 \tag{MT28}
$$
holds on an event of probability at least $p_3$.

For completeness, translate this event to rows $j,\ldots,2j-1$ and terminal column $y$ for each $|y-2\rho j|\le n$. It also uses the upper profile at row $2j$. The event has $Q$-probability at least $p_3-o(1)$ uniformly in these columns, by absolute continuity of the future marginal and approximation of its density in product-law $L^1$ by functions of finitely many sites, independent of these events for large $j$. By (MT19) and the same absolute continuity take $C_{25}$ so large that $Q(|K_{2j}-2\rho j|>C_{25} n)<p_3/4$. In the frame seen from the first entrance on row $2j$, the event at column $y$ implies
$$
 \mathcal G(y-K_{2j})\circ\Theta^{2j}\ge n^{1/3}\,.
$$
Indeed the lower incoming profile $g^-(l)=B^-(-le_1,0)$ and the upper profile $B(le_1,0)$ have sum $-\mathcal G(l)\le0$ in that frame by (MT23). The reflected recovery formula for $g^-(l)$ maximizes over starts $x\le l$ on the lower boundary of the translated slab, adding a value at $x$ from the lower half. This is exactly [10, critical.md, Step 6](../../results/10-endpoint/critical.md), since reflecting the path with its terminal vertical step counts the same two endpoints in the slab. The formula holds under $Q$ by absolute continuity of the lower marginal and invariance. For $l=y-K_{2j}$, (MT28) increases this sum of profiles by at least $n^{1/3}$ upon changing the terminal site while retaining the maximizing start and thus its lower boundary value. This proves the gap assertion.

Intersect each translated event with $|K_{2j}-2\rho j|\le C_{25} n$ and count the distinct relative columns. By invariance we obtain
$$
 c_{26} n\le \sum_{|l|\le(C_{25}+1)n}Q\{\mathcal G(l)\ge n^{1/3}\}=o(n)\,.
$$
The last estimate follows from (MT23) with $a<(C_{25}+1)^{-1/3}$. The contradiction excludes (MT3), proving Theorem 8.
