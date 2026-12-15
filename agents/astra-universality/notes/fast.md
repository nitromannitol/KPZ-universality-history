# Increasing the score in a thin tube

**Proved in the notes.** We adapt the argument in [Armstrong, planar.tex, §§ on fast crossings and on locating a contact](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex), especially the estimates labelled $\texttt{r:cover}$, $\texttt{r:tube}$ and $\texttt{r:onevstwo}$. Thin tubes in time and space have a simpler change of intensity here. A short portion of a path in the deposition model can have arbitrarily large velocity. We do not assume that a single high-probability speed bound is preserved under the change of intensity.

The two conventions for a clock in this note are earning one on a stay or $a\in[0,1]$ on a hop, with the hop allowed either **to** its column, for every clock, or **from** it, for every clock. The second convention reverses the first. Clocks can be ignored. Thus fixed-end scores for the second convention have the bounds of (1) in [the velocity note](barrier.md) by reversal and reflection, and free upper bounds in affine directions hold by reversal of a whole word with end changes of at most one and bounded score changes as in [the scales note](scales.md). More explicitly, the adjoint evolution of an affine profile is $S$ applied to an ordinary affine evolution with a constant subtracted, by the identity in the width note. This also bounds any supremum over the free end of an ordinary reversed path at bounded slope, by maxima over the three neighboring endpoints and an additive constant.

Take any compact interval of velocities in $(-1,1)$, keeping a slightly larger one available for rounding. All constants below are uniform there. Write $F(t,z)=t f(z/t)$ for $t>0$, $|z|<t$. One may use either fixed convention throughout the argument.

## 1. The rate for one path

For rational $v$ in the interval define
$$
 I_v(d)=\lim_{k\to\infty}-\frac{1}{k D}
    \log P\{K_{kD}(0,kDv)\ge kD(f(v)+d)\},\qquad Dv\in\mathbb Z,\quad D\in\mathbb N .
$$
The limit equals the infimum by independent consecutive slabs and the subadditive lemma, and is independent of $D$ by common multiples. It is finite and uniformly bounded on each bounded interval in $d$. Indeed use the first half of the time to make prescribed steps at one per subinterval of fixed positive length and the other half to collect sufficiently many stays there. The event of at least one stay in each of a fixed constant times $kD$ equal subintervals suffices. Integer rounding is harmless in this construction. Concatenation in rational proportions makes the rate convex, since it is nondecreasing and locally bounded. Equivalently extend the rational values by continuity on compact intervals via bounded secants and then squeeze the irrational values by monotonicity. By (1) in the velocity note and its tail estimates,
$$
 I_v(d)=0\quad (d\le0),\qquad I_v(d)\ge c d^2\quad (0\le d\le c).
$$

Uniformly for all large $s$,
$$
 I_v(y)-I_v(x)\le(\log s)^{-1/20}(y-x)
              \quad (0\le x\le y\le s^{-1}).
 \tag{1}
$$
Here are details to address the use of clock paths. Let $n=\lceil s^4\rceil$. With probability at least $1/2$ there is a path from zero to a nearest column to $nv$ at time $n$, of score at least $n f(v)-n^{3/5}$ and using at most $C n$ marks. This follows from the same estimate and the factorial word bound.

Use the deterministic covering argument of Armstrong's lemma $\texttt{r:cover}$ on each such path in the space-time plane. The path has total length at most $(1+C)n$ in the sum norm, when a hop is filled in horizontally. Parametrize at constant speed on $[0,n]$. For clarity we specify the constants lost in switching from edges to intensities. With $\eta=(\log s)^{-1/5}$, the union of deterministic sets at the dyadic lengths $l=n2^{-j}\in[n^{1/10},n^{1/5}]$ covers the path family in the sense that each path lies in a single set. At each $l$ the number of sets is at most $\exp(C(n/l)\log(C/\eta))$, and the integral of the number of columns covered, over time, is at most $C n\eta l$ per set. Indeed the path estimate in that lemma applies to any such Lipschitz parametrization. If $e_H$ is the distance from linear interpolation in supremum norm divided by the duration on a dyadic parameter interval $H$, the squared averages $2^{-j}\sum_{|H|=n2^{-j}} e_H^2$ are summable over levels with sum at most $C$. This is the midpoint estimate there, by orthogonality of differences of dyadic averages of the derivative, followed by the bound of the interpolation error by the sum of the scaled midpoint errors on subintervals. Thus the mean $e_H$ is at most $\eta$ on some allowed level since the number of levels is of order $\log n$. Round chord endpoints to mesh $\eta l$ and cover by rectangles along the chords enlarged by $(\lceil e_H/\eta\rceil+3)\eta l$ in the maximum norm. This means the neighborhood of each chord, not its axis-aligned bounding rectangle. The integer widths in mesh units sum to at most $5n/l$. Counting compositions and the $O(\eta^{-2})$ choices for each successive endpoint gives the stated count. The column-time volume bound follows by covering each neighborhood by squares of its own width since $\eta l\ge1$.

