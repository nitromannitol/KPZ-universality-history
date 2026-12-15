# The two sides of the tangent and the cost of a bend

**Proved on the ranges of the [activity note](activity.md).** This note adapts the arguments in sections $\texttt{d:sec}$ and $\texttt{g:profiles}$ of [Armstrong's planar manuscript](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex) to Poisson clocks. All constants below are uniform on a fixed compact interval of velocities, with a slightly larger compact interval available, where the activity and point estimates and constant-cutoff spatial estimates hold. Run the arguments in the two clock conventions. Use reflection to deal with the reflected velocities. Two independent intervals of time may be concatenated at any deterministic face.

Throughout,
$$
 p=f'(v),\quad W_s=Q_s^2,\quad u_s=W_s/s,\quad Q_s=s g_v(u_s),
 \quad P(X)=x-vt\quad (X=(x,t)).
$$
Use $Q_s=Q_{s_0}$ at $1\le s<s_0$ for a sufficiently large fixed threshold $s_0$ if necessary. For a path with duration $t$ and displacement $z$, put
$$
 A=S-t f(v)-p(z-vt)=S-tb(p)-pz,\qquad
 e(a)=f(v)+pa-f(v+a),\quad D(t,y)=t e(y/t).
$$
Thus $A$ is the score after subtracting the tangent plane and $D$ is a nonnegative cost on the admissible velocities. The equation for $Q_s$ is independent of the tangent used.

## 1. Adjacent intervals

Write $\sigma=-df'$. There is a uniform constant comparing in both directions the masses of adjacent equal intervals in the velocity interval. Consequently for some $u_0>0$, $1<\alpha_-\le\alpha_+<\infty$ and $\rho=1/10\le\beta_+<1/2$,
\[
 \begin{split}
 e(\pm u)&\asymp g_v(u)\asymp u\,\sigma([v-u,v+u]),\\
 c(z/u)^{\alpha_-}&\le g_v(z)/g_v(u)\le C(z/u)^{\alpha_+}
                     \qquad (0<u\le z\le u_0),\\
 c(t/s)^\rho &\le Q_t/Q_s\le C(t/s)^{\beta_+}\qquad (t\ge s\ge1).
 \end{split} \tag{1}
\]
In addition there is a fixed $\zeta<1$ with $u_t\le\zeta u_s$ when $t\ge2s$, $s$ sufficiently large.

**Proof.** For each fixed $s$ let $X_s$ be the best $A$ from the origin to a free station at duration $s$. We have $EX_s\le0$ by the definition of $b$. For broadcast the same assertion follows by concatenation since the limiting free speed is the same by the $S$ identity in [the width note](width.md), or by taking the same marked list with the two bounded changes at its ends as in the activity note, maximizing over three possible initial stations and using the rough concentration. The negative part of $X_s$ has expectation at most $C Q_s$ by testing a rounded central pair and using [the point estimate](point.md). If it is absent, staying has loss at most $Cs$ and the probability of absence is exponentially small on the specified compact intervals.

For positive $u$ small take real
$$
 n=\delta^2 u/e(u)^2,\qquad H=\sqrt{nu}.
$$
Both $n,H$ tend uniformly to infinity by uniform differentiability and strict concavity. At $v'=v+u/2$, $g_{v'}(u/2)\le e(u)/2$. Thus $Q(n,v')\ge H/\sqrt2$ by the defining equation and monotonicity of $g_{v'}(w)/\sqrt w$, taking $\delta$ small. The activity estimate at $v'$ gives $X_n\ge cH$ with probability at least $c$, by subtracting the tangent cost $n e(u/2)\le\delta H$ and the bounded rounding error. Hence $Q_n\ge c_1H$ by the two mean bounds. Testing $a u$ at $v$, $0<a<c_1^2$, gives
$$
 (a u/2)\sigma([v-au/2,v])\le e(-au)\le 2g_v(au)
   \le 2\sqrt a\,H/n \le C e(u)\le C u\,\sigma([v,v+u]).
$$
Shift $v$ to the left by successive steps of $au/2$. At each step the interval on the right is contained in the union of the original right interval and the portions already bounded. A bounded number of steps gives the desired inequality. Apply this argument to the reflected shape for the converse. Use compactness and the absence of atoms for $u$ bounded below.

Integration of the derivative measure over the inner half on each side proves the first comparison in (1). Its mass on the symmetric interval increases between factors $1+c$ and $C$ on doubling the radius. Iteration proves the second comparison, and $g_v(u_s)/g_v(u_t)=tQ_s/(sQ_t)$ with $u_s/u_t=tQ_s^2/(sQ_t^2)$ gives the upper time exponent $(\alpha_+-1)/(2\alpha_+-1)$, enlarged if necessary to $\rho$. The lower exponent was proved in the activity note. For the last assertion use $g_v(u_t)\le g_v(u_s)/\sqrt2$ and the bound $C g_v(u_s)/u_s$ on $g_v'$ up to $u_s$ by convexity and (1). This proves all assertions.

