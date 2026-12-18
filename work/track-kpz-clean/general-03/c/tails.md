# Uniform tails for the stochastic heat equation

Let $A_T$ be the log kernel with the Gaussian density removed and the drift subtracted as in [(PK7)](positive.md). Put $h=t-s$ and
$$
 w_T(h)=h^{1/3}+T^{-1/12}h^{1/4},\qquad
 \Lambda(x,h,y)=\log(3+|x|+|y|+h^{-1}).
$$

**Proposition 5, proved.** For fixed coefficients as in [Proposition 1](white.md) and $H>0$ there are $c,C>0$ depending only on the coefficients and $H$ such that for $u,T\ge1$,
$$
 \mathbb P\left\{
 \sup_{\substack{x,y\in\mathbb R\\-H\le s<t\le H}}
 \frac{|A_T(x,s;y,t)|}{w_T(t-s)\Lambda(x,t-s,y)^{2/3}}>u
 \right\}\le C e^{-c u^{3/2}} .
 \tag{ST1}
$$

**Consequence, conditional on Theorem 1.1.** In [Corollary 3](positive.md) one may replace the denominator in the norm by $h^{1/4}\Lambda(x,h,y)^{2/3+\delta}$ for every $\delta>0$. Indeed (ST1) gives vanishing tails of this norm off compacts uniformly in $T$ and bounded moments of all orders. Apply the cutoff argument of that corollary.

The proof of (ST1) uses Proposition 1, the deterministic integral comparisons (PK4)–(PK5), and the cylinder comparison of Section 2 of [the manuscript](../../manuscript/scale/scale.tex) with its moment constants tracked below. It does not use convergence to a landscape. We use the standard coefficients $\kappa=\tau=\beta=1$ and slope zero. Scaling and shear from Proposition 1 and (PK7) reduce to this case, replacing $T$ by $c_*T$. Bounded positive $T$ below one follow from the small duration estimates with changed constants.

**Small durations, proved.** For the normalized kernel $R=Q/p_r$ over duration $r$ and the unlogged solution $U_r$ from $e^B$, where $B$ is an independent standard two-sided Brownian motion, we have for $k\ge2$ and $0<r\le2$,
$$
 \|\log R\|_k+\|\log U_r(0)\|_k
 \le C(\sqrt{k}\,r^{1/4}+k^{2/3}r^{1/3}).
 \tag{ST2}
$$
First, for every $r>0$ the ordered series and (SH2) give
$$
 \|R-1\|_k\le C\sqrt k\,r^{1/4}e^{C k^2 r}.
$$
Indeed the martingale moment inequality for the last integral uses the factor $\sqrt{k-1}$, by applying Itô's formula to the absolute $k$th power and Hölder to the derivative of its mean raised to $2/k$. Summing the series separately over odd and even degrees gives the bound by Cauchy–Schwarz with weights $2^{-j}$ and the exponential series.

If $k\sqrt r\le c_0$ for a small absolute $c_0$, the same bound is at most $1/4$. Applied to the remaining normalized kernels in the conditional Jensen argument of Proposition 1, it gives
$$
 \mathbb E[|R-M_v|^k\mid\mathcal F_v]\le 4^{-k} M_v^k
$$
for every stopping time $v$ in the interval. Consequently the probability of a further halving of $M$ after a hit is at most $2^{-k}$. Applying this at order $2k$ gives $\|1/R\|_k\le C$ for $2k\sqrt r\le c_0$. For arbitrary $r$ compose on $\lceil 4 k^2 r/c_0^2\rceil$ equal pieces and apply Jensen under the deterministic bridge law. We obtain
$$
 \|R\|_k+\|1/R\|_k+\|U_r(0)\|_k\le e^{C(1+k^2r)}.
$$
For the last term integrate $\|R\|_k e^{k|x|/2}$ against $p_r(x)\,dx$. If $k\sqrt r\le c_0$, the same integration gives $\|U_r(0)-1\|_k\le C\sqrt{k}\,r^{1/4}$ using $\|e^{B(x)}-1\|_k\le C\sqrt{k|x|}e^{k|x|}$.

