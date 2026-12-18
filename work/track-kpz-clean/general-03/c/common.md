# A common point-source argument

Use [Theorem 1.1](../../manuscript/scale/scale.tex), writing $n$ for the larger time scale and $S_n,W_n$ for the height and spatial units. Write $\Pi(i,t)=di+b(d)t$ and center by subtracting $\Pi$ at every observation. A source at raw $(j,r)$ has centered trajectory $X(i,t)$ and pin $(x,s)=((j-vr)/W_n,r/n)$. All comparisons below are of trajectories with the same noise. Times are real, with bounded rounding allowed on lattices. We give a shortened version of the [interval argument](../b/proposal.md) when a maximum bound is pathwise, or can be applied to stationary rows at the source time.

**Proposition, conditional on Theorem 1.1 and Section 2.** Assume for every two or three admissible inputs, simultaneously on each time interval, that evolving their maximum costs at most a fixed constant above the maximum of their evolutions. For every start let
$$
 H_0=\lceil n^{1/8}\rceil,\quad R_H=(n/H)^{1/100}W_H,\quad
 z=i-j-v(t-r).
$$
At some $\sigma\in[r,r+H_0]$ require
$$
 X(i,\sigma)\ge -o_{\mathbb P}(S_n)\quad (|z|\le 2R_{H_0}).
 \tag{CS1}
$$
At $r$ or $\sigma$ require $X(i,t)\le o_{\mathbb P}(S_n)-c|z|$ with $c>0$. Require these bounds simultaneously for all pins in each fixed scaled compact, with order, composition and the stipulated maximum bound from the delayed time onwards and order from the face of the upper bound. The heights may be limits of admissible heights satisfying the same estimates uniformly. Assume measurable suprema.

Then jointly with the trajectories of Theorem 1.1,
$$
 \frac{X(vnt+W_n y,nt)}{S_n}\ \longrightarrow\ \mathcal L(x,s;y,t)
$$
in law locally uniformly on $s<t$. The extension to polynomial lists with probabilistic errors is given below.

**The scales, conditional on the stationary estimates.** For $H_0\le H\le\varepsilon n$ let $U=(n/H)^{1/100}$ and $R=R_H$. Take $\varepsilon$ small. Choose $u>0$ by
$$
 H\Delta(u)=uR=P,\qquad \Delta(u)=b(d+u)-b(d)+vu.
$$
Indeed $R/H=o(1)$ uniformly, and $\Delta(u)/u$ is continuous and tends to zero. With $B=u S_H$, formula (1.8) gives $\Delta(B/S_H)/G(1/S_H)=2D U B$. On $1\le w\le c_0 S_H$ the ratio with $w$ replacing $B$ is between $C^{-1}w^{3/2}$ and $C w^{5/2}$, by (1.7) iterated at doublings and monotonicity. Thus one may take $u=o(1)$ uniformly, and
$$
 c\sqrt U\le B\le C U^2,\qquad
 P=2B U S_H/D,\qquad P/S_n\le C(H/n)^{1/4-3/100}.
$$
Here the ratio bound $S_H/S_n\le C(H/n)^{1/4}$ follows by doubling from its index $1/3$. Also $R_{2H}<2R_H$ for large $n$.

In units of distance $R$ in the moving frame, time $H$ and height $P$, a stationary trajectory of slope $d+pu$ pinned at a fixed origin has mean $p\xi+\rho(p)\theta$ with $\rho(p)=\Delta(pu)/\Delta(u)\to p^2$ uniformly for $|p|\le2$. For every fixed $\zeta>0$ its centered fluctuations are at most $\zeta(1+|\xi|)$ on $0\le\theta\le10$ except with probability $C_{k,\zeta}U^{-k}$ for every $k>0$. Indeed choose $2<p_0<5/2$ below the power in Theorem 1.1. The upper power estimate of Section 2 holds with $\lambda=G(1/S_H)S_H^{p_0}$ up to a constant by doubling at exponent $p_0$. This constant is absorbed in the small comparison slope there and $\lambda\to\infty$. The box estimate (2.5) on $|\xi|\le 2^l$, divided by $2^l P$, is
$$
 C_k\frac{1+B^{(p_0-1)/2}+2^{l/2}\sqrt U}{2^l B U}
 \le C_k2^{-l/2}/U .
$$
Sum over $l\ge0$. These estimates also hold uniformly in the bounded time subdivision.

**Expanding an interval, proved under these bounds.** Group pins in cells of time length $H$ and moving width $R/16$. Take the origin at the spatial center at the bottom of a cell. Suppose $X/P\ge -A$ on $|z|\le R$ at $r_1\in[\sigma,r+H]$. Then $X/P\ge-A-10$ on $|z|\le2R$ at $r_2=r_1+\lambda H$ for every $1\le\lambda\le8$, outside a single event per cell of probability $O_k(U^{-k})$. In fact use a fixed mesh of slopes $|p|\le3/2$ so each target $|\xi|\le9/4$ has $|\xi+2\lambda p|\le1/32$ for some $p$. Put $e=1/64$. Take stationary trajectories $Y,V_-,V_+$ from the cell bottom with slopes $p,p-e,p+e$ in these units. Shift their mean planes at the first time to $p\xi,(p-e)\xi-e/2,(p+e)\xi-e/2$. The same unshifted trajectories work for every time and pin in the cell.

At the first time $V_-\vee V_+$ dominates $Y$ on $|\xi|\ge3/4$ because the plane margin is $e(|\xi|-1/2)$. At the target both lose since their plane differences are
$$
 \pm e(\xi+2\lambda p)+\lambda e^2-e/2+o(1)\le -e/4