## 2. Uniform probability estimates

The sublevel length in the point note at $d=p$ now gives $W_1(s,p)\asymp Q_s$, $w_1(s,p)\asymp W_s$ by (1) and the ratio test there. Hence for a prescribed time slab of length $s\ge1$ and one initial transverse interval of width $W_s$,
$$
 P\{\exists\pi:\ A/Q_s+c\,\operatorname{osc}_{X\in\pi}P(X)/W_s>H\}
   \le C e^{-cH},\quad H\ge1 .
 \tag{2}
$$
The path may start and finish anywhere in the slab with its first transverse position in the interval. One may instead prescribe the final position. This is (6) of that note, with the word bound at bounded lengths, and holds for any fixed multiple of the time length with changed constants by a finite number of slabs as in (3) of the activity note. The bound for $X_s$ at either end and either sign is $C\exp(-cH)$ at level $H Q_s$. If $X_s(x)$ denotes the free value from station $x$, its centered increment is just $X_s(x)-X_s(y)$, since the tangent includes the displacement. For every $0<\nu<1/2$ and every interval $I$ of length $r>0$ its linear interpolation satisfies
$$
 P\left\{ r^{\nu-1/2}
 \sup_{x\ne y\in I}\frac{|X_s(x)-X_s(y)|}{|x-y|^\nu}>H\right\}
 \le C_\nu e^{-c_\nu H^{\omega_\nu}}
 \tag{3}
$$
for some $\omega_\nu>0$. Indeed (1) of [the inward note](inward.md) with constant $m$ bounds all $2k$ norms at distance $r$ by $C k^C\sqrt r$ on the lattice. For $r<1$ two fractional increments suffice. Choosing $k$ a small multiple of $H^{1/C}$ gives the claimed form of tail for one increment. Test adjacent dyadic increments on $I$ at level $j$ against $c_\nu H\sqrt r\,2^{-j\nu}$ and sum the $2^j$ tails. Decomposition into at most two intervals per level gives (3).

For some $c>0$ and all large $s$,
$$
 -EX_s\ge c Q_s,\qquad \operatorname{Var}(X_s)\ge cQ_s^2 .
 \tag{4}
$$
The variance follows by activity and $EX_s\le0$. If along a sequence $EX_s=o(Q_s)$, concatenate $k$ independent greedy crossings, with fixed $k$. Their sum $Y$ has variance at least $c k Q_s^2$ and $X_{ks}\ge Y$. The nonnegative difference has mean at most $-kEX_s$ and bounded fourth norm in $Q_s$ units by (2) and its free lower counterpart. It thus tends to zero in second norm in those units. This would give $c k\le C k^{2\beta_+}$ by (1) and the free bound, impossible for large fixed $k$.

For integer displacement $z$ with $z/t$ anywhere in the stated velocity range, the centered point score, capped as in the point note before centering, satisfies
$$
 P\{|\max(K_t(0,z),-C_0(t+1))-t f(z/t)|>H Q(t,z/t)\}
       \le C e^{-c H^\omega}
 \tag{5}
$$
for some $\omega>0$. Indeed in part 4 of the point note now use $L_*=1$, $r=Q^2$ there. Every free and affine value at any of the six slopes there has exponential tails at its $W_1$ scale by (6) of that note with the fixed value of $K$ verified in its conclusion. Use the bracketing slopes (12) there and the spatial supremum bound (3), in both orientations. With exception $C\exp(-c u^\omega)$ the error is at most $C u^3 Q$ for $1\le u\le t^{1/100}$, exactly by the two crossings there. Above that range and up to $H\le C_1 t$ use the last available bound, reducing the tail exponent. For $H>C_1t$ the lower tail is empty and the upper tail follows from the word bound when $C_1$ is sufficiently large. This proves (5), also for rounded real velocities with a bounded additive change by the triangular weight comparison of the scale note.

In the rest of the note a bound of the form $C\exp(-cH^\omega)$ will be called a stretched exponential bound, with the positive exponent allowed to decrease a fixed number of times.


## 3. A simultaneous comparison for moving endpoints

Use a line of velocity $v$, allowing arbitrary initial position. Let $P$ now be measured from this line. Work on a time interval of length $8s$. Given small $\epsilon>0$, there is a random $Z\ge1$ with a uniform stretched exponential tail such that, simultaneously for all times and sites $X,Y$ there, with $s\le t=t_Y-t_X\le4s$, $y=P(Y)-P(X)$ and $|y|\le u_* t$,
$$
 \left|\bar K(X,Y)-t f(v)-p y+D(t,y)\right|
 \le\epsilon D(t,y)+C_\epsilon Q_s\left(Z+\log(2+(|P(X)|+|P(Y)|)/W_s)\right)^{C_\epsilon}.
 \tag{6}