One such set at some $l$ supports the given event with probability at least $e^{-H}$ for $H=C(n/l)\log\log s$. Increase the clock intensity there by $\alpha=(\log s)^{1/10}/l$. Under the coupling by addition of independent arrivals, on a chosen old witnessing path the added stays form a Poisson variable of mean $\alpha n$. Every such arrival can be taken, in either clock convention. Hence with probability at least $\tfrac12 e^{-H}$ under the changed law there is a path gaining $\alpha n/3$ over the shape for the original duration, for large $s$. The second moment of the density of the changed law is $\exp(\alpha^2 V)$ where $V\le C n\eta l$ is the column-time volume. This follows from the density $(1+\alpha)^N\exp(-\alpha V)$ with $N$ the Poisson count on the set. Cauchy--Schwarz gives original probability at least $\frac14\exp(-2H-Cn/l)$.

Concatenate $k$ copies and correct the displacement during time $C_0 k$ for a fixed large integer $C_0$. The required velocity lies in a slightly larger compact interval by rounding, and we take $k$ divisible by the denominator of $v$. A route exists with probability tending to one. Boundedness of $f$ and $\alpha n\to\infty$ yield $I_v(\alpha/4)\le C(\log\log s)/l$. Since $\alpha/4\ge2/s$, convexity proves (1).

## 2. A finite interval and a tube

For integers $\ell\ge h\ge C\delta^{-C}$, $0<\delta<1/10$, $z=\ell v\in\mathbb Z$, $0<d\le1$ with $I_v(d)\le1$, a path of duration $\ell$ from 0 to $z$ staying in $|x-vt|\le h$ and scoring at least $\ell(f(v)+d-\delta)$ has probability at least
$$
 \exp(-\ell(I_v(d)+\delta)).
 \tag{2}
$$

We detail the directed adaptation of the finite-crossing argument. Take $m=\lceil C_1\delta^{-3}\rceil$ and $n$ a large multiple of $m\ell$. Require the rate event and at most $C_2 n$ used marks, with $C_2$ large enough that this costs at most a factor two by the factorial bound.

Cut as soon as elapsed time reaches $m$, absolute displacement reaches $m$ or $m$ marks have been used, then repeat. Include the final piece. There are at most $C_4 n/m+1$ pieces by the total mark count. Round cut times to the nearest lower integer, enlarge each piece at its two ends to integer times, and extend by waiting. Use for its recorded duration $t$ the difference of the rounded times plus one. Then $1\le t\le m+1$, $\sum t\in[n,n+C_4 n/m+1]$, and the new segment lies within spatial radius $m$ of its start. No extra marks need be used. Record the integral displacement $b$ and score rounded down to $q$. Take $r$ to be minus the log probability of the test of a path of this duration and displacement with the indicated score and that radius. For a fixed list, the actual slab beginnings are known by the time rounding convention. The tests have disjoint witnesses even in overlapping enlarged slabs. The product bound of the scales note applies, with exact fixed integer endpoints (grid approximation preserves the order in each fixed slab almost surely). The number of lists still has logarithm at most $C(n/m)\log(2m)$ since the total rounded scores is at most $C_2 n$. Taking $C_1$ large, some list has
$$
 \sum b=nv,\qquad \sum q\ge n(f(v)+d-\delta/10),\qquad
 \sum r\le n(I_v(d)+\delta/5).
$$
All recorded quantities except $r$ are $O(m)$.

By Carathéodory in four dimensions take at most five types $(t_i,b_i,q_i,r_i)$ and nonnegative coefficients $\lambda_i$ giving the same sums of the four recorded coordinates divided by $n$, with $\sum\lambda_i\le C/m$. Indeed normalize first by the number of pieces. In particular
$$
 1\le\sum\lambda_i t_i\le1+C/m,\quad
 \sum\lambda_i b_i=v,\quad
 \sum\lambda_i q_i\ge f(v)+d-\delta/10,\quad
 \sum\lambda_i r_i\le I_v(d)+\delta/5 .
