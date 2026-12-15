# From spatial increments to point scores without a further logarithmic loss

**Proved in the notes.** The input is a spatial estimate for affine profiles on each compact subinterval of an open set of slopes, together with the rough bounds and search estimate proved earlier. We keep the version with the time dependent cutoff, since it suffices for a first improvement of the shape. Fix an open set in $\mathcal D$ and a nondecreasing function $M\ge1$ which is at most a fixed power of $\log(2+t)$ and satisfies $M(t^B)\le C_B M(t)$ for $t\ge2$ and each fixed $B\ge1$. Assume the estimate
$$
 \|H_k^d(t)-H_0^d(t)-dk\|_{2p}\le C p^C(\sqrt{M(N) k}+M(N))
 \tag{1}
$$
for positive integers $p,k$, $N\ge \max(3,t,k)$, and likewise for free scores in the opposite orientation. Constants are uniform on compact subsets of the open set. By [the inward comparison](inward.md) this holds on $\mathcal D$ with $M(t)=\max(1,\log t/(\log\log t)^B)$ at large $t$ and any fixed $B>0$, modified at bounded $t$. It holds with $M=1$ under the corresponding improved rate estimate.

For $1\le L\le (\log t)^C$ define $Q_L(t,v)$ by
$$
 t g_v(u)=L\sqrt{t u}=Q_L(t,v)
$$
with the symmetric $g_v$ of the [scale estimates](scales.md). Define $w=w_L(t,d)$ and $W=W_L(t,d)$ by
$$
 w=t\ell_d(W/t),\qquad W=L\sqrt w ,
$$
using the notation of the [width estimates](width.md). These definitions apply for large $t$ depending on the displayed upper bound on $L$ and the compact set in question. We will prove that for every fixed $P<\infty$
$$
 \left\|\max\{K_t(0,z),-C_0(t+1)\}-t f(z/t)\right\|_P
 \le C_P Q_{\sqrt{M(t)}}(t,z/t)
 \tag{2}
$$
when $z$ is an integer and $f'(z/t)$ ranges over any fixed compact subset of the open set. Analogously,
$$
 \|H_0^d(t)-t b(d)\|_P+\|U_t^d(0)-t b(d)\|_P
 \le C_P W_{\sqrt{M(t)}}(t,d)
 \tag{3}
$$
on compact slope sets there. All velocity sets with slopes in these compact subsets have positive interior margin by the definition of $\mathcal D$. Bounded $t$ in applications can always be handled by the word bound. The proof of (2) bounds both sides of the error including the rare missing routes.

## 1. Elementary comparisons

The same ratio arguments as in the width and scale notes give the following facts, uniformly on the stated compact sets.
* $Q_L,W_L$ increase when $L$ is multiplied by $c\ge1$, by factors between $c$ and $c^2$. Both increase by at most $\sqrt c$ when $t$ is multiplied by $c\ge1$, keeping $L$ fixed. In the second assertion the velocity width in each definition decreases as $t$ increases.
* For $u$ as in the definition of $Q_L$ and $p=p(u)$ the symmetric secant, the sublevel $\{\psi_p\le3 Q_L/t\}$ contains $[v-u,v+u]$ and has length at most $6u$. Thus $Q_L(t,v)\asymp W_L(t,p)$ and $tu\asymp w_L(t,p)$. The two quantities $w_L,tu$ are each at least $t^{2/5}$ for all large $t$, by (9) of the width note and the ratio test. Hence $W_L/w_L$ and $Q_L/(tu)$ tend to zero at a power rate. Also $|f'(v)-p|\le Q_L/(tu)$, so $p$ stays in an arbitrarily small enlargement of the required slope set for large $t$.
* On $\{\psi_d\le C W_L(t,d)/t\}$, for fixed $C$, one has
$$
 Q_L(t,y)\le C' W_L(t,d),\qquad
 |f'(y)-d|\le C'(W_L(t,d)/t)^{1/5}.
 \tag{4}