$$
Here $\bar K$ uses the cap of (5) and $u_*>0$ is sufficiently small. Both conventions for each face at a mark are allowed, using states on either side. In a bounded number of cells in $W_s$ units the probability that any pair in this domain lacks a route is at most $C e^{-cs}$, by rounding times inward and the velocity margin. More precisely this last bound holds per entrance cell even when $|y|$ ranges up to $u_* t$. No assertion of a lower bound for an absent path without the cap is made.

Here are the details. Let $B\ge1$ be the least dyadic number with $|y|\le B W_s$, and $L_s(B)=s g_v(Bu_s)$. For large $s$ take $u_*$ sufficiently small that $Bu_s\le u_0$ with fixed room also for all perturbed velocities below. By (1),
$$
 cB^{\alpha_-} Q_s\le L_s(B)\le C B^{\alpha_+}Q_s,\qquad D(t,y)\le C L_s(B),
$$
and for $B>1$, $D(t,y)\ge c L_s(B)$. Changing $t,y$ by at most $a s,a B W_s$ changes $D$ by at most $C a L_s(B)$ for small $a$. In fact $|e'|$ on this enlarged displacement range divided by time is at most $C g_v(Bu_s)/(Bu_s)$ by fixed-factor secants, and differentiation of $D$ gives both bounds.

We use connections from every point of a small rectangle of time length $a s$ and transverse width $a W_s$ to a station nearest its transverse center at time $4as$ beyond its later face. The reverse connection is from the analogous point before its earlier face. For fixed $a$ the negative parts of their best $A$ scores, divided by $Q_s$, have a simultaneous stretched exponential bound with the cap on absent paths. All are present except with probability $C_a\exp(-c_a s^c)$. To see this for the later anchor, use the tree of dyadic subdivisions of both rectangle coordinates down to $2^J\asymp aW_s$. Place a point for each subrectangle at its rounded transverse center and four times its time length beyond its later face. The displacement between child and parent has duration comparable to $a s2^{-j}$ at depth $j$ and transverse difference at most $C(a W_s2^{-j}+1)$. The leaves connect to all points in their rectangles. Even at the last scale all durations are at least $c s/W_s$, a positive power of $s$ by (1). The tangent cost on an edge is at most $C a 2^{-j}Q_s$ by the deterministic comparison, with fixed factors at the last level. At the actual edge velocity the scale is at most
$$
 C\big(Q_{a s2^{-j}}+\sqrt{a W_s2^{-j}+1}\big)
 \le C_a 2^{-j\rho}Q_s
$$
by the triangular weight estimate of the scale note and (1). At the leaves first round times inwards to a unit grid and change the tangent cost by at most $C$ due to rounding. Use waiting to reach the required face conventions. All leaf tests number at most a fixed polynomial of $s$. By (5) the sum along any branch of the excess losses above the deterministic costs is at most $C_a H Q_s$ outside a stretched exponential exception: on edges at depth $j$ use thresholds $H2^{-j\rho/2}Q_s$, summing over at most $4^j$ edges. At depth $J$ the extra factor $2^{J\rho/2}$ absorbs the polynomial in $s$. Failure of connectivity at any required edge has probability $C_a\exp(-c_a s^c)$ by the lower duration bound. On such failures the capped negative parts for the whole connections are bounded by $C_a s$, so the same stretched exponential assertion follows by reducing its exponent. The earlier anchor works by the same construction in reverse time. This proves the claim for arbitrary time endpoints. With these connections a path can either be extended to two outer anchors or built using two inner anchors.

For each initial transverse cell indexed by $i\in\mathbb Z$ in units $W_s$ and each $B$, cover all eligible endpoint pairs by $C_a(1+B)^2$ pairs of such rectangles. At the inner and outer anchor pairs the time perturbation is at most $C a s$, the transverse perturbation at most $C a W_s+2$ and the scale is at most $C_a \sqrt B Q_s$ by the same triangular weight bound. Apply (5), the connections and the deterministic perturbation estimate to obtain error at most
$$
 C a L_s(B)+C_a H\sqrt B Q_s
$$
per rectangle pair outside a stretched exponential exception. More explicitly, on simultaneous presence extend a maximizing path with the two outer connections for the upper bound, and use the two inner connections and the anchor path for the lower. The finitely many large-duration anchors miss with probability at most $C_a e^{-c_as}$. If any required connection is absent, for $H\le C_a s$ include this failure in the exception, and above it use the cap for the negative tail and the word estimate for the positive one over all sites and times of each rectangle (extend by waiting and use the polynomial count of starting stations). Use $a$ sufficiently small in terms of $\epsilon$ and $H=z+C\log^C(2+|i|+B)$ with a sufficiently large logarithmic power for summation. Absorb $\sqrt B$ by part of $\epsilon B^{\alpha_-}$ and a fixed power of $H$ if $B>1$. The logarithms are bounded by the ones displayed in (6) up to fixed factors and powers. This proves (6) by taking the first successful integer $z$, with bounded $s$ covered by the same cap and word bounds.

