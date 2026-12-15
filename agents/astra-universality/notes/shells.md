# Estimates at a site on many length scales

**Proved on the same compact velocity sets as [the geometry note](geometry.md).** The independent intervals and contraction argument follow [Armstrong, section $\texttt{l:sec}$ and lemma $\texttt{x:freq}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). We need estimates at arbitrary times, since the clock that creates a meeting is part of the data. In the directed model the only issue when joining slabs is that very short connections to specified sites may not exist.

Use the notation and choices of [the response note](response.md), including the dyadic list
$$
 \mathcal D_n=\{2^j:n^{1-h_0/4}\le 2^j\le n^{1-h_0/8}\}.
$$
Extend by independent clocks as needed. For a fixed site $o$ use $P_o(X)=x-x_o-v(t-t_o)$, and units
$$
 u=(t-t_o)/r,\qquad y=P_o(X)/W_r,\qquad A/Q_r .
$$
Conclusions on any fixed compact range in these units are for $n$ sufficiently large depending on the range and the fixed bound on the random constants. We use $s$ for an unscaled time radius around $o$. Write $\chi(s,r)=\max(s/r,r/s)$. Let $L=2^{\lfloor0.9\log_2 n\rfloor}$ and $l_0=n^{1/100}$. All spatial tests involving required connections may be confined to endpoints in $[-n^5,n^5]$, allowing all paths between them. In tests below take sites $o$ in $[-n^3,n^3]^2$. This convention allows a simultaneous reachability test. Positive upper bounds on paths and linear span bounds have no spatial restriction. Throughout, $\gamma>0$ is small enough that
$$
 \gamma<\rho/(20(\alpha_++2)),\qquad 2^{2\gamma}\zeta_3<1
$$
for $\zeta<\zeta_2<\zeta_3<1$ with $\zeta$ the fixed contraction factor of (1) in the geometry note (unrelated to the exponent there in the choice of $N$). The spatial cutoffs concern relative coordinates around each individual site whenever fields are compared. We may equivalently use $|P_o|\le n^5$ for this restriction.

## 1. Tests in independent time intervals

On each side of $o$ use disjoint intervals in absolute time distance
$$
 [0,L],\quad [L,2L],\quad [2L,4L],\ldots,
$$
through distance $16n^{1.01}$. Denote lengths by $h_I$. Use deterministic endpoints, ignoring zero probability simultaneous marks there. For $x,y$ two states put $H_s=2+(|P_o(x)|+|P_o(y)|)/W_s$. Extend $e$ of the geometry note linearly by its tangents at $\pm u_*$ beyond that interval, decreasing $u_*$ there if necessary. Use the extended $D(l,w)=l e(w/l)$.

In a single interval $I$ take a random variable $Z_I\ge1$ with a uniform stretched exponential tail, using only that interval, giving the following bounds. At lengths $1\le l\le h_I$ use error
$$
 E_I=C\left(Z_I+\log(2+h_I/l)+\log H_l\right)^C Q_l .
$$
The exponent and constants may depend on arbitrarily small fixed $\epsilon>0$.
* On every path of duration at most $l$ between states of $I$, $A\le E_I-c |w|/Q_l$, where $w=P_o(y)-P_o(x)$. This holds also with the absolute increment replaced by the whole transverse span.
* For exact duration $l\ge1$, $A\le -(1-\epsilon)D(l,w)+E_I$.
* At $l\ge l_0$ with $|w|\le u_*l$ and $|P_o(x)|,|P_o(y)|\le 2 n^5$, the best $A$ is at least $-(1+\epsilon)D(l,w)-E_I$, under one additional test with failure probability $C\exp(-c n^{1/100})$.