$$
The derivative assertion follows by testing a step of length $(W_L/t)^{4/5}$ in either direction using $C^{1,1/4}$ as in the contact note. For the first assertion set $r=w_L/t$. The sublevel at any fixed multiple of its budget has length at most a fixed multiple of $r$ and contains a contact $v_d$. At distance $x\ge r$ from $v_d$ the gap is at least $x W_L/w_L$ by convexity, wherever the velocity is in the domain. Therefore the symmetric difference at $y$ with radius $C_1 r$ exceeds $\sqrt{C_1} W_L/t$ if $C_1$ is large, since it equals the average of the two endpoint gaps minus the gap at $y$. If this radius exceeds a fixed interior margin, use $Q_L\le C L\sqrt t$ directly, since then $r\ge c$. The same comparison applies if $t$ in $Q_L$ is changed by a factor from one to four.
* For $|\epsilon|\le c W_L/w_L$,
$$
 w_L(t,d+\epsilon)\asymp w_L(t,d),\qquad
 0\le b(d+\epsilon)-b(d)+\epsilon v_d\le C|\epsilon|w_L/t .
 \tag{5}
$$
This is (2) of the width note with the new budget. The proof uses only the linear bound outside the sublevel, now with coefficient $W_L/w_L$.

These facts follow from continuity at positive levels and do not use strict concavity of $f$. If a sublevel reaches a boundary of the velocity domain, we use only large $t$ in these comparisons. Uniform positive interior margin then holds by compactness of the slope set and the support graph.

## 2. A bound in a slab when point connections are available

Fix a time $h$ and slope $e$, and write $w=w_L(h,e)$, $W=W_L(h,e)$ with $L$ at most a fixed logarithmic power. Let $v_e$ be any contact and $\bar v$ the midpoint of the sublevel defining $w$. Suppose for $s\in[h,4h]$ and every integer $z$ with $|z-s\bar v|\le w/8$ the first absolute moment of the point error about $F(s,z)$ is at most $K W$ with the cap of (2). The same hypothesis is assumed at a nearest station to $h v_e$. Here $K$ is fixed. Then
$$
 P\left\{\exists\pi\subset[0,h]:\
 \frac{S(\pi)-b(e)\,\mathrm{dur}(\pi)-e\,\mathrm{disp}(\pi)}{W}
   +c_K\frac{\operatorname{osc}_{s\in\pi}(X(s)-v_e s)}{w}>u\right\}
 \le C_K e^{-c_K u}
 \tag{6}
$$
when starting transverse positions lie in any specified interval of width $w$, for $u\ge1$. The corresponding bound holds with end positions specified. Moreover the centered free score at duration $h$ has a lower tail $C_K e^{-c_K u}$ at $-u W$ in both orientations.

We specify how to use the all-pieces proof of (7) in the scale note here. Center the search tubes at velocity $\bar v$, so that the transverse width changes by at most $w$ from the other centering. The cheap point connections at the two slopes $e\pm c W/w$ and at $e$ with center displacement $s\bar v$ cost at most $C(K+1)W$ in first negative moment including the change of intercept by (5). Every velocity used in them lies in the defining sublevel or its fixed enlargement. The same proof of (8) and (9) there uses only these durations and the probability of a missing connection, which is exponentially small. The positive slope allowance in the displacement bound there becomes $c W/w$ in unscaled units, and the intercept error remains $C W$. All subsequent estimates use only this positive fixed $c$, the constants of the search bound, the disjoint product estimate and the bounded jump size. Thus (6) follows, with possibly smaller constants. The last part of the scale note proves the lower tail: at the final deterministic duration $h$ its first negative moment is $O((1+K)W)$ by the extra central test at $h v_e$, which is all that proof requires. In particular no connection assumption at shorter times enters the stopping and restart argument. The word reversal in that note yields both orientations.

Suppose now that these hypotheses hold throughout a sequence with
$$
 \sqrt{M(h)}/L\longrightarrow0 .
$$
Constants in the assumed spatial estimates are kept uniform. For every fixed $P<\infty$ the free variables at fixed endpoints then satisfy
$$
 \|U_h^e-EU_h^e\|_P+\|H_0^e(h)-E H_0^e(h)\|_P=o(W).
 \tag{7}