## 4. At one end of a long path

For the optimal free path from 0 at slope $p$, or any maximizing path from 0 to a rounded central station at duration $T$, every visit at duration $l\in[s,\min(2s,T)]$ satisfies
$$
 |P(X)|\le B W_s
 \tag{7}
$$
outside probability $C\exp(-c B^\omega)$, uniformly in $B\ge1$ and $1\le s\le T$. In this statement the line starts at 0. All optimizing paths are included, with no path tested in the fixed problem if inaccessible. Reversal yields the analogous assertion from the other end. The following proof also applies if the terminal price differs from the affine one by a function of Lipschitz constant $\le c_*/Q_T$ with $c_*>0$ sufficiently small.

First, a fixed tolerance on the absolute velocity difference from the line holds on all segments from zero of length $l\ge r$ with failure probability $C\exp(-c r^\omega)$. For a free end, apply the orientation argument in [the contact note](contacts.md) at the origin to every such segment with $\delta_j=j^{-1/10}$ in the dyadic tests, without changing the environment. The slope error from the terminal price is $O(Q_T^{-1/5})$ for $T\ge r$ by the first step of that proof. The point problem starts the induction at the rounded chord, with no price error. The summed errors tend uniformly to zero and the inverse derivative is uniformly continuous on our compact enlargements by strict concavity. This gives the assertion for fixed tolerance. If a violation of (7) occurs with $B W_s$ greater than $C s$ for a sufficiently large constant, the word bound gives the result directly. Thus one may assume $s$ sufficiently large and $B$ large.

From (2), a central competitor by (5), and the velocity margin for that competitor, all visits on the entire path satisfy $|P(X)|\le C H W_T$ except with a stretched exponential bound in $H$. The price perturbation costs at most $c_* |P(X_T)|/Q_T+O(1)$ compared with the central competitor and can be absorbed in (2). Use the missing-route error up to $H\le C_0 T$, and for larger $H$ the word bound. This proves (7) if $s\ge T/4$.

Otherwise take a violating visit at $l_0$. Use lengths $l_j=2^j l_0$ until the next ratio to $T$ is in $[2,4]$, and append $T$ as last length. Choose $\lambda>1$ with $\lambda\zeta<1$ in (1) and take the last index where
$$
 |P(X_{l_j})|>c_0 B\lambda^j W_{l_j}.
$$
Here $c_0$ is small enough to ensure existence by comparability. At the terminal index the full estimate suffices. Otherwise put $l=l_j$, $l'=l_{j+1}$ and choose $b=2^i c_0 B\lambda^j$, $i\ge0$, with $b W_l<|P(X_l)|\le2b W_l$. If $b u_l$ exceeds a small fixed tolerance, use the angular test at scale $c b$ when $l\ge c b$, and the word bound otherwise. For the latter case an excursion of order $b$ within duration $c b$ would be necessary. This has a stretched exponential bound in $b$.

For $b u_l$ small the two successive chord velocities $a_1,a_2$ from zero to $l$, then to $l'$, differ by at least $(1-\lambda\zeta)b u_l$ and lie within $C b u_l$ of $v$. This follows by comparing the first velocity with the average using the last violation and $u_{l'}\le\zeta u_l$. Writing $a$ for that average,
$$
 l'f(a)-l f(a_1)-(l'-l)f(a_2)\ge c_1 L_l(b).
$$
Indeed the left side divided by $l'$ integrates a tent function against $\sigma$ on the interval of the two velocities. The function has height $\ge c b u_l$ on the middle third since both weights are bounded below. Its measure there is comparable to the mass on $[v-b u_l,v+b u_l]$ by a bounded number of adjacent comparisons. All three tangent costs are at most $C L_l(b)$. Apply (6) with sufficiently small $\epsilon$ to the three pairs. For each fixed $j$, the lengths $l$ are in $[2^j s,2^{j+1}s]$, so a fixed number of scales and intervals suffice. The logarithms in (6) are at most $C\log(2+b)$, and $L_l(b)\ge c b^{\alpha_-}Q_l$. The sum of the three errors is smaller than $c_1 L_l(b)$ when each $Z\le b^\delta$ for small fixed $\delta$ and $B$ large. This contradicts optimality by substitution. The cap causes no issue on these pieces because both pieces and the full path to $l'$ exist. The error probabilities sum over $i,j$ to a stretched exponential bound in $B$. This proves (7).