For $0<r\le2$ and $z$ above a large absolute constant, Markov's inequality at order $c\sqrt{z/r}$ bounds the chance that $|\log R|$ or $\log U_r(0)$ exceeds $z$ by $C e^{-c'z^{3/2}/\sqrt r}$. For smaller $z>0$ use the estimates on differences from one at order $c z^2/\sqrt r$, with $c$ sufficiently small and the trivial probability bound for orders below two. This gives $Ce^{-c'z^2/\sqrt r}$. Integrate the tails. For the negative part of $\log U_r(0)$ use Jensen with density $p_r$ and the bound on $\log R$ plus the Brownian moment. This proves (ST2).

**A supremum at small durations, proved.** On fixed compact boxes of durations in $[1,2]$ and with noise coefficient $0<\lambda\le1$, for $u\ge1$ we have
$$
 \mathbb P\{\sup|\log R|>\lambda u\}\le C e^{-c u^{3/2}}.
 \tag{ST3}
$$
The pointwise bound follows from (ST2) by scaling the duration by $\lambda^4$. In the increment proof of (SH4) all constants in the $k$-norm estimate are at most $C e^{Ck^2}$ by the bounds just proved, so the increment at mesh $2^{-j}$ has norm $\le C\lambda e^{C k^2}2^{-j/4}$. On the grid of level $j_0=\lceil A u\rceil$, the pointwise bound at half the threshold absorbs $O(2^{4j_0})$ for large $u$. At finer levels use $k=\max(32,\sqrt u)$ and sum the norms of the maxima of parent differences. The total is at most $C\lambda e^{C k^2}2^{-j_0/8}$. Choose $A$ large and use Markov at order $k$ to obtain (ST3).

**The stationary increment, proved.** For $N\ge1$ and $k\ge12$ let $M_k$ be the supremum over $1\le T\le N$ of the $k$-norm of
$$
 Y_T=\frac{\log U_T(0)+T/24}{(T/2)^{1/3}} .
$$
It is finite by (SH5). At each such $T$ take the scaled forward stationary profiles $F_\ell$ in (PK2) starting at time zero, for arbitrary real $\ell$. The centered oscillation on $[0,1]$ and $|x|\le r$, $r\ge1$, satisfies
$$
 \|\operatorname{osc}(F_\ell(x,t)-\ell x-\ell^2 t/4)\|_k
 \le C\big(M_k+k^{2/3}+\sqrt{kr}\big)\quad (|\ell|\le r).
 \tag{ST4}
$$
The shear identity reduces this to zero tilt on a box twice as wide. A time increment of length $w\le1$ there costs at most $M_k w^{1/3}$ if $Tw\ge1$, and $C k^{2/3} w^{1/4}$ otherwise by (ST2) and stationarity. A spatial increment of length $w$ costs $C\sqrt{kw}$ by Brownian scaling. Use a grid with $2^{4j}$ time and $2^{2j}$ spatial intervals. The maximum cost of the parent differences at level $j$ has the factor $C2^{j(6/k-1)}$, summable uniformly for $k\ge12$.

We claim for independent copies $Y,Y'$ of $Y_T$ and $z,r\ge10$,
$$
 \mathbb P(|Y-Y'|>C z)
 \le C e^{-c z^2/r}
 +\left(\frac{C(M_k+k^{2/3}+\sqrt{kr})}{r^2}\right)^k .
 \tag{ST5}
$$
In the scaled coordinates take two cylinders of radius $r$, centered at $0$ and $4r$ for time $[0,1]$. In each retain the original noise on the cylinder and its collar, independently redraw the exterior, and start from a fresh zero-tilt Brownian row pinned at the center. These two changes are independent. Compare to a single original stationary field repinned at the respective centers. The two original changes differ by two Brownian spatial increments. Their difference and the initial discrepancies on each base cost the first probability bound at threshold $z$, by reflection.

In each noise add two independent initial rows at tilts $\pm r$, pinned at the center lower by $r^2/2$. The corresponding means dominate the opposite central profile on their respective collars and lie below the home central profile at the terminal center, with margins at least $r^2/4$. Indeed the unshifted means relative to the central mean are $\pm rx+r^2t/4$ in local coordinates and the collar width is at most one. By (ST4) failure costs the second bound. For an upper comparison evolve the maximum of the two lowered inputs and the central input raised by $z$. This dominates the opposite central profile on the base and sides, hence at the terminal by local comparison. Since the two lowered outputs lose there, the comparison costs at most $z+\varepsilon\log3$. Comparing in both directions proves (ST5).

For $z\ge A k^{2/3}$ take $r=z/k^{1/3}$. The three terms after splitting the power in (ST5) are bounded by
$$
 C e^{-c z k^{1/3}},\qquad
 \left(\frac{C k^{2/3}(M_k+k^{2/3})}{z^2}\right)^k,\qquad
 \left(\frac{C k}{z^{3/2}}\right)^k .
$$
Integrate against $kz^{k-1}$ above the threshold and use the trivial bound below it. Jensen with $\mathbb E Y'=0$ gives
$$
 M_k^k\le (C_A k^{2/3})^k+(C M_k/A)^k .
$$
Taking $A$ large gives $M_k\le Ck^{2/3}$ independently of $N$. By subdivision (ST4) now holds on every fixed bounded time interval with right side $C_H(k^{2/3}+\sqrt{kr})$, also for backward profiles and $|\ell|\le C_*r$ with constants depending on $C_*$. One can also use a single wider box after shearing.

**Compact kernel tails, proved.** Fix a compact window with time gaps at least $\eta>0$ and all coordinates bounded by $H$. We claim
$$
 \mathbb P\{\sup |L_T|>C R^2\}\le C e^{-c R^3}
 \quad(T\ge1,\ R\ge1).
 \tag{ST6}
$$
Apply (PK4) with $j=\pm R,\ \ell=0$ to the two tails of the opposite point beyond $B R$, for $B$ large in terms of $H$. In the shell $2^l B R\le |x|\le 2^{l+1} B R$, the deterministic numerator is at most $-2^l B R^2/2$, by $-R(|x|-H)+R^2(2H)/4$. For (PK5) on the enlarged interval $[-B R,B R]$ use $m=A R$ for $A$ large in terms of $B,\eta$. Now $j=0$ and the deterministic numerator for $\ell=m$ on $x\le B R$ is at most $2ABR^2-A^2R^2\eta/4$. On the shells to the left of $-BR$ there is the additional gain $2^l A B R^2$. The reflected estimates cover the other choices of signs and directions.

For these finitely many tilts, on the central box and on the successive doubled boxes the centered errors have norms bounded by
$$
 C_{A,B,H}(k^{2/3}+\sqrt{k2^lR}).
$$
Use $l=0$ also for the central box. With $k=c_*R^3$ and $c_*$ small enough, Markov bounds the probability of consuming half the indicated margin by $(2^{-1-l/2})^k$. Use only large $R$ so $k\ge12$. Sum on $l$. On success, summing (PK4) gives the required half-mass bounds and (PK5) compares all spatial increments in the enlarged compact to $C R^2$. Integrate as in the compact boundedness argument after (PK5). The volume costs $O(1+\log R)$, proving (ST6).

**Global bound, proved.** In the covering proof after (PK7), (ST6) gives probability $C e^{-c u^{3/2}}$ for crossing $u r^{1/3}$ up to a fixed factor on one box of durations in $[r,2r]$ if $Tr\ge1$. If $Tr<1$, (ST3) after scaling gives the same probability for crossing $C u T^{-1/12} r^{1/4}$, including the deterministic drift. Substitute $u\log^{2/3}(3+|i|+|j|+1/r)$ for $u$ on the box indexed by $i,j,r$. The resulting inverse power of $3+|i|+|j|+1/r$ has exponent $c u^{3/2}$. For large $u$ half this exponent absorbs the count $C_H(1+|i|+|j|)^2r^{-14/3}$ and makes the sum convergent. The other half gives (ST1).