$$
All unindexed free scores here start at zero. To check uniformity, restrict to two parallel tubes of radius $C_K u w$ separated by a larger fixed multiple of that distance. At either start the restricted maximum agrees with the unrestricted one except with probability $C_K e^{-c_K u}$, by (6) and the lower bound. The restricted variables are independent with the same centered law by integer translation, taking the station separation to be an integer. On the common field the two unrestricted variables differ by $o(W)$ in probability by (1) for each fixed $u$. The same is therefore true of two independent unrestricted copies in the successive limits of large $h$ and then large $u$, by the two couplings to independent restricted copies. Exponential tails at scale $W$ imply uniform integrability of every fixed power. Jensen gives (7). This argument allows empty restricted path sets, by replacing a missing value with any fixed finite common value. Apply it in either orientation. At a given bounded $u$, (1) can use $N$ a fixed polynomial in $h$.

The same holds in $P$ norm for the spatial supremum of the centered errors after subtracting the common expectation and the linear term, over any fixed multiple of $w$ stations. We give a useful broader bound. For any integer $k\ge M(N)$ and any finite $P\ge1$,
$$
 \left\|\max_{0\le i\le k}|H_i^d(t)-H_0^d(t)-di|\right\|_P
 \le C_{P}\sqrt{M(N) k}
 \tag{8}