For the first assertion use (2) of the geometry note, and (6) there for the next two when $|w|\le u_*l$, imposing simultaneous presence in the last assertion by inward rounding and the velocity margin. For $w/l\ge u_*$ use the free upper bound at $f'(v+u_*)$. Since $D(l,w)\ge c l$ there, (5) of the hitting note with the orientation comparison in the fast note gives a failure bound $C\exp(-c_\epsilon(l+z))$ for the upper assertion with error $z$ for a prescribed start and duration. One may test all durations $l$ in a fixed dyadic range by rounding times outward and using the bound for the affine support without a displacement restriction. This costs only polynomial factors in $l$ per transverse cell of starting stations and changes the tested level by a bounded constant. Use $-u_*$ for the other side. For all tests cover $I$ by overlapping intervals of length at most $8l$ at dyadic $l$; $O(1+h_I/l)$ suffice. Increase the tail parameter by a sufficiently large power of $\log(2+h_I/l)$ and of $\log(2+|i|)$ for transverse cell index $i$ before summing. The ratios in the geometry note permit using exact $l$. For the capped lower tests one may always choose $Z_I$ without reference to the additional reachability test. Suprema here are measurable by using rational times and one-sided limits, or directly enumerating the finite intervals of constant mark lists inside bounded windows and exhausting. All probability arguments can use independent extensions of $I$ since the asserted estimates use only its clocks.

## 2. Joining

Say the radius $r$ passes the interval tests at level $Z$ if all the reachability tests hold and $Z_I\le Z\chi(h_I,r)^\lambda$ for all $I$. Choose $\lambda>0$ sufficiently small below. Then, for $L\le s\le 8n^{1.01}$ and $L\le l\le2s$ within distance $s$ of $o$ in time, the same three estimates hold with
$$
 E=C(Z+\log H_s)^C\,\chi(s,r)^\gamma(1+s/l)^\gamma Q_l.
 \tag{1}
$$
In the last estimate use $u_*/2$ and $|P_o|\le n^5$. In the upper estimates allow the same unrestricted endpoints and all durations at most $l$ for the first estimate. Start with a sufficiently small relative tolerance in part 1 for the stated $\epsilon$.

Here is a verification. Cut at the boundaries of the independent intervals. Only the two end pieces can be partial, and the whole intervals have geometrically spaced lengths with bounded multiplicities. If $b_i$ denotes a piece length increased to one if smaller, then $\sum_i(b_i/l)^\nu\le C_\nu$ for every $\nu>0$. For shorter pieces in the linear estimate the test at one suffices. For duration below one in the second estimate use $A\le E_I-c|w|/Q_1$ and the word count itself, which has a uniform exponential bound per unit time and unit starting cell. More precisely impose $\#\text{ marks}\le C(Z_I+\log(2+h_I)+\log H_1)^C$ on every such piece by the same sum, increasing $Z_I$. Thus $|w|$ and the extended $D$ for durations below one are absorbed by the additive error.

Write $V=\chi(s,r)^\gamma(1+s/l)^\gamma$ and $T=\sum_i |w_i|/W_l$. Every intermediate transverse position at a cut is at most $C(H_s+T)W_s$ in absolute value. We have $h_{I_i}\le s$, $W_s/W_{b_i}\le C s/b_i$ and $Z_{I_i}\le Z(\chi(s,r)s/b_i)^\lambda$. As $Q_{b_i}/Q_l\le C(b_i/l)^\rho$, summing the errors for $\lambda$ small gives
$$
 C(Z+\log(H_s+T))^C V^{1/3} Q_l
 \le \theta T Q_l+C_\theta (Z+\log H_s)^{C_\theta} V Q_l
$$
for any fixed $\theta>0$. Indeed the factors involving $\chi(s,r)s/b_i$ through powers and logarithms can be bounded with exponent $\gamma/3$, and powers of $\log(2+T)$ by $C(1+\sqrt T)$. The first terms in the linear estimates control $cTQ_l$, or the sum of the corresponding spans when needed. For the second assertion use convexity of the extended gap to bound the sum of the duration costs below by $D(l,w)$, using the actual durations and allowing zero duration by the homogeneous continuous extension. It is also at least $c T Q_l-C Q_l$, since $e(z)\ge c|z|/Q_l$ for $|z|\ge u_l$ by (1) of the geometry note and convexity, and increments below this slope sum in absolute value to at most $W_l$. Use a small fraction of this second bound to absorb $\theta T Q_l$.