$$
Choose $\epsilon=c_0\delta$ with $c_0$ sufficiently small. Split the physical duration $\ell$ into integer lengths $L$ between $m^2$ and $2m^2$ (take $h\ge4m^2$). At each boundary use the nearest integer to $v$ times its time. In each run prescribe cumulative counts $\lfloor s\lambda_i\rfloor$ for $s=0,m,2m,\ldots$ up to $(1-\epsilon)L$, with this last partial step included. In each batch concatenate copies in a fixed order. At the checkpoints the accumulated displacement differs from $sv$ by $O(m)$, and the duration differs from $s$ by $O(m+L/m)=O(m)$. Throughout a batch the extra error is $O(m)$. The residual duration is $\epsilon L+O(m)$, and its required displacement is $\epsilon L v+O(m)$. This has a uniformly interior velocity by taking $C_1$ large. Prescribe hops at evenly spaced times with windows of a fixed small positive length, one window per unit change of station. The windows may be chosen disjoint, and the resulting path stays at bounded distance from the residual chord. Requiring a suitable clock in each window costs at most $C\epsilon L$ in negative log probability. This part gives nonnegative score. Rounding the counts loses at most $5m$ in score and does not increase the probability cost. Taking $c_0$ small then $C_1$ large proves (2) by independence and $h\ge C m^2$. Only these exit cuts and the schedule with resets are used.

## 3. One improved path and two disjoint improved paths

Let
$$
 b=(\log h)^{-1/40},\qquad \ell=\lceil h^{1+\xi}\rceil
$$
for a sufficiently small fixed $\xi>0$. Given any fixed $M$ and all sufficiently large integers $h$, for every $v=z/\ell$ in the compact interval there exists $S\ge 2 M h$ with $S=o(\ell)$ uniformly, with the following properties for the tube in (2).

* With probability at least $e^{-1.1 b h}$ there is a path as in (2) with score at least $F(\ell,z)+S-h$.
* With probability at most $e^{-1.7 b h}$ there are two paths with disjoint used marks, each with first and last points $(t_i,x_i)$ in the tube, duration $l=t_2-t_1\ge C_* h$ and score at least $F(l,x_2-x_1)+S-Mh$. Here $C_*$ is fixed sufficiently large depending only on the compact interval. The endpoints need not agree between paths. The paths may leave the tube.

**Proof.** Choose $d$ with $I_v(d)=b h/\ell$. By the quadratic lower bound $d\le C\sqrt{b h/\ell}$. On $[0,d]$ the slopes in (1) are $o(b)$ uniformly, since $\xi>0$ is fixed. Thus $S=\ell d$ is larger than every fixed multiple of $h$ eventually. Take $\delta=bh/(20\ell)$ in (2), which is permitted for small enough fixed $\xi$.

For a single path in the second test round its time interval out to integer times within $[0,\ell]$. This changes $F$ by $O(1)$ since the velocity stays in a fixed compact interval by the choice of $C_*$. Write $l',z'$ for the rounded duration and displacement. We have $|z'-v l'|\le 2h+2$. Complete this displacement to velocity $v$ over total duration $N=\ell+C_5 h$ with $C_5$ a large integer. For probability $p_*$ of the rounded test, concatenate $k$ copies then in duration $k(N-l')$ add displacement $k(N v-z')$ at a slightly larger compact set of interior velocities. The correction is integral for $k$ a multiple of the denominator, and its score is at least $k F(N-l',Nv-z')-o(k)$ with probability tending to one by the velocity note. The sum of the two shape values is at least $N f(v)-C h$ by the two displacement errors and bounded derivatives. Thus
$$
 -\log p_*\ge N I_v((S-(M+C)h)/N)\ge 0.98 b h
$$
for large $h$, by continuity and (1), since $S/N\le1$. Enlarging the constant absorbs rounding. The product bound for disjoint marks and a polynomial union over the integer endpoints gives the second assertion. In this test a boundary mark can be assigned to its path, since the outward rounding almost surely includes it strictly inside the rounded time interval, and the integer-time slabs themselves have no boundary marks. This completes the proof.