$$
provided $k$ exceeds $M(N)$ by a fixed positive power of $N$ or $k\ge M(N)^2$ with a sufficiently large fixed moment used below. Indeed use at each level of a binary partition the maximum of $O(2^j)$ neighboring increments of size at most $2k/2^j$ down to lattice size, bounding its norm by (1) times $C 2^{j/P'}$ for a fixed $P'>\max(8,P)$. The square root terms sum geometrically and the additive terms sum to $C M(N)k^{1/P'}$, absorbed for $k\ge M(N)^2$. The same proof gives the bound at arbitrary $k$ with an extra $C_P M(N) k^{1/P'}$. These statements hold also for free scores.

For the free score mean $\mu_h=E U_h^e$,
$$
 0\le \mu_{2h}-2\mu_h=o(W).
 \tag{9}
$$
For the lower bound choose an optimum on the first slab and optimize forward from that station. For the upper bound let $Z$ be the middle location of a two-slab optimizer. The probability of $|Z-v_e h|>u w$ is at most $C_K e^{-c_K u}$. Indeed use the lower bounds on two consecutive free scores at the chosen first optimizer and its continuation. For a route through a distant middle unit cell of width $w$, (6) in the first slab charges a fixed multiple of its cell distance, whereas the maximum in the second from that cell has an exponential upper tail with the same constants. Sum over cells. The excess in (9) is bounded by the expectation of the absolute centered error in the second slab at $Z$, subtracting its mean. On a fixed multiple of $w$ this is $o(W)$ by (7) and (8). Over all cells at larger distances use Cauchy--Schwarz and the just-proved exponential bound, since the centered maxima in absolute value on each cell have second norm $O_K(W)$ by stationarity, (6), the lower tail and (8). Send the multiple to infinity. The same proof in the other orientation applies to the height grown from a line.

## 3. Selecting a time and a velocity

It suffices to prove (2) for an arbitrary fixed $P\ge2$. Work with a compact slope interval in the open set, reserving a slightly larger compact interval $I$ there. General compacts are covered by finitely many such choices. Choose a continuous piecewise linear cutoff $\chi$ on slopes equal to one on the first interval, positive in the interior of $I$ and zero off it. For each sufficiently large $s$ and integer $z$ with $f'(z/s)\in I$, put $v=z/s$. Define $B(s,v)$ to be the least $B\ge1$ for which
$$
 \|\max(K_s(0,z),-C_0(s+1))-F(s,z)\|_P
       \le K_0 Q_{B\sqrt{M(s)}}(s,v)
 \tag{10}
$$
with a fixed large $K_0\ge1$ chosen below. Uniformly $B\le C(\log s)^C$ by the point estimate in the proof of (5) of the scale note and the at least linear increase with $B$. Hence all scales are defined in the required range. The constants here are independent of $K_0$. Continuity and monotonicity give equality when $B>1$.

Suppose $\chi B$ is unbounded. Choose times $T_j\to\infty$ and velocities with $\chi B\to\infty$ there. Maximize $s^{-\rho}\chi(f'(v))B(s,v)$ for $s\ge T_j$ up to a factor two, with $\rho=1/100$. The supremum is finite by the logarithmic bound. Call the selected time and velocity $t,v$, and write $B_*=B(t,v)$, $L_*=B_*\sqrt{M(t)}$. Then $\chi(f'(v))B_*\to\infty$, in particular $\chi(f'(v))\ge(\log t)^{-C}$ after increasing $C$. For all $s\ge t$ and $y=z'/s$ with $|f'(y)-f'(v)|\le t^{-1/100}$,
$$
 B(s,y)\le 4B_*(s/t)^\rho .
$$
Indeed $\chi(f'(y))\ge\chi(f'(v))/2$ for large $t$. This time selection does not require any control of earlier times.

For all $h\in[t,t^4]$ take
$$
 L_h=C_2\sqrt{M(t)}
 \min\{B_*(h/t)^\rho,\ C_3(\log(2+h))^{C_3}\},
$$
with fixed large constants covering (10) on $s\in[h,4h]$ for the indicated slopes. In particular we may arrange $L_t=C_2 L_*$. Uniformly $\sqrt{M(h)}/L_h=o(1)$, and $L_h/L_t\le(h/t)^\rho$. For $|e-f'(v)|\le t^{-1/80}$ the hypotheses of part 2 hold with $L=L_h$, $K=C K_0$. Indeed all the required velocities at $s\in[h,4h]$ satisfy the derivative restriction by (4), since $W_L/h$ is at most a logarithmic power times $h^{-1/2}$. The extra test near $h v_e$ has the same property. The comparison of $Q$ with $W$ in (4) and (10) give the connection costs. All assertions apply uniformly to the two orientations with the same slope for the free score and affine height. For a fixed point the comparison needs the same distribution by translation of the original point score.

For each such $e$ telescope (9) at $h=t,2t,\ldots$ to the largest dyadic multiple $\le t^4$. The terminal rough mean estimate in [the velocity note](barrier.md) is $O(\sqrt{h\log h})$ for either orientation. For affine heights one can also use the fixed displacement lower bound and the affine upper tail, or the adjoint relation. The absolute error divided by time hence has a negligible terminal contribution when multiplied by $t$. The ratios
$$
 W_{L_h}(h,e)/W_{L_t}(t,e)\le (h/t)^{1/2+2\rho}
$$
permit summation of (9) uniformly. Together with (7) and the fixed $C_2$ comparison for the scales this gives, for every fixed finite $p$,
$$
 \|H_0^e(t)-t b(e)\|_p+\|U_t^e-t b(e)\|_p
       =o(W_{L_*}(t,e)).
 \tag{11}
$$
The little-oh can depend on $K_0$, which is kept fixed throughout the contradiction.



## 4. A bracketing argument with bounded constants

Set $r=tu$, $Q=Q_{L_*}(t,v)$, $d=p(u)$, $z=tv$ integral and $\lambda=Q/r=L_*/\sqrt r$. Thus $W_{L_*}(t,d)\asymp Q$, $w_{L_*}(t,d)\asymp r$, and $0\le tb(d)+dz-F(t,z)\le Q$. Below, all constants in deterministic inequalities are independent of $K_0$. Use any $1\le a'\le t^{1/100}$ as an error parameter. There exist $e_+>d>e_-$ with
$$
 |e_\pm-d|\le C(a')^2\lambda,\qquad
 G(e_\pm)> 4a'\{W_{L_*}(t,e_\pm)+W_{L_*}(t,d)+Q\},
 \quad G(e)=t(b(e)-b(d))+(e-d)z .
 \tag{12}
$$
We include the proof to track changes in the width. For $e>d$ testing $v-u$ in the free shape gives $G(e)\ge(e-d)r-2Q$. Begin at $e_0=d+C_4(a')^2\lambda$ with $C_4$ a large fixed number. Write $W_e=W_{L_*}(t,e)$ and $w_e=w_{L_*}(t,e)$. If (12) fails, $W_e\ge G(e)/(8a')$ by the choice of $C_4$. For $l=8W_e/w_e=8L_*^2/W_e$ the two extreme displacements of the sublevel give
$$
 G(e+l)+G(e-l)-2G(e)\ge6 W_e .
$$
Also $l\le e-d$ since $G(e)\ge(e-d)r/2$ and $(e-d)^2 r\ge C_4^2(a')^4 L_*^2$. Therefore $G(e-l)\le G(e)$ and the forward step increases $G$ by a factor at least $1+c/a'$. The sum of these step lengths is at most $C(a')^2 L_*^2/G(e_0)\le C\lambda$ before success. All slopes stay inside $|e-f'(v)|\le t^{-1/80}$ since $r\ge t^{2/5}$ and $L_*$ is at most logarithmic to a fixed power. An infinite iteration is impossible by boundedness there for fixed $t$. The case $e<d$ follows by testing $v+u$ and stepping in the other direction.

For $e_\pm$ the maximizing starts for $H^{e_\pm}_z(t)$ strictly bracket zero on the event that the three affine errors for these slopes and $d$ are at most $a'$ times their respective $W$ values. This follows by comparing $H_z^{e_\pm}$ with $H_z^d$ as in (11) of the width note. A maximizing end $Y$ for $U_t^d(0)$ satisfies
$$
 |Y-z|\le C a' r
 \tag{13}
$$
on the event of the same three error bounds for the free scores at $d,d\pm c_0\lambda$ with $c_0$ small. Indeed (5) gives comparable $W$ values and the contact displacements for $d$ are within $C r$ of $z$. Test the two perturbed slopes on the maximizing end and divide by $c_0\lambda$. All six error requirements fail with probability at most $C_p(a')^{-p}$ for arbitrary fixed finite $p$ and all sufficiently large $t$ by (11). The threshold for $t$ may depend on $K_0,p$ but the displayed constant can be fixed independently of $K_0$.

Over the integer window $|Y-z|\le C a' r$ the centered spatial increments $H_Y^{e_\pm}-H_z^{e_\pm}-e_\pm(Y-z)$ have supremum of $p$ norm at most $C_p \sqrt{M(t)a' r}$ by (8) with polynomial $N$. This is at most $(a')^{1/2}Q$ eventually, for each fixed $p$. Thus except for probability $C_p(a')^{-p}$ they are bounded by $(a')^2 Q$ there. When $Y\ge z$ cross the path from zero to $Y$ with an affine optimizer from a positive start to $z$ at $e_+$. Exchange suffixes, obtaining
$$
 K_t(0,z)\ge K_t(0,Y)+H_z^{e_+}(t)-H_Y^{e_+}(t).
$$
When $Y<z$ use $e_-$ and a negative start. The upper bound follows by testing $U_t^d(0)$ at $z$. Hence with probability at least $1-C_p(a')^{-p}$,
$$
 |K_t(0,z)-F(t,z)|\le C_5 (a')^3 Q .
$$
The cap changes nothing on this event. Use $p>500(P+1)$ and integrate up to $t^{1/100}$, using Cauchy--Schwarz, the cap and the word estimate for the remaining probability. This gives the left side of (10) at $t,v$ at most $C_6 Q$, where $C_6$ depends on $P$ and the fixed compact sets but not on $K_0$. Fix $K_0>C_6+1$ from the start. This contradicts equality in (10), proving (2).

Lastly, (2), (4) and the scale comparisons with $L=\sqrt{M(t)}$ give the hypotheses of (6) at $h=t$ on any smaller compact slope set with a fixed $K$ (use $M(4t)\le C M(t)$). The lower tail in part 2 and (6) give (3). This proves both assertions.

## Consequences and range

With the unconditional estimate (1), the bound in (2) involves a factor $\sqrt{M(t)}$ in the defining budget. In a test where the symmetric difference rises at a velocity distance $\eta$, the relevant error term is therefore of order $\sqrt{M(t)\,\eta t}$ when the scale is confined within $\eta$. This is smaller than applying the general ratio comparison $Q_{\sqrt M}\le M Q_1$ before using the rise. The distinction is important for the shape.