For the connection follow the chord, rounding at cuts. If an end piece is shorter than $l_0$, wait on it without moving. Interpolate on the remaining duration with those endpoints. There is at least $l-2l_0$ time left; all rounded velocities remain in the required enlarged interior interval. The change of the total tangent cost and the score on the waiting pieces together cost at most $C(l_0+1+\#\text{cuts})$, by bounded derivatives and rounding, absorbed by $Q_l\ge c L^\rho$. The intermediate offsets are at most $C(H_s+1)W_s$, since $l_0=o(W_L)$. Thus the same summation applies without the $T$ term, and the other pieces concatenate by the lower tests. This proves (1).


## 3. Compact sets in the coordinates at $r$

Assume the tests at level $Z$ for fixed $Z$, and fix $B\ge2$. Write $\alpha=\rho/2$. In the following assertions use a constant $C=C(B,Z)$ which can be taken polynomial in $1+Z$ for each fixed $B$. Assume $n$ sufficiently large depending on $B,Z$. All bounds are in the scaled units.
1. Between points of $[-B,B]^2$ separated in time by at least $1/B$ the best reduced score is bounded in absolute value by $C$. Changing a transverse endpoint coordinate by $\le d\le1$ changes it by at most $C(d+L/r)^\alpha$ in that square.
2. Every path with endpoints in the square and reduced score at least $-B$ has transverse positions and absolute reduced scores of all its pieces bounded by $C$. The difference of transverse coordinates at two times within $d\le1$ is bounded by $C(d+L/r)^\alpha$. We may allow one displacement of one column with zero reduced score.
3. Between endpoints in the square at time difference $\le d\le1$ every path has score at most $C(d+L/r)^\alpha$, even with such a displacement. For transverse coordinates equal up to bounded lattice rounding and duration at least $L/r$, the corresponding negative lower bound holds for the best ordinary path.

For the absolute bounds use (1) at a fixed multiple of $r$, the growth $D(l,w)\le C(1+|w|/W_l)^{\alpha_+}Q_l$ on small relative velocities from (1) of the geometry note, and $u_r=o(1)$. The span term controls all positions, splitting at the displacement if present and absorbing powers of the logarithm of the maximum offset by a small fraction of that offset. Apply (1) to pieces for their upper bounds, and to their two complementary parts for their lower bounds. For lengths up to $dr$ use $l=\max(L,dr)$ in the linear estimate with $s=(B+2)r$. Its additive error divided by $Q_r$ is at most $C(l/r)^{\rho-\gamma}$, giving item 3 (when a displacement is present first bound its location by the path bound, taking the total score nonnegative). The same computation with the span term and the lower bound $-C$ on pieces gives item 2. For the lower assertion in item 3 use the last estimate of part 2 with the actual duration. Analogous bounds hold for any fixed enlargements of the square and any fixed lower score threshold.

For the transverse endpoint change, first observe that every piece of duration $l\ge L$ of a maximizing path in item 1 has $|w|/l<u_{**}$ with $u_{**}$ arbitrarily small fixed, for all sufficiently large $n$. Otherwise the extended gap is at least $c l$, whereas the pieces have absolute score $O_{B,Z}(Q_r)$ and the error in (1) is $O_{B,Z}((1+r/L)^\gamma Q_r)=o(L)$. We record the contraction used here and below. For successive durations $l,l$ with small relative velocities, transverse increments $w_1,w_2$, write
$$
 X=|w_1|/W_l,\qquad X'=|w_1+w_2|/W_{2l}.
$$
If $X\ge\max(1,\zeta_2 X')$, then
$$
 D(l,w_1)+D(l,w_2)-D(2l,w_1+w_2)\ge c\, l g_v(Xu_l).
$$
The absolute average relative slope is $\le(\zeta/\zeta_2)X u_l$, so this is the tent integration in part 4 of the geometry note. All three terms are at most $C l g_v(Xu_l)$, by (1) there and doubling, taking $u_{**}$ small. Make $\epsilon$ of part 2 small in terms of these constants. For any path with slack at most $b$ on the doubled interval, comparing the two score upper bounds with the lower bound for the entire pair yields
$$
 X\le\zeta_2 X'+C(1+(b+E_1+E_2+E_3)/Q_l)
 \tag{2}
$$
using $l g_v(Xu_l)\ge XQ_l$. The other cases hold directly. Either piece can play the role of the first.

Start at one end of the maximizer, double the duration $l$ up to at least half the total duration, and iterate (2) down from the coarse bound. At a duration $l$ the additive terms are at most $C(1+r/l)^\gamma$ by (1). Hence the transverse displacement from that end is at most $C(1+r/l)^\gamma W_l$, since $2^\gamma\zeta_2<1$. For a change by $dW_r$ replace the first piece of length $l=\max(dr,L)$ if this is less than a quarter of the duration, otherwise use the absolute bound. We have $d W_r\le W_l$ by monotonicity of $u_s$. Both chords have small relative velocity and the upper and lower tests of part 2 bound the loss by
$$
 C(1+r/l)^{\gamma\alpha_+}Q_l\le C Q_r(d+L/r)^\alpha
$$
in physical units. Reverse the comparison and repeat at the other end. This proves item 1. One can also move a time endpoint by at most $dr$ and keep transverse change $\le dW_r$. In that case take $l=2\max(dr,L)$ so the new first piece has duration between $l/2$ and $3l/2$ and apply the very same bounds.

## 4. Removing the logarithms near the site

We give the deterministic use of these estimates for an old path of slack $\le B Q_r$ relative to its own endpoints. Suppose it visits $o'$ with scaled coordinates in $[-1,1]\times[-R,R]$. In either time direction assume it extends at least $2s_*$, with
$$
 s_*=r n^\upsilon,\qquad \upsilon=h_0/32,
$$
and has transverse displacement from $o'$ at all distances $s\in[s_*,2s_*]$ bounded by $(\log n)^{A_0} W_s$. On that side the path up to any given fixed scaled duration has bounded coordinates and scores of pieces, and the modulus in part 3, item 2. The constants can depend on $B,Z,R$ and the fixed duration, with the threshold on $n$ also depending on $A_0$.

For the proof double from $l$ a sufficiently large fixed multiple of $r$ until reaching $[s_*,2s_*]$. At that last scale $s$, the displacement assumption and (1) give a lower bound on reduced score of $-\mathcal L_n(s/r)^\gamma Q_s$ by substitution, since polylogarithmic multiples of $u_s$ tend to zero. Hence the transverse span is $\le\mathcal L_n(s/r)^\gamma W_s$ by the linear bound. On all subpieces from the visit with lengths $\ge l$ and their complements in the doubling comparisons, the upper estimates and the estimate on the full piece give absolute reduced scores at most $\mathcal L_n (s/r)^{2\gamma}Q_s$. Indeed only logarithms of the intermediate offsets occur and factors $(s/j)^\gamma$ are absorbed by $Q_j/Q_s$ for piece length $j$. All these errors are $o(L)$ as $s\le2n$ and $Q_s\le C\sqrt s$. Therefore the velocity condition for (2) holds by the extended gap lower bound at fixed angular difference. Apply (2) with time radius $3j$ at a step $j$ to $2j$. The result is
$$
 X_j\le \zeta_2 X_{2j}+ C_{R,B,Z}(j/r)^\gamma
                   (1+\log(2+X_j+X_{2j}))^C ,
$$
where $X_j$ is the absolute transverse displacement in units $W_j$. Absorbing a small fraction of $X_j+X_{2j}$ gives $X_j\le\zeta_3 X_{2j}+C_{R,B,Z}'(j/r)^{2\gamma}$. Summation yields a fixed bound on $X_l$, since the terminal logarithmic factor is multiplied by a negative power of $n$ and $2^{2\gamma}\zeta_3<1$. At that duration a lower score bound follows by substitution. Part 3 gives all conclusions.

For a path with just one displacement at a site clock and slack at most $\mathcal L_n$ relative to its ordinary class optimum, the assertion remains true when applied to the two sides of the displacement separately, provided the path obeys the same coarse displacement bounds. Indeed in that option problem the full path has slack at most $\mathcal L_n+G$ by the continuation comparison in the response note. Alternatively, each side of a route may be compared with the corresponding ordinary route as in part 4 there. The simultaneous estimates in that note ensure the coarse displacement assumption at all the indicated lengths for every ordinary path of class slack $B Q_r$ through the indicated window, using $s_0=r$, and for every relevant option on its own two sides, with overwhelming probability. The two time margins exceed $3s_*$ on the retained sites. In particular at a site of positive weight with the final conclusion of part 4 there, the ordinary and option paths of relevance have
$$
 |y|\le C_Z\left(n^{-h_0/2}+(2d+L/r)^\alpha\right)
               \qquad (|u|\le d,\quad 0<d<1/16)
 \tag{3}
$$
in the scaled units on any passing radius. A station rounding at a clock is absorbed in the last term.

## 5. Frequency

For any $\theta,D'>0$ we can fix $Z$ such that except with probability $C n^{-D'}$ at every eligible site a fraction $\ge1-\theta$ of $\mathcal D_n$ pass the interval tests at level $Z$. The number of radii is at least $c\log n$, and the number of intervals at most $C\log n$. One interval can account for at most
$$
 \mathbf1_{\{Z_I>Z\}}\big(2+2\lambda^{-1}\log_2(Z_I/Z)\big)
$$
failures apart from the connectivity test. Every fixed positive exponential moment of this expression tends uniformly to one as $Z\to\infty$ by the uniform stretched exponential tail. Use independence of the intervals, exponential Markov at a sufficiently large fixed parameter, then choose $Z$ sufficiently large and sum over polynomially many sites. The extra reachability tests fail with overwhelming small probability by their separate bound.

The same statement holds for the following simultaneous tests with two independent fields at a pair of sites, including any fixed transverse size $D$ independent of $n$. At radius $r$ require the tests in both fields also after any subset of the swaps of their rectangles
$$
 |u|\le1,\quad |y|\le D
$$
at radii in $\mathcal D_n$ at most $r$. Swap all clocks and secondary marks by translation. These are fixed permutations, commuting as transpositions of corresponding coordinates. At each fixed interval $I$ only radii at least $h_I$ can affect it, so there are at most $C(1+r/h_I)$ arrangements. Each has the same product law. Define
$$
 V_I=\sup_{r\in\mathcal D_n}\chi(h_I,r)^{-\lambda/2}
                  \max_{\rm arrangements,\ fields} Z_I .
$$
These variables are independent across the intervals and have uniform stretched exponential tails by summation over dyadic $r$ of $C(1+r/h_I)\exp(-c z^\omega\chi(h_I,r)^{\lambda\omega/2})$. Apply the preceding argument with exponent $\lambda/2$. Connectivity failures are absorbed by a polynomial union. The threshold $Z$ is independent of $D$.

We may likewise test one resampling for each radius with all the fillings taken from a single independent field on the same coordinates, each resampled region deterministic given the site and the radius. Each marginal has the original law. The interval variables formed by the same supremum are still independent across disjoint intervals since a replacement always reads at the same time. If we require on all but a fraction $\theta$ of radii conditional success probability at least $9/10$ for their respective replacements given the old field, apply the simultaneous assertion with failure fraction $\theta/20$. Indeed if more than a fraction $\theta$ have conditional failure probability above $1/10$, the expected failure fraction exceeds $\theta/10$ conditionally, so with conditional probability at least $\theta/20$ the realized fraction exceeds $\theta/20$. This proves the conditional form too. These arguments control the number of failed tests even at a site selected using all the clocks.