$$
for large $n$. Take $\zeta=e/1000$. Thus $Y\le (X/P+A+2)\vee V_-\vee V_+$ at the first time. Evolve this comparison to the target. Since the maximum error is $O(1/P)$ and $Y\ge-4$ there, the source supplies the desired lower bound. This argument needs no regularity of the source profile away from the central interval.

Start with $r_1=\sigma$, $r_2=r+2H_0$. Then double $H$ with $r_1=r+H$ and $r_2=r+2H$. For the last scale $H\in[\varepsilon n/4,\varepsilon n/2)$ replace $r_2$ by $nb$ where $b=\varepsilon\lceil s/\varepsilon\rceil+\varepsilon$. The last gap lies between $H$ and $7H$ before rounding. There are at most $C(n/H)^2$ cells by doubling for $W$ of index $2/3$. Thus failures sum to $O_k(\varepsilon^{k/100-2})$ for $k>200$ besides the initial exception. The loss in $n$ units sums to $o_{\mathbb P}(1)+O(\varepsilon^{1/4-3/100})$. Since the last $R/W_n$ is at least $c\varepsilon^{2/3-1/100}$ at fixed $\varepsilon$ for large $n$, the source at time $b$ exceeds $-\varepsilon^{1/8}$ throughout the interval of scaled radius $4\varepsilon$ about $x$ with probability tending to one as first $n\to\infty$, then $\varepsilon\downarrow0$.

**Comparison with continuous profiles, conditional on Theorem 1.1.** Work on a compact of strictly positive time gaps. In scaled coordinates choose a large fixed $J$ and $w$ on the $\varepsilon$ grid within $\varepsilon/2$ of $x$. At $a=\varepsilon\lfloor s/\varepsilon\rfloor$ use the upper profile $4\varepsilon^{1/8}$ within $2\varepsilon$ of $w$, decreasing linearly to $-J$ at distance $3\varepsilon$, constant beyond. At the time of the upper source bound this dominates the source within $\varepsilon$ of the pin by joint convergence at the initial face. Indeed the limiting loss there is at most $O_{\rm a.s.}(\varepsilon^{1/3}\log^2(1/\varepsilon))$ by the diagonal trial and DOV, Corollary 10.7. Outside this range use the tight global linear lower bound of Section 3 and $W_n/S_n\to\infty$.

At $b$ use the lower profile equal to $-2\varepsilon^{1/8}$ at $w$, linear on either side to the floor $-2J-|y|$ at distance $2\varepsilon$, equal to that floor beyond. Take just one stationary trajectory $Z$ at zero scaled slope started before all pins. By (2.8), except with probability tending to zero as $J$ increases, $|Z(y,t)|\le J/8+|y|/2$ on the entire time window. Thus the lower profile is below the maximum of the source and $Z-J$ at $b$. The latter trajectory stays below $-J/2$ at the terminals. Evolve the comparison by the maximum bound. At fixed $J,\varepsilon$ there are finitely many comparison profiles. Their active parts converge in the reference formula uniformly to the point values as $\varepsilon\downarrow0$ by continuity. The floors are negligible and the limiting point values exceed $-J/2$ with high probability as $J$ increases by parabolic confinement. Couple each finite family with its joint limit, preserving the inequalities by conditional sampling. Choosing $J$, then $\varepsilon$, then $n$ proves the result.

**Extension for sampled starts, proved.** Suppose instead there are polynomially many sampled starts with deterministic delays, and at each $\sigma$ the maximum estimate holds for the delayed source and one or two stationary rows, each with its correct marginal law after pinning, allowing dependence within the list. Require the list independent of future noise and allow polynomially bounded shifts. As in (1.6) use order $O(H^\alpha)$ in each moment for the supremum through duration $10H$ on boxes of raw width $H^2$, where $\alpha<1/3$. Then make the two comparisons at $r_1,b$ by evolving the corresponding maxima formed earlier at $\sigma$. By order and composition each such evolved maximum dominates the pointwise maximum at the comparison time. The stationary profiles from a shared earlier start have the correct marginal laws upon repinning. Include their random shifts by rounding to integers on a polynomial range. The envelope bounds and the initial loss allow a deterministic polynomial cutoff with vanishing failure probability. Use a polynomial union over the shifts, starts, scales and translated boxes at tolerance $\zeta S_H$. The ratio $H^\alpha/S_H$ decays by a power of $n$ since $H\ge H_0$. Thus these errors vanish relative to $P$ and $S_n$ where needed. This also applies when the estimate instead permits every shift directly with an error bounded simultaneously. If only mutually independent stationary rows and deterministic regular tests are permitted, use [the two deterministic majorants](../b/proposal.md#2-proof-of-field-convergence).

The sampled-start extension applies to the exclusion and zero range sources with bounded or product initial occupancies in [B, Section 3](../b/proposal.md#3-particle-sources). In zero range the possible dependence between the auxiliary rows requires one change in the proof of the bound on the occupancies in Section 12. Bound all the input increments by their sum $W_i$. For a list of $m\le3$ rows with uniform marginal exponential moments, each row independent across sites or deterministically bounded, Hölder gives
$$
 \mathbb E\exp\left\{s\sum_{i\in I}W_i\right\}
 \le \prod_{j=1}^m\left(\mathbb E\exp\left\{ms\sum_{i\in I}\eta_i^j\right\}\right)^{1/m}
 \le \exp\{s K |I|+C s^2|I|\}
$$
for every interval $I$ and small $s>0$, with $K$ the sum of the uniform mean bounds, or deterministic bounds on the corresponding rows. Subtract an independent stationary occupation row with density $K+1$. The moment then decays exponentially in $|I|$, giving exactly the interval estimate used to bound the excess of the upper height. The word comparison itself conditions on the initial rows and uses only the unconditional bad-occupancy estimate. No spatial independence of the sum $W$ is used elsewhere.
